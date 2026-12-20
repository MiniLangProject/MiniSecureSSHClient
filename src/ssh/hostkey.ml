/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH host key parsing, verification and fingerprints.
//
// A host key arrives as an SSH blob. We never trust the blob's type label: the
// signature over the key exchange hash is verified with the matching primitive,
// and only then is the fingerprint compared with the TOFU store.
package ssh.hostkey

import std.bytes as b
import std.crypto as crypto
import std.crypto.ecdsa_p256 as ecdsa
import std.crypto.rsa as rsa
import std.crypto.ed25519 as ed25519
import std.encoding.base64 as base64
import std.string as strings
import ssh.wire as wire

// @internal
const ERR = 431

// Parsed host key with algorithm, raw blob and SHA-256 fingerprint.
struct HostKey
  // Key type name read from the front of the blob.
  algorithm,
  // Raw host key blob exactly as the server sent it.
  blob,
  // SHA256: prefixed base64 digest of the blob.
  fingerprint
end struct

// @internal
function _error(message)
  return error(ERR, "ssh.hostkey: " + message)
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

// Algorithms we accept for server host keys. rsa-sha2-* verify the same
// ssh-rsa key material with a modern hash; bare "ssh-rsa" (SHA-1) is refused.
// @internal
function supported(keyType)
  if keyType == "ssh-ed25519" then return true end if
  if keyType == "ecdsa-sha2-nistp256" then return true end if
  if keyType == "ssh-rsa" then return true end if
  return false
end function

// @internal
function algorithmForKeyType(keyType)
  if keyType == "ssh-ed25519" then return "ssh-ed25519" end if
  if keyType == "ecdsa-sha2-nistp256" then return "ecdsa-sha2-nistp256" end if
  if keyType == "ssh-rsa" then return "rsa-sha2-512" end if
  return void
end function

// Parses a host key blob into algorithm, blob and fingerprint.
// @param blob The SSH key blob.
function describe(blob)
  r = wire.reader(blob)
  keyType = wire.readText(r)
  if typeof(keyType) == "error" then return keyType end if
  return HostKey(keyType, blob, fingerprint(blob))
end function

// @internal
function fingerprint(blob)
  digest = crypto.sha256(blob)
  if typeof(digest) == "error" then return digest end if
  encoded = base64.toBase64(digest)
  while strings.endsWith(encoded, "=")
    encoded = strings.substr(encoded, 0, len(encoded) - 1)
  end while
  return "SHA256:" + encoded
end function

// @internal
function _decodeEcdsaSignature(signature)
  if len(signature) == 64 then return signature end if
  // RFC 5656 form used by OpenSSH/Paramiko: two length-prefixed mpints r and s.
  if len(signature) >= 8 then
    parsed = try(_decodeEcdsaPair(signature))
    if typeof(parsed) != "error" then return parsed end if
  end if
  if len(signature) < 8 or signature[0] != 48 then return _error("unsupported ECDSA signature encoding " + b.toHex(signature)) end if
  pos = 1
  header = signature[pos]
  pos = pos + 1
  if (header & 0x80) != 0 then
    count = header & 0x7F
    if count < 1 or count > 2 then return _error("unsupported ECDSA signature length") end if
    pos = pos + count
  end if
  if pos + 2 > len(signature) or signature[pos] != 2 then return _error("malformed ECDSA signature") end if
  pos = pos + 1
  rLength = signature[pos]
  pos = pos + 1
  if rLength == 0 or pos + rLength + 2 > len(signature) then return _error("malformed ECDSA signature") end if
  rBytes = _slice(signature, pos, rLength)
  pos = pos + rLength
  if signature[pos] != 2 then return _error("malformed ECDSA signature") end if
  pos = pos + 1
  sLength = signature[pos]
  pos = pos + 1
  if sLength == 0 or pos + sLength > len(signature) then return _error("malformed ECDSA signature") end if
  sBytes = _slice(signature, pos, sLength)
  return _fixed32(rBytes) + _fixed32(sBytes)
end function

// @internal
function _decodeEcdsaPair(signature)
  r = wire.reader(signature)
  first = wire.readString(r)
  second = wire.readString(r)
  if typeof(first) == "error" or typeof(second) == "error" then return _error("not an ECDSA r/s pair") end if
  if wire.remaining(r) != 0 then return _error("trailing bytes after ECDSA r/s pair") end if
  if len(first) < 1 or len(first) > 33 or len(second) < 1 or len(second) > 33 then return _error("ECDSA r/s is out of range") end if
  return _fixed32(first) + _fixed32(second)
end function

// @internal
function _fixed32(value)
  if len(value) >= 32 then return _slice(value, len(value) - 32, 32) end if
  buf = bytes(32, 0)
  if len(value) == 0 then return buf end if
  offset = 32 - len(value)
  for i = 0 to len(value) - 1
    buf[offset + i] = value[i]
  end for
  return buf
end function

// Verifies a signature over `data` with the public key in `keyBlob`.
// @param keyBlob The host key blob.
// @param signatureBlob The signature blob from the server.
// @param data The byte payload.
function verify(keyBlob, signatureBlob, data)
  key = wire.reader(keyBlob)
  keyType = wire.readText(key)
  if typeof(keyType) == "error" then return keyType end if

  sig = wire.reader(signatureBlob)
  sigType = wire.readText(sig)
  signature = wire.readString(sig)
  if typeof(signature) == "error" then return signature end if

  if keyType == "ssh-ed25519" then
    if sigType != "ssh-ed25519" then return _error("signature type " + sigType + " does not match ssh-ed25519") end if
    publicKey = wire.readString(key)
    if len(publicKey) != 32 then return _error("ed25519 host key has the wrong length") end if
    if len(signature) != 64 then return _error("ed25519 signature has the wrong length") end if
    if not ed25519.verify(publicKey, data, signature) then return _error("ed25519 host key signature does not verify") end if
    return true
  end if

  if keyType == "ecdsa-sha2-nistp256" then
    if sigType != "ecdsa-sha2-nistp256" then return _error("signature type " + sigType + " does not match ecdsa-sha2-nistp256") end if
    curve = wire.readText(key)
    point = wire.readString(key)
    if curve != "nistp256" then return _error("unsupported ECDSA curve " + curve) end if
    if len(point) != 65 or point[0] != 4 then return _error("unsupported ECDSA point encoding") end if
    publicKey = _slice(point, 1, 64)
    rawSignature = _decodeEcdsaSignature(signature)
    if typeof(rawSignature) == "error" then return rawSignature end if
    if not ecdsa.verify(publicKey, data, rawSignature) then return _error("ECDSA host key signature does not verify") end if
    return true
  end if

  if keyType == "ssh-rsa" then
    exponent = wire.mpintBytes(key)
    modulus = wire.mpintBytes(key)
    if typeof(exponent) == "error" or typeof(modulus) == "error" then return _error("malformed RSA host key") end if
    hash = ""
    if sigType == "rsa-sha2-256" then
      hash = "SHA256"
    else if sigType == "rsa-sha2-512" then
      hash = "SHA512"
    else
      return _error("refusing RSA signature type " + sigType)
    end if
    if not rsa.verifyPkcs1(modulus, exponent, data, signature, hash) then return _error("RSA host key signature does not verify") end if
    return true
  end if

  return _error("unsupported host key type " + keyType)
end function
