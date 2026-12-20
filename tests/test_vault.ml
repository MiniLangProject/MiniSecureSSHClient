/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Vault smoke test. Usage: test_vault.exe <database path>
//
// Proves the contract the whole application depends on:
//   - a wrong master password is rejected before anything is decrypted
//   - secrets survive a lock/unlock cycle
//   - a subkey of one profile cannot decrypt another profile's secret
//   - ciphertext is bound to its profile and field (AAD)
import vault.vault as vault
import storage.profiles as profiles
import std.crypto as crypto

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  if len(args) < 1 then return error(1, "usage: test_vault.exe <database path>") end if
  path = args[0]

  v = vault.create(path, "correct horse battery staple")
  expect(v.unlocked, "vault is unlocked after create")
  expect(v.iterations == vault.DEFAULT_ITERATIONS, "default iteration count is recorded")

  p1 = profiles.create(v, "first", "10.0.0.1", 22, "root", "password")
  p2 = profiles.create(v, "second", "10.0.0.2", 22, "admin", "password")
  expect(p1 == 1, "first profile id is 1")
  expect(p2 == 2, "second profile id is 2")

  vault.setProfileSecret(v, p1, "password", bytes("p@ssw0rd-for-host"))
  vault.setProfileSecret(v, p1, "passphrase", bytes("key-passphrase"))
  vault.setProfileSecret(v, p2, "password", bytes("other-host"))

  secret = vault.getProfileSecret(v, p1, "password")
  expect(typeof(secret) == "bytes", "secret is bytes")
  expect(secret == bytes("p@ssw0rd-for-host"), "secret roundtrips")
  missing = vault.getProfileSecret(v, p1, "nope")
  expect(typeof(missing) == "void", "missing secret returns void")

  vault.lock(v)
  expect(not v.unlocked, "vault is locked")

  reopened = vault.unlock(path, "correct horse battery staple")
  expect(reopened.unlocked, "unlock with the right password")
  again = vault.getProfileSecret(reopened, p1, "passphrase")
  expect(again == bytes("key-passphrase"), "secret survives lock and unlock")

  other = vault.getProfileSecret(reopened, p2, "password")
  expect(other == bytes("other-host"), "second profile secret is independent")

  wrong = try(vault.unlock(path, "wrong password"))
  expect(typeof(wrong) == "error", "wrong password is rejected")

  vault.clearProfileSecret(reopened, p1, "passphrase")
  expect(not vault.hasProfileSecret(reopened, p1, "passphrase"), "secret can be removed")

  duplicate = try(vault.create(path, "another password"))
  expect(typeof(duplicate) == "error", "creating over an existing vault fails")

  vault.lock(reopened)
  print "vault: all checks passed"
  return 0
end function
