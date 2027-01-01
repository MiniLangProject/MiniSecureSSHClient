/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Crypto helpers for SSH key files, backed by the Windows CNG provider.
//
// The SSH transport never uses these primitives. They exist because the key
// file formats require SHA-1 (PPK v2 MAC), AES-CBC (PPK v2 and PKCS#8 PBES2)
// and RSA PKCS#1 signing with a private key that is never handled by a
// portable, timing-variable implementation.
package crypto.cngfile

#if TARGET_OS == "windows"

// @internal
extern function BCryptOpenAlgorithmProvider(result as bytes, algorithm as wstr, implementation as ptr, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptCloseAlgorithmProvider(handle as ptr, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptHash(handle as ptr, secret as ptr, secretLength as u32, input as ptr, inputLength as u32, output as ptr, outputLength as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptGenerateSymmetricKey(algorithm as ptr, result as bytes, keyObject as ptr, keyObjectLength as u32, secret as ptr, secretLength as u32, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptDestroyKey(key as ptr) from "bcrypt.dll" returns i32
// @internal
extern function BCryptSetPropertyW(handle as ptr, property as wstr, value as wstr, valueLength as u32, flags as u32) from "bcrypt.dll" symbol "BCryptSetProperty" returns i32
// @internal
extern function BCryptEncrypt(key as ptr, input as ptr, inputLength as u32, paddingInfo as ptr, iv as ptr, ivLength as u32, output as ptr, outputLength as u32, resultLength as bytes, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptDecrypt(key as ptr, input as ptr, inputLength as u32, paddingInfo as ptr, iv as ptr, ivLength as u32, output as ptr, outputLength as u32, resultLength as bytes, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptDeriveKeyPBKDF2(provider as ptr, password as ptr, passwordLength as u32, salt as ptr, saltLength as u32, iterations as u64, output as ptr, outputLength as u32, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptImportKeyPair(algorithm as ptr, importKey as ptr, blobType as wstr, result as bytes, input as ptr, inputLength as u32, flags as u32) from "bcrypt.dll" returns i32
// @internal
extern function BCryptSignHash(key as ptr, paddingInfo as ptr, hash as ptr, hashLength as u32, signature as ptr, signatureLength as u32, resultLength as bytes, flags as u32) from "bcrypt.dll" returns i32

// SHA-1 and HMAC-SHA-1 pseudo-handles of the BCrypt one-shot API.
// @internal
const SHA1_HANDLE = 0x31
// @internal
const HMAC_SHA1_HANDLE = 0xA1
// @internal
const BCRYPT_ALG_HANDLE_HMAC_FLAG = 0x00000008
// @internal
const BCRYPT_PAD_PKCS1 = 0x00000002
// @internal
const BCRYPT_RSAPRIVATE_MAGIC = 0x32415352

// @internal
function _error(message)
  return error(2401, "cngfile: " + message)
end function

// @internal
function _putU32(buffer, offset, value)
  buffer[offset] = value & 0xFF
  buffer[offset + 1] = (value >> 8) & 0xFF
  buffer[offset + 2] = (value >> 16) & 0xFF
  buffer[offset + 3] = (value >> 24) & 0xFF
end function

// @internal
function _putPtr(buffer, offset, value)
  for i = 0 to 7
    buffer[offset + i] = (value >> (i * 8)) & 0xFF
  end for
end function

// @internal
function _getPtr(buffer)
  value = 0
  for i = 0 to 7
    value = value | (buffer[i] << (i * 8))
  end for
  return value
end function

// @internal
function _getU32(buffer)
  return buffer[0] | (buffer[1] << 8) | (buffer[2] << 16) | (buffer[3] << 24)
end function

// @internal
function _zero(buffer)
  if typeof(buffer) == "bytes" and len(buffer) > 0 then fillBytes(buffer, 0, len(buffer), 0) end if
end function

// @internal
function _wideZ(text)
  raw = bytes(text)
  output = bytes((len(raw) + 1) * 2, 0)
  if len(raw) > 0 then
    for i = 0 to len(raw) - 1
      output[i * 2] = raw[i]
    end for
  end if
  return output
end function

// SHA-1 of the input. Used only by the PuTTY PPK v2 file format.
// @param data Bytes to hash.
function sha1(data)
  if typeof(data) != "bytes" then return _error("sha1 expects bytes") end if
  output = bytes(20, 0)
  status = BCryptHash(SHA1_HANDLE, 0, 0, nativeBytesPtr(data), len(data), nativeBytesPtr(output), len(output))
  if status != 0 then
    _zero(output)
    return _error("SHA-1 failed")
  end if
  return output
end function

// HMAC-SHA-1 of the input. Used only by the PuTTY PPK v2 file format.
// @param key HMAC key.
// @param data Bytes to authenticate.
function hmacSha1(key, data)
  if typeof(key) != "bytes" then return _error("hmacSha1 expects a byte key") end if
  if typeof(data) != "bytes" then return _error("hmacSha1 expects bytes") end if
  output = bytes(20, 0)
  status = BCryptHash(HMAC_SHA1_HANDLE, nativeBytesPtr(key), len(key), nativeBytesPtr(data), len(data), nativeBytesPtr(output), len(output))
  if status != 0 then
    _zero(output)
    return _error("HMAC-SHA-1 failed")
  end if
  return output
end function

// PBKDF2 for the PKCS#8 PBES2 key derivation. The hash name is SHA1, SHA256,
// SHA384 or SHA512.
// @param hashName Name of the HMAC hash.
// @param password Password bytes.
// @param salt Salt bytes.
// @param iterations Iteration count.
// @param length Requested output length in bytes.
function pbkdf2(hashName, password, salt, iterations, length)
  if typeof(hashName) != "string" or hashName != "SHA1" and hashName != "SHA256" and hashName != "SHA384" and hashName != "SHA512" then
    return _error("unsupported PBKDF2 hash")
  end if
  if typeof(password) != "bytes" or typeof(salt) != "bytes" then return _error("PBKDF2 expects byte inputs") end if
  if typeof(iterations) != "int" or iterations < 1 or iterations > 10000000 then return _error("invalid PBKDF2 iteration count") end if
  if typeof(length) != "int" or length < 1 or length > 1024 then return _error("invalid PBKDF2 output length") end if
  providerBytes = bytes(8, 0)
  status = BCryptOpenAlgorithmProvider(providerBytes, hashName, 0, BCRYPT_ALG_HANDLE_HMAC_FLAG)
  provider = _getPtr(providerBytes)
  ok = status == 0 and provider != 0
  output = bytes(length, 0)
  if ok then
    status = BCryptDeriveKeyPBKDF2(provider, nativeBytesPtr(password), len(password), nativeBytesPtr(salt), len(salt), iterations, nativeBytesPtr(output), len(output), 0)
    ok = status == 0
  end if
  if provider != 0 then BCryptCloseAlgorithmProvider(provider, 0) end if
  _zero(providerBytes)
  if not ok then
    _zero(output)
    return _error("PBKDF2 failed")
  end if
  return output
end function

// AES-CBC without padding. The caller applies and removes PKCS#7 padding, so
// the exact byte count on the wire stays under its control.
// @param encrypting True to encrypt, false to decrypt.
// @param key 16, 24 or 32 byte AES key.
// @param iv 16 byte initialization vector.
// @param input Whole AES blocks.
function aesCbc(encrypting, key, iv, input)
  if typeof(key) != "bytes" or len(key) != 16 and len(key) != 24 and len(key) != 32 then return _error("invalid AES key length") end if
  if typeof(iv) != "bytes" or len(iv) != 16 then return _error("invalid AES IV") end if
  if typeof(input) != "bytes" or len(input) % 16 != 0 then return _error("AES-CBC input is not block aligned") end if
  if len(input) > 0x7FFFFFF0 then return _error("AES-CBC input is too large") end if
  providerBytes = bytes(8, 0)
  keyBytes = bytes(8, 0)
  resultLength = bytes(4, 0)
  ivCopy = bytes(16, 0)
  copyBytes(ivCopy, 0, iv, 0, 16)
  output = bytes(len(input), 0)
  status = BCryptOpenAlgorithmProvider(providerBytes, "AES", 0, 0)
  provider = _getPtr(providerBytes)
  keyHandle = 0
  ok = status == 0 and provider != 0
  if ok then
    status = BCryptGenerateSymmetricKey(provider, keyBytes, 0, 0, nativeBytesPtr(key), len(key), 0)
    keyHandle = _getPtr(keyBytes)
    ok = status == 0 and keyHandle != 0
  end if
  if ok then
    status = BCryptSetPropertyW(keyHandle, "ChainingMode", "ChainingModeCBC", 32, 0)
    ok = status == 0
  end if
  if ok and len(input) > 0 then
    if encrypting then
      status = BCryptEncrypt(keyHandle, nativeBytesPtr(input), len(input), 0, nativeBytesPtr(ivCopy), 16, nativeBytesPtr(output), len(output), resultLength, 0)
    else
      status = BCryptDecrypt(keyHandle, nativeBytesPtr(input), len(input), 0, nativeBytesPtr(ivCopy), 16, nativeBytesPtr(output), len(output), resultLength, 0)
    end if
    ok = status == 0 and _getU32(resultLength) == len(input)
  end if
  if keyHandle != 0 then BCryptDestroyKey(keyHandle) end if
  if provider != 0 then BCryptCloseAlgorithmProvider(provider, 0) end if
  _zero(providerBytes)
  _zero(keyBytes)
  _zero(resultLength)
  _zero(ivCopy)
  if not ok then
    _zero(output)
    return _error("AES-CBC failed")
  end if
  return output
end function

// @internal
function _fixedWidth(value, width)
  if typeof(value) != "bytes" or len(value) > width then return _error("RSA component is too wide") end if
  output = bytes(width, 0)
  copyBytes(output, width - len(value), value, 0, len(value))
  return output
end function

// Sign a digest with an RSA PKCS#1 v1.5 key through CNG. The private key exists
// only as the imported CNG key object; no portable modular exponentiation runs
// on it.
// @param n Modulus, big-endian.
// @param e Public exponent, big-endian.
// @param d Private exponent, big-endian.
// @param p First prime, big-endian.
// @param q Second prime, big-endian.
// @param dp d mod (p-1), big-endian.
// @param dq d mod (q-1), big-endian.
// @param qinv q^-1 mod p, big-endian.
// @param digest Digest to sign.
// @param hashName SHA256 or SHA512.
function rsaSignPkcs1(n, e, d, p, q, dp, dq, qinv, digest, hashName)
  if typeof(n) != "bytes" or len(n) < 64 or len(n) % 2 != 0 then return _error("invalid RSA modulus") end if
  if typeof(e) != "bytes" or len(e) == 0 or len(e) > 8 then return _error("invalid RSA public exponent") end if
  if hashName != "SHA256" and hashName != "SHA512" then return _error("unsupported RSA digest") end if
  digestLength = 32
  if hashName == "SHA512" then digestLength = 64 end if
  if typeof(digest) != "bytes" or len(digest) != digestLength then return _error("RSA digest length mismatch") end if
  width = len(n)
  primeWidth = width div 2
  pFixed = _fixedWidth(p, primeWidth)
  qFixed = _fixedWidth(q, primeWidth)
  dpFixed = _fixedWidth(dp, primeWidth)
  dqFixed = _fixedWidth(dq, primeWidth)
  qinvFixed = _fixedWidth(qinv, primeWidth)
  blob = bytes(24 + len(e) + width + 5 * primeWidth, 0)
  _putU32(blob, 0, BCRYPT_RSAPRIVATE_MAGIC)
  _putU32(blob, 4, width * 8)
  _putU32(blob, 8, len(e))
  _putU32(blob, 12, width)
  _putU32(blob, 16, primeWidth)
  _putU32(blob, 20, primeWidth)
  offset = 24
  copyBytes(blob, offset, e, 0, len(e))
  offset = offset + len(e)
  copyBytes(blob, offset, n, 0, width)
  offset = offset + width
  copyBytes(blob, offset, pFixed, 0, primeWidth)
  offset = offset + primeWidth
  copyBytes(blob, offset, qFixed, 0, primeWidth)
  offset = offset + primeWidth
  copyBytes(blob, offset, dpFixed, 0, primeWidth)
  offset = offset + primeWidth
  copyBytes(blob, offset, dqFixed, 0, primeWidth)
  offset = offset + primeWidth
  copyBytes(blob, offset, qinvFixed, 0, primeWidth)

  algId = _wideZ(hashName)
  padding = bytes(16, 0)
  _putPtr(padding, 0, nativeBytesPtr(algId))
  providerBytes = bytes(8, 0)
  keyBytes = bytes(8, 0)
  resultLength = bytes(4, 0)
  signature = bytes(width, 0)
  status = BCryptOpenAlgorithmProvider(providerBytes, "RSA", 0, 0)
  provider = _getPtr(providerBytes)
  keyHandle = 0
  ok = status == 0 and provider != 0
  if ok then
    status = BCryptImportKeyPair(provider, 0, "RSAPRIVATEBLOB", keyBytes, nativeBytesPtr(blob), len(blob), 0)
    keyHandle = _getPtr(keyBytes)
    ok = status == 0 and keyHandle != 0
  end if
  if ok then
    status = BCryptSignHash(keyHandle, nativeBytesPtr(padding), nativeBytesPtr(digest), len(digest), nativeBytesPtr(signature), len(signature), resultLength, BCRYPT_PAD_PKCS1)
    ok = status == 0 and _getU32(resultLength) == width
  end if
  if keyHandle != 0 then BCryptDestroyKey(keyHandle) end if
  if provider != 0 then BCryptCloseAlgorithmProvider(provider, 0) end if
  _zero(providerBytes)
  _zero(keyBytes)
  _zero(resultLength)
  _zero(blob)
  _zero(padding)
  _zero(algId)
  _zero(pFixed)
  _zero(qFixed)
  _zero(dpFixed)
  _zero(dqFixed)
  _zero(qinvFixed)
  if not ok then
    _zero(signature)
    return _error("RSA signing failed")
  end if
  return signature
end function

#else

// Non-Windows builds keep the module importable but refuse the file formats.
function _unsupported()
  return error(2401, "cngfile: key file cryptography needs the Windows CNG provider")
end function

// Report that the CNG file hash provider is unavailable on this target.
// @param data Bytes supplied to the file hash operation.
function sha1(data)
  return _unsupported()
end function

// Report that the CNG file authentication provider is unavailable on this target.
// @param key Authentication key bytes.
// @param data Bytes supplied to the file hash operation.
function hmacSha1(key, data)
  return _unsupported()
end function

// Reject CNG password derivation on targets without the Windows provider.
// @param hashName Digest algorithm requested by the caller.
// @param password Password bytes for the key file.
// @param salt Salt bytes stored with the encrypted key.
// @param iterations Requested derivation round count.
// @param length Requested output length in bytes.
function pbkdf2(hashName, password, salt, iterations, length)
  return _unsupported()
end function

// Report that CNG file encryption is unavailable on this platform.
// @param encrypting True for encryption and false for decryption.
// @param key AES key bytes for the file operation.
// @param iv Initialization vector for the cipher.
// @param input Input block sequence.
function aesCbc(encrypting, key, iv, input)
  return _unsupported()
end function

// Return the provider error for a CNG signing request outside Windows.
// @param n RSA modulus.
// @param e Public exponent.
// @param d Private exponent.
// @param p First RSA prime factor.
// @param q Second RSA prime factor.
// @param dp Reduced exponent for the first prime.
// @param dq Reduced exponent for the second prime.
// @param qinv CRT coefficient for the second prime.
// @param digest Precomputed message digest.
// @param hashName Digest algorithm requested by the caller.
function rsaSignPkcs1(n, e, d, p, q, dp, dq, qinv, digest, hashName)
  return _unsupported()
end function

#endif
