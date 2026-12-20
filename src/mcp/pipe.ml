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

// @internal
const ERR = 491
// @internal
const PIPE_PREFIX = "\\\\.\\pipe\\"
// @internal
const PIPE_ACCESS_DUPLEX = 0x3
// @internal
const PIPE_REJECT_REMOTE_CLIENTS = 0x8
// @internal
const PIPE_UNLIMITED_INSTANCES = 255
// @internal
const BUFFER_SIZE = 65536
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
extern function ReadFile(handle as ptr, buffer as bytes, toRead as u32, readOut as bytes, overlapped as ptr) from "kernel32.dll" returns bool
// @internal
extern function WriteFile(handle as ptr, buffer as bytes, toWrite as u32, writtenOut as bytes, overlapped as ptr) from "kernel32.dll" returns bool
// @internal
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
// @internal
extern function CreateFileW(name as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
// @internal
extern function WaitNamedPipeW(name as wstr, timeout as u32) from "kernel32.dll" returns bool
// @internal
extern function GetLastError() from "kernel32.dll" returns u32

// Queued request line and the mailbox the GUI answers on.
struct Request
  // One raw JSON-RPC message line read from the pipe.
  line,
  // Single-slot channel on which the UI thread sends the response.
  reply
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
  connected
end struct

// Connected MCP client pipe with its handle and full pipe name.
struct Client
  // Native handle returned by CreateFileW for the pipe.
  handle,
  // Pipe name the client connected to, without the prefix.
  name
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

// Reads one newline-delimited message byte by byte. Requests are small and this
// keeps the server free of a partial-line state machine.
// @internal
function _readLine(handle)
  line = bytes(0)
  one = bytes(1, 0)
  count = bytes(4, 0)
  guard = 0
  while guard < MAX_LINE
    guard = guard + 1
    if not ReadFile(handle, one, 1, count, void) then return void end if
    if b.readU32LE(count, 0) == 0 then return void end if
    c = one[0]
    if c == 10 then return b.decodeUtf8(line) end if
    if c != 13 then line = line + bytes(1, c) end if
  end while
  return void
end function

// @internal
function _writeAll(handle, data)
  written = bytes(4, 0)
  offset = 0
  while offset < len(data)
    chunk = b.sub(data, offset, len(data) - offset)
    if not WriteFile(handle, chunk, len(chunk), written, void) then return false end if
    n = b.readU32LE(written, 0)
    if n <= 0 then return false end if
    offset = offset + n
  end while
  return true
end function

// @internal
function _writeLine(handle, text)
  return _writeAll(handle, bytes(text + "\n"))
end function

// Server thread: accept one client at a time, forward each request to the UI
// thread and write the matching response back.
// @internal
function serveLoop(server)
  while _isRunning(server)
    connected = ConnectNamedPipe(server.handle, void)
    if not connected then
      if GetLastError() != ERROR_PIPE_CONNECTED then return 0 end if
    end if
    server.connected = true
    while _isRunning(server)
      line = _readLine(server.handle)
      if typeof(line) == "void" then break end if
      if len(line) > 0 then
        reply = ch.Channel.new(1)
        if typeof(reply) == "error" then break end if
        server.requests.send(Request(line, reply))
        answer = reply.receiveFor(120000)
        if answer.received then _writeLine(server.handle, answer.value) end if
      end if
    end while
    server.connected = false
    DisconnectNamedPipe(server.handle)
  end while
  return 0
end function

// Creates the named-pipe server and starts its accept thread.
// @param pipeName The pipe name without the prefix.
function start(pipeName)
  handle = CreateNamedPipeW(PIPE_PREFIX + pipeName, PIPE_ACCESS_DUPLEX, PIPE_REJECT_REMOTE_CLIENTS, PIPE_UNLIMITED_INSTANCES, BUFFER_SIZE, BUFFER_SIZE, 0, void)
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
  server = Server(handle, pipeName, queue, true, lock, void, false)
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
function readLine(handle)
  return _readLine(handle)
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
  CloseHandle(server.handle)
  if typeof(server.thread) == "struct" then server.thread.Close() end if
  server.requests.close()
  return 0
end function

// --- client used by the stdio bridge ---------------------------------------

// Connects to the application MCP pipe.
// @param pipeName The pipe name without the prefix.
function connect(pipeName)
  path = PIPE_PREFIX + pipeName
  handle = CreateFileW(path, GENERIC_READ | GENERIC_WRITE, 0, void, OPEN_EXISTING, 0, void)
  if handle == 0 or handle == INVALID_HANDLE then
    if GetLastError() == ERROR_PIPE_BUSY then
      if WaitNamedPipeW(path, 2000) then
        handle = CreateFileW(path, GENERIC_READ | GENERIC_WRITE, 0, void, OPEN_EXISTING, 0, void)
      end if
    end if
  end if
  if handle == 0 or handle == INVALID_HANDLE then
    return _error("MiniSecureSSHClient is not running or the vault is locked")
  end if
  return Client(handle, pipeName)
end function

// Sends one request line and returns the response line.
// @param client The connected client pipe.
// @param line The input line or prompt text.
function exchange(client, line)
  if client is void then return _error("not connected") end if
  if not _writeLine(client.handle, line) then return _error("write to the application failed") end if
  answer = _readLine(client.handle)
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
