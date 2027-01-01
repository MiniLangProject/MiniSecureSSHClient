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

// Default loopback port for the local MCP listener.
const PORT = 42871
// HTTP request path accepted by the MCP endpoint.
const PATH = "/mcp"
// Upper bound in bytes for the HTTP header section.
const MAX_HEADER = 8192
// Maximum JSON request body length in bytes.
const MAX_BODY = 65536
// A loopback client has a short budget for the complete HTTP frame. The
// separate, longer deadline below allows time for interactive approval.
const IO_TIMEOUT_MS = 2000
// Time budget in milliseconds for the UI to answer a queued request.
const DEADLINE_MS = 180000

// One local MCP invocation awaiting a decision on the UI thread.
struct Request
  // JSON request body passed to the protocol dispatcher.
  line,
  // One-shot channel for the UI's response.
  reply,
  // Display label for the local caller in approval prompts.
  client,
  // Client generation associated with this invocation.
  generation,
  // Monotonic time in milliseconds after which the request expires.
  deadline
end struct

// Loopback listener and the approval state shared with the UI.
struct Server
  // Listening socket bound to the IPv4 loopback address.
  listener,
  // TCP port used when validating the incoming Host header.
  port,
  // Queue carrying parsed requests to the UI thread.
  requests,
  // Whether the accept loop should continue serving connections.
  running,
  // Generation number of the currently approved client.
  generation,
  // Next identifier to reserve for a new client handshake.
  nextGeneration,
  // Session token issued to the currently approved client.
  token,
  // Guards updates to listener state, client identity and token.
  lock,
  // Worker responsible for accepting HTTP connections.
  thread
end struct

// Wrap a local transport failure in an MCP HTTP error.
// @param message Diagnostic describing the failure.
function _error(message)
  return error(492, "mcp.http: " + message)
end function

// Read the listener's running flag under its lock.
// @param server Local MCP server whose state is shared with the UI.
function _running(server)
  synchronized(server.lock)
    return server.running
  end synchronized
end function

// Update the flag controlling the accept loop.
// @param server Local MCP server whose state is shared with the UI.
// @param value New value of the running flag.
function _setRunning(server, value)
  synchronized(server.lock)
    server.running = value
  end synchronized
  return 0
end function

// Snapshot the current generation and session token together.
// @param server Local MCP server whose state is shared with the UI.
function _session(server)
  synchronized(server.lock)
    return [server.generation, server.token]
  end synchronized
end function

// Allocate a distinct generation number for a pending initialization.
// @param server Local MCP server whose state is shared with the UI.
function _reserveGeneration(server)
  synchronized(server.lock)
    generation = server.nextGeneration
    server.nextGeneration = generation + 1
    return generation
  end synchronized
end function

// Look up the token only if the caller still owns the active generation.
// @param server Local MCP server whose state is shared with the UI.
// @param generation Client generation assigned during initialization.
function _tokenFor(server, generation)
  synchronized(server.lock)
    if generation == server.generation then return server.token end if
  end synchronized
  return ""
end function

// Called only after the user accepts a GUI connection prompt. A new approved
// client replaces the old token; tab grants follow its new generation.
// @param server Local MCP server whose state is shared with the UI.
// @param generation Client generation assigned during initialization.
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

// Parse a bounded request length or return minus one for an invalid value.
// @param value Candidate HTTP content length.
function _decimal(value)
  if len(value) == 0 then return -1 end if
  n = try(json.parse(value))
  if typeof(n) != "int" or n < 0 or n > MAX_BODY then return -1 end if
  return n
end function

// Write an HTTP status, optional session header and response body.
// @param sock Connected loopback client socket.
// @param code HTTP response status code.
// @param reason Short reason phrase accompanying the status.
// @param body Serialized response content.
// @param contentType Media type of the response body.
// @param sessionToken Optional session identifier for the response header.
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

// Look up a request header by name in the parsed header lines.
// @param lines Parsed HTTP request lines.
// @param name Header name to retrieve.
function _header(lines, name)
  prefix = name + ":"
  for each line in lines
    if str.startsWith(str.toLowerAscii(line), prefix) then
      return str.trim(str.substr(line, len(prefix), len(line) - len(prefix)))
    end if
  end for
  return ""
end function

// Receive a bounded chunk within the remaining request time budget.
// @param sock Connected loopback client socket.
// @param count Maximum bytes to receive in this read.
// @param deadline Absolute monotonic read deadline in milliseconds.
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

// Parse a loopback HTTP request and validate its destination and size.
// @param sock Connected loopback client socket.
// @param port TCP port of the loopback MCP endpoint.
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

// Route one local request through the approval queue and wait for its response.
// @param server Local MCP server whose state is shared with the UI.
// @param sock Connected loopback client socket.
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

// Accept loopback clients and isolate individual connection failures.
// @param server Local MCP server whose state is shared with the UI.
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

// Bind the local endpoint and start its request worker.
// @param port TCP port of the loopback MCP endpoint.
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

// Take a pending invocation without blocking the UI, or return void.
// @param server Local MCP server whose state is shared with the UI.
function take(server)
  if server is void then return void end if
  item = server.requests.tryReceive()
  if not item.received then return void end if
  return item.value
end function

// Offer the UI's answer to the waiting worker without blocking.
// @param request Pending invocation carrying the reply channel.
// @param answer Serialized protocol response for the caller.
function respond(request, answer)
  if request is void then return 0 end if
  request.reply.trySend(answer)
  return 0
end function

// Check that a generation still has a token on a running listener.
// @param server Local MCP server whose state is shared with the UI.
// @param generation Client generation assigned during initialization.
function active(server, generation)
  if server is void then return false end if
  session = _session(server)
  return generation > 0 and generation == session[0] and session[1] != "" and _running(server)
end function

// Stop accepting connections and shut down the loopback socket.
// @param server Local MCP server whose state is shared with the UI.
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
