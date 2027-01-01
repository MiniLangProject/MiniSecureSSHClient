/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH-2 transport layer (RFC 4253) with curve25519-sha256 (RFC 8731) and
// aes256-gcm@openssh.com (RFC 5647).
//
// Scope: one TCP connection, version exchange, one key exchange, host key
// verification. A peer can request a new exchange after authentication.
package ssh.transport

import std.bytes as b
import std.crypto as crypt
import crypto.gcm as gcm
import std.net as net
import std.string as strings
import std.threading as threading
import std.time as time
import ssh.wire as wire
import ssh.hostkey as hostkey

// @internal
const ERR = 432
// @internal
const CLIENT_VERSION = "SSH-2.0-MiniSecureSSHClient_0.1"
// @internal
const MAX_PACKET = 35000
// @internal
const BLOCK_SIZE = 16
// @internal
const TAG_LENGTH = 16
// @internal
const NONCE_LENGTH = 12

// SSH transport state: socket, negotiated algorithms, sequence numbers and key material.
struct Transport
  // Connected TCP socket handle to the server.
  sock,
  // Exchange hash of the first key exchange, reused as the session id.
  sessionId,
  // Client identification string sent during the version exchange.
  clientVersion,
  // Server identification line received during the version exchange.
  serverVersion,
  // Raw payload of the KEXINIT packet we sent.
  clientKexInit,
  // Raw payload of the KEXINIT packet received from the server.
  serverKexInit,
  // 32-byte AES-256-GCM key for outbound packets.
  encryptKey,
  // 12-byte GCM nonce for outbound packets, bumped after each packet.
  encryptIv,
  // 32-byte AES-256-GCM key for inbound packets.
  decryptKey,
  // 12-byte GCM nonce for inbound packets, bumped after each packet.
  decryptIv,
  // Number of packets sent on this transport so far.
  outSeq,
  // Number of packets received on this transport so far.
  inSeq,
  // True once NEWKEYS switched the outbound direction to AES-GCM.
  outEncrypted,
  // True once NEWKEYS switched the inbound direction to AES-GCM.
  inEncrypted,
  // Raw host key blob taken from the server's KEX_ECDH_REPLY.
  hostKeyBlob,
  // Host key algorithm name derived from the server key type.
  hostKeyAlgorithm,
  // SHA256: fingerprint of the host key, compared against the TOFU store.
  hostKeyFingerprint,
  // True after close() released the socket and wiped the key material.
  closed,
  // Absolute deadline for the current transport operation in monotonic milliseconds.
  deadline,
  // Serializes writes to the SSH packet stream.
  sendLock
end struct

// @internal
function _error(code, message)
  return error(code, "ssh: " + message)
end function

// @internal
function _slice(data, start, count)
  if count <= 0 then return bytes(0) end if
  buf = bytes(count, 0)
  for i = 0 to count - 1
    buf[i] = data[start + i]
  end for
  return buf
end function

// @internal
function _readExact(t, count)
  buf = bytes(count, 0)
  got = 0
  while got < count
    if t.deadline > 0 then
      remaining = t.deadline - time.ticks()
      if remaining <= 0 then return _error(4331, "SSH operation timed out") end if
      _receiveTimeout(t.sock, remaining)
#if TARGET_OS == "minux"
    else
      watch = bytes(8, 0)
      b.writeU32LE(watch, 0, t.sock)
      watch[4] = 1
      if _waitInput(watch, 1, -1) <= 0 then return _error(4331, "socket poll failed") end if
#endif
    end if
    n = net.tcpRecvInto(t.sock, buf, got, count - got)
    if typeof(n) == "error" then return n end if
    if n == 0 then return _error(4330, "connection closed while reading") end if
    // std.net compares recv() against -1 after the value has been widened to a
    // 64-bit int, so a failed receive can arrive as 4294967295 instead of an
    // error value. Validate the range here and report the socket error code.
    if typeof(n) != "int" or n < 0 or n > count - got then return _error(4331, "recv failed (" + "" + net.lastError() + ")") end if
    got = got + n
  end while
  return buf
end function

// @internal
function _incrementNonce(iv)
  // The low 64 bits of the 12-byte GCM nonce are the invocation counter.
  i = 11
  while i >= 4
    value = iv[i] + 1
    iv[i] = value & 0xFF
    if value <= 0xFF then return true end if
    i = i - 1
  end while
  return _error(4331, "GCM invocation counter exhausted; rekey required")
end function

// @internal
function _readPacket(t)
  header = _readExact(t, 4)
  if typeof(header) == "error" then return header end if
  length = b.readU32BE(header, 0)
  if length < 5 or length > MAX_PACKET then return _error(4332, "invalid packet length " + length) end if
  block = 8
  if t.inEncrypted then block = BLOCK_SIZE end if
  if t.inEncrypted then
    if length % BLOCK_SIZE != 0 then return _error(4333, "packet is not block aligned") end if
  else
    if (length + 4) % block != 0 then return _error(4333, "packet is not block aligned") end if
  end if

  if t.inEncrypted then
    sealed = _readExact(t, length + TAG_LENGTH)
    if typeof(sealed) == "error" then return sealed end if
    nonce = _slice(t.decryptIv, 0, len(t.decryptIv))
    plain = gcm.open(t.decryptKey, nonce, sealed, header, TAG_LENGTH)
    if typeof(plain) == "error" then return _error(4334, "packet authentication failed") end if
    advanced = _incrementNonce(t.decryptIv)
    if typeof(advanced) == "error" then return advanced end if
    t.inSeq = t.inSeq + 1
    return _payloadFromPlain(plain)
  end if

  plain = _readExact(t, length)
  if typeof(plain) == "error" then return plain end if
  t.inSeq = t.inSeq + 1
  return _payloadFromPlain(plain)
end function

// @internal
function _payloadFromPlain(plain)
  if len(plain) < 5 then return _error(4335, "packet too short") end if
  padding = plain[0]
  if padding < 4 or padding + 1 > len(plain) then return _error(4336, "invalid padding length") end if
  payloadLength = len(plain) - padding - 1
  if payloadLength < 1 then return _error(4337, "empty packet payload") end if
  return _slice(plain, 1, payloadLength)
end function

// @internal
function _sendPacket(t, payload)
  if t.closed then return _error(4338, "transport is closed") end if
  if t.deadline > 0 then
    remaining = t.deadline - time.ticks()
    if remaining <= 0 then return _error(4331, "SSH operation timed out") end if
    _sendTimeout(t.sock, remaining)
  end if
  if typeof(payload) != "bytes" or len(payload) == 0 then return _error(4338, "cannot send an empty packet") end if
  padding = BLOCK_SIZE - ((len(payload) + 1) % BLOCK_SIZE)
  if not t.outEncrypted then
    padding = 8 - ((len(payload) + 5) % 8)
  end if
  if padding < 4 then padding = padding + BLOCK_SIZE end if
  plain = bytes(1 + len(payload) + padding, 0)
  plain[0] = padding
  for i = 0 to len(payload) - 1
    plain[1 + i] = payload[i]
  end for
  noise = crypt.secureRandom(padding)
  if typeof(noise) == "error" then return noise end if
  for i = 0 to padding - 1
    plain[1 + len(payload) + i] = noise[i]
  end for

  length = len(plain)
  header = wire.u32(length)
  if t.outEncrypted then
    // Nothing has reached the socket yet. A transient CNG failure can be
    // retried with the same nonce without risking nonce reuse on the wire.
    nonce = _slice(t.encryptIv, 0, len(t.encryptIv))
    sealed = gcm.seal(t.encryptKey, nonce, plain, header, TAG_LENGTH)
    if typeof(sealed) == "error" then sealed = gcm.seal(t.encryptKey, nonce, plain, header, TAG_LENGTH) end if
    if typeof(sealed) == "error" then sealed = gcm.seal(t.encryptKey, nonce, plain, header, TAG_LENGTH) end if
    if typeof(sealed) == "error" then return _error(4352, "AES-256-GCM encryption failed after 3 attempts (payload " + len(payload) + " bytes)") end if
    written = net.tcpSendAll(t.sock, header + sealed)
    if typeof(written) == "error" then return written end if
    advanced = _incrementNonce(t.encryptIv)
    if typeof(advanced) == "error" then return advanced end if
  else
    written = net.tcpSendAll(t.sock, header + plain)
    if typeof(written) == "error" then return written end if
  end if
  t.outSeq = t.outSeq + 1
  return true
end function

// @internal
function _readLine(t)
  raw = bytes(0)
  while len(raw) < 1024
    ch = _readExact(t, 1)
    if typeof(ch) == "error" then return ch end if
    if ch[0] == 10 then
      // strip CR
      if len(raw) > 0 and raw[len(raw) - 1] == 13 then
        raw = _slice(raw, 0, len(raw) - 1)
      end if
      return b.decodeUtf8OrError(raw)
    end if
    raw = raw + ch
  end while
  return _error(4339, "version line too long")
end function

// @internal
function _kexInitPayload()
  cookie = crypt.secureRandom(16)
  if typeof(cookie) == "error" then return cookie end if
  payload = wire.byte(20) + cookie
  payload = payload + wire.nameList(["curve25519-sha256", "curve25519-sha256@libssh.org"])
  payload = payload + wire.nameList(["ssh-ed25519", "rsa-sha2-512", "rsa-sha2-256", "ecdsa-sha2-nistp256"])
  payload = payload + wire.nameList(["aes256-gcm@openssh.com"])
  payload = payload + wire.nameList(["aes256-gcm@openssh.com"])
  payload = payload + wire.nameList(["hmac-sha2-256"])
  payload = payload + wire.nameList(["hmac-sha2-256"])
  payload = payload + wire.nameList(["none"])
  payload = payload + wire.nameList(["none"])
  payload = payload + wire.nameList([])
  payload = payload + wire.nameList([])
  payload = payload + wire.bool(false)
  payload = payload + wire.u32(0)
  return payload
end function

// @internal
function _containsName(names, wanted)
  for each name in names
    if name == wanted then return true end if
  end for
  return false
end function

// @internal
function _choose(clientPreference, serverNames, label)
  for each candidate in clientPreference
    if _containsName(serverNames, candidate) then return candidate end if
  end for
  return _error(4340, "no common " + label + " algorithm")
end function

// Parsed KEXINIT name-lists for kex, host key, ciphers, MACs and compression.
struct KexInit
  // Server's key exchange algorithm name-list.
  kex,
  // Server's host key algorithm name-list.
  hostKey,
  // Ciphers the server offers for client-to-server packets.
  cipherClientToServer,
  // Ciphers the server offers for server-to-client packets.
  cipherServerToClient,
  // MAC algorithms the server offers for client-to-server packets.
  macClientToServer,
  // MAC algorithms the server offers for server-to-client packets.
  macServerToClient,
  // Compression algorithms offered for client-to-server packets.
  compressionClientToServer,
  // Compression algorithms offered for server-to-client packets.
  compressionServerToClient,
  // Whether the peer included a speculative first key exchange packet.
  follows
end struct

// @internal
function _parseKexInit(payload)
  if len(payload) < 17 or payload[0] != 20 then return _error(4341, "expected SSH_MSG_KEXINIT") end if
  r = wire.reader(_slice(payload, 17, len(payload) - 17))
  kex = wire.readNameList(r)
  host = wire.readNameList(r)
  c2s = wire.readNameList(r)
  s2c = wire.readNameList(r)
  m1 = wire.readNameList(r)
  m2 = wire.readNameList(r)
  z1 = wire.readNameList(r)
  z2 = wire.readNameList(r)
  lang1 = wire.readNameList(r)
  lang2 = wire.readNameList(r)
  follows = wire.readBool(r)
  reserved = wire.readU32(r)
  if typeof(kex) == "error" or typeof(host) == "error" or typeof(c2s) == "error" or typeof(s2c) == "error" then
    return _error(4342, "malformed KEXINIT")
  end if
  if typeof(follows) != "bool" or reserved != 0 then return _error(4342, "malformed KEXINIT trailer") end if
  return KexInit(kex, host, c2s, s2c, m1, m2, z1, z2, follows)
end function

// @internal
function _derive(t, shared, exchangeHash, letter, length)
  seed = wire.mpint(shared) + exchangeHash + wire.byte(letter) + t.sessionId
  material = crypt.sha256(seed)
  if typeof(material) == "error" then return material end if
  while len(material) < length
    more = crypt.sha256(wire.mpint(shared) + exchangeHash + material)
    if typeof(more) == "error" then return more end if
    material = material + more
  end while
  return _slice(material, 0, length)
end function

// @internal
function _exchangeHash(t, hostKeyBlob, clientPublic, serverPublic, shared)
  data = wire.string(bytes(t.clientVersion))
  data = data + wire.string(bytes(t.serverVersion))
  data = data + wire.string(t.clientKexInit)
  data = data + wire.string(t.serverKexInit)
  data = data + wire.string(hostKeyBlob)
  data = data + wire.string(clientPublic)
  data = data + wire.string(serverPublic)
  data = data + wire.mpint(shared)
  return crypt.sha256(data)
end function

#if TARGET_OS == "linux"
// Read a Linux socket option into a caller-provided buffer.
// @param sock TCP socket used for the SSH connection.
// @param level Protocol level owning the socket option.
// @param option Socket option identifier.
// @param data Output buffer for the numeric socket error.
// @param size In-out buffer holding the option size in bytes.
// @returns Zero on success or a negative error.
extern function _getSockOpt(sock as i32, level as i32, option as i32, data as bytes, size as bytes) from "libc.so.6" symbol "getsockopt" returns i32
// Linux connect status indicating that completion is pending.
const CONNECT_PENDING = 115 // EINPROGRESS
// Linux socket option reporting the asynchronous connect result.
const SO_ERROR = 4

// Set a Linux socket timeout using an integral seconds and microseconds pair.
// @param sock TCP socket used for the SSH connection.
// @param option Socket option identifier.
// @param milliseconds Timeout to apply in milliseconds.
function _socketTimeout(sock, option, milliseconds)
  // Linux x86-64 uses two 64-bit fields in struct timeval.
  value = bytes(16)
  remainder = milliseconds % 1000
  b.writeU64LE(value, 0, (milliseconds - remainder) / 1000)
  b.writeU64LE(value, 8, remainder * 1000)
  if net.setsockopt(sock, net.SOL_SOCKET, option, value, len(value)) != 0 then
    return _error(4331, "Could not set SSH socket timeout (" + net.lastError() + ")")
  end if
  return true
end function

// Configure the Linux blocking receive timeout.
// @param sock TCP socket used for the SSH connection.
// @param milliseconds Timeout to apply in milliseconds.
function _receiveTimeout(sock, milliseconds)
  return _socketTimeout(sock, net.SO_RCVTIMEO, milliseconds)
end function

// Configure the Linux blocking send timeout.
// @param sock TCP socket used for the SSH connection.
// @param milliseconds Timeout to apply in milliseconds.
function _sendTimeout(sock, milliseconds)
  return _socketTimeout(sock, net.SO_SNDTIMEO, milliseconds)
end function

// Read the pending Linux connection error from the socket.
// @param sock TCP socket used for the SSH connection.
// @param data Output buffer for the numeric socket error.
// @param size In-out buffer holding the option size in bytes.
function _readConnectOption(sock, data, size)
  return _getSockOpt(sock, net.SOL_SOCKET, SO_ERROR, data, size)
end function
#elif TARGET_OS == "minux"
// Wait for inbound socket activity using MinUX poll.
// @param fds Array of poll descriptors and their requested events.
// @param count Number of descriptors in the poll array.
// @param timeout Maximum poll wait in milliseconds.
// @returns Ready descriptor count, zero on timeout or a negative error.
extern function _waitInput(fds as bytes, count as u64, timeout as i32) from "libc.so.1" symbol "poll" returns i32

// Map an unlimited receive wait to a finite MinUX socket timeout after polling.
// @param sock TCP socket used for the SSH connection.
// @param milliseconds Timeout to apply in milliseconds.
function _receiveTimeout(sock, milliseconds)
  // MinUX only accepts finite socket timeouts. Wait for readability first
  // during an interactive session, which can be idle indefinitely.
  if milliseconds == 0 then milliseconds = 30000 end if
  return net.setReceiveTimeout(sock, milliseconds)
end function

// Configure the MinUX transmission timeout.
// @param sock TCP socket used for the SSH connection.
// @param milliseconds Timeout to apply in milliseconds.
function _sendTimeout(sock, milliseconds)
  return net.setSendTimeout(sock, milliseconds)
end function
#else
// Windows socket status indicating an unfinished nonblocking connection.
const CONNECT_PENDING = 10035 // WSAEWOULDBLOCK
// Winsock option that reports the pending connection error.
const SO_ERROR = 0x1007

// Apply the receive deadline to a Windows socket.
// @param sock TCP socket used for the SSH connection.
// @param milliseconds Timeout to apply in milliseconds.
function _receiveTimeout(sock, milliseconds)
  return net.setReceiveTimeout(sock, milliseconds)
end function

// Apply the send deadline to a Windows socket.
// @param sock TCP socket used for the SSH connection.
// @param milliseconds Timeout to apply in milliseconds.
function _sendTimeout(sock, milliseconds)
  return net.setSendTimeout(sock, milliseconds)
end function

// Query Winsock for the outcome of an asynchronous connect.
// @param sock TCP socket used for the SSH connection.
// @param data Output buffer for the numeric socket error.
// @param size In-out buffer holding the option size in bytes.
function _readConnectOption(sock, data, size)
  return net.getsockopt(sock, net.SOL_SOCKET, SO_ERROR, data, size)
end function
#endif

// Complete a nonblocking connection within the remaining time budget.
// @param sock TCP socket used for the SSH connection.
// @param address Resolved socket address for the remote endpoint.
// @param deadline Absolute connection deadline in monotonic milliseconds.
function _finishConnect(sock, address, deadline)
#if TARGET_OS == "minux"
  // MinUX uses SO_SNDTIMEO for blocking connect.
  remaining = deadline - time.ticks()
  if remaining <= 0 then return _error(4343, "TCP connect timed out") end if
  _sendTimeout(sock, remaining)
  if net.connect(sock, address, len(address)) != 0 then
    return _error(4343, "TCP connect failed (" + net.lastError() + ")")
  end if
#else
  net.setNonBlocking(sock, true)
  rc = net.connect(sock, address, len(address))
  if rc != 0 then
    connectError = net.lastError()
    if connectError != CONNECT_PENDING then return _error(4343, "TCP connect failed (" + connectError + ")") end if
    remaining = deadline - time.ticks()
    if remaining <= 0 then return _error(4343, "TCP connect timed out") end if
    ready = net.poll([sock], remaining)
    if typeof(ready) != "array" or len(ready) == 0 then return _error(4343, "TCP connect timed out") end if
    status = bytes(4)
    size = bytes(4)
    b.writeU32LE(size, 0, 4)
    if _readConnectOption(sock, status, size) != 0 then
      return _error(4343, "Could not read TCP connect status")
    end if
    err = b.readU32LE(status, 0)
    if err != 0 then return _error(4343, "TCP connect failed (" + err + ")") end if
    if not ready[0][2] or ready[0][3] then return _error(4343, "TCP connect timed out") end if
  end if
  net.setNonBlocking(sock, false)
  net.setNoDelay(sock, true)
  net.setKeepAlive(sock, true)
#endif
  return true
end function

// Shared state for cancelling a connection attempt from another thread.
struct Dial
  // Serializes socket registration, cancellation and release.
  lock,
  // Socket currently owned by the connection attempt, if any.
  socket = void,
  // Whether cancellation was requested before the handshake completed.
  cancelled = false
end struct

// Create an independent cancellation handle for a new connection.
function newDial()
  return Dial(threading.Lock.new())
end function

// Shutdown only while the worker still owns this socket. A canceled DNS
// lookup can finish in the background without creating a connection.
// @param dial Optional connection attempt state shared with the cancelling thread.
function cancelDial(dial)
  synchronized(dial.lock)
    dial.cancelled = true
    if dial.socket is not void then net.shutdown(dial.socket, net.SD_BOTH) end if
  end synchronized
  return 0
end function

// Register the pending socket unless cancellation has already been requested.
// @param dial Optional connection attempt state shared with the cancelling thread.
// @param sock TCP socket used for the SSH connection.
function _trackDial(dial, sock)
  if dial is void then return true end if
  synchronized(dial.lock)
    if dial.cancelled then return false end if
    dial.socket = sock
    return true
  end synchronized
end function

// Clear the tracked socket when the connection attempt finishes.
// @param dial Optional connection attempt state shared with the cancelling thread.
function _releaseDial(dial)
  if dial is void then return true end if
  synchronized(dial.lock)
    dial.socket = void
    return not dial.cancelled
  end synchronized
end function

// Complete TCP connection setup and begin the SSH handshake.
// @param t SSH transport for the connection.
// @param address Resolved socket address for the remote endpoint.
function _dialHandshake(t, address)
  _finishConnect(t.sock, address, t.deadline)
  return _handshake(t)
end function

// Open an SSH transport with a configurable timeout and optional cancellation handle.
// @param host SSH server hostname or IP address.
// @param port TCP port of the SSH service.
// @param timeoutMs Time budget for connection setup in milliseconds.
// @param dial Optional connection attempt state shared with the cancelling thread.
function connect(host, port, timeoutMs = 15000, dial = void)
  if typeof(port) != "int" or port < 1 or port > 65535 then return _error(4343, "invalid port") end if
  if not net.init() then return _error(4343, "Socket initialization failed") end if
  deadline = time.ticks() + timeoutMs
  address = net.resolveIPv4(host)
  if time.ticks() >= deadline then return _error(4343, "name resolution timed out") end if
  lock = threading.Lock.new()
  sock = net.socket(net.AF_INET, net.SOCK_STREAM, net.IPPROTO_TCP)
  if sock == net.INVALID_SOCKET then return _error(4343, "socket creation failed") end if
  if not _trackDial(dial, sock) then
    net.close(sock)
    return _error(4343, "SSH connection canceled")
  end if
  t = Transport(sock, bytes(0), CLIENT_VERSION, "", bytes(0), bytes(0), bytes(0), bytes(0), bytes(0), bytes(0), 0, 0, false, false, bytes(0), "", "", false, deadline, lock)
  started = try(_dialHandshake(t, net._sockaddrIn(b.readU32LE(address, 0), port)))
  accepted = _releaseDial(dial)
  if typeof(started) == "error" or not accepted then
    close(t)
    if not accepted then return _error(4343, "SSH connection canceled") end if
    return started
  end if
  return t
end function

// Exchange SSH version strings and begin initial key negotiation.
// @param t SSH transport for the connection.
function _handshake(t)
  sent = net.tcpSendAll(t.sock, bytes(CLIENT_VERSION + "\r\n"))
  if typeof(sent) == "error" then return sent end if

  serverLine = ""
  attempts = 0
  while attempts < 50
    line = _readLine(t)
    if typeof(line) == "error" then return line end if
    if strings.startsWith(line, "SSH-") then
      serverLine = line
      break
    end if
    attempts = attempts + 1
  end while
  if serverLine == "" then return _error(4343, "server did not send an SSH identification") end if
  if not strings.startsWith(serverLine, "SSH-2.0-") then return _error(4344, "unsupported SSH protocol version") end if
  t.serverVersion = serverLine

  return _exchange(t, void)
end function

// Read the expected key exchange message while handling transport control packets.
// @param t SSH transport for the connection.
// @param expected SSH packet type required at this step.
function _kexRead(t, expected)
  while true
    packet = _readPacket(t)
    kind = packet[0]
    if kind == expected then return packet end if
    if kind != 2 and kind != 4 then return _error(4345, "unexpected message during key exchange: " + kind) end if
  end while
end function

// Negotiate transport algorithms and activate the agreed packet keys.
// @param t SSH transport for the connection.
// @param serverKex Server negotiation payload, or void when initiating the exchange.
function _exchange(t, serverKex)
  initial = not t.outEncrypted

  clientKex = _kexInitPayload()
  if typeof(clientKex) == "error" then return clientKex end if
  t.clientKexInit = clientKex
  ok = _sendPacket(t, clientKex)
  if typeof(ok) == "error" then return ok end if

  if serverKex is void then serverKex = _kexRead(t, 20) end if
  t.serverKexInit = serverKex
  server = _parseKexInit(serverKex)
  if typeof(server) == "error" then return server end if

  selectedKex = _choose(["curve25519-sha256", "curve25519-sha256@libssh.org"], server.kex, "key exchange")
  if typeof(selectedKex) == "error" then return selectedKex end if
  selectedHost = _choose(["ssh-ed25519", "rsa-sha2-512", "rsa-sha2-256", "ecdsa-sha2-nistp256"], server.hostKey, "host key")
  _choose(["aes256-gcm@openssh.com"], server.cipherClientToServer, "outbound cipher")
  _choose(["aes256-gcm@openssh.com"], server.cipherServerToClient, "inbound cipher")
  _choose(["none"], server.compressionClientToServer, "outbound compression")
  _choose(["none"], server.compressionServerToClient, "inbound compression")
  if server.follows and (server.kex[0] != selectedKex or server.hostKey[0] != selectedHost) then
    _readPacket(t)
  end if

  privateKey = crypt.secureRandom(32)
  keys = try(_exchangeKeys(t, privateKey, initial, selectedHost))
  crypt.secureZero(privateKey)
  if typeof(keys) == "error" then return keys end if
  sent = try(_sendPacket(t, wire.byte(21)))
  if typeof(sent) == "error" then
    for each part in keys
      crypt.secureZero(part)
    end for
    return sent
  end if
  crypt.secureZero(t.encryptKey)
  crypt.secureZero(t.encryptIv)
  t.encryptKey = keys[0]
  t.encryptIv = keys[2]
  t.outEncrypted = true
  reply = try(_kexRead(t, 21))
  if typeof(reply) == "error" or len(reply) != 1 then
    crypt.secureZero(keys[1])
    crypt.secureZero(keys[3])
    return _error(4350, "expected NEWKEYS from server")
  end if
  crypt.secureZero(t.decryptKey)
  crypt.secureZero(t.decryptIv)
  t.decryptKey = keys[1]
  t.decryptIv = keys[3]
  t.inEncrypted = true
  return true
end function

// Process the peer's key exchange reply and return verified transport keys.
// @param t SSH transport for the connection.
// @param privateKey Ephemeral client key for this exchange.
// @param initial True for the first exchange and false for a later rekey.
// @param selectedHost Negotiated host key algorithm name.
function _exchangeKeys(t, privateKey, initial, selectedHost)
  clientPublic = crypt.x25519PublicKey(privateKey)
  _sendPacket(t, wire.byte(30) + wire.string(clientPublic))
  reply = _kexRead(t, 31)
  rr = wire.reader(_slice(reply, 1, len(reply) - 1))
  hostKeyBlob = wire.readString(rr)
  serverPublic = wire.readString(rr)
  signature = wire.readString(rr)
  if typeof(hostKeyBlob) == "error" or typeof(serverPublic) == "error" or typeof(signature) == "error" then
    return _error(4347, "malformed KEX_ECDH_REPLY")
  end if
  if len(serverPublic) != 32 then return _error(4348, "server ephemeral key has the wrong length") end if

  if not initial and not crypt.constantTimeEquals(t.hostKeyBlob, hostKeyBlob) then
    return _error(4351, "host key changed during key exchange")
  end if
  if wire.readText(wire.reader(signature)) != selectedHost then
    return _error(4351, "unexpected host signature algorithm")
  end if
  shared = crypt.x25519(privateKey, serverPublic)
  keys = try(_verifiedKeys(t, hostKeyBlob, signature, clientPublic, serverPublic, shared, initial))
  crypt.secureZero(shared)
  return keys
end function

// Verify the host signature over the exchange transcript before deriving session keys.
// @param t SSH transport for the connection.
// @param hostKeyBlob Server host public key in SSH wire format.
// @param signature Server signature over the exchange hash.
// @param clientPublic Client's ephemeral public value.
// @param serverPublic Server's ephemeral public value.
// @param shared Shared value supplied by the negotiated exchange.
// @param initial True for the first exchange and false for a later rekey.
function _verifiedKeys(t, hostKeyBlob, signature, clientPublic, serverPublic, shared, initial)
  exchangeHash = _exchangeHash(t, hostKeyBlob, clientPublic, serverPublic, shared)
  hostkey.verify(hostKeyBlob, signature, exchangeHash)
  if initial then
    described = hostkey.describe(hostKeyBlob)
    t.sessionId = exchangeHash
    t.hostKeyBlob = hostKeyBlob
    t.hostKeyAlgorithm = described.algorithm
    t.hostKeyFingerprint = described.fingerprint
  end if
  return [_derive(t, shared, exchangeHash, 67, 32), _derive(t, shared, exchangeHash, 68, 32),
    _derive(t, shared, exchangeHash, 65, NONCE_LENGTH), _derive(t, shared, exchangeHash, 66, NONCE_LENGTH)]
end function

// Reset the phase timer after a local dialog. A live session has idle reads.
// @param t SSH transport for the connection.
// @param timeoutMs New phase timeout in milliseconds, zero to clear the deadline.
function setDeadline(t, timeoutMs)
  t.deadline = 0
  if timeoutMs > 0 then t.deadline = time.ticks() + timeoutMs end if
  _receiveTimeout(t.sock, timeoutMs)
  if timeoutMs == 0 then timeoutMs = 5000 end if
  _sendTimeout(t.sock, timeoutMs)
  return true
end function

// Interrupt blocked transport operations by shutting down the socket.
// @param t SSH transport for the connection.
function interrupt(t)
  if t is not void and not t.closed then net.shutdown(t.sock, net.SD_BOTH) end if
  return 0
end function

// Closes the socket and wipes the transport key material.
// @param t The SSH transport.
function close(t)
  if t == void or t.closed then return 0 end if
  t.closed = true
  if typeof(t.encryptKey) == "bytes" then crypt.secureZero(t.encryptKey) end if
  if typeof(t.decryptKey) == "bytes" then crypt.secureZero(t.decryptKey) end if
  if typeof(t.encryptIv) == "bytes" then crypt.secureZero(t.encryptIv) end if
  if typeof(t.decryptIv) == "bytes" then crypt.secureZero(t.decryptIv) end if
  net.close(t.sock)
  return 0
end function

// Handle peer-initiated re-exchange in the read path. Application writes wait
// on this transport's send lock until both directions have switched keys.
// @param t SSH transport for the connection.
function receive(t)
  while true
    packet = _readPacket(t)
    if packet[0] != 20 then return packet end if
    result = void
    synchronized(t.sendLock)
      previous = t.deadline
      if previous == 0 then t.deadline = time.ticks() + 15000 end if
      result = try(_exchange(t, packet))
      if previous == 0 and result == true then setDeadline(t, 0) end if
    end synchronized
    if typeof(result) == "error" then return result end if
  end while
end function

// Serialize an outgoing SSH payload with other transport writes.
// @param t SSH transport for the connection.
// @param payload Encoded SSH message before packet framing.
function send(t, payload)
  result = void
  synchronized(t.sendLock)
    result = try(_sendPacket(t, payload))
  end synchronized
  return result
end function
