/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// The current MiniLang Windows CNG wrapper can fail or stall when the SSH
// reader and writer call AES-GCM concurrently. Serialize all app-level GCM
// operations until the toolchain's CNG path is safe under concurrent calls.
package crypto.gcm

import std.crypto.aes_gcm as native
import std.threading as threading

// Serializes access to the shared authenticated encryption backend.
_lock = threading.Lock.new()

// Seal plaintext with associated data and append the authentication tag.
// @param key Symmetric key for this protected value.
// @param nonce Nonce associated with this ciphertext.
// @param plaintext Plaintext bytes to protect.
// @param aad Additional data authenticated with the payload.
// @param tagLength Authentication tag length in bytes.
function seal(key, nonce, plaintext, aad, tagLength)
  result = void
  synchronized(_lock)
    result = native.seal(key, nonce, plaintext, aad, tagLength)
  end synchronized
  return result
end function

// Authenticate the sealed bytes and return the recovered plaintext on success.
// @param key Symmetric key for this protected value.
// @param nonce Nonce associated with this ciphertext.
// @param sealed Ciphertext and accompanying authentication tag.
// @param aad Additional data authenticated with the payload.
// @param tagLength Authentication tag length in bytes.
function open(key, nonce, sealed, aad, tagLength)
  result = void
  synchronized(_lock)
    result = native.open(key, nonce, sealed, aad, tagLength)
  end synchronized
  return result
end function
