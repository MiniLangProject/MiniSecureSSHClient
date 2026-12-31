// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
// Isolated guest only. Use a fresh, writable test directory.
import vault.vault as api
import app.paths as paths
import std.fs as fs
import std.io.file as file
import std.crypto as crypto
import std.bytes as bin

function main(args)
  paths.privateDefaults()
  dir = paths.privateDirectory("/home/user/.local/share/MiniSecureSSHClient-Test")
  name = fs.joinPath(dir, "vault.db")
  if fs.exists(name) then return 1 end if
  // Same lifetime lock as ui.app. It must not collide with SQLite's
  // transaction-level lock (the default unix-dotfile suffix is .lock).
  lock = file.openReadWrite(name + ".lock", true)
  defer file.close(lock)
  file.lock(lock, "exclusive", false)
  missing = try(api.unlock(name, ""))
  if typeof(missing) != "error" or missing.code != 4202 then return 2 end if
  print "missing vault"
  password = bin.toHex(crypto.secureRandom(12))
  v = try(api.create(name, password))
  if typeof(v) == "error" then
    print v.message
    return 3
  end if
  api.setSetting(v, "test.text", "stored")
  api.lock(v)
  print "created"
  paths.protectExisting(name)
  v = api.unlock(name, password)
  if api.getSetting(v, "test.text", "") != "stored" then return 4 end if
  api.lock(v)
  if fs.exists(name + ".dblk") then return 5 end if
  print "unlocked"
  return 0
end function
