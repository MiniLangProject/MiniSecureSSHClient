/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Local named-pipe transport between the GUI (pipe server) and the stdio MCP
// bridge (pipe client). Both directions use one JSON-RPC message per line.
//
// Why a pipe: the MCP client talks stdio to a small bridge process, and the
// bridge must reach the running GUI so AI actions happen inside the visible tab
// with vault access. A named pipe keeps that channel local, owner-only by the
// default Windows security descriptor, and needs no listening socket.
package mcp.pipe

import std.bytes as b
import std.concurrent.channel as ch
import std.threading as threading
import std.time as time

// @internal
const ERR = 491
// @internal
const PIPE_PREFIX = "\\\\.\\pipe\\"
// @internal
const PIPE_ACCESS_DUPLEX = 0x3
// @internal
const PIPE_REJECT_REMOTE_CLIENTS = 0x8
// @internal
const FILE_FLAG_FIRST_PIPE_INSTANCE = 0x00080000
const PIPE_NOWAIT = 1
const ERROR_PIPE_LISTENING = 536
const ERROR_NO_DATA = 232
const SECURITY_IDENTIFICATION_SQOS = 0x00110000
const PARTIAL_LINE_TIMEOUT_MS = 60000
// @internal
const BUFFER_SIZE = 16384
// @internal
const MAX_LINE = 1048576
// @internal
const ERROR_PIPE_CONNECTED = 535
// @internal
const ERROR_PIPE_BUSY = 231
// @internal
const GENERIC_READ = 0x80000000
// @internal
const GENERIC_WRITE = 0x40000000
// @internal
const OPEN_EXISTING = 3
// @internal
const INVALID_HANDLE = -1

// @internal
extern function CreateNamedPipeW(name as wstr, openMode as u32, pipeMode as u32, maxInstances as u32, outBuffer as u32, inBuffer as u32, timeout as u32, security as ptr) from "kernel32.dll" returns ptr
// @internal
extern function ConnectNamedPipe(handle as ptr, overlapped as ptr) from "kernel32.dll" returns bool
// @internal
extern function DisconnectNamedPipe(handle as ptr) from "kernel32.dll" returns bool
// @internal
extern function ReadFile(handle as ptr, buffer as ptr, toRead as u32, readOut as bytes, overlapped as ptr) from "kernel32.dll" returns bool
// @internal
extern function WriteFile(handle as ptr, buffer as ptr, toWrite as u32, writtenOut as bytes, overlapped as ptr) from "kernel32.dll" returns bool
// @internal
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
// @internal
extern function CreateFileW(name as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
// @internal
extern function WaitNamedPipeW(name as wstr, timeout as u32) from "kernel32.dll" returns bool
// @internal
extern function GetLastError() from "kernel32.dll" returns u32

extern function GetCurrentProcess() from "kernel32.dll" returns ptr
extern function OpenProcessToken(process as ptr, access as u32, tokenOut as bytes) from "advapi32.dll" returns bool
extern function GetTokenInformation(token as ptr, klass as u32, data as bytes, size as u32, needed as bytes) from "advapi32.dll" returns bool
extern function ConvertSidToStringSidW(sid as ptr, textOut as bytes) from "advapi32.dll" returns bool
extern function ConvertStringSecurityDescriptorToSecurityDescriptorW(text as wstr, revision as u32, descriptorOut as bytes, sizeOut as ptr) from "advapi32.dll" returns bool
extern function LocalFree(memory as ptr) from "kernel32.dll" returns ptr
extern function PeekNamedPipe(handle as ptr, buffer as ptr, size as u32, readCount as ptr, available as ptr, left as ptr) from "kernel32.dll" returns bool
extern function GetNamedPipeClientProcessId(handle as ptr, pid as bytes) from "kernel32.dll" returns bool
extern function OpenProcess(access as u32, inherit as bool, pid as u32) from "kernel32.dll" returns ptr
extern function QueryFullProcessImageNameW(process as ptr, flags as u32, name as bytes, length as bytes) from "kernel32.dll" returns bool
extern function lstrlenW(address as ptr) from "kernel32.dll" returns i32
extern function _copy(dest as ptr, source as ptr, count as i64) from "kernel32.dll" symbol "RtlMoveMemory" returns void

struct LineReader
  handle,
  input,
  offset,
  endAt,
  line,
  nonblocking
end struct

function reader(handle, nonblocking = false)
  return LineReader(handle, bytes(BUFFER_SIZE), 0, 0, bytes(MAX_LINE), nonblocking)
end function

function _securityDescriptor()
  tokenRaw = bytes(8)
  if not OpenProcessToken(GetCurrentProcess(), 8, tokenRaw) then return _error("cannot open the user token") end if
  token = b.readU64LE(tokenRaw, 0)
  user = bytes(1024)
  needed = bytes(4)
  ok = GetTokenInformation(token, 1, user, len(user), needed)
  CloseHandle(token)
  if not ok then return _error("cannot read the user SID") end if
  sidRaw = bytes(8)
  if not ConvertSidToStringSidW(b.readU64LE(user, 0), sidRaw) then return _error("cannot encode the user SID") end if
  sidAddress = b.readU64LE(sidRaw, 0)
  sidBytes = bytes((lstrlenW(sidAddress) + 1) * 2)
  _copy(nativeBytesPtr(sidBytes), sidAddress, len(sidBytes))
  sid = b.decodeUtf16Z(sidBytes)
  LocalFree(sidAddress)
  descriptorRaw = bytes(8)
  if not ConvertStringSecurityDescriptorToSecurityDescriptorW("D:P(A;;GA;;;SY)(A;;GA;;;" + sid + ")", 1, descriptorRaw, void) then
    return _error("cannot create the pipe DACL")
  end if
  return b.readU64LE(descriptorRaw, 0)
end function

function _peerImage(pid)
  process = OpenProcess(0x1000, false, pid)
  if process == 0 then return "" end if
  name = bytes(4096)
  count = bytes(4)
  b.writeU32LE(count, 0, len(name) div 2)
  ok = QueryFullProcessImageNameW(process, 0, name, count)
  CloseHandle(process)
  if not ok then return "" end if
  return b.decodeUtf16Z(name)
end function

// Queued request line and the mailbox the GUI answers on.
struct Request
  // One raw JSON-RPC message line read from the pipe.
  line,
  // Single-slot channel on which the UI thread sends the response.
  reply,
  client,
  generation,
  deadline
end struct

// Named-pipe server state: handle, request queue, accept thread and client flag.
struct Server
  // Native handle of the listening named-pipe instance.
  handle,
  // Pipe name without the "\\.\pipe\" prefix.
  name,
  // Bounded channel of requests waiting for the UI thread.
  requests,
  // Accept-loop flag; false makes the thread exit.
  running,
  // Lock that guards the running flag.
  lock,
  // Thread object running the accept loop, or void.
  thread,
  // True while a client is attached to the pipe.
  connected,
  generation,
  partialLineTimeoutMs
end struct

// Connected MCP client pipe with its handle and full pipe name.
struct Client
  // Native handle returned by CreateFileW for the pipe.
  handle,
  // Pipe name the client connected to, without the prefix.
  name,
  input
end struct

// @internal
function _error(message)
  return error(ERR, "mcp.pipe: " + message)
end function

// @internal
function _setRunning(server, value)
  synchronized(server.lock)
    server.running = value
  end synchronized
  return 0
end function

// @internal
function _isRunning(server)
  synchronized(server.lock)
    return server.running
  end synchronized
end function

function _readLine(input, server = void)
  size = 0
  count = bytes(4)
  deadline = 0
  timeoutMs = PARTIAL_LINE_TIMEOUT_MS
  if server is not void then timeoutMs = server.partialLineTimeoutMs end if
  while size < MAX_LINE
    if server is not void and not _isRunning(server) then return void end if
    if input.offset == input.endAt then
      if input.nonblocking and deadline > 0 and time.ticks() >= deadline then return void end if
      if not ReadFile(input.handle, nativeBytesPtr(input.input), len(input.input), count, void) then
        if input.nonblocking and GetLastError() == ERROR_NO_DATA then
          time.sleep(10)
          continue
        end if
        return void
      end if
      input.endAt = b.readU32LE(count, 0)
      input.offset = 0
      if input.endAt == 0 then return void end if
    end if
    start = input.offset
    while input.offset < input.endAt and input.input[input.offset] != 10
      input.offset = input.offset + 1
    end while
    n = input.offset - start
    if size + n >= MAX_LINE then return void end if
    if n > 0 then
      // An idle, approved client stays connected. Bound only a message that
      // starts but never finishes, so it cannot hold the single pipe forever.
      if size == 0 and input.nonblocking then deadline = time.ticks() + timeoutMs end if
      _copy(nativeBytesPtr(input.line) + size, nativeBytesPtr(input.input) + start, n)
    end if
    size = size + n
    if input.offset < input.endAt then
      input.offset = input.offset + 1
      if size > 0 and input.line[size - 1] == 13 then size = size - 1 end if
      return b.decodeUtf8(slice(input.line, 0, size))
    end if
  end while
  return void
end function

function _writeAll(handle, data, nonblocking)
  if len(data) > MAX_LINE then return false end if
  written = bytes(4)
  offset = 0
  deadline = time.ticks() + 5000
  while offset < len(data)
    if nonblocking and time.ticks() >= deadline then return false end if
    if not WriteFile(handle, nativeBytesPtr(data) + offset, len(data) - offset, written, void) then return false end if
    n = b.readU32LE(written, 0)
    if n == 0 then
      if not nonblocking then return false end if
      time.sleep(10)
    else
      offset = offset + n
    end if
  end while
  return true
end function

// @internal
function _writeLine(handle, text, nonblocking = false)
  return _writeAll(handle, bytes(text + "\n"), nonblocking)
end function

// Server thread: accept one client at a time, forward each request to the UI
// thread and write the matching response back.
// @internal
function _serve(server)
  generation = 0
  identity = bytes(4)
  while _isRunning(server)
    connected = ConnectNamedPipe(server.handle, void)
    if connected then continue end if
    if not connected then
      code = GetLastError()
      if code == ERROR_PIPE_LISTENING then
        time.sleep(10)
        continue
      end if
      if code == ERROR_NO_DATA then
        DisconnectNamedPipe(server.handle)
        continue
      end if
      if code != ERROR_PIPE_CONNECTED then return 0 end if
    end if
    if not GetNamedPipeClientProcessId(server.handle, identity) then
      DisconnectNamedPipe(server.handle)
      continue
    end if
    pid = b.readU32LE(identity, 0)
    client = "PID " + pid + "\n" + _peerImage(pid)
    generation = generation + 1
    input = reader(server.handle, true)
    synchronized(server.lock)
      server.connected = true
      server.generation = generation
    end synchronized
    while _isRunning(server)
      line = _readLine(input, server)
      if typeof(line) == "void" then break end if
      if len(line) > 0 then
        reply = ch.Channel.new(1)
        if typeof(reply) == "error" then break end if
        deadline = time.ticks() + 180000
        server.requests.send(Request(line, reply, client, generation, deadline))
        answer = reply.receiveFor(25)
        while not answer.received and _isRunning(server) and time.ticks() < deadline
          answer = reply.receiveFor(25)
        end while
        if not answer.received or not _writeLine(server.handle, answer.value, true) then break end if
      end if
    end while
    synchronized(server.lock)
      server.connected = false
    end synchronized
    DisconnectNamedPipe(server.handle)
  end while
  return 0
end function

function serveLoop(server)
  result = try(_serve(server))
  CloseHandle(server.handle)
  return result
end function

function active(server, generation)
  if server is void then return false end if
  synchronized(server.lock)
    return server.running and server.connected and server.generation == generation and PeekNamedPipe(server.handle, void, 0, void, void, void)
  end synchronized
end function

// Creates the named-pipe server and starts its accept thread.
// @param pipeName The pipe name without the prefix.
function start(pipeName, partialLineTimeoutMs = PARTIAL_LINE_TIMEOUT_MS)
  descriptor = _securityDescriptor()
  attributes = bytes(24)
  b.writeU32LE(attributes, 0, len(attributes))
  b.writeU64LE(attributes, 8, descriptor)
  handle = CreateNamedPipeW(PIPE_PREFIX + pipeName, PIPE_ACCESS_DUPLEX | FILE_FLAG_FIRST_PIPE_INSTANCE, PIPE_REJECT_REMOTE_CLIENTS | PIPE_NOWAIT, 1, BUFFER_SIZE, BUFFER_SIZE, 0, nativeBytesPtr(attributes))
  LocalFree(descriptor)
  if handle == 0 or handle == INVALID_HANDLE then
    return _error("cannot create pipe " + pipeName + " (error " + str(GetLastError()) + ")")
  end if
  lock = try(threading.Lock.new())
  if typeof(lock) == "error" then
    CloseHandle(handle)
    return _error("cannot create pipe lock")
  end if
  queue = ch.Channel.new(32)
  if typeof(queue) == "error" then
    CloseHandle(handle)
    return _error("cannot create pipe queue")
  end if
  server = Server(handle, pipeName, queue, true, lock, void, false, 0, partialLineTimeoutMs)
  thread = Thread(serveLoop, "mcp-pipe")
  if typeof(thread) == "error" then
    CloseHandle(handle)
    return _error("cannot create pipe thread")
  end if
  if not thread.Start(server) then
    CloseHandle(handle)
    thread.Close()
    return _error("cannot start pipe thread")
  end if
  server.thread = thread
  return server
end function

// The UI thread calls this once per pump iteration; void means "nothing to do".
// @param server The pipe server state.
function take(server)
  if server is void then return void end if
  got = server.requests.tryReceive()
  if not got.received then return void end if
  return got.value
end function

// Delivers the JSON-RPC response for one queued request.
// @param request The queued pipe request.
// @param text The text to display or inspect.
function respond(request, text)
  if request is void then return 0 end if
  request.reply.trySend(text)
  return 0
end function

// Shared line helpers for stdio handles used by the bridge.
// @param handle The native window or pipe handle.
function readLine(input)
  return _readLine(input)
end function

// Writes one newline-terminated line to a pipe handle.
// @param handle The native window or pipe handle.
// @param text The text to display or inspect.
function writeLine(handle, text)
  return _writeLine(handle, text)
end function

// Stops the accept thread and closes the server handle.
// @param server The pipe server state.
function stop(server)
  if server is void then return 0 end if
  _setRunning(server, false)
  server.requests.close()
  if server.thread is Thread then
    server.thread.Join(250)
    server.thread.Close()
  end if
  return 0
end function

// --- client used by the stdio bridge ---------------------------------------

// Connects to the application MCP pipe.
// @param pipeName The pipe name without the prefix.
function connect(pipeName)
  path = PIPE_PREFIX + pipeName
  handle = CreateFileW(path, GENERIC_READ | GENERIC_WRITE, 0, void, OPEN_EXISTING, SECURITY_IDENTIFICATION_SQOS, void)
  if handle == 0 or handle == INVALID_HANDLE then
    if GetLastError() == ERROR_PIPE_BUSY then
      if WaitNamedPipeW(path, 2000) then
        handle = CreateFileW(path, GENERIC_READ | GENERIC_WRITE, 0, void, OPEN_EXISTING, SECURITY_IDENTIFICATION_SQOS, void)
      end if
    end if
  end if
  if handle == 0 or handle == INVALID_HANDLE then
    return _error("MiniSecureSSHClient is not running or the vault is locked")
  end if
  return Client(handle, pipeName, reader(handle))
end function

// Sends one request line and returns the response line.
// @param client The connected client pipe.
// @param line The input line or prompt text.
function exchange(client, line)
  if client is void then return _error("not connected") end if
  if not _writeLine(client.handle, line) then return _error("write to the application failed") end if
  answer = _readLine(client.input)
  if typeof(answer) == "void" then return _error("the application closed the pipe") end if
  return answer
end function

// Closes a connected client pipe.
// @param client The connected client pipe.
function disconnect(client)
  if client is void then return 0 end if
  CloseHandle(client.handle)
  return 0
end function
