// Client key material for SSH authentication.
//
// v1 uses ECDSA P-256 only. The compiler's Ed25519 signer is a portable soft
// implementation, so it is not used for private keys (see docs/SPEC.md 12): a
// local observer could recover the key from timing. ECDSA P-256 is backed by the
// platform crypto provider.
package ssh.clientkey

import std.bytes as b
import std.crypto as crypto
import std.crypto.ecdsa_p256 as ecdsa
import std.encoding.base64 as base64
import std.string as strings
import ssh.wire as wire

const ERR = 435
const ALGORITHM = "ecdsa-sha2-nistp256"

struct KeyPair
  label,
  algorithm,
  privateKey,
  publicKey,
  publicBlob,
  comment
end struct

function _error(message)
  return error(ERR, "ssh.clientkey: " + message)
end function

function publicBlob(publicKey)
  if typeof(publicKey) != "bytes" or len(publicKey) != 64 then return _error("P-256 public key must be 64 bytes") end if
  return wire.text(ALGORITHM) + wire.text("nistp256") + wire.string(wire.byte(4) + publicKey)
end function

function fingerprint(blob)
  digest = crypto.sha256(blob)
  if typeof(digest) == "error" then return digest end if
  encoded = base64.toBase64(digest)
  while strings.endsWith(encoded, "=")
    encoded = strings.substr(encoded, 0, len(encoded) - 1)
  end while
  return "SHA256:" + encoded
end function

function generate(label, comment = "")
  if not ecdsa.supportedSigning() then return _error("this platform cannot generate P-256 keys") end if
  pair = ecdsa.generateKeyPair()
  if typeof(pair) == "error" then return pair end if
  blob = publicBlob(pair.publicKey)
  if typeof(blob) == "error" then return blob end if
  return KeyPair(label, ALGORITHM, pair.privateKey, pair.publicKey, blob, comment)
end function

// "ecdsa-sha2-nistp256 AAAA... comment" - the line that goes into
// authorized_keys. Public data only.
function openSshLine(key)
  encoded = base64.toBase64(key.publicBlob)
  line = key.algorithm + " " + encoded
  if key.comment != "" then line = line + " " + key.comment end if
  return line
end function

function descriptor(key)
  return key.label + " (" + key.algorithm + ", " + fingerprint(key.publicBlob) + ")"
end function

// Extracts the 64-byte P-256 point (X||Y) from a stored public blob. Used by
// the login path, which has the public half in SQLite and needs the raw point
// for the SSH request. No private material is involved.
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

function close(key)
  if key == void then return 0 end if
  if typeof(key.privateKey) == "bytes" then crypto.secureZero(key.privateKey) end if
  key.privateKey = bytes(32, 0)
  return 0
end function
