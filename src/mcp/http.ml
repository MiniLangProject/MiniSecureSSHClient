/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Streamable HTTP MCP endpoint hosted by the GUI itself. Only 127.0.0.1 is
// bound; each POST carries one JSON-RPC message and receives one JSON response.
package mcp.http

import mcp.protocol as protocol
import std.bytes as b
import std.concurrent.channel as ch
import std.crypto as crypto
import std.json as json
import std.net as net
import std.string as str
import std.threading as threading
import std.time as time

const PORT = 42871
const PATH = "/mcp"
const MAX_HEADER = 8192
const MAX_BODY = 65536
// A loopback client has a short budget for the complete HTTP frame. The
// separate, longer deadline below allows time for interactive approval.
const IO_TIMEOUT_MS = 2000
const DEADLINE_MS = 180000

struct Request
  line,
  reply,
  client,
  generation,
  deadline
end struct

struct Server
  listener,
  port,
  requests,
  running,
  generation,
  nextGeneration,
  token,
  lock,
  thread
end struct

function _error(message)
  return error(492, "mcp.http: " + message)
end function

function _running(server)
  synchronized(server.lock)
    return server.running
  end synchronized
end function

function _setRunning(server, value)
  synchronized(server.lock)
    server.running = value
  end synchronized
  return 0
end function

function _session(server)
  synchronized(server.lock)
    return [server.generation, server.token]
  end synchronized
end function

function _reserveGeneration(server)
  synchronized(server.lock)
    generation = server.nextGeneration
    server.nextGeneration = generation + 1
    return generation
  end synchronized
end function

function _tokenFor(server, generation)
  synchronized(server.lock)
    if generation == server.generation then return server.token end if
  end synchronized
  return ""
end function

// Called only after the user accepts a GUI connection prompt. A new approved
// client replaces the old token; tab grants follow its new generation.
function authorize(server, generation)
  if server is void then return false end if
  entropy = crypto.secureRandom(32)
  if typeof(entropy) == "error" then return false end if
  token = b.toHex(entropy)
  synchronized(server.lock)
    server.generation = generation
    server.token = token
  end synchronized
  return true
end function

function _decimal(value)
  if len(value) == 0 then return -1 end if
  n = try(json.parse(value))
  if typeof(n) != "int" or n < 0 or n > MAX_BODY then return -1 end if
  return n
end function

function _respond(sock, code, reason, body, contentType = "application/json", sessionToken = "")
  payload = body
  if typeof(payload) != "string" then payload = "" end if
  header = "HTTP/1.1 " + code + " " + reason + "\r\n"
  header = header + "Content-Type: " + contentType + "\r\n"
  header = header + "Content-Length: " + len(bytes(payload)) + "\r\n"
  if sessionToken != "" then header = header + "Mcp-Session-Id: " + sessionToken + "\r\n" end if
  header = header + "Cache-Control: no-store\r\nConnection: close\r\n\r\n"
#if TARGET_OS == "linux"
  // The peer can disappear while the user is answering the prompt. Suppress
  // SIGPIPE for this send only, without changing process-wide signal handlers.
  remaining = bytes(header + payload)
  while len(remaining) > 0
    sent = net.send(sock, remaining, len(remaining), 0x4000) // MSG_NOSIGNAL
    if sent <= 0 or sent == len(remaining) then return 0 end if
    remaining = slice(remaining, sent, len(remaining) - sent)
  end while
#else
  net.tcpSendAll(sock, header + payload)
#endif
  return 0
end function

function _header(lines, name)
  prefix = name + ":"
  for each line in lines
    if str.startsWith(str.toLowerAscii(line), prefix) then
      return str.trim(str.substr(line, len(prefix), len(line) - len(prefix)))
    end if
  end for
  return ""
end function

function _receive(sock, count, deadline)
  remaining = deadline - time.ticks()
  if remaining <= 0 then return _error("request timed out") end if
#if TARGET_OS == "linux"
  // MiniLang 1.3.46 std.net divides milliseconds by 1000 before packing
  // timeval. Keep tv_sec integral for the remaining fraction of a second.
  timeout = bytes(16)
  rest = remaining % 1000
  b.writeU64LE(timeout, 0, (remaining - rest) / 1000)
  b.writeU64LE(timeout, 8, rest * 1000)
  if net.setsockopt(sock, net.SOL_SOCKET, net.SO_RCVTIMEO, timeout, len(timeout)) != 0 then
    return _error("cannot set receive timeout")
  end if
#else
  net.setReceiveTimeout(sock, remaining)
#endif
  chunk = net.tcpRecv(sock, count)
  if len(chunk) == 0 then return _error("client closed request") end if
  return chunk
end function

function _readRequest(sock, port)
  deadline = time.ticks() + IO_TIMEOUT_MS
  data = bytes(0)
  marker = bytes("\r\n\r\n")
  position = -1
  while len(data) <= MAX_HEADER + MAX_BODY
    position = b.indexOf(data, marker, 0)
    if position >= 0 then break end if
    if len(data) >= MAX_HEADER then return [431, "Request Header Fields Too Large", "", false] end if
    chunk = _receive(sock, 4096, deadline)
    data = data + chunk
  end while
  if position < 0 or position > MAX_HEADER then return [431, "Request Header Fields Too Large", "", false] end if
  headerText = b.decodeUtf8(slice(data, 0, position))
  lines = str.split(headerText, "\r\n")
  if len(lines) < 1 then return [400, "Bad Request", "", false] end if
  parts = str.split(lines[0], " ")
  if len(parts) != 3 then return [400, "Bad Request", "", false] end if
  method = parts[0]
  path = parts[1]
  host = str.toLowerAscii(_header(lines, "host"))
  origin = str.toLowerAscii(_header(lines, "origin"))
  contentType = str.toLowerAscii(_header(lines, "content-type"))
  sessionToken = _header(lines, "mcp-session-id")
  protocolVersion = _header(lines, "mcp-protocol-version")
  lengthText = _header(lines, "content-length")
  if lengthText == "" and method != "POST" then lengthText = "0" end if
  size = _decimal(lengthText)
  if size < 0 then return [413, "Content Too Large", "", false] end if
  body = slice(data, position + 4, len(data) - position - 4)
  while len(body) < size
    chunk = _receive(sock, size - len(body), deadline)
    body = body + chunk
  end while
  if len(body) > size then body = slice(body, 0, size) end if
  if host != "127.0.0.1:" + port and host != "localhost:" + port then return [400, "Bad Request", "", false] end if
  if origin != "" and origin != "http://127.0.0.1:" + port and origin != "http://localhost:" + port then return [403, "Forbidden", "", false] end if
  if path != PATH then return [404, "Not Found", "", false] end if
  if method != "POST" then return [405, "Method Not Allowed", "", false] end if
  if not str.startsWith(contentType, "application/json") then return [415, "Unsupported Media Type", "", false] end if
  if protocolVersion != "" and protocolVersion != protocol.PROTOCOL_VERSION then return [400, "Bad Request", "", false] end if
  return [200, "OK", b.decodeUtf8(body), true, sessionToken]
end function

function _serveClient(server, sock)
  net.setSendTimeout(sock, IO_TIMEOUT_MS)
  request = _readRequest(sock, server.port)
  if not request[3] then return _respond(sock, request[0], request[1], "") end if
  call = try(protocol.parse(request[2]))
  if typeof(call) == "error" then return _respond(sock, 400, "Bad Request", "") end if

  generation = 0
  if request[4] != "" then
    session = _session(server)
    if session[1] == "" or request[4] != session[1] then return _respond(sock, 404, "Not Found", "") end if
    generation = session[0]
  else if call.method == "initialize" then
    generation = _reserveGeneration(server)
  else
    return _respond(sock, 400, "Bad Request", "")
  end if

  reply = ch.Channel.new(1)
  deadline = time.ticks() + DEADLINE_MS
  item = Request(request[2], reply, "Local HTTP client on 127.0.0.1", generation, deadline)
  if not server.requests.trySend(item) then return _respond(sock, 503, "Service Unavailable", "") end if
  // Closing the last shared tab can stop the listener just after the UI
  // queues its response. Deliver that response even during shutdown.
  while time.ticks() < deadline
    answer = reply.receiveFor(25)
    if answer.received then
      sessionToken = _tokenFor(server, generation)
      if answer.value == "" then return _respond(sock, 202, "Accepted", "", "text/plain", sessionToken) end if
      return _respond(sock, 200, "OK", answer.value, "application/json", sessionToken)
    end if
    if not _running(server) then break end if
  end while
  return _respond(sock, 504, "Gateway Timeout", "")
end function

function serveLoop(server)
  while _running(server)
    accepted = try(net.tcpAcceptPeer(server.listener))
    if typeof(accepted) == "error" then
      if not _running(server) then return 0 end if
      time.sleep(20)
      continue
    end if
    sock = accepted[0]
    if accepted[1] == "127.0.0.1" and _running(server) then
      // MiniLang propagates errors automatically. Isolate every accepted
      // socket so a port probe, timeout or failed reply cannot end the loop.
      try(_serveClient(server, sock))
    end if
    net.close(sock)
  end while
  return 0
end function

function start(port = PORT)
  // MiniLang 1.3.37 uses SO_EXCLUSIVEADDRUSE for TCP listeners on Windows.
  listener = net.tcpListenAddress("127.0.0.1", port, 8)
  if typeof(listener) == "error" then return listener end if
  lock = threading.Lock.new()
  queue = ch.Channel.new(32)
  server = Server(listener, port, queue, true, 0, 1, "", lock, void)
  thread = Thread(serveLoop, "mcp-http")
  if not thread.Start(server) then
    net.close(listener)
    thread.Close()
    return _error("cannot start listener thread")
  end if
  server.thread = thread
  return server
end function

function take(server)
  if server is void then return void end if
  item = server.requests.tryReceive()
  if not item.received then return void end if
  return item.value
end function

function respond(request, answer)
  if request is void then return 0 end if
  request.reply.trySend(answer)
  return 0
end function

function active(server, generation)
  if server is void then return false end if
  session = _session(server)
  return generation > 0 and generation == session[0] and session[1] != "" and _running(server)
end function

function stop(server)
  if server is void then return 0 end if
  _setRunning(server, false)
  // On Linux close alone need not wake a blocked accept on another thread.
  net.tcpShutdown(server.listener, net.SD_BOTH)
  net.close(server.listener)
  server.requests.close()
  if server.thread is Thread then
    server.thread.Join(250)
    server.thread.Close()
  end if
  return 0
end function
