/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH user authentication (RFC 4252): password, keyboard-interactive and
// publickey with a vault P-256 key or a selected SSH agent identity.
//
// The password and private key stay in this module's local scope. They are never
// copied into a packet that is returned to a caller, and buffers are wiped.
package ssh.auth

import std.bytes as b
import std.crypto as crypto
import std.crypto.ecdsa_p256 as ecdsa
import std.string as strings
import crypto.keyformats as formats
import ssh.wire as wire
import ssh.agent as agent
import ssh.rsakey as rsakey
import ssh.transport as transport

// @internal
const ERR = 434
// @internal
const SSH_MSG_USERAUTH_REQUEST = 50
// @internal
const SSH_MSG_USERAUTH_FAILURE = 51
// @internal
const SSH_MSG_USERAUTH_SUCCESS = 52
// @internal
const SSH_MSG_USERAUTH_BANNER = 53
// @internal
const SSH_MSG_USERAUTH_INFO_REQUEST = 60
// @internal
const SSH_MSG_USERAUTH_INFO_RESPONSE = 61

// Outcome of one authentication step: success flag, remaining methods and message.
struct Attempt
  // True when the server accepted this authentication step.
  success,
  // Methods the server still offers, filled in on failure.
  methods,
  // Server-supplied diagnostic text, empty when there is none.
  message
end struct

// Result of a profile login. `method` is "publickey" or "password" and is only
// used for user-visible status text.
struct Login
  // True when the complete profile login succeeded.
  success,
  // Name of the method that succeeded, empty on failure.
  method,
  // Methods the server offers after a failed login.
  methods,
  // Text of the last failed step, used for the error dialog.
  message
end struct

// @internal
function _error(message)
  return error(ERR, "ssh.auth: " + message)
end function

// @internal
function _failure(payload)
  r = wire.reader(payload)
  messageType = wire.readByte(r)
  if messageType != SSH_MSG_USERAUTH_FAILURE then return Attempt(false, [], "unexpected authentication reply") end if
  methods = wire.readNameList(r)
  partial = wire.readBool(r)
  text = ""
  if wire.remaining(r) > 0 then
    suffix = wire.readText(r)
    if typeof(suffix) == "string" then text = suffix end if
  end if
  if typeof(methods) == "error" then methods = [] end if
  return Attempt(false, methods, text)
end function

// @internal
function _awaitResult(t)
  while true
    reply = transport.receive(t)
    if typeof(reply) == "error" then return reply end if
    if len(reply) == 0 then return _error("empty authentication reply") end if
    kind = reply[0]
    if kind == SSH_MSG_USERAUTH_SUCCESS then return Attempt(true, [], "") end if
    if kind == SSH_MSG_USERAUTH_FAILURE then return _failure(reply) end if
    if kind == SSH_MSG_USERAUTH_BANNER then
      // Banner text is display data, not a secret; skip it.
      continue
    end if
    if kind == SSH_MSG_USERAUTH_INFO_REQUEST then
      return _error("unexpected keyboard-interactive prompt")
    end if
    return _error("unexpected authentication message " + kind)
  end while
end function

// @internal
function _serviceRequest(t)
  payload = wire.byte(5) + wire.text("ssh-userauth")
  ok = transport.send(t, payload)
  if typeof(ok) == "error" then return ok end if
  reply = transport.receive(t)
  if typeof(reply) == "error" then return reply end if
  if len(reply) < 1 or reply[0] != 6 then return _error("ssh-userauth service was not accepted") end if
  return true
end function

// @internal
function _baseRequest(user, method)
  return wire.byte(SSH_MSG_USERAUTH_REQUEST) + wire.text(user) + wire.text("ssh-connection") + wire.text(method)
end function

// Probe which methods the server offers. Some servers answer "none" with
// success; that is legal, but this client never uses passwordless "none" auth to
// open a session, because the profile is always bound to a credential.
// @internal
function methods(t, user)
  ok = _serviceRequest(t)
  if typeof(ok) == "error" then return ok end if
  attempt = _baseRequest(user, "none") + wire.text("")
  sent = transport.send(t, attempt)
  if typeof(sent) == "error" then return sent end if
  return _awaitResult(t)
end function

// Authenticates with the SSH password method.
// @param t The SSH transport.
// @param user The SSH user name.
// @param secret The secret bytes or text.
function password(t, user, secret)
  if typeof(secret) != "bytes" or len(secret) == 0 then return _error("password is empty") end if
  ok = _serviceRequest(t)
  if typeof(ok) == "error" then return ok end if
  return _passwordStep(t, user, secret)
end function

// @internal
function _passwordStep(t, user, secret)
  request = _baseRequest(user, "password") + wire.bool(false) + wire.string(secret)
  sent = transport.send(t, request)
  if typeof(sent) == "error" then return sent end if
  return _awaitResult(t)
end function

// One ssh-userauth service for a key profile. This function is key-only: it has
// no password argument, so a rejected key can never fall through to a stored
// password silently. The caller decides on a visible fallback and then uses
// passwordOn on the same service.
// @param t The SSH transport.
// @param user The SSH user name.
// @param privateKey The 32-byte private key.
// @param publicKey The 64-byte public key.
function login(t, user, privateKey, publicKey)
  if typeof(privateKey) != "bytes" or len(privateKey) != 32 then return _error("invalid ECDSA private key") end if
  if typeof(publicKey) != "bytes" or len(publicKey) != 64 then return _error("invalid ECDSA public key") end if
  ok = _serviceRequest(t)
  if typeof(ok) == "error" then return ok end if
  attempt = _publicKeyStep(t, user, privateKey, publicKey)
  if typeof(attempt) == "error" then return attempt end if
  if attempt.success then return Login(true, "publickey", [], "") end if
  return Login(false, "", attempt.methods, attempt.message)
end function

// Authenticate a stored Ed25519 identity after the host key was accepted.
// Returns the server decision and any remaining authentication methods.
// @param t Verified SSH transport.
// @param user Remote account name.
// @param seed Decrypted Ed25519 private seed.
// @param blob Stored public key blob checked before probing the server.
function loginEd(t, user, seed, blob)
  algorithm = "ssh-ed25519"
  point = formats.publicEd(seed)
  if not b.equals(blob, wire.text(algorithm) + wire.string(point)) then return _error("Ed25519 public key mismatch") end if
  _serviceRequest(t)
  result = _publicKeyProbe(t, user, algorithm, blob)
  if result is not void then return Login(false, "", result.methods, result.message) end if
  signature = formats.signEd(seed, _signatureData(t, user, algorithm, blob))
  result = _sendSigned(t, user, algorithm, blob, wire.text(algorithm) + wire.string(signature))
  if result.success then return Login(true, "publickey", [], "") end if
  return Login(false, "", result.methods, result.message)
end function

// One ssh-userauth service for an imported RSA key. `privateKey` is the
// canonical PKCS#1 DER kept in the vault. The public blob always says
// "ssh-rsa"; the signature algorithm is rsa-sha2-512 and falls back to
// rsa-sha2-256. SHA-1 "ssh-rsa" is never offered.
// @param t The SSH transport.
// @param user The SSH user name.
// @param privateKey PKCS#1 RSAPrivateKey DER.
function loginRsa(t, user, privateKey)
  if typeof(privateKey) != "bytes" or len(privateKey) == 0 then return _error("invalid RSA private key") end if
  key = rsakey.fromDer(privateKey)
  if typeof(key) == "error" then return key end if
  keyBlob = rsakey.publicBlob(key)
  if typeof(keyBlob) == "error" then
    rsakey.wipe(key)
    return keyBlob
  end if
  ok = _serviceRequest(t)
  if typeof(ok) == "error" then
    rsakey.wipe(key)
    return ok
  end if
  attempt = _rsaAttempt(t, user, key, keyBlob)
  rsakey.wipe(key)
  if typeof(attempt) == "error" then return attempt end if
  if attempt.success then return Login(true, "publickey", [], "") end if
  return Login(false, "", attempt.methods, attempt.message)
end function

// Tries rsa-sha2-512 first and rsa-sha2-256 only when the server still offers
// publickey, so an old server gets one more chance without ever using SHA-1.
// @internal
function _rsaAttempt(t, user, key, keyBlob)
  first = _rsaSignature(t, user, key, keyBlob, "rsa-sha2-512", "SHA512")
  if typeof(first) == "error" then return first end if
  if first.success then return first end if
  if not _offers(first.methods, "publickey") then return first end if
  return _rsaSignature(t, user, key, keyBlob, "rsa-sha2-256", "SHA256")
end function

// @internal
function _rsaSignature(t, user, key, keyBlob, algorithm, hashName)
  probe = _publicKeyProbe(t, user, algorithm, keyBlob)
  if probe is not void then return probe end if
  data = _signatureData(t, user, algorithm, keyBlob)
  digest = crypto.sha256(data)
  if hashName == "SHA512" then digest = crypto.sha512(data) end if
  if typeof(digest) == "error" then return digest end if
  signature = rsakey.sign(key, digest, hashName)
  if typeof(signature) == "error" then return signature end if
  blob = wire.text(algorithm) + wire.string(signature)
  crypto.secureZero(signature)
  return _sendSigned(t, user, algorithm, keyBlob, blob)
end function

// Password attempt on a connection whose ssh-userauth service is already
// active, e.g. after a rejected key in the same login. No service request.
// @param t The SSH transport.
// @param user The SSH user name.
// @param secret The secret bytes or text.
function passwordOn(t, user, secret)
  if typeof(secret) != "bytes" or len(secret) == 0 then return _error("password is empty") end if
  return _passwordStep(t, user, secret)
end function

// True when the server listed password authentication as still possible.
// @param methods Server-offered authentication methods.
function passwordOffered(methods)
  return _offers(methods, "password")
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
function _keyBlob(publicKey)
  return wire.text("ecdsa-sha2-nistp256") + wire.text("nistp256") + wire.string(wire.byte(4) + publicKey)
end function

// @internal
function _signatureData(t, user, algorithm, keyBlob)
  return wire.string(t.sessionId) + wire.byte(SSH_MSG_USERAUTH_REQUEST) + wire.text(user) +
    wire.text("ssh-connection") + wire.text("publickey") + wire.bool(true) +
    wire.text(algorithm) + wire.string(keyBlob)
end function

// publickey authentication with an in-memory P-256 key pair. `privateKey` is the
// 32-byte scalar, `publicKey` the 64-byte X||Y point. Both are wiped by the
// caller (see clientkey.close).
// @internal
function publicKey(t, user, privateKey, publicKey)
  if typeof(privateKey) != "bytes" or len(privateKey) != 32 then return _error("invalid ECDSA private key") end if
  if typeof(publicKey) != "bytes" or len(publicKey) != 64 then return _error("invalid ECDSA public key") end if
  ok = _serviceRequest(t)
  if typeof(ok) == "error" then return ok end if
  return _publicKeyStep(t, user, privateKey, publicKey)
end function

// The key attempt without its own service request, so login() can reuse the
// authenticated ssh-userauth service for a password fallback.
// @internal
function _publicKeyStep(t, user, privateKey, publicKey)
  algorithm = "ecdsa-sha2-nistp256"
  keyBlob = _keyBlob(publicKey)
  probe = _publicKeyProbe(t, user, algorithm, keyBlob)
  if probe is not void then return probe end if
  data = _signatureData(t, user, algorithm, keyBlob)
  signature = ecdsa.sign(privateKey, publicKey, data)
  inner = wire.mpint(_slice(signature, 0, 32)) + wire.mpint(_slice(signature, 32, 32))
  return _sendSigned(t, user, algorithm, keyBlob, wire.text(algorithm) + wire.string(inner))
end function

// PK_OK echoes the exact algorithm and key. A refusal keeps the server's
// offered methods so the UI can decide whether to offer a password.
// @param t SSH transport for the connection.
// @param user Remote login name.
// @param algorithm SSH authentication algorithm name.
// @param keyBlob Encoded SSH public key used for the login attempt.
function _publicKeyProbe(t, user, algorithm, keyBlob)
  probe = _baseRequest(user, "publickey") + wire.bool(false) + wire.text(algorithm) + wire.string(keyBlob)
  transport.send(t, probe)
  while true
    reply = transport.receive(t)
    kind = reply[0]
    if kind == SSH_MSG_USERAUTH_BANNER or kind == 2 or kind == 4 then continue end if
    if kind == SSH_MSG_USERAUTH_FAILURE then return _failure(reply) end if
    if kind == SSH_MSG_USERAUTH_INFO_REQUEST then
      reader = wire.reader(reply)
      wire.readByte(reader)
      reportedAlgorithm = wire.readText(reader)
      reportedKey = wire.readString(reader)
      if reportedAlgorithm != algorithm or reportedKey != keyBlob or wire.remaining(reader) != 0 then
        return _error("public-key reply does not match the offered identity")
      end if
      return void
    end if
    return _error("unexpected publickey probe reply " + kind)
  end while
end function

// Submit a signed SSH public-key authentication request.
// @param t SSH transport for the connection.
// @param user Remote login name.
// @param algorithm SSH authentication algorithm name.
// @param keyBlob Encoded SSH public key used for the login attempt.
// @param signatureBlob Encoded signature returned for this authentication request.
function _sendSigned(t, user, algorithm, keyBlob, signatureBlob)
  request = _baseRequest(user, "publickey") + wire.bool(true) + wire.text(algorithm) + wire.string(keyBlob) + wire.string(signatureBlob)
  transport.send(t, request)
  return _awaitResult(t)
end function

// Call only after the application's mandatory host-key decision. The local
// agent is asked to sign only when the server accepts the selected identity.
// @param t SSH transport for the connection.
// @param user Remote login name.
// @param fingerprint Public key fingerprint selected in the profile.
function agentLogin(t, user, fingerprint)
  identity = agent.find(fingerprint)
  _serviceRequest(t)
  result = _publicKeyProbe(t, user, identity.algorithm, identity.blob)
  if result is not void then return Login(false, "", result.methods, result.message) end if
  data = _signatureData(t, user, identity.algorithm, identity.blob)
  signature = agent.sign(identity, data)
  result = _sendSigned(t, user, identity.algorithm, identity.blob, signature)
  if result.success then return Login(true, "publickey", [], "") end if
  return Login(false, "", result.methods, result.message)
end function

// @internal
function _offers(methods, wanted)
  if typeof(methods) != "array" then return false end if
  for each method in methods
    if method == wanted then return true end if
  end for
  return false
end function

// keyboard-interactive with a single stored secret. The password is supplied for
// every prompt; echo flags are ignored because the secret must never be echoed.
// @internal
function keyboardInteractive(t, user, secret)
  if typeof(secret) != "bytes" or len(secret) == 0 then return _error("keyboard-interactive secret is empty") end if
  ok = _serviceRequest(t)
  if typeof(ok) == "error" then return ok end if
  request = _baseRequest(user, "keyboard-interactive") + wire.text("") + wire.text("")
  sent = transport.send(t, request)
  if typeof(sent) == "error" then return sent end if
  while true
    reply = transport.receive(t)
    if typeof(reply) == "error" then return reply end if
    if len(reply) == 0 then return _error("empty keyboard-interactive reply") end if
    kind = reply[0]
    if kind == SSH_MSG_USERAUTH_SUCCESS then return Attempt(true, [], "") end if
    if kind == SSH_MSG_USERAUTH_FAILURE then return _failure(reply) end if
    if kind == SSH_MSG_USERAUTH_BANNER then continue end if
    if kind != SSH_MSG_USERAUTH_INFO_REQUEST then return _error("unexpected keyboard-interactive message " + kind) end if
    r = wire.reader(reply)
    wire.readByte(r)
    wire.readText(r)
    wire.readText(r)
    wire.readText(r)
    count = wire.readU32(r)
    if typeof(count) == "error" then return _error("malformed keyboard-interactive request") end if
    if count > 8 then return _error("server requested too many prompts") end if
    response = wire.byte(SSH_MSG_USERAUTH_INFO_RESPONSE) + wire.u32(count)
    for i = 1 to count
      prompt = wire.readText(r)
      echo = wire.readBool(r)
      response = response + wire.string(secret)
    end for
    sent = transport.send(t, response)
    if typeof(sent) == "error" then return sent end if
  end while
end function
