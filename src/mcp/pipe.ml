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

const ERR = 491
const PIPE_PREFIX = "\\\\.\\pipe\\"
const PIPE_ACCESS_DUPLEX = 0x3
const PIPE_REJECT_REMOTE_CLIENTS = 0x8
const PIPE_UNLIMITED_INSTANCES = 255
const BUFFER_SIZE = 65536
const MAX_LINE = 1048576
const ERROR_PIPE_CONNECTED = 535
const ERROR_PIPE_BUSY = 231
const GENERIC_READ = 0x80000000
const GENERIC_WRITE = 0x40000000
const OPEN_EXISTING = 3
const INVALID_HANDLE = -1

extern function CreateNamedPipeW(name as wstr, openMode as u32, pipeMode as u32, maxInstances as u32, outBuffer as u32, inBuffer as u32, timeout as u32, security as ptr) from "kernel32.dll" returns ptr
extern function ConnectNamedPipe(handle as ptr, overlapped as ptr) from "kernel32.dll" returns bool
extern function DisconnectNamedPipe(handle as ptr) from "kernel32.dll" returns bool
extern function ReadFile(handle as ptr, buffer as bytes, toRead as u32, readOut as bytes, overlapped as ptr) from "kernel32.dll" returns bool
extern function WriteFile(handle as ptr, buffer as bytes, toWrite as u32, writtenOut as bytes, overlapped as ptr) from "kernel32.dll" returns bool
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
extern function CreateFileW(name as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
extern function WaitNamedPipeW(name as wstr, timeout as u32) from "kernel32.dll" returns bool
extern function GetLastError() from "kernel32.dll" returns u32

struct Request
  line,
  reply
end struct

struct Server
  handle,
  name,
  requests,
  running,
  lock,
  thread,
  connected
end struct

struct Client
  handle,
  name
end struct

function _error(message)
  return error(ERR, "mcp.pipe: " + message)
end function

function _setRunning(server, value)
  synchronized(server.lock)
    server.running = value
  end synchronized
  return 0
end function

function _isRunning(server)
  synchronized(server.lock)
    return server.running
  end synchronized
end function

// Reads one newline-delimited message byte by byte. Requests are small and this
// keeps the server free of a partial-line state machine.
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

function _writeLine(handle, text)
  return _writeAll(handle, bytes(text + "\n"))
end function

// Server thread: accept one client at a time, forward each request to the UI
// thread and write the matching response back.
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
function take(server)
  if server is void then return void end if
  got = server.requests.tryReceive()
  if not got.received then return void end if
  return got.value
end function

function respond(request, text)
  if request is void then return 0 end if
  request.reply.trySend(text)
  return 0
end function

// Shared line helpers for stdio handles used by the bridge.
function readLine(handle)
  return _readLine(handle)
end function

function writeLine(handle, text)
  return _writeLine(handle, text)
end function

function stop(server)
  if server is void then return 0 end if
  _setRunning(server, false)
  CloseHandle(server.handle)
  if typeof(server.thread) == "struct" then server.thread.Close() end if
  server.requests.close()
  return 0
end function

// --- client used by the stdio bridge ---------------------------------------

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
function exchange(client, line)
  if client is void then return _error("not connected") end if
  if not _writeLine(client.handle, line) then return _error("write to the application failed") end if
  answer = _readLine(client.handle)
  if typeof(answer) == "void" then return _error("the application closed the pipe") end if
  return answer
end function

function disconnect(client)
  if client is void then return 0 end if
  CloseHandle(client.handle)
  return 0
end function
