/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// RSA client key: the PKCS#1 component set, its DER encoding, the SSH public
// blob and PKCS#1 v1.5 signing through the Windows CNG provider.
//
// The private key is always stored as a canonical PKCS#1 RSAPrivateKey DER so
// PKCS#8 export and PKP/OpenSSH conversion stay a pure re-encoding. Signing
// never runs modular exponentiation outside CNG.
package ssh.rsakey

import std.bytes as b
import std.crypto as crypto
import std.crypto.rsa as rsa
import std.math.bigint as bigint
import crypto.cngfile as cngfile
import crypto.der as der
import ssh.wire as wire

// @internal
const ERR = 436

// RSA private key components, all minimal big-endian byte strings.
struct RsaKey
  // Modulus n.
  n,
  // Public exponent e.
  e,
  // Private exponent d.
  d,
  // First prime p.
  p,
  // Second prime q.
  q,
  // d mod (p-1).
  dp,
  // d mod (q-1).
  dq,
  // q^-1 mod p.
  qinv
end struct

// @internal
function _error(message)
  return error(ERR, "ssh.rsakey: " + message)
end function

// @internal
function _reverse(input)
  output = bytes(len(input), 0)
  if len(input) > 0 then
    for i = 0 to len(input) - 1
      output[i] = input[len(input) - 1 - i]
    end for
  end if
  return output
end function

// @internal
function _big(value)
  if typeof(value) != "bytes" then return _error("RSA component must be bytes") end if
  if len(value) == 0 then return bigint.fromInt(0) end if
  return bigint.fromUnsignedBytesLE(_reverse(value))
end function

// @internal
function _beMinimal(value)
  le = bigint.toUnsignedBytesLE(value)
  if typeof(le) == "error" then return le end if
  raw = _reverse(le)
  start = 0
  while start < len(raw) and raw[start] == 0
    start = start + 1
  end while
  return b.sub(raw, start, len(raw) - start)
end function

// @internal
function _trim(value)
  if typeof(value) != "bytes" then return _error("RSA component must be bytes") end if
  start = 0
  while start < len(value) and value[start] == 0
    start = start + 1
  end while
  return b.sub(value, start, len(value) - start)
end function

// @internal
function _check(key)
  if len(key.n) < 64 then return _error("RSA modulus is too small") end if
  if len(key.e) == 0 or len(key.e) > 8 then return _error("RSA public exponent is invalid") end if
  if len(key.d) == 0 then return _error("RSA private exponent is missing") end if
  if len(key.p) == 0 or len(key.q) == 0 then return _error("RSA primes are missing") end if
  if bigint.compare(bigint.multiply(_big(key.p), _big(key.q)), _big(key.n)) != 0 then
    return _error("RSA primes do not match the modulus")
  end if
  if bigint.compare(bigint.mod(bigint.multiply(_big(key.q), _big(key.qinv)), _big(key.p)), bigint.fromInt(1)) != 0 then
    return _error("RSA coefficient is invalid")
  end if
  return true
end function

// Builds a key from the PKCS#1 components and fills in dp, dq when they are
// missing.
// @param n Modulus.
// @param e Public exponent.
// @param d Private exponent.
// @param p First prime.
// @param q Second prime.
// @param qinv q^-1 mod p.
// @param dp d mod (p-1), or void to compute it.
// @param dq d mod (q-1), or void to compute it.
function fromComponents(n, e, d, p, q, qinv, dp = void, dq = void)
  normalized = RsaKey(_trim(n), _trim(e), _trim(d), _trim(p), _trim(q), bytes(0), bytes(0), _trim(qinv))
  if typeof(dp) == "bytes" and len(dp) > 0 then
    normalized.dp = _trim(dp)
  else
    normalized.dp = _beMinimal(bigint.mod(_big(normalized.d), bigint.subtract(_big(normalized.p), bigint.fromInt(1))))
  end if
  if typeof(dq) == "bytes" and len(dq) > 0 then
    normalized.dq = _trim(dq)
  else
    normalized.dq = _beMinimal(bigint.mod(_big(normalized.d), bigint.subtract(_big(normalized.q), bigint.fromInt(1))))
  end if
  return normalized
end function

// Parses a PKCS#1 RSAPrivateKey DER structure.
// @param encoded DER bytes.
function fromDer(encoded)
  if typeof(encoded) != "bytes" then return _error("PKCS#1 key must be bytes") end if
  r = der.reader(encoded)
  if typeof(r) == "error" then return r end if
  body = der.sequence(r)
  if typeof(body) == "error" then return body end if
  version = der.integer(body)
  if typeof(version) == "error" then return version end if
  if len(version) > 1 or len(version) == 1 and version[0] != 0 then return _error("only two-prime RSA keys are supported") end if
  n = der.integer(body)
  if typeof(n) == "error" then return n end if
  e = der.integer(body)
  if typeof(e) == "error" then return e end if
  d = der.integer(body)
  if typeof(d) == "error" then return d end if
  p = der.integer(body)
  if typeof(p) == "error" then return p end if
  q = der.integer(body)
  if typeof(q) == "error" then return q end if
  dp = der.integer(body)
  if typeof(dp) == "error" then return dp end if
  dq = der.integer(body)
  if typeof(dq) == "error" then return dq end if
  qinv = der.integer(body)
  if typeof(qinv) == "error" then return qinv end if
  if der.remaining(body) != 0 or der.remaining(r) != 0 then return _error("trailing data in PKCS#1 key") end if
  key = fromComponents(n, e, d, p, q, qinv, dp, dq)
  if typeof(key) == "error" then return key end if
  checked = _check(key)
  if typeof(checked) == "error" then
    wipe(key)
    return checked
  end if
  return key
end function

// Encodes the key as PKCS#1 RSAPrivateKey DER.
// @param key RSA key.
function toDer(key)
  checked = _check(key)
  if typeof(checked) == "error" then return checked end if
  zero = bytes(1, 0)
  body = der.writeInteger(zero) + der.writeInteger(key.n) + der.writeInteger(key.e) + der.writeInteger(key.d) +
    der.writeInteger(key.p) + der.writeInteger(key.q) + der.writeInteger(key.dp) + der.writeInteger(key.dq) + der.writeInteger(key.qinv)
  return der.writeSequence(body)
end function

// OpenSSH public key blob for the ssh-rsa key type. The blob still says
// "ssh-rsa"; the signature algorithm is chosen at login time.
// @param key RSA key.
function publicBlob(key)
  if typeof(key.n) != "bytes" or len(key.n) == 0 then return _error("RSA key is empty") end if
  return wire.text("ssh-rsa") + wire.mpint(key.e) + wire.mpint(key.n)
end function

// Extracts n and e from an SSH public key blob.
// @param blob OpenSSH wire blob.
function publicParts(blob)
  if typeof(blob) != "bytes" then return _error("public blob must be bytes") end if
  r = wire.reader(blob)
  if typeof(r) == "error" then return r end if
  algorithm = wire.readText(r)
  if typeof(algorithm) != "string" or algorithm != "ssh-rsa" then return _error("public key is not ssh-rsa") end if
  e = wire.mpintBytes(r)
  if typeof(e) == "error" then return e end if
  n = wire.mpintBytes(r)
  if typeof(n) == "error" then return n end if
  if wire.remaining(r) != 0 then return _error("trailing data in public key") end if
  if len(n) < 64 then return _error("RSA modulus is too small") end if
  return [n, e]
end function

// Signs a precomputed digest with PKCS#1 v1.5 through CNG.
// @param key RSA key.
// @param digest SHA-256 or SHA-512 digest.
// @param hashName SHA256 or SHA512.
function sign(key, digest, hashName)
  checked = _check(key)
  if typeof(checked) == "error" then return checked end if
  return cngfile.rsaSignPkcs1(key.n, key.e, key.d, key.p, key.q, key.dp, key.dq, key.qinv, digest, hashName)
end function

// Signs a SHA-256 digest and checks the signature with the public half. Used
// once after import, so a key that CNG cannot use never enters the store.
// @param key RSA key.
function selfTest(key)
  digest = crypto.sha256(bytes("MiniSecureSSHClient RSA key self-test"))
  if typeof(digest) == "error" then return digest end if
  signature = sign(key, digest, "SHA256")
  if typeof(signature) == "error" then return signature end if
  ok = rsa.verifyPkcs1Digest(key.n, key.e, digest, signature, "SHA256")
  crypto.secureZero(signature)
  if not ok then return _error("RSA key self-test failed") end if
  return true
end function

// Wipes all components and leaves empty buffers.
// @param key RSA key.
function wipe(key)
  if key == void then return 0 end if
  if typeof(key.n) == "bytes" then crypto.secureZero(key.n) end if
  if typeof(key.e) == "bytes" then crypto.secureZero(key.e) end if
  if typeof(key.d) == "bytes" then crypto.secureZero(key.d) end if
  if typeof(key.p) == "bytes" then crypto.secureZero(key.p) end if
  if typeof(key.q) == "bytes" then crypto.secureZero(key.q) end if
  if typeof(key.dp) == "bytes" then crypto.secureZero(key.dp) end if
  if typeof(key.dq) == "bytes" then crypto.secureZero(key.dq) end if
  if typeof(key.qinv) == "bytes" then crypto.secureZero(key.qinv) end if
  return 0
end function
