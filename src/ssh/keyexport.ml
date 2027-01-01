/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH private key export: OpenSSH, PuTTY PPK v2/v3 (plain or
// aes256-cbc) and PKCS#8 PEM (plain or PBES2/AES-256-CBC). The caller decides
// the file name after an explicit confirmation; nothing is written here.
package ssh.keyexport

import std.bytes as b
import std.crypto as crypto
import std.encoding.base64 as base64
import std.encoding.hex as hex
import std.string as strings
import crypto.keyformats as formats
import crypto.cngfile as cngfile
import crypto.der as der
import crypto.pem as pem
import ssh.clientkey as clientkey
import ssh.keyfile as keyfile
import ssh.rsakey as rsakey
import ssh.wire as wire

// @internal
const OID_RSA = "1.2.840.113549.1.1.1"
// @internal
const OID_EC = "1.2.840.10045.2.1"
// @internal
const OID_P256 = "1.2.840.10045.3.1.7"
// @internal
const OID_PBES2 = "1.2.840.113549.1.5.13"
// @internal
const OID_PBKDF2 = "1.2.840.113549.1.5.12"
// @internal
const OID_HMAC_SHA256 = "1.2.840.113549.2.9"
// @internal
const OID_AES256_CBC = "2.16.840.1.101.3.4.1.42"
// @internal
const PBKDF2_ITERATIONS = 600000
// @internal
const MIN_PASSPHRASE = 8

// @internal
function _error(code, message)
  return error(code, "keyexport: " + message)
end function

// @internal
function _rsa(key)
  if key.algorithm != "ssh-rsa" then return _error(keyfile.ERR_KEY_TYPE, "the key is not an RSA key") end if
  parsed = rsakey.fromDer(key.privateKey)
  if typeof(parsed) == "error" then return parsed end if
  return parsed
end function

// @internal
function _ecData(key)
  if key.algorithm != "ecdsa-sha2-nistp256" then return _error(keyfile.ERR_KEY_TYPE, "the key is not an ECDSA P-256 key") end if
  if typeof(key.privateKey) != "bytes" or len(key.privateKey) != 32 then return _error(keyfile.ERR_MALFORMED, "the ECDSA key has no 32 byte scalar") end if
  if typeof(key.publicKey) != "bytes" or len(key.publicKey) != 64 then return _error(keyfile.ERR_MALFORMED, "the ECDSA key has no public point") end if
  return true
end function

// @internal
function _padded(data)
  extra = 16 - (len(data) % 16)
  output = bytes(len(data) + extra, extra)
  copyBytes(output, 0, data, 0, len(data))
  return output
end function

// @internal
function _p256Point(key)
  checked = _ecData(key)
  if typeof(checked) == "error" then return checked end if
  return bytes(1, 4) + key.publicKey
end function

// @internal
function _sec1(key)
  checked = _ecData(key)
  if typeof(checked) == "error" then return checked end if
  body = der.writeInteger(bytes(1, 1)) + der.writeOctetString(key.privateKey) +
    der.writeContext(0, der.oidEncode(OID_P256)) +
    der.writeContext(1, der.writeBitString(_p256Point(key)))
  return der.writeSequence(body)
end function

// @internal
function _pkcs8Body(key)
  if key.algorithm == "ssh-rsa" then
    rsaKey = _rsa(key)
    if typeof(rsaKey) == "error" then return rsaKey end if
    encoded = rsakey.toDer(rsaKey)
    rsakey.wipe(rsaKey)
    if typeof(encoded) == "error" then return encoded end if
    algorithm = der.writeSequence(der.oidEncode(OID_RSA) + der.writeNull())
    return der.writeSequence(der.writeInteger(bytes(1, 0)) + algorithm + der.writeOctetString(encoded))
  end if
  if key.algorithm == "ecdsa-sha2-nistp256" then
    algorithm = der.writeSequence(der.oidEncode(OID_EC) + der.oidEncode(OID_P256))
    return der.writeSequence(der.writeInteger(bytes(1, 0)) + algorithm + der.writeOctetString(_sec1(key)))
  end if
  return _error(keyfile.ERR_KEY_TYPE, "unsupported key type " + key.algorithm)
end function

// @internal
function _encryptPkcs8(encoded, passphrase)
  if passphrase == "" then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "an empty passphrase is not allowed") end if
  if len(passphrase) < MIN_PASSPHRASE then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "the passphrase is too short") end if
  salt = crypto.secureRandom(16)
  if typeof(salt) != "bytes" then return salt end if
  iv = crypto.secureRandom(16)
  if typeof(iv) != "bytes" then return iv end if
  key = cngfile.pbkdf2("SHA256", bytes(passphrase), salt, PBKDF2_ITERATIONS, 32)
  if typeof(key) == "error" then return key end if
  cipher = cngfile.aesCbc(true, key, iv, _padded(encoded))
  crypto.secureZero(key)
  if typeof(cipher) == "error" then return cipher end if
  kdf = der.writeSequence(der.oidEncode(OID_PBKDF2) + der.writeSequence(
    der.writeOctetString(salt) + der.writeInteger(_smallInt(PBKDF2_ITERATIONS)) +
    der.writeInteger(bytes(1, 32)) + der.writeSequence(der.oidEncode(OID_HMAC_SHA256) + der.writeNull())))
  scheme = der.writeSequence(der.oidEncode(OID_AES256_CBC) + der.writeOctetString(iv))
  body = der.writeSequence(der.oidEncode(OID_PBES2) + der.writeSequence(kdf + scheme)) + der.writeOctetString(cipher)
  return der.writeSequence(body)
end function

// @internal
function _smallInt(value)
  if typeof(value) != "int" or value < 1 then return _error(keyfile.ERR_MALFORMED, "invalid integer value") end if
  output = bytes(4, 0)
  output[0] = (value >> 24) & 0xFF
  output[1] = (value >> 16) & 0xFF
  output[2] = (value >> 8) & 0xFF
  output[3] = value & 0xFF
  start = 0
  while start < 3 and output[start] == 0
    start = start + 1
  end while
  return b.sub(output, start, 4 - start)
end function

// @internal
function _base64Lines(data)
  encoded = base64.toBase64(data)
  if typeof(encoded) != "string" then return _error(keyfile.ERR_MALFORMED, "base64 encoding failed") end if
  text = ""
  offset = 0
  while offset < len(encoded)
    count = 64
    if offset + count > len(encoded) then count = len(encoded) - offset end if
    text = text + strings.substr(encoded, offset, count) + "\n"
    offset = offset + 64
  end while
  return text
end function

// Renders the OpenSSH public key line, e.g. "ssh-rsa AAAA... comment".
// @param key Imported or stored key.
// @param comment Optional comment.
function publicLine(key, comment = "")
  if typeof(key.publicBlob) != "bytes" or len(key.publicBlob) == 0 then return _error(keyfile.ERR_MALFORMED, "the key has no public blob") end if
  encoded = base64.toBase64(key.publicBlob)
  if typeof(encoded) != "string" then return _error(keyfile.ERR_MALFORMED, "base64 encoding failed") end if
  line = key.algorithm + " " + encoded
  text = keyfile.cleanLabel(comment)
  if text != "" then line = line + " " + text end if
  return line
end function

// @internal
function _privateFields(key)
  if key.algorithm == "ssh-ed25519" then
    point = formats.publicEd(key.privateKey)
    if not b.equals(key.publicBlob, wire.text(key.algorithm) + wire.string(point)) then return _error(keyfile.ERR_MALFORMED, "Ed25519 identity mismatch") end if
    return key.publicBlob + wire.string(key.privateKey + point)
  end if
  if key.algorithm == "ssh-rsa" then
    rsaKey = _rsa(key)
    if typeof(rsaKey) == "error" then return rsaKey end if
    fields = wire.text("ssh-rsa") + wire.mpint(rsaKey.n) + wire.mpint(rsaKey.e) + wire.mpint(rsaKey.d) +
      wire.mpint(rsaKey.qinv) + wire.mpint(rsaKey.p) + wire.mpint(rsaKey.q)
    rsakey.wipe(rsaKey)
    return fields
  end if
  if key.algorithm == "ecdsa-sha2-nistp256" then
    checked = _ecData(key)
    if typeof(checked) == "error" then return checked end if
    return wire.text("ecdsa-sha2-nistp256") + wire.text("nistp256") + wire.string(_p256Point(key)) + wire.mpint(key.privateKey)
  end if
  return _error(keyfile.ERR_KEY_TYPE, "unsupported key type " + key.algorithm)
end function

// Render an OpenSSH private key with optional bcrypt and AES-256-CTR protection.
// Returns the armored OpenSSH document.
// @param key Key to export.
// @param comment Comment stored inside the file.
// @param passphrase Encryption passphrase, empty for an unencrypted file.
function openssh(key, comment = "", passphrase = "")
  if typeof(key.publicBlob) != "bytes" or len(key.publicBlob) == 0 then return _error(keyfile.ERR_MALFORMED, "The key has no public blob") end if
  if typeof(passphrase) != "string" or (passphrase != "" and len(passphrase) < MIN_PASSPHRASE) then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "Passphrase too short") end if
  salt = bytes(0)
  blockSize = 8
  header = wire.text("none") + wire.text("none") + wire.string(bytes(0))
  if passphrase != "" then
    blockSize = 16
    salt = crypto.secureRandom(16)
    header = wire.text("aes256-ctr") + wire.text("bcrypt") + wire.string(wire.string(salt) + wire.u32(32))
  end if
  check = crypto.secureRandom(4)
  fields = _privateFields(key)
  section = check + check + fields + wire.text(keyfile.cleanLabel(comment))
  crypto.secureZero(fields)
  pad = 1
  while len(section) % blockSize != 0
    section = section + wire.byte(pad)
    pad = pad + 1
  end while
  if passphrase != "" then
    encrypted = try(formats.openSshCtr(passphrase, salt, 32, section))
    crypto.secureZero(section)
    if typeof(encrypted) == "error" then return encrypted end if
    section = encrypted
  end if
  body = bytes("openssh-key-v1") + bytes(1, 0) + header + wire.u32(1) + wire.string(key.publicBlob) + wire.string(section)
  crypto.secureZero(section)
  text = try(pem.render("OPENSSH PRIVATE KEY", body))
  crypto.secureZero(body)
  return text
end function

// Export a PuTTY v3 document using Argon2id for password-protected keys.
// Returns the complete PPK v3 document.
// @param key SSH identity to serialize.
// @param comment Comment stored in the authenticated header.
// @param passphrase Password for encryption, empty for an unencrypted file.
function ppk3(key, comment = "", passphrase = "")
  if typeof(passphrase) != "string" or (passphrase != "" and len(passphrase) < MIN_PASSPHRASE) then return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "Passphrase too short") end if
  text = keyfile.cleanLabel(comment)
  privatePlain = _ppkPrivate(key)
  stored = privatePlain
  encryption = "none"
  options = ""
  macKey = bytes(0)
  if passphrase != "" then
    encryption = "aes256-cbc"
    salt = crypto.secureRandom(16)
    options = "Key-Derivation: Argon2id\nArgon2-Memory: 65536\nArgon2-Passes: 3\nArgon2-Parallelism: 1\nArgon2-Salt: " + hex.encode(salt) + "\n"
    if len(privatePlain) % 16 != 0 then
      padded = privatePlain + crypto.secureRandom(16 - len(privatePlain) % 16)
      crypto.secureZero(privatePlain)
      privatePlain = padded
    end if
    material = try(formats.ppkMaterial(passphrase, salt, 65536, 3, 1, "Argon2id"))
    if typeof(material) == "error" then
      crypto.secureZero(privatePlain)
      return material
    end if
    stored = try(formats.ppkCbc(material, privatePlain, true))
    macKey = b.sub(material, 48, 32)
    crypto.secureZero(material)
    if typeof(stored) == "error" then
      crypto.secureZero(privatePlain)
      crypto.secureZero(macKey)
      return stored
    end if
  end if
  macData = wire.string(key.algorithm) + wire.string(encryption) + wire.string(text) + wire.string(key.publicBlob) + wire.string(privatePlain)
  mac = try(crypto.hmacSha256(macKey, macData))
  crypto.secureZero(macKey)
  crypto.secureZero(macData)
  payload = _base64Lines(stored)
  crypto.secureZero(privatePlain)
  if typeof(mac) == "error" then return mac end if
  return "PuTTY-User-Key-File-3: " + key.algorithm + "\nEncryption: " + encryption + "\nComment: " + text +
    "\nPublic-Lines: " + _lineCount(key.publicBlob) + "\n" + _base64Lines(key.publicBlob) + options +
    "Private-Lines: " + _lineCount(stored) + "\n" + payload + "Private-MAC: " + hex.encode(mac) + "\n"
end function

// Renders the key as a PuTTY PPK version 2 file. An empty passphrase writes an
// unencrypted file, any other value encrypts the private blob with AES-256-CBC
// exactly like PuTTY does.
// @param key Key to export.
// @param comment Comment shown by PuTTY.
// @param passphrase Encryption passphrase, empty for none.
function ppk(key, comment = "", passphrase = "")
  if typeof(key.publicBlob) != "bytes" or len(key.publicBlob) == 0 then return _error(keyfile.ERR_MALFORMED, "the key has no public blob") end if
  if typeof(passphrase) != "string" then return _error(keyfile.ERR_MALFORMED, "the passphrase must be text") end if
  encrypted = passphrase != ""
  if encrypted and len(passphrase) < MIN_PASSPHRASE then
    return _error(keyfile.ERR_PASSPHRASE_REQUIRED, "the passphrase is too short")
  end if
  text = keyfile.cleanLabel(comment)
  privatePlain = _ppkPrivate(key)
  if typeof(privatePlain) == "error" then return privatePlain end if
  stored = privatePlain
  encryptionName = "none"
  if encrypted then
    encryptionName = "aes256-cbc"
    if len(privatePlain) % 16 != 0 then
      padded = privatePlain + crypto.secureRandom(16 - len(privatePlain) % 16)
      crypto.secureZero(privatePlain)
      privatePlain = padded
    end if
    stored = _ppkEncrypt(privatePlain, passphrase)
    if typeof(stored) == "error" then return stored end if
  end if
  macKey = cngfile.sha1(bytes("putty-private-key-file-mac-key") + bytes(passphrase))
  if typeof(macKey) == "error" then return macKey end if
  macData = wire.string(key.algorithm) + wire.string(encryptionName) + wire.string(text) +
    wire.string(key.publicBlob) + wire.string(privatePlain)
  mac = cngfile.hmacSha1(macKey, macData)
  crypto.secureZero(macData)
  crypto.secureZero(macKey)
  if typeof(mac) == "error" then return mac end if
  document = "PuTTY-User-Key-File-2: " + key.algorithm + "\n" +
    "Encryption: " + encryptionName + "\n" +
    "Comment: " + text + "\n" +
    "Public-Lines: " + _lineCount(key.publicBlob) + "\n" +
    _base64Lines(key.publicBlob) +
    "Private-Lines: " + _lineCount(stored) + "\n" +
    _base64Lines(stored) +
    "Private-MAC: " + hex.encode(mac) + "\n"
  crypto.secureZero(privatePlain)
  if encrypted then crypto.secureZero(stored) end if
  return document
end function

// @internal
function _ppkPrivate(key)
  if key.algorithm == "ssh-ed25519" then
    point = formats.publicEd(key.privateKey)
    if not b.equals(key.publicBlob, wire.text(key.algorithm) + wire.string(point)) then return _error(keyfile.ERR_MALFORMED, "Ed25519 identity mismatch") end if
    return wire.string(key.privateKey)
  end if
  if key.algorithm == "ssh-rsa" then
    rsaKey = _rsa(key)
    if typeof(rsaKey) == "error" then return rsaKey end if
    fields = wire.mpint(rsaKey.d) + wire.mpint(rsaKey.p) + wire.mpint(rsaKey.q) + wire.mpint(rsaKey.qinv)
    rsakey.wipe(rsaKey)
    return fields
  end if
  if key.algorithm == "ecdsa-sha2-nistp256" then
    checked = _ecData(key)
    if typeof(checked) == "error" then return checked end if
    return wire.mpint(key.privateKey)
  end if
  return _error(keyfile.ERR_KEY_TYPE, "unsupported key type " + key.algorithm)
end function

// @internal
function _lineCount(data)
  count = (len(data) + 47) div 48
  if count < 1 then count = 1 end if
  return count
end function

// @internal
function _ppkEncrypt(privatePlain, passphrase)
  seed = bytes(passphrase)
  first = cngfile.sha1(wire.u32(0) + seed)
  if typeof(first) == "error" then return first end if
  second = cngfile.sha1(wire.u32(1) + seed)
  if typeof(second) == "error" then return second end if
  material = first + second
  key = b.sub(material, 0, 32)
  crypto.secureZero(seed)
  cipher = cngfile.aesCbc(true, key, bytes(16, 0), privatePlain)
  crypto.secureZero(key)
  crypto.secureZero(material)
  crypto.secureZero(first)
  crypto.secureZero(second)
  return cipher
end function

// Renders the key as a PKCS#8 PEM block. With an empty passphrase the block is
// an unencrypted "PRIVATE KEY"; otherwise it is an "ENCRYPTED PRIVATE KEY"
// using PBES2 with PBKDF2-HMAC-SHA256 and AES-256-CBC.
// @param key Key to export.
// @param passphrase Encryption passphrase, empty for none.
function pkcs8Pem(key, passphrase = "")
  if typeof(passphrase) != "string" then return _error(keyfile.ERR_MALFORMED, "the passphrase must be text") end if
  encoded = _pkcs8Body(key)
  if typeof(encoded) == "error" then return encoded end if
  if passphrase == "" then
    text = pem.render("PRIVATE KEY", encoded)
    crypto.secureZero(encoded)
    return text
  end if
  encrypted = _encryptPkcs8(encoded, passphrase)
  crypto.secureZero(encoded)
  if typeof(encrypted) == "error" then return encrypted end if
  text = pem.render("ENCRYPTED PRIVATE KEY", encrypted)
  crypto.secureZero(encrypted)
  return text
end function

// Renders an RSA key as a PKCS#1 PEM block. Offered for tools that still expect
// the legacy container.
// @param key Key to export.
function pkcs1Pem(key)
  rsaKey = _rsa(key)
  if typeof(rsaKey) == "error" then return rsaKey end if
  encoded = rsakey.toDer(rsaKey)
  rsakey.wipe(rsaKey)
  if typeof(encoded) == "error" then return encoded end if
  text = pem.render("RSA PRIVATE KEY", encoded)
  crypto.secureZero(encoded)
  return text
end function
