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
// verification. Rekeying is deliberately not attempted in v1; the caller treats
// a protocol error as a hard disconnect instead of silently degrading.
package ssh.transport

import std.bytes as b
import std.crypto as crypto
import std.crypto.aes_gcm as gcm
import std.net as net
import std.string as strings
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
  closed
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
    n = net.tcpRecvInto(t.sock, buf, got, count - got)
    if typeof(n) == "error" then return n end if
    if n == 0 then return _error(4330, "connection closed while reading") end if
    // std.net compares recv() against -1 after the value has been widened to a
    // 64-bit int, so a failed receive can arrive as 4294967295 instead of an
    // error value. Validate the range here and report the Winsock code.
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
    nonce = t.decryptIv
    plain = gcm.open(t.decryptKey, nonce, sealed, header, TAG_LENGTH)
    if typeof(plain) == "error" then return _error(4334, "packet authentication failed") end if
    _incrementNonce(t.decryptIv)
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
  noise = crypto.secureRandom(padding)
  if typeof(noise) == "error" then return noise end if
  for i = 0 to padding - 1
    plain[1 + len(payload) + i] = noise[i]
  end for

  length = len(plain)
  header = wire.u32(length)
  if t.outEncrypted then
    sealed = gcm.seal(t.encryptKey, t.encryptIv, plain, header, TAG_LENGTH)
    if typeof(sealed) == "error" then return sealed end if
    written = net.tcpSendAll(t.sock, header + sealed)
    if typeof(written) == "error" then return written end if
    _incrementNonce(t.encryptIv)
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
  cookie = crypto.secureRandom(16)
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
  compressionServerToClient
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
  return KexInit(kex, host, c2s, s2c, m1, m2, z1, z2)
end function

// @internal
function _derive(t, shared, exchangeHash, letter, length)
  seed = wire.mpint(shared) + exchangeHash + wire.byte(letter) + t.sessionId
  material = crypto.sha256(seed)
  if typeof(material) == "error" then return material end if
  while len(material) < length
    more = crypto.sha256(wire.mpint(shared) + exchangeHash + material)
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
  return crypto.sha256(data)
end function

// Opens the socket, exchanges versions and completes one key exchange. The
// returned transport is encrypted in both directions and authenticated as far
// as the host key signature can prove.
// @param host Target host name or address.
// @param port TCP port number.
// @param timeoutMs Timeout in milliseconds.
function connect(host, port, timeoutMs = 15000)
  sock = net.tcpConnect(host, port)
  if typeof(sock) == "error" then return sock end if
  net.setReceiveTimeout(sock, timeoutMs)
  net.setSendTimeout(sock, timeoutMs)
  net.setNoDelay(sock, true)
  net.setKeepAlive(sock, true)

  t = Transport(sock, bytes(0), CLIENT_VERSION, "", bytes(0), bytes(0), bytes(0), bytes(0), bytes(0), bytes(0), 0, 0, false, false, bytes(0), "", "", false)

  sent = net.tcpSendAll(sock, bytes(CLIENT_VERSION + "\r\n"))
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

  clientKex = _kexInitPayload()
  if typeof(clientKex) == "error" then return clientKex end if
  t.clientKexInit = clientKex
  ok = _sendPacket(t, clientKex)
  if typeof(ok) == "error" then return ok end if

  serverKex = _readPacket(t)
  if typeof(serverKex) == "error" then return serverKex end if
  if len(serverKex) == 0 or serverKex[0] != 20 then return _error(4345, "expected KEXINIT from server") end if
  t.serverKexInit = serverKex
  server = _parseKexInit(serverKex)
  if typeof(server) == "error" then return server end if

  selectedKex = _choose(["curve25519-sha256", "curve25519-sha256@libssh.org"], server.kex, "key exchange")
  if typeof(selectedKex) == "error" then return selectedKex end if
  selectedCipher = _choose(["aes256-gcm@openssh.com"], server.cipherClientToServer, "cipher")
  if typeof(selectedCipher) == "error" then return selectedCipher end if

  privateKey = crypto.secureRandom(32)
  if typeof(privateKey) == "error" then return privateKey end if
  clientPublic = crypto.x25519PublicKey(privateKey)
  if typeof(clientPublic) == "error" then return clientPublic end if

  init = wire.byte(30) + wire.string(clientPublic)
  ok = _sendPacket(t, init)
  if typeof(ok) == "error" then return ok end if

  reply = _readPacket(t)
  if typeof(reply) == "error" then return reply end if
  if len(reply) == 0 or reply[0] != 31 then return _error(4346, "expected KEX_ECDH_REPLY") end if
  rr = wire.reader(_slice(reply, 1, len(reply) - 1))
  hostKeyBlob = wire.readString(rr)
  serverPublic = wire.readString(rr)
  signature = wire.readString(rr)
  if typeof(hostKeyBlob) == "error" or typeof(serverPublic) == "error" or typeof(signature) == "error" then
    return _error(4347, "malformed KEX_ECDH_REPLY")
  end if
  if len(serverPublic) != 32 then return _error(4348, "server ephemeral key has the wrong length") end if

  shared = crypto.x25519(privateKey, serverPublic)
  crypto.secureZero(privateKey)
  if typeof(shared) == "error" then return shared end if

  t.sessionId = _exchangeHash(t, hostKeyBlob, clientPublic, serverPublic, shared)
  if typeof(t.sessionId) == "error" then return t.sessionId end if
  verified = hostkey.verify(hostKeyBlob, signature, t.sessionId)
  if typeof(verified) == "error" then return verified end if
  described = hostkey.describe(hostKeyBlob)
  if typeof(described) == "error" then return described end if
  t.hostKeyBlob = hostKeyBlob
  t.hostKeyAlgorithm = described.algorithm
  t.hostKeyFingerprint = described.fingerprint

  // aes256-gcm@openssh.com: 32-byte key, 12-byte nonce, no separate MAC key.
  encKey = _derive(t, shared, t.sessionId, 67, 32)  // 'C'
  decKey = _derive(t, shared, t.sessionId, 68, 32)  // 'D'
  encIv = _derive(t, shared, t.sessionId, 65, NONCE_LENGTH)  // 'A'
  decIv = _derive(t, shared, t.sessionId, 66, NONCE_LENGTH)  // 'B'
  crypto.secureZero(shared)
  if typeof(encKey) == "error" or typeof(decKey) == "error" or typeof(encIv) == "error" or typeof(decIv) == "error" then
    return _error(4349, "key derivation failed")
  end if
  t.encryptKey = encKey
  t.decryptKey = decKey
  t.encryptIv = encIv
  t.decryptIv = decIv

  ok = _sendPacket(t, wire.byte(21))  // NEWKEYS
  if typeof(ok) == "error" then return ok end if
  t.outEncrypted = true

  serverNewKeys = _readPacket(t)
  if typeof(serverNewKeys) == "error" then return serverNewKeys end if
  if len(serverNewKeys) != 1 or serverNewKeys[0] != 21 then return _error(4350, "expected NEWKEYS from server") end if
  t.inEncrypted = true

  // The handshake needs a deadline, an interactive session does not: the reader
  // thread waits for the next packet for as long as the session lives. Leaving
  // the handshake timeout in place makes recv fail with WSAETIMEDOUT (10060)
  // after a period of silence and tears the session down.
  net.setReceiveTimeout(sock, 0)
  net.setSendTimeout(sock, 0)
  return t
end function

// Closes the socket and wipes the transport key material.
// @param t The SSH transport.
function close(t)
  if t == void or t.closed then return 0 end if
  t.closed = true
  if typeof(t.encryptKey) == "bytes" then crypto.secureZero(t.encryptKey) end if
  if typeof(t.decryptKey) == "bytes" then crypto.secureZero(t.decryptKey) end if
  if typeof(t.encryptIv) == "bytes" then crypto.secureZero(t.encryptIv) end if
  if typeof(t.decryptIv) == "bytes" then crypto.secureZero(t.decryptIv) end if
  net.close(t.sock)
  return 0
end function

// Reads one packet and returns its payload. The caller owns the bytes.
// @param t The SSH transport.
function receive(t)
  return _readPacket(t)
end function

// Sends one packet. Synchronized because the reader thread answers window
// adjustments while the GUI thread forwards typed input.
// @internal
function synchronized send(t, payload)
  return _sendPacket(t, payload)
end function
