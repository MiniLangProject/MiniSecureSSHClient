/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Read-only PKCS#12 (PFX) import through the Windows certificate store.
//
// PFX is a container with optional RC2/3DES/AES encryption and a certificate
// bag; parsing it in MiniLang would mean adding more legacy primitives than
// the format is worth. Windows already owns the parser, so the key is imported
// once into the user's CNG key store, exported as an RSA private blob, and the
// temporary key container is deleted right afterwards. Nothing is persisted.
package crypto.pfx

import std.bytes as b
import ssh.rsakey as rsakey

#if TARGET_OS == "windows"

// @internal
extern function PFXIsPFXBlob(blob as ptr) from "crypt32.dll" returns bool
// @internal
extern function PFXImportCertStore(blob as ptr, password as wstr, flags as u32) from "crypt32.dll" returns ptr
// @internal
extern function CertEnumCertificatesInStore(store as ptr, previous as ptr) from "crypt32.dll" returns ptr
// @internal
extern function CertFreeCertificateContext(context as ptr) from "crypt32.dll" returns bool
// @internal
extern function CertCloseStore(store as ptr, flags as u32) from "crypt32.dll" returns bool
// @internal
extern function CryptAcquireCertificatePrivateKey(certificate as ptr, flags as u32, parameters as ptr, provider as bytes, keySpec as bytes, freeProvider as bytes) from "crypt32.dll" returns bool
// @internal
extern function NCryptExportKeySize(key as ptr, exportKey as ptr, blobType as wstr, parameters as ptr, output as ptr, outputLength as u32, resultLength as bytes, flags as u32) from "ncrypt.dll" symbol "NCryptExportKey" returns i32
// @internal
extern function NCryptExportKeyData(key as ptr, exportKey as ptr, blobType as wstr, parameters as ptr, output as ptr, outputLength as u32, resultLength as bytes, flags as u32) from "ncrypt.dll" symbol "NCryptExportKey" returns i32
// @internal
extern function NCryptGetPropertySize(key as ptr, name as wstr, output as ptr, outputLength as u32, resultLength as bytes, flags as u32) from "ncrypt.dll" symbol "NCryptGetProperty" returns i32
// @internal
extern function NCryptGetPropertyData(key as ptr, name as wstr, output as ptr, outputLength as u32, resultLength as bytes, flags as u32) from "ncrypt.dll" symbol "NCryptGetProperty" returns i32
// @internal
extern function NCryptDeleteKey(key as ptr, flags as u32) from "ncrypt.dll" returns i32
// @internal
extern function NCryptFreeObject(object as ptr) from "ncrypt.dll" returns i32

// The container is imported as exportable because a PFX key is otherwise
// unusable for us, and it must not be imported as a non-persistent key: such a
// container cannot be acquired through the certificate context.
// @internal
const CRYPT_EXPORTABLE = 0x00000001
// @internal
const CRYPT_ACQUIRE_ONLY_NCRYPT_KEY_FLAG = 0x00040000
// @internal
const CRYPT_ACQUIRE_SILENT_FLAG = 0x00000040
// @internal
const NCRYPT_SILENT_FLAG = 0x00000040
// @internal
const RSAFULLPRIVATE_MAGIC = 0x33415352

// @internal
function _error(code, message)
  return error(code, "pfx: " + message)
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
function _getU32At(buffer, offset)
  return buffer[offset] | (buffer[offset + 1] << 8) | (buffer[offset + 2] << 16) | (buffer[offset + 3] << 24)
end function

// @internal
function _zero(buffer)
  if typeof(buffer) == "bytes" and len(buffer) > 0 then fillBytes(buffer, 0, len(buffer), 0) end if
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

// Wraps key material in a CRYPT_DATA_BLOB (Win64 layout: DWORD cbData at 0,
// BYTE* pbData at 8). The caller keeps the returned buffer alive for the call.
// @internal
function _dataBlob(data)
  buffer = bytes(16, 0)
  _putU32(buffer, 0, len(data))
  _putPtr(buffer, 8, nativeBytesPtr(data))
  return buffer
end function

// @internal
function _trim(raw)
  start = 0
  while start < len(raw) and raw[start] == 0
    start = start + 1
  end while
  return b.sub(raw, start, len(raw) - start)
end function

// Copies a fixed-width field. CNG stores the key material big-endian even
// though the blob header integers are little-endian.
// @internal
function _beField(data, offset, width)
  field = bytes(width, 0)
  copyBytes(field, 0, data, offset, width)
  return _trim(field)
end function

// True when the bytes look like a PKCS#12 container.
// @param data File content.
function isPfx(data)
  if typeof(data) != "bytes" or len(data) < 4 then return false end if
  blob = _dataBlob(data)
  return PFXIsPFXBlob(nativeBytesPtr(blob))
end function

// Returns the CNG algorithm group of a key ("RSA", "ECDSA", ...) or "" when the
// provider does not report one.
// @internal
function _algorithmGroup(key)
  sizeBytes = bytes(4, 0)
  status = NCryptGetPropertySize(key, "Algorithm Group", 0, 0, sizeBytes, 0)
  if status != 0 then return "" end if
  size = _getU32(sizeBytes)
  if size < 2 or size > 256 then return "" end if
  output = bytes(size, 0)
  status = NCryptGetPropertyData(key, "Algorithm Group", nativeBytesPtr(output), size, sizeBytes, 0)
  if status != 0 then
    _zero(output)
    return ""
  end if
  text = b.decodeUtf16Z(output)
  _zero(output)
  if typeof(text) != "string" then return "" end if
  return text
end function

// Exports a CNG RSA key as PKCS#1. The caller keeps ownership of the handle.
// @internal
function _exportCng(key)
  group = _algorithmGroup(key)
  if group != "" and group != "RSA" then
    return _error(4907, "PFX key is not an RSA key; only RSA and ECDSA P-256 keys can be imported")
  end if
  sizeBytes = bytes(4, 0)
  status = NCryptExportKeySize(key, 0, "RSAFULLPRIVATEBLOB", 0, 0, 0, sizeBytes, 0)
  if status != 0 then return _error(4906, "PFX private key is marked non-exportable") end if
  size = _getU32(sizeBytes)
  if size < 32 or size > 65536 then return _error(4904, "PFX CNG key size is invalid") end if
  output = bytes(size, 0)
  status = NCryptExportKeyData(key, 0, "RSAFULLPRIVATEBLOB", 0, nativeBytesPtr(output), size, sizeBytes, 0)
  if status != 0 then
    _zero(output)
    return _error(4906, "PFX private key is marked non-exportable")
  end if
  result = _cngToPkcs1(output)
  _zero(output)
  return result
end function

// Converts a BCRYPT_RSAFULLPRIVATE_BLOB (little-endian, with d) into PKCS#1.
// Layout: six ULONG header fields, then e, n, p, q, dp, dq, qinv, d where n and
// d are modulus-wide and the CRT values are prime-wide.
// @internal
function _cngToPkcs1(blob)
  if len(blob) < 32 then return _error(4904, "CNG key blob is too short") end if
  magic = _getU32At(blob, 0)
  if magic != RSAFULLPRIVATE_MAGIC then return _error(4907, "PFX key is not a full RSA private key") end if
  bits = _getU32At(blob, 4)
  if bits < 512 or bits > 16384 or bits % 16 != 0 then return _error(4904, "CNG RSA key size is invalid") end if
  width = bits div 8
  primeWidth = width div 2
  exponentLength = _getU32At(blob, 8)
  if exponentLength < 1 or exponentLength > 8 then return _error(4904, "CNG RSA exponent is invalid") end if
  expected = 24 + exponentLength + 2 * width + 5 * primeWidth
  if len(blob) < expected then return _error(4904, "CNG key blob is truncated") end if
  offset = 24
  exponent = _beField(blob, offset, exponentLength)
  offset = offset + exponentLength
  n = _beField(blob, offset, width)
  offset = offset + width
  p = _beField(blob, offset, primeWidth)
  offset = offset + primeWidth
  q = _beField(blob, offset, primeWidth)
  offset = offset + primeWidth
  dp = _beField(blob, offset, primeWidth)
  offset = offset + primeWidth
  dq = _beField(blob, offset, primeWidth)
  offset = offset + primeWidth
  qinv = _beField(blob, offset, primeWidth)
  offset = offset + primeWidth
  d = _beField(blob, offset, width)
  if len(d) == 0 then return _error(4904, "CNG key has no private exponent") end if
  key = rsakey.fromComponents(n, exponent, d, p, q, qinv, dp, dq)
  if typeof(key) == "error" then return key end if
  encoded = rsakey.toDer(key)
  rsakey.wipe(key)
  return encoded
end function

// Imports the first RSA private key of a PFX container. Returns
// ["pkcs1", der]; the temporary key container is removed again.
// @param data PFX bytes.
// @param password Container password, empty when none.
function importKey(data, password)
  if typeof(data) != "bytes" then return _error(4904, "PFX must be bytes") end if
  if typeof(password) != "string" then return _error(4904, "PFX password must be text") end if
  blob = _dataBlob(data)
  store = PFXImportCertStore(nativeBytesPtr(blob), password, CRYPT_EXPORTABLE)
  if store == 0 then
    if password == "" then return _error(4901, "PFX password is required") end if
    return _error(4902, "PFX password is wrong or the container is damaged")
  end if
  found = bytes(0)
  failure = void
  certificate = CertEnumCertificatesInStore(store, 0)
  while certificate != 0
    if len(found) == 0 then
      handleBytes = bytes(8, 0)
      specBytes = bytes(4, 0)
      freeBytes = bytes(4, 0)
      acquired = CryptAcquireCertificatePrivateKey(certificate, CRYPT_ACQUIRE_ONLY_NCRYPT_KEY_FLAG | CRYPT_ACQUIRE_SILENT_FLAG, 0, handleBytes, specBytes, freeBytes)
      handle = _getPtr(handleBytes)
      if acquired and handle != 0 then
        result = _exportCng(handle)
        // The imported container belongs to this call; delete it either way.
        NCryptDeleteKey(handle, NCRYPT_SILENT_FLAG)
        NCryptFreeObject(handle)
        if typeof(result) == "error" then
          if typeof(failure) != "error" then failure = result end if
        else
          found = result
        end if
      end if
      _zero(handleBytes)
      _zero(specBytes)
      _zero(freeBytes)
    end if
    next = CertEnumCertificatesInStore(store, certificate)
    CertFreeCertificateContext(certificate)
    certificate = next
  end while
  CertCloseStore(store, 0)
  if len(found) > 0 then return ["pkcs1", found] end if
  if typeof(failure) == "error" then return failure end if
  return _error(4906, "PFX contains no exportable RSA private key")
end function

#else

// Non-Windows builds refuse PFX.
// @param data Encoded key container bytes.
function isPfx(data)
  return false
end function

// Report that PKCS#12 import needs the Windows certificate store on this target.
// @param data Encoded key container bytes.
// @param password Passphrase for the key container.
function importKey(data, password)
  return error(4905, "pfx: PKCS#12 import needs the Windows certificate store")
end function

#endif
