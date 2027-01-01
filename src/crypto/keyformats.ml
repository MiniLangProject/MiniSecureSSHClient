// Copyright 2027 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
package crypto.keyformats

import std.bytes as b
import std.crypto as crypto
import std.crypto.aes_ctr as ctr

#if TARGET_OS == "windows"
// @internal
extern function msssh_ed(seed as bytes, n as u64, message as bytes, length as u64, output as bytes, size as u64) from "msssh_keys.dll" returns i32
// @internal
extern function msssh_bcrypt(password as bytes, n as u64, salt as bytes, m as u64, rounds as u32, output as bytes, size as u64) from "msssh_keys.dll" returns i32
// @internal
extern function msssh_argon(password as bytes, n as u64, salt as bytes, m as u64, memory as u32, passes as u32, lanes as u32, variant as u32, output as bytes, size as u64) from "msssh_keys.dll" returns i32
// @internal
extern function msssh_cbc(encrypting as i32, material as bytes, size as u64, input as bytes, n as u64, output as bytes, capacity as u64) from "msssh_keys.dll" returns i32
#else
#if TARGET_OS == "linux"
// @internal
extern function msssh_ed(seed as bytes, n as u64, message as bytes, length as u64, output as bytes, size as u64) from "$ORIGIN/libmsssh_keys.so" returns i32
// @internal
extern function msssh_bcrypt(password as bytes, n as u64, salt as bytes, m as u64, rounds as u32, output as bytes, size as u64) from "$ORIGIN/libmsssh_keys.so" returns i32
// @internal
extern function msssh_argon(password as bytes, n as u64, salt as bytes, m as u64, memory as u32, passes as u32, lanes as u32, variant as u32, output as bytes, size as u64) from "$ORIGIN/libmsssh_keys.so" returns i32
// @internal
extern function msssh_cbc(encrypting as i32, material as bytes, size as u64, input as bytes, n as u64, output as bytes, capacity as u64) from "$ORIGIN/libmsssh_keys.so" returns i32
#else
// @internal
extern function msssh_ed(seed as bytes, n as u64, message as bytes, length as u64, output as bytes, size as u64) from "libmsssh_keys.so" returns i32
// @internal
extern function msssh_bcrypt(password as bytes, n as u64, salt as bytes, m as u64, rounds as u32, output as bytes, size as u64) from "libmsssh_keys.so" returns i32
// @internal
extern function msssh_argon(password as bytes, n as u64, salt as bytes, m as u64, memory as u32, passes as u32, lanes as u32, variant as u32, output as bytes, size as u64) from "libmsssh_keys.so" returns i32
// @internal
extern function msssh_cbc(encrypting as i32, material as bytes, size as u64, input as bytes, n as u64, output as bytes, capacity as u64) from "libmsssh_keys.so" returns i32
#endif
#endif

// Derive a public Ed25519 point from a stored seed with Monocypher.
// Returns the compressed public point.
// @param seed Raw 32-byte private seed.
function publicEd(seed)
  output = bytes(32)
  if typeof(seed) != "bytes" or len(seed) != 32 then return error(4904, "Invalid Ed25519 seed") end if
  if msssh_ed(seed, len(seed), seed, 0, output, len(output)) != 0 then return error(4904, "Ed25519 derivation failed") end if
  return output
end function

// Sign an SSH authentication transcript with the native Ed25519 provider.
// Returns a detached 64-byte signature.
// @param seed Raw 32-byte private seed.
// @param message Session-bound authentication data.
function signEd(seed, message)
  output = bytes(64)
  if typeof(seed) != "bytes" or typeof(message) != "bytes" then return error(4904, "Invalid Ed25519 arguments") end if
  if msssh_ed(seed, len(seed), message, len(message), output, len(output)) != 0 then return error(4904, "Ed25519 signing failed") end if
  return output
end function

// Transform an OpenSSH private section with bcrypt_pbkdf and AES-256-CTR.
// Returns the transformed section of the same length.
// @param passphrase Key file password.
// @param salt Binary bcrypt salt.
// @param rounds Bounded iteration count from the KDF options.
// @param input Padded plaintext or ciphertext.
function openSshCtr(passphrase, salt, rounds, input)
  if rounds < 1 or rounds > 512 or len(salt) < 8 or len(salt) > 64 then return error(4905, "Unsupported bcrypt parameters") end if
  password = bytes(passphrase)
  material = bytes(48)
  rc = msssh_bcrypt(password, len(password), salt, len(salt), rounds, material, len(material))
  crypto.secureZero(password)
  if rc != 0 then
    crypto.secureZero(material)
    return error(4905, "OpenSSH key derivation failed")
  end if
  key = b.sub(material, 0, 32)
  iv = b.sub(material, 32, 16)
  crypto.secureZero(material)
  output = try(ctr.seal(key, iv, input))
  crypto.secureZero(key)
  crypto.secureZero(iv)
  return output
end function

// Derive the PuTTY v3 encryption key, IV and MAC key as a single buffer.
// Returns the 80 bytes of key material to wipe after use.
// @param passphrase Key file password.
// @param salt Binary Argon2 salt.
// @param memory Working memory in KiB.
// @param passes Number of passes over the working memory.
// @param lanes Parallelism encoded by PuTTY.
// @param variant Argon2 variant name from the file.
function ppkMaterial(passphrase, salt, memory, passes, lanes, variant)
  kind = -1
  if variant == "Argon2id" then kind = 2 end if
  if variant == "Argon2i" then kind = 1 end if
  if variant == "Argon2d" then kind = 0 end if
  if kind < 0 or memory < 8 or memory > 262144 or passes < 1 or passes > 128 or lanes < 1 or lanes > 16 then return error(4905, "Unsupported Argon2 parameters") end if
  password = bytes(passphrase)
  material = bytes(80)
  rc = msssh_argon(password, len(password), salt, len(salt), memory, passes, lanes, kind, material, len(material))
  crypto.secureZero(password)
  if rc != 0 then
    crypto.secureZero(material)
    return error(4905, "PPK key derivation failed or exceeds resource limits")
  end if
  return material
end function

// Apply PuTTY AES-256-CBC to a block-aligned private section.
// Returns the encrypted or decrypted private section.
// @param material The 80-byte Argon2 output.
// @param input Complete private section including PuTTY padding.
// @param encrypting True for export and false for import.
function ppkCbc(material, input, encrypting)
  mode = 0
  if encrypting then mode = 1 end if
  output = bytes(len(input))
  if msssh_cbc(mode, material, len(material), input, len(input), output, len(output)) != 0 then
    crypto.secureZero(output)
    return error(4904, "Invalid PPK private section")
  end if
  return output
end function
