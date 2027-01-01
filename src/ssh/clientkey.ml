/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Client key material for SSH authentication.
//
// Ed25519 private operations use the native provider, including on Windows
// and MinUX. The standard library's portable verifier handles public data.
package ssh.clientkey

import std.bytes as b
import std.crypto as crypto
import std.crypto.ecdsa_p256 as ecdsa
import std.encoding.base64 as base64
import std.string as strings
import crypto.keyformats as formats
import ssh.wire as wire

// @internal
const ERR = 435
// @internal
const ALGORITHM = "ecdsa-sha2-nistp256"

// Generated ECDSA P-256 or Ed25519 key pair with label, keys, public blob and comment.
struct KeyPair
  // User-visible label of this key.
  label,
  // SSH algorithm name for the generated identity.
  algorithm,
  // 32-byte ECDSA P-256 private scalar or Ed25519 seed.
  privateKey,
  // P-256 point X followed by Y, or a compressed Ed25519 point.
  publicKey,
  // SSH wire blob of the public key, as stored and exported.
  publicBlob,
  // Optional comment appended to the authorized_keys line.
  comment
end struct

// @internal
function _error(message)
  return error(ERR, "ssh.clientkey: " + message)
end function

// @internal
function publicBlob(publicKey)
  if typeof(publicKey) != "bytes" or len(publicKey) != 64 then return _error("P-256 public key must be 64 bytes") end if
  return wire.text(ALGORITHM) + wire.text("nistp256") + wire.string(wire.byte(4) + publicKey)
end function

// Returns the SHA-256 fingerprint of a public key blob in OpenSSH form.
// @param blob The SSH key blob.
function fingerprint(blob)
  digest = crypto.sha256(blob)
  if typeof(digest) == "error" then return digest end if
  encoded = base64.toBase64(digest)
  while strings.endsWith(encoded, "=")
    encoded = strings.substr(encoded, 0, len(encoded) - 1)
  end while
  return "SHA256:" + encoded
end function

// Generates a new ECDSA P-256 key pair with label and comment.
// @param label The key label.
// @param comment The public key comment.
function generate(label, comment = "")
  if not ecdsa.supportedSigning() then return _error("this platform cannot generate P-256 keys") end if
  pair = ecdsa.generateKeyPair()
  if typeof(pair) == "error" then return pair end if
  blob = publicBlob(pair.publicKey)
  if typeof(blob) == "error" then return blob end if
  return KeyPair(label, ALGORITHM, pair.privateKey, pair.publicKey, blob, comment)
end function

// Generate a fresh Ed25519 login identity with a 32-byte random seed.
// Returns the key pair whose seed must be wiped by the caller.
// @param label Local display name for the identity.
// @param comment Optional authorized_keys comment.
function generateEd(label, comment = "")
  seed = crypto.secureRandom(32)
  point = try(formats.publicEd(seed))
  if typeof(point) == "error" then
    crypto.secureZero(seed)
    return point
  end if
  blob = wire.text("ssh-ed25519") + wire.string(point)
  return KeyPair(label, "ssh-ed25519", seed, point, blob, comment)
end function

// "ecdsa-sha2-nistp256 AAAA... comment" - the line that goes into
// authorized_keys. Public data only.
// @internal
function openSshLine(key)
  encoded = base64.toBase64(key.publicBlob)
  line = key.algorithm + " " + encoded
  if key.comment != "" then line = line + " " + key.comment end if
  return line
end function

// @internal
function descriptor(key)
  return key.label + " (" + key.algorithm + ", " + fingerprint(key.publicBlob) + ")"
end function

// Extracts the 64-byte P-256 point (X||Y) from a stored public blob. Used by
// the login path, which has the public half in SQLite and needs the raw point
// for the SSH request. No private material is involved.
// @param blob The SSH key blob.
function publicPoint(blob)
  if typeof(blob) != "bytes" then return _error("public key blob must be bytes") end if
  r = wire.reader(blob)
  algorithm = wire.readText(r)
  curve = wire.readText(r)
  point = wire.readString(r)
  if typeof(algorithm) != "string" or algorithm != ALGORITHM then return _error("public key is not " + ALGORITHM) end if
  if typeof(curve) != "string" or curve != "nistp256" then return _error("public key curve is not nistp256") end if
  if typeof(point) != "bytes" or len(point) != 65 or point[0] != 4 then return _error("public key point is malformed") end if
  buffer = bytes(64, 0)
  for i = 0 to 63
    buffer[i] = point[i + 1]
  end for
  return buffer
end function

// Wipes the pair's private key and leaves an empty buffer.
// @param key The setting name or key material.
function close(key)
  if key == void then return 0 end if
  if typeof(key.privateKey) == "bytes" then crypto.secureZero(key.privateKey) end if
  key.privateKey = bytes(32, 0)
  return 0
end function
