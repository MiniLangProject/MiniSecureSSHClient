/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Shared types and constants for SSH key file import and export.
package ssh.keyfile

import std.bytes as b
import std.crypto as crypto
import std.crypto.ecdsa_p256 as ecdsa
import std.string as strings
import crypto.keyformats as formats
import ssh.clientkey as clientkey
import ssh.wire as wire

// File format could not be recognized.
const ERR_FORMAT = 4903
// File is structurally invalid or truncated.
const ERR_MALFORMED = 4904
// The passphrase is required before the key can be read.
const ERR_PASSPHRASE_REQUIRED = 4901
// The passphrase did not decrypt the key.
const ERR_PASSPHRASE_WRONG = 4902
// The encryption variant needs a primitive this build does not provide.
const ERR_ENCRYPTION = 4905
// The container has no exportable private key.
const ERR_NOT_EXPORTABLE = 4906
// The key type cannot be used for SSH login by this build.
const ERR_KEY_TYPE = 4907
// The file is larger than the importer accepts.
const ERR_TOO_LARGE = 4908

// One imported or exported private key.
struct KeyData
  // Suggested or stored label.
  label,
  // SSH algorithm name, ecdsa-sha2-nistp256, ssh-ed25519 or ssh-rsa.
  algorithm,
  // ECDSA scalar, Ed25519 seed or RSA PKCS#1 DER.
  privateKey,
  // ECDSA point X||Y or Ed25519 public key, void for RSA.
  publicKey,
  // OpenSSH public key blob.
  publicBlob,
  // Comment from the file, may be empty.
  comment,
  // Source or target format name.
  format
end struct

// @internal
function _error(code, message)
  return error(code, "keyfile: " + message)
end function

// Left-pads a P-256 scalar to 32 bytes and rejects a zero value.
// @param raw Big-endian scalar.
function scalar(raw)
  if typeof(raw) != "bytes" or len(raw) == 0 or len(raw) > 32 then return _error(ERR_MALFORMED, "invalid P-256 scalar") end if
  output = bytes(32, 0)
  copyBytes(output, 32 - len(raw), raw, 0, len(raw))
  nonzero = false
  for i = 0 to 31
    if output[i] != 0 then nonzero = true end if
  end for
  if not nonzero then
    crypto.secureZero(output)
    return _error(ERR_MALFORMED, "P-256 scalar is zero")
  end if
  return output
end function

// Splits an OpenSSH ECDSA public blob into curve name, point and blob.
// @param blob OpenSSH public key blob.
function ecPublicParts(blob)
  if typeof(blob) != "bytes" then return _error(ERR_MALFORMED, "public blob must be bytes") end if
  r = wire.reader(blob)
  if typeof(r) == "error" then return r end if
  algorithm = wire.readText(r)
  if typeof(algorithm) != "string" or algorithm != "ecdsa-sha2-nistp256" then return _error(ERR_KEY_TYPE, "public key is not ecdsa-sha2-nistp256") end if
  curve = wire.readText(r)
  if typeof(curve) != "string" or curve != "nistp256" then return _error(ERR_KEY_TYPE, "only the nistp256 curve is supported") end if
  encoded = wire.readString(r)
  if typeof(encoded) != "bytes" or len(encoded) != 65 or encoded[0] != 4 then return _error(ERR_MALFORMED, "P-256 point is malformed") end if
  if wire.remaining(r) != 0 then return _error(ERR_MALFORMED, "trailing data in public key") end if
  point = bytes(64, 0)
  copyBytes(point, 0, encoded, 1, 64)
  return [point, clientkey.publicBlob(point)]
end function

// Builds the KeyData for an ECDSA P-256 key.
// @param label Suggested label.
// @param rawScalar Big-endian private scalar.
// @param blob OpenSSH public key blob.
// @param comment Key comment.
// @param format Source format name.
function ecdsaKey(label, rawScalar, blob, comment, format)
  parts = ecPublicParts(blob)
  if typeof(parts) == "error" then return parts end if
  privateKey = scalar(rawScalar)
  if typeof(privateKey) == "error" then return privateKey end if
  derived = clientkey.publicBlob(parts[0])
  if typeof(derived) == "error" then
    crypto.secureZero(privateKey)
    return derived
  end if
  // A repeated public point alone cannot establish that the private
  // scalar from an OpenSSH section belongs to the advertised identity.
  probe = bytes("MiniSecureSSHClient P-256 import check")
  signature = try(ecdsa.sign(privateKey, parts[0], probe))
  valid = false
  if typeof(signature) == "bytes" then
    valid = try(ecdsa.verify(parts[0], probe, signature))
    crypto.secureZero(signature)
  end if
  if valid != true or not b.equals(derived, blob) then
    crypto.secureZero(privateKey)
    return _error(ERR_MALFORMED, "public key does not match the private scalar")
  end if
  return KeyData(label, "ecdsa-sha2-nistp256", privateKey, parts[0], blob, comment, format)
end function

// Build an Ed25519 key only if the seed reproduces the advertised public blob.
// Returns a validated Ed25519 identity.
// @param label Clean display label from the key file.
// @param seed Raw private seed, transferred to the result on success.
// @param blob Advertised SSH public key blob.
// @param format Container name for the import result.
function edKey(label, seed, blob, format)
  point = try(formats.publicEd(seed))
  if typeof(point) == "error" or not b.equals(blob, wire.text("ssh-ed25519") + wire.string(point)) then
    if typeof(seed) == "bytes" then crypto.secureZero(seed) end if
    return _error(ERR_MALFORMED, "Ed25519 public key does not match the seed")
  end if
  return KeyData(label, "ssh-ed25519", seed, point, blob, label, format)
end function

// Wipes private material of an imported key.
// @param key Imported key.
function close(key)
  if key == void then return 0 end if
  if typeof(key.privateKey) == "bytes" then crypto.secureZero(key.privateKey) end if
  if typeof(key.publicKey) == "bytes" then crypto.secureZero(key.publicKey) end if
  key.privateKey = bytes(0)
  key.publicKey = void
  return 0
end function

// Normalizes a user-visible label: trims, drops control characters, collapses
// runs of blanks and limits the result to 80 characters.
// @param text Raw label or comment.
function cleanLabel(text)
  if typeof(text) != "string" then return "" end if
  raw = bytes(text)
  kept = []
  lastSpace = false
  for each octet in raw
    value = octet
    if value == 9 or value == 10 or value == 13 then value = 32 end if
    if value < 32 or value == 127 then continue end if
    if value == 32 then
      if lastSpace then continue end if
      lastSpace = true
    else
      lastSpace = false
    end if
    kept = kept + [value]
  end for
  output = bytes(len(kept), 0)
  if len(kept) > 0 then
    for i = 0 to len(kept) - 1
      output[i] = kept[i]
    end for
  end if
  label = strings.trim(b.decodeUtf8(output))
  if len(label) > 80 then label = strings.substr(label, 0, 80) end if
  return strings.trim(label)
end function
