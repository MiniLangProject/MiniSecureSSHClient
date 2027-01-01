/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH private key import: OpenSSH, PuTTY PPK v2/v3, PKCS#1, SEC1, PKCS#8 and
// PKCS#12. Everything is parsed into the same KeyData shape; the caller stores
// it in the vault and wipes the temporary buffers.
package ssh.keyimport

import std.bytes as b
import std.crypto as crypto
import std.encoding.base64 as base64
import std.encoding.hex as hex
import std.string as strings
import crypto.keyformats as formats
import crypto.cngfile as cngfile
import crypto.der as der
import crypto.pem as pem
import crypto.pfx as pfx
import ssh.clientkey as clientkey
import ssh.keyfile as keyfile
import ssh.rsakey as rsakey
import ssh.wire as wire

// @internal
const MAX_FILE = 1048576

// @internal
function _error(code, message)
  return error(code, "keyimport: " + message)
end function

// @internal
function _startsWithBytes(data, prefix)
  if len(data) < len(prefix) then return false end if
  for i = 0 to len(prefix) - 1
    if data[i] != prefix[i] then return false end if
  end for
  return true
end function

// @internal
function _parseCount(text, limit = 4096)
  if typeof(text) != "string" or text == "" then return _error(keyfile.ERR_MALFORMED, "missing line count") end if
  value = 0
  raw = bytes(text)
  for each octet in raw
    if octet < 48 or octet > 57 then return _error(keyfile.ERR_MALFORMED, "invalid line count") end if
    value = value * 10 + (octet - 48)
    if value > limit then return _error(keyfile.ERR_MALFORMED, "line count is too large") end if
  end for
  return value
end function

// @internal
function _rawKey(label, key, format)
  blob = rsakey.publicBlob(key)
  if typeof(blob) == "error" then return blob end if
  encoded = rsakey.toDer(key)
  if typeof(encoded) == "error" then return encoded end if
  return keyfile.KeyData(keyfile.cleanLabel(label), "ssh-rsa", encoded, void, blob, keyfile.cleanLabel(label), format)
end function

// @internal
function _pkcs1(encoded, label, format)
  key = rsakey.fromDer(encoded)
  if typeof(key) == "error" then return key end if
  checked = rsakey.selfTest(key)
  if typeof(checked) == "error" then
    rsakey.wipe(key)
    return checked
  end if
  result = _rawKey(label, key, format)
  rsakey.wipe(key)
  return result
end function

// @internal
function _sec1(encoded, label, format, curveFromOuter = false)
  r = der.reader(encoded)
  if typeof(r) == "error" then return r end if
  body = der.sequence(r)
  if typeof(body) == "error" then return body end if
  version = der.integer(body)
  if typeof(version) == "error" then return version end if
  if len(version) != 1 or version[0] != 1 then return _error(keyfile.ERR_MALFORMED, "unsupported SEC1 version") end if
  privateKey = der.octetString(body)
  if typeof(privateKey) == "error" then return privateKey end if
  // A PKCS#8 EC key may keep the curve only in the algorithm identifier.
  curveOk = curveFromOuter
  point = bytes(0)
  while der.remaining(body) > 0
    // A call that yields an error value bubbles out of this function, so the
    // optional fields have to be probed with try().
    entry = try(der.context(body, 0))
    if typeof(entry) == "error" then
      entry = try(der.context(body, 1))
      if typeof(entry) == "error" then return _error(keyfile.ERR_MALFORMED, "unsupported SEC1 field") end if
      inner = der.reader(entry[1])
      if typeof(inner) == "error" then return inner end if
      point = der.bitString(inner)
      if typeof(point) == "error" then return point end if
    else
      inner = der.reader(entry[1])
      if typeof(inner) == "error" then return inner end if
      curve = der.oid(inner)
      if typeof(curve) == "error" then return curve end if
      if curve == "1.2.840.10045.3.1.7" then curveOk = true end if
    end if
  end while
  if not curveOk then return _error(keyfile.ERR_KEY_TYPE, "only the P-256 curve is supported") end if
  if len(point) != 65 or point[0] != 4 then return _error(keyfile.ERR_MALFORMED, "SEC1 key has no P-256 public point") end if
  rawPoint = bytes(64, 0)
  copyBytes(rawPoint, 0, point, 1, 64)
  blob = clientkey.publicBlob(rawPoint)
  if typeof(blob) == "error" then return blob end if
  return keyfile.ecdsaKey(keyfile.cleanLabel(label), privateKey, blob, keyfile.cleanLabel(label), format)
end function

// @internal
function _pkcs8(encoded, passphrase, label, format)
  r = der.reader(encoded)
  if typeof(r) == "error" then return r end if
  outer = der.sequence(r)
  if typeof(outer) == "error" then return outer end if
  version = der.integer(outer)
  if typeof(version) == "error" then return version end if
  if len(version) > 1 or len(version) == 1 and version[0] != 0 then return _error(keyfile.ERR_MALFORMED, "unsupported PKCS#8 version") end if
  algorithm = der.sequence(outer)
  if typeof(algorithm) == "error" then return algorithm end if
  algorithmId = der.oid(algorithm)
  if typeof(algorithmId) == "error" then return algorithmId end if
  keyOctets = der.octetString(outer)
  if typeof(keyOctets) == "error" then return keyOctets end if
  if algorithmId == "1.2.840.113549.1.1.1" then
    return _pkcs1(keyOctets, label, format)
  end if
  if algorithmId == "1.2.840.10045.2.1" then
    // The algorithm parameters hold the named curve OID; RSA carries NULL.
    curve = try(der.oid(algorithm))
    if typeof(curve) == "error" then return _error(keyfile.ERR_KEY_TYPE, "EC parameters are missing") end if
    if curve != "1.2.840.10045.3.1.7" then return _error(keyfile.ERR_KEY_TYPE, "only the P-256 curve is supported") end if
    return _sec1(keyOctets, label, format, true)
  end if
  return _error(keyfile.ERR_KEY_TYPE, "unsupported PKCS#8 key algorithm")
end function

// @internal
function _prfName(oidText)
  if oidText == "1.2.840.113549.2.7" then return "SHA1" end if
  if oidText == "1.2.840.113549.2.9" then return "SHA256" end if
  if oidText == "1.2.840.113549.2.10" then return "SHA384" end if
  if oidText == "1.2.840.113549.2.11" then return "SHA512" end if
  return ""
end function

// @internal
function _cipherLength(oidText)
  if oidText == "2.16.840.1.101.3.4.1.2" then return 16 end if
  if oidText == "2.16.840.1.101.3.4.1.22" then return 24 end if
  if oidText == "2.16.840.1.101.3.4.1.42" then return 32 end if
  return 0
end function

// @internal
function _unpad(data)
  if typeof(data) != "bytes" or len(data) == 0 or len(data) % 16 != 0 then return _error(keyfile.ERR_MALFORMED, "encrypted PKCS#8 payload is not block aligned") end if
  count = data[len(data) - 1]
  if count < 1 or count > 16 or count > len(data) then return _error(keyfile.ERR_PASSPHRASE_WRONG, "PKCS#7 padding is invalid") end if
  for i = len(data) - count to len(data) - 1
    if data[i] != count then return _error(keyfile.ERR_PASSPHRASE_WRONG, "PKCS#7 padding is invalid") end if
  end for
  return b.sub(data, 0, len(data) - count)
end function

// @internal
function _encryptedPkcs8(encoded, passphrase, format)
  if typeof(passphrase) != "string" or passphrase == "" then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "this key needs a passphrase") end if
  r = der.reader(encoded)
  if typeof(r) == "error" then return r end if
  outer = der.sequence(r)
  if typeof(outer) == "error" then return outer end if
  algorithm = der.sequence(outer)
  if typeof(algorithm) == "error" then return algorithm end if
  algorithmId = der.oid(algorithm)
  if typeof(algorithmId) == "error" then return algorithmId end if
  if algorithmId != "1.2.840.113549.1.5.13" then return _error(keyfile.ERR_ENCRYPTION, "only PKCS#8 PBES2 encryption is supported") end if
  parameters = der.sequence(algorithm)
  if typeof(parameters) == "error" then return parameters end if
  kdf = der.sequence(parameters)
  if typeof(kdf) == "error" then return kdf end if
  kdfId = der.oid(kdf)
  if typeof(kdfId) == "error" then return kdfId end if
  if kdfId != "1.2.840.113549.1.5.12" then return _error(keyfile.ERR_ENCRYPTION, "only PBKDF2 key derivation is supported") end if
  kdfParameters = der.sequence(kdf)
  if typeof(kdfParameters) == "error" then return kdfParameters end if
  salt = der.octetString(kdfParameters)
  if typeof(salt) == "error" then return salt end if
  iterationBytes = der.integer(kdfParameters)
  if typeof(iterationBytes) == "error" then return iterationBytes end if
  iterations = 0
  for each octet in iterationBytes
    iterations = (iterations << 8) | octet
  end for
  declaredLength = 0
  prf = "SHA1"
  while der.remaining(kdfParameters) > 0
    tag = der.peekTag(kdfParameters)
    if typeof(tag) == "error" then return tag end if
    if tag == der.TAG_INTEGER then
      lengthBytes = der.integer(kdfParameters)
      if typeof(lengthBytes) == "error" then return lengthBytes end if
      declaredLength = 0
      for each octet in lengthBytes
        declaredLength = (declaredLength << 8) | octet
      end for
    else
      prfId = der.sequence(kdfParameters)
      if typeof(prfId) == "error" then return prfId end if
      prfOid = der.oid(prfId)
      if typeof(prfOid) == "error" then return prfOid end if
      prf = _prfName(prfOid)
      if prf == "" then return _error(keyfile.ERR_ENCRYPTION, "unsupported PBKDF2 PRF") end if
      if der.remaining(prfId) > 0 then
        skipped = der.read(prfId)
        if typeof(skipped) == "error" then return skipped end if
      end if
    end if
  end while
  scheme = der.sequence(parameters)
  if typeof(scheme) == "error" then return scheme end if
  schemeId = der.oid(scheme)
  if typeof(schemeId) == "error" then return schemeId end if
  keyLength = _cipherLength(schemeId)
  if keyLength == 0 then return _error(keyfile.ERR_ENCRYPTION, "only AES-CBC is supported for PKCS#8") end if
  if declaredLength != 0 and declaredLength != keyLength then return _error(keyfile.ERR_MALFORMED, "PKCS#8 key length does not match the cipher") end if
  iv = der.octetString(scheme)
  if typeof(iv) == "error" then return iv end if
  if len(iv) != 16 then return _error(keyfile.ERR_MALFORMED, "PKCS#8 IV is invalid") end if
  encrypted = der.octetString(outer)
  if typeof(encrypted) == "error" then return encrypted end if
  derived = cngfile.pbkdf2(prf, bytes(passphrase), salt, iterations, keyLength)
  if typeof(derived) == "error" then return derived end if
  padded = cngfile.aesCbc(false, derived, iv, encrypted)
  crypto.secureZero(derived)
  if typeof(padded) == "error" then return _error(keyfile.ERR_PASSPHRASE_WRONG, "PKCS#8 decryption failed") end if
  plain = _unpad(padded)
  crypto.secureZero(padded)
  if typeof(plain) == "error" then return plain end if
  result = _pkcs8(plain, "", "", format)
  crypto.secureZero(plain)
  return result
end function

// @internal
function _openssh(encoded, passphrase)
  magic = bytes("openssh-key-v1") + bytes(1, 0)
  if not _startsWithBytes(encoded, magic) then return _error(keyfile.ERR_MALFORMED, "OpenSSH magic is missing") end if
  payload = b.sub(encoded, len(magic), len(encoded) - len(magic))
  r = wire.reader(payload)
  if typeof(r) == "error" then return r end if
  cipher = wire.readText(r)
  if typeof(cipher) != "string" then return _error(keyfile.ERR_MALFORMED, "OpenSSH cipher name is malformed") end if
  kdf = wire.readText(r)
  if typeof(kdf) != "string" then return _error(keyfile.ERR_MALFORMED, "OpenSSH KDF name is malformed") end if
  options = wire.readString(r)
  if typeof(options) == "error" then return options end if
  count = wire.readU32(r)
  if typeof(count) == "error" then return count end if
  encrypted = cipher != "none"
  if encrypted then
    if cipher != "aes256-ctr" or kdf != "bcrypt" then return _error(keyfile.ERR_ENCRYPTION, "Unsupported OpenSSH cipher or KDF") end if
  else if kdf != "none" or len(options) != 0 then
    return _error(keyfile.ERR_MALFORMED, "Unexpected OpenSSH KDF options")
  end if
  if count != 1 then return _error(keyfile.ERR_MALFORMED, "OpenSSH file must contain exactly one key") end if
  publicBlob = wire.readString(r)
  if typeof(publicBlob) == "error" then return publicBlob end if
  section = wire.readString(r)
  if typeof(section) == "error" then return section end if
  if wire.remaining(r) != 0 then return _error(keyfile.ERR_MALFORMED, "trailing data in OpenSSH key") end if
  blockSize = 8
  if encrypted then blockSize = 16 end if
  if len(section) < 16 or len(section) % blockSize != 0 then return _error(keyfile.ERR_MALFORMED, "Invalid OpenSSH section length") end if
  if encrypted then
    spec = wire.reader(options)
    salt = wire.readString(spec)
    rounds = wire.readU32(spec)
    if wire.remaining(spec) != 0 then return _error(keyfile.ERR_MALFORMED, "Trailing bcrypt options") end if
    if passphrase == "" then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "OpenSSH key needs a passphrase") end if
    section = formats.openSshCtr(passphrase, salt, rounds, section)
  end if
  result = try(_openPrivate(section, publicBlob, encrypted, blockSize))
  crypto.secureZero(section)
  return result
end function

// @internal
function _openComment(pr, blockSize)
  comment = wire.readText(pr)
  if wire.remaining(pr) > blockSize then return _error(keyfile.ERR_MALFORMED, "Excess OpenSSH padding") end if
  pad = 1
  while wire.remaining(pr) > 0
    if wire.readByte(pr) != pad then return _error(keyfile.ERR_MALFORMED, "Invalid OpenSSH padding") end if
    pad = pad + 1
  end while
  return keyfile.cleanLabel(comment)
end function

// @internal
function _openPrivate(section, publicBlob, encrypted, blockSize)
  pr = wire.reader(section)
  if typeof(pr) == "error" then return pr end if
  check1 = wire.readU32(pr)
  if typeof(check1) == "error" then return check1 end if
  check2 = wire.readU32(pr)
  if typeof(check2) == "error" then return check2 end if
  if check1 != check2 and encrypted then return _error(keyfile.ERR_PASSPHRASE_WRONG, "OpenSSH passphrase or check value is invalid") end if
  if check1 != check2 then return _error(keyfile.ERR_MALFORMED, "OpenSSH check values differ") end if
  algorithm = wire.readText(pr)
  if typeof(algorithm) != "string" then return _error(keyfile.ERR_MALFORMED, "OpenSSH key type is malformed") end if
  if algorithm == "ssh-ed25519" then
    point = wire.readString(pr)
    if len(point) != 32 or not b.equals(publicBlob, wire.text(algorithm) + wire.string(point)) then return _error(keyfile.ERR_MALFORMED, "Inconsistent Ed25519 public key") end if
    privatePair = wire.readString(pr)
    label = try(_openComment(pr, blockSize))
    if typeof(label) == "error" or len(privatePair) != 64 or not b.equals(point, b.sub(privatePair, 32, 32)) then
      crypto.secureZero(privatePair)
      return _error(keyfile.ERR_MALFORMED, "Invalid Ed25519 private section")
    end if
    seed = b.sub(privatePair, 0, 32)
    crypto.secureZero(privatePair)
    return keyfile.edKey(label, seed, publicBlob, "openssh")
  end if
  if algorithm == "ssh-rsa" then
    n = wire.mpintBytes(pr)
    if typeof(n) == "error" then return n end if
    e = wire.mpintBytes(pr)
    if typeof(e) == "error" then return e end if
    d = wire.mpintBytes(pr)
    if typeof(d) == "error" then return d end if
    iqmp = wire.mpintBytes(pr)
    if typeof(iqmp) == "error" then return iqmp end if
    p = wire.mpintBytes(pr)
    if typeof(p) == "error" then return p end if
    q = wire.mpintBytes(pr)
    if typeof(q) == "error" then return q end if
    key = rsakey.fromComponents(n, e, d, p, q, iqmp)
    if typeof(key) == "error" then return key end if
    derived = rsakey.publicBlob(key)
    if typeof(derived) == "error" then
      rsakey.wipe(key)
      return derived
    end if
    if not b.equals(derived, publicBlob) then
      rsakey.wipe(key)
      return _error(keyfile.ERR_MALFORMED, "OpenSSH public key does not match the private key")
    end if
#if TARGET_OS == "windows"
    checked = try(rsakey.selfTest(key))
    if checked != true then
      rsakey.wipe(key)
      return _error(keyfile.ERR_MALFORMED, "RSA identity check failed")
    end if
#endif
    comment = try(_openComment(pr, blockSize))
    if typeof(comment) == "error" then
      rsakey.wipe(key)
      return comment
    end if
    encoded2 = rsakey.toDer(key)
    rsakey.wipe(key)
    if typeof(encoded2) == "error" then return encoded2 end if
    label = keyfile.cleanLabel(comment)
    return keyfile.KeyData(label, "ssh-rsa", encoded2, void, publicBlob, label, "openssh")
  end if
  if algorithm == "ecdsa-sha2-nistp256" then
    curve = wire.readText(pr)
    if typeof(curve) != "string" or curve != "nistp256" then return _error(keyfile.ERR_KEY_TYPE, "only the P-256 curve is supported") end if
    point = wire.readString(pr)
    if typeof(point) != "bytes" or len(point) != 65 or point[0] != 4 then return _error(keyfile.ERR_MALFORMED, "OpenSSH public point is malformed") end if
    scalar = wire.mpintBytes(pr)
    if typeof(scalar) == "error" then return scalar end if
    if not b.equals(publicBlob, wire.text(algorithm) + wire.text(curve) + wire.string(point)) then return _error(keyfile.ERR_MALFORMED, "Inconsistent P-256 point") end if
    label = _openComment(pr, blockSize)
    result = try(keyfile.ecdsaKey(label, scalar, publicBlob, label, "openssh"))
    crypto.secureZero(scalar)
    return result
  end if
  return _error(keyfile.ERR_KEY_TYPE, "Supported SSH keys are RSA, ECDSA P-256 and Ed25519")
end function

// @internal
function _field(line, name)
  prefix = name + ": "
  if not strings.startsWith(line, prefix) then return void end if
  return strings.trim(strings.substr(line, len(prefix), len(line) - len(prefix)))
end function

// @internal
function _joined(lines, start, count)
  encoded = ""
  for i = start to start + count - 1
    if i >= len(lines) then return _error(keyfile.ERR_MALFORMED, "PPK base64 lines are truncated") end if
    encoded = encoded + strings.trim(lines[i])
  end for
  decoded = base64.fromBase64(encoded)
  if typeof(decoded) != "bytes" then return _error(keyfile.ERR_MALFORMED, "PPK base64 is invalid") end if
  return decoded
end function

// @internal
function _ppkMac(algorithm, encryption, comment, publicBlob, privateStored, passphrase)
  macKey = cngfile.sha1(bytes("putty-private-key-file-mac-key") + bytes(passphrase))
  if typeof(macKey) == "error" then return macKey end if
  data = wire.string(algorithm) + wire.string(encryption) + wire.string(comment) + wire.string(publicBlob) + wire.string(privateStored)
  result = cngfile.hmacSha1(macKey, data)
  crypto.secureZero(data)
  crypto.secureZero(macKey)
  return result
end function

// @internal
function _ppkDecrypt(privateBlob, passphrase)
  seed = bytes(passphrase)
  first = cngfile.sha1(wire.u32(0) + seed)
  if typeof(first) == "error" then return first end if
  second = cngfile.sha1(wire.u32(1) + seed)
  if typeof(second) == "error" then return second end if
  material = first + second
  key = b.sub(material, 0, 32)
  crypto.secureZero(seed)
  plain = cngfile.aesCbc(false, key, bytes(16, 0), privateBlob)
  crypto.secureZero(key)
  crypto.secureZero(material)
  crypto.secureZero(first)
  crypto.secureZero(second)
  return plain
end function

// @internal
function _ppk(data, passphrase)
  text = b.decodeUtf8OrError(data)
  if typeof(text) != "string" then return _error(keyfile.ERR_FORMAT, "PPK file is not text") end if
  text = strings.replaceAll(text, "\r\n", "\n")
  text = strings.replaceAll(text, "\r", "\n")
  lines = strings.split(text, "\n")
  if len(lines) < 8 then return _error(keyfile.ERR_MALFORMED, "PPK file is too short") end if
  index = 0
  while index < len(lines) and strings.trim(lines[index]) == ""
    index = index + 1
  end while
  if index >= len(lines) then return _error(keyfile.ERR_MALFORMED, "PPK header is missing") end if
  first = strings.trim(lines[index])
  prefix = "PuTTY-User-Key-File-"
  if not strings.startsWith(first, prefix) then return _error(keyfile.ERR_FORMAT, "not a PuTTY key file") end if
  colon = strings.indexOf(first, ":", 0)
  if colon < 0 then return _error(keyfile.ERR_MALFORMED, "PPK header has no value") end if
  version = strings.trim(strings.substr(first, len(prefix), colon - len(prefix)))
  algorithm = strings.trim(strings.substr(first, colon + 1, len(first) - colon - 1))
  if version != "3" and version != "2" then return _error(keyfile.ERR_ENCRYPTION, "Expected PPK v2 or v3") end if
  index = index + 1
  if index + 2 >= len(lines) then return _error(keyfile.ERR_MALFORMED, "Missing PPK header") end if
  encryption = _field(lines[index], "Encryption")
  if encryption != "none" and encryption != "aes256-cbc" then return _error(keyfile.ERR_ENCRYPTION, "Unsupported PPK encryption") end if
  if not strings.startsWith(lines[index + 1], "Comment: ") then return _error(keyfile.ERR_MALFORMED, "Missing PPK comment") end if
  comment = strings.substr(lines[index + 1], 9, len(lines[index + 1]) - 9)
  publicCount = _parseCount(_field(lines[index + 2], "Public-Lines"))
  if publicCount < 1 then return _error(keyfile.ERR_MALFORMED, "Missing public key") end if
  publicBlob = _joined(lines, index + 3, publicCount)
  index = index + 3 + publicCount
  expected = void
  memory = 0
  lanes = 0
  passes = 0
  variant = ""
  salt = bytes(0)
  encrypted = encryption == "aes256-cbc"
  if version == "3" and encrypted then
    if index + 4 >= len(lines) then return _error(keyfile.ERR_MALFORMED, "Missing Argon2 options") end if
    variant = _field(lines[index], "Key-Derivation")
    memory = _parseCount(_field(lines[index + 1], "Argon2-Memory"), 262144)
    passes = _parseCount(_field(lines[index + 2], "Argon2-Passes"), 128)
    lanes = _parseCount(_field(lines[index + 3], "Argon2-Parallelism"), 16)
    saltText = _field(lines[index + 4], "Argon2-Salt")
    if typeof(saltText) != "string" or len(saltText) < 16 or len(saltText) > 128 or not hex.isValid(saltText) then return _error(keyfile.ERR_MALFORMED, "Invalid Argon2 salt") end if
    salt = hex.decode(saltText)
    index = index + 5
  end if
  if index >= len(lines) then return _error(keyfile.ERR_MALFORMED, "Missing private section") end if
  privateCount = _parseCount(_field(lines[index], "Private-Lines"))
  if privateCount < 1 or index + 1 + privateCount >= len(lines) then return _error(keyfile.ERR_MALFORMED, "Truncated PPK private section") end if
  privateWire = _joined(lines, index + 1, privateCount)
  index = index + 1 + privateCount
  macText = _field(lines[index], "Private-MAC")
  if typeof(macText) != "string" or not hex.isValid(macText) then return _error(keyfile.ERR_MALFORMED, "Invalid PPK MAC") end if
  actual = hex.decode(macText)
  if (version == "3" and len(actual) != 32) or (version == "2" and len(actual) != 20) then return _error(keyfile.ERR_MALFORMED, "Invalid PPK MAC length") end if
  index = index + 1
  while index < len(lines)
    if strings.trim(lines[index]) != "" then return _error(keyfile.ERR_MALFORMED, "Trailing PPK data") end if
    index = index + 1
  end while
  if encrypted and len(privateWire) % 16 != 0 then return _error(keyfile.ERR_MALFORMED, "PPK section is not block aligned") end if
  if encrypted and passphrase == "" then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "This PPK key needs a passphrase") end if
  if not encrypted then passphrase = "" end if
  privatePlain = privateWire
  if version == "3" then
    macKey = bytes(0)
    if encrypted then
      material = formats.ppkMaterial(passphrase, salt, memory, passes, lanes, variant)
      privatePlain = try(formats.ppkCbc(material, privateWire, false))
      macKey = b.sub(material, 48, 32)
      crypto.secureZero(material)
      if typeof(privatePlain) == "error" then
        crypto.secureZero(macKey)
        return privatePlain
      end if
    end if
    macData = wire.string(algorithm) + wire.string(encryption) + wire.string(comment) + wire.string(publicBlob) + wire.string(privatePlain)
    expected = try(crypto.hmacSha256(macKey, macData))
    crypto.secureZero(macKey)
    crypto.secureZero(macData)
  else
    if encrypted then privatePlain = _ppkDecrypt(privateWire, passphrase) end if
    expected = try(_ppkMac(algorithm, encryption, comment, publicBlob, privatePlain, passphrase))
    // Earlier client versions authenticated the v2 ciphertext. Keep those
    // exports readable, still requiring a full MAC match before parsing.
    if encrypted and typeof(expected) == "bytes" and not crypto.constantTimeEquals(expected, actual) then
      expected = try(_ppkMac(algorithm, encryption, comment, publicBlob, privateWire, passphrase))
    end if
  end if
  if typeof(expected) == "error" or not crypto.constantTimeEquals(expected, actual) then
    crypto.secureZero(privatePlain)
    if encrypted then return _error(keyfile.ERR_PASSPHRASE_WRONG, "PPK passphrase or MAC is invalid") end if
    return _error(keyfile.ERR_MALFORMED, "PPK MAC does not match")
  end if
  result = try(_ppkPrivate(algorithm, publicBlob, privatePlain, comment, encrypted))
  crypto.secureZero(privatePlain)
  return result
end function

// @internal
function _ppkPrivate(algorithm, publicBlob, privatePlain, comment, encrypted)
  if algorithm == "ssh-ed25519" then
    pr = wire.reader(privatePlain)
    seed = wire.readString(pr)
    if (not encrypted and wire.remaining(pr) != 0) or wire.remaining(pr) >= 16 then
      crypto.secureZero(seed)
      return _error(keyfile.ERR_MALFORMED, "Invalid Ed25519 padding")
    end if
    return keyfile.edKey(keyfile.cleanLabel(comment), seed, publicBlob, "ppk")
  end if
  if algorithm == "ssh-rsa" then
    parts = rsakey.publicParts(publicBlob)
    if typeof(parts) == "error" then return parts end if
    pr = wire.reader(privatePlain)
    if typeof(pr) == "error" then return pr end if
    d = wire.mpintBytes(pr)
    if typeof(d) == "error" then return d end if
    p = wire.mpintBytes(pr)
    if typeof(p) == "error" then return p end if
    q = wire.mpintBytes(pr)
    if typeof(q) == "error" then return q end if
    qinv = wire.mpintBytes(pr)
    if typeof(qinv) == "error" then return qinv end if
    key = rsakey.fromComponents(parts[0], parts[1], d, p, q, qinv)
    if typeof(key) == "error" then return key end if
    checked = rsakey.selfTest(key)
    if typeof(checked) == "error" then
      rsakey.wipe(key)
      return checked
    end if
    encoded = rsakey.toDer(key)
    rsakey.wipe(key)
    if typeof(encoded) == "error" then return encoded end if
    label = keyfile.cleanLabel(comment)
    return keyfile.KeyData(label, "ssh-rsa", encoded, void, publicBlob, label, "ppk")
  end if
  if algorithm == "ecdsa-sha2-nistp256" then
    pr = wire.reader(privatePlain)
    if typeof(pr) == "error" then return pr end if
    d = wire.mpintBytes(pr)
    if typeof(d) == "error" then return d end if
    result = try(keyfile.ecdsaKey(keyfile.cleanLabel(comment), d, publicBlob, keyfile.cleanLabel(comment), "ppk"))
    crypto.secureZero(d)
    return result
  end if
  return _error(keyfile.ERR_KEY_TYPE, "Supported SSH keys are RSA, ECDSA P-256 and Ed25519")
end function

// @internal
function _pem(data, passphrase)
  text = b.decodeUtf8OrError(data)
  if typeof(text) != "string" then return _error(keyfile.ERR_FORMAT, "PEM file is not text") end if
  block = pem.parse(text)
  if typeof(block) == "error" then return block end if
  if pem.legacyEncrypted(block) then
    return _error(keyfile.ERR_ENCRYPTION, "legacy encrypted PEM (Proc-Type) is not supported; convert it to PKCS#8 or PPK v2")
  end if
  if block.label == "OPENSSH PRIVATE KEY" then return _openssh(block.body, passphrase) end if
  if block.label == "RSA PRIVATE KEY" then return _pkcs1(block.body, "", "pkcs1") end if
  if block.label == "PRIVATE KEY" then return _pkcs8(block.body, "", "", "pkcs8") end if
  if block.label == "ENCRYPTED PRIVATE KEY" then return _encryptedPkcs8(block.body, passphrase, "pkcs8") end if
  if block.label == "EC PRIVATE KEY" then return _sec1(block.body, "", "sec1") end if
  return _error(keyfile.ERR_FORMAT, "unsupported PEM block " + block.label)
end function

// Detects the container format of a key file.
// @param data File content.
function detect(data)
  if typeof(data) != "bytes" or len(data) == 0 then return _error(keyfile.ERR_FORMAT, "file is empty") end if
  if len(data) > MAX_FILE then return _error(keyfile.ERR_TOO_LARGE, "key file is larger than 1 MiB") end if
  if _startsWithBytes(data, bytes("PuTTY-User-Key-File-")) then return "ppk" end if
  if data[0] == 0x30 and pfx.isPfx(data) then return "pfx" end if
  text = b.decodeUtf8OrError(data)
  if typeof(text) == "string" and strings.contains(text, "-----BEGIN ") then return "pem" end if
  if data[0] == 0x30 then return "der" end if
  return _error(keyfile.ERR_FORMAT, "unrecognized key file format")
end function

// Parses a key file into KeyData. The passphrase may be empty for unencrypted
// files; encrypted files return ERR_PASSPHRASE_REQUIRED.
// @param data File content.
// @param passphrase Passphrase, empty when none.
function parse(data, passphrase = "")
  if typeof(passphrase) != "string" then return _error(keyfile.ERR_FORMAT, "passphrase must be text") end if
  format = detect(data)
  if typeof(format) == "error" then return format end if
  if format == "ppk" then return _ppk(data, passphrase) end if
  if format == "pem" then return _pem(data, passphrase) end if
  if format == "pfx" then
    imported = pfx.importKey(data, passphrase)
    if typeof(imported) == "error" then return imported end if
    return _fromPfx(imported)
  end if
  if format == "der" then
    probe = der.reader(data)
    if typeof(probe) == "error" then return probe end if
    outer = der.sequence(probe)
    if typeof(outer) == "error" then return _error(keyfile.ERR_FORMAT, "DER file is not a PKCS#8 key") end if
    firstTag = der.peekTag(outer)
    if typeof(firstTag) == "error" then return firstTag end if
    if firstTag == der.TAG_INTEGER then return _pkcs8(data, "", "", "pkcs8") end if
    if firstTag == der.TAG_SEQUENCE then return _encryptedPkcs8(data, passphrase, "pkcs8") end if
    return _error(keyfile.ERR_FORMAT, "DER file is not a PKCS#8 key")
  end if
  return _error(keyfile.ERR_FORMAT, "unrecognized key file format")
end function

// @internal
function _fromPfx(imported)
  if imported[0] == "pkcs8" then return _pkcs8(imported[1], "", "", "pfx") end if
  return _pkcs1(imported[1], "", "pfx")
end function
