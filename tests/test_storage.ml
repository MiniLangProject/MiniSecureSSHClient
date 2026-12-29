/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Storage integration test: profiles, encrypted profile secrets, host keys and
// the encrypted SSH key store. Usage: test_storage.exe <database path>
import vault.vault as vault
import storage.profiles as profiles
import storage.sqlite as sqlite
import storage.hostkeys as hostkeys
import storage.keys as keys
import ssh.clientkey as clientkey
import log.sessionlog as sessionlog
import log.passwordchange as passwordchange
import std.io.file as file
import std.crypto as crypto
import std.fs as fs

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  if len(args) < 1 then return error(1, "usage: test_storage.exe <database path>") end if
  path = args[0]
  if len(args) == 2 and args[1] == "--reopen-v11" then
    migrated = vault.unlock(path, "rekeyed password 42")
    existing = profiles.findByName(migrated, "web-2")
    expect(existing.authMethod == "password" and existing.agentFingerprint == "", "v1.1 profile opens with an empty agent fingerprint")
    expect(vault.getProfileSecret(migrated, existing.id, "password") == bytes("k3ep"), "v1.1 profile secret remains readable")
    vault.lock(migrated)
    return 0
  end if
  v = vault.create(path, "storage test password")

  id = profiles.create(v, "web-1", "192.0.2.10", 22, "deploy", "password")
  expect(id > 0, "profile created")
  profile = profiles.get(v, id)
  expect(profile.name == "web-1" and profile.port == 22, "profile roundtrips")
  expect(profiles.findByName(v, "web-1").id == id, "profile can be found by name")

  duplicate = try(profiles.create(v, "web-1", "192.0.2.11", 22, "deploy", "password"))
  expect(typeof(duplicate) == "error", "duplicate profile name is rejected")

  vault.setProfileSecret(v, id, "password", bytes("test value"))
  profiles.setConnectionInfo(v, id, 1000, "linux", "Linux", "test")
  profile.host = "192.0.2.20"
  profile.username = "root"
  profile.notes = "primary"
  expect(profiles.update(v, profile), "profile updated")
  expect(profiles.get(v, id).host == "192.0.2.20", "profile change persists")

  expect(not vault.hasProfileSecret(v, id, "password"), "changed target clears the saved password")
  expect(profiles.get(v, id).osId is void, "changed target clears server information")
  profiles.save(v, id, profile.name, profile.host, 23, "root", "password", void, "", "manual", "", 0, bytes("fresh"))
  profiles.save(v, id, profile.name, profile.host, 23, "root", "password", void, "", "manual", "", 0, bytes(0))
  expect(vault.getProfileSecret(v, id, "password") == bytes("fresh"), "unchanged target retains password")
  sqlite.exec(v.db, "create trigger reject_secret before insert on profile_secrets begin select raise(abort,'test'); end")
  failedSave = try(profiles.save(v, id, profile.name, profile.host, 22, "deploy", "password", void, "", "manual", "", 0, bytes("other")))
  sqlite.exec(v.db, "drop trigger reject_secret")
  expect(typeof(failedSave) == "error" and profiles.get(v, id).port == 23, "failed secret write rolls back the target")
  expect(vault.getProfileSecret(v, id, "password") == bytes("fresh"), "failed save retains previous password")
  profiles.update(v, profile)
  expect(not vault.hasProfileSecret(v, id, "password"), "port alone invalidates password")

  // Sudo delegation policy is part of the profile and defaults to manual.
  expect(profile.sudoMode == "manual", "new profile uses manual sudo")
  expect(profile.sudoAllowlist == "", "new profile has no sudo allowlist")
  expect(profile.sudoWindowSeconds == 0, "new profile asks for every sudo")
  expect(profiles.setSudoPolicy(v, id, "assist", "apt-get, systemctl", 300), "sudo policy stored")
  policy = profiles.get(v, id)
  expect(policy.sudoMode == "assist", "sudo mode roundtrips")
  expect(policy.sudoAllowlist == "apt-get, systemctl", "sudo allowlist roundtrips")
  expect(policy.sudoWindowSeconds == 300, "sudo window roundtrips")
  policy.sudoWindowSeconds = 900
  expect(profiles.update(v, policy), "sudo policy updated with the profile")
  expect(profiles.get(v, id).sudoWindowSeconds == 900, "sudo window update persists")
  expect(profiles.setSudoPolicy(v, id, "manual", "", 0), "sudo policy reset")

  vault.setProfileSecret(v, id, "password", bytes("s3cret"))
  expect(vault.getProfileSecret(v, id, "password") == bytes("s3cret"), "profile secret roundtrips")

  expect(hostkeys.lookup(v, "192.0.2.20", 22) == void, "unknown host key is unknown")
  hostkeys.remember(v, "192.0.2.20", 22, "ssh-ed25519", "SHA256:first")
  expect(hostkeys.matches(v, "192.0.2.20", 22, "SHA256:first"), "remembered host key matches")
  expect(not hostkeys.matches(v, "192.0.2.20", 22, "SHA256:changed"), "changed host key does not match")
  expect(len(hostkeys.list(v)) == 1, "host key list has one entry")

  pair = clientkey.generate("deploy-key", "deploy@test")
  expect(typeof(pair) != "error", "ECDSA key generated")
  keyId = keys.create(v, pair)
  expect(keyId > 0, "key stored")

  stored = keys.get(v, keyId)
  expect(stored.label == "deploy-key", "key metadata roundtrips")
  expect(stored.publicBlob == pair.publicBlob, "public key is stored in clear")
  point = clientkey.publicPoint(stored.publicBlob)
  expect(typeof(point) == "bytes" and len(point) == 64, "public point is extracted from the blob")
  expect(point == pair.publicKey, "public point matches the generated key")
  expect(keys.findByName(v, "deploy-key").id == keyId, "key can be found by label")
  line = keys.publicLine(stored)
  expect(len(line) > 40, "OpenSSH public line is rendered")
  expect(len(keys.list(v)) == 1, "key list has one entry")

  // Renaming only changes the label; the key material keeps its subkey.
  expect(keys.rename(v, keyId, "deploy-key-2"), "key renamed")
  expect(keys.get(v, keyId).label == "deploy-key-2", "renamed label roundtrips")
  expect(keys.findByName(v, "deploy-key-2").id == keyId, "renamed key can be found by label")
  expect(keys.rename(v, keyId, "deploy-key"), "key renamed back")
  expect(keys.get(v, keyId).label == "deploy-key", "original label restored")
  secondPair = clientkey.generate("other-key", "other@test")
  secondId = keys.create(v, secondPair)
  clientkey.close(secondPair)
  duplicate = try(keys.rename(v, keyId, "other-key"))
  expect(typeof(duplicate) == "error" and duplicate.code == 4501, "duplicate label is rejected")
  expect(keys.get(v, keyId).label == "deploy-key", "rejected rename leaves the label")
  expect(keys.remove(v, secondId), "second key removed")

  expect(not keys.inUse(v, keyId), "fresh key is not used by a profile")
  expect(profiles.setAuth(v, id, "publickey", keyId), "profile auth bound to the key")
  bound = profiles.get(v, id)
  expect(bound.authMethod == "publickey", "publickey auth method roundtrips")
  expect(bound.keyId == keyId, "key binding roundtrips")
  expect(keys.inUse(v, keyId), "a bound key is reported in use")
  expect(profiles.setAuth(v, id, "password", void), "profile auth reset to password")
  cleared = profiles.get(v, id)
  expect(cleared.authMethod == "password", "password auth method roundtrips")
  expect(cleared.keyId == void, "key binding is cleared")
  expect(profiles.setAuth(v, id, "agent", void, "SHA256:fixture-public-key"), "agent fingerprint is stored")
  agentProfile = profiles.get(v, id)
  expect(agentProfile.authMethod == "agent" and agentProfile.agentFingerprint == "SHA256:fixture-public-key", "agent mode has a persistent public identity")
  expect(profiles.setAuth(v, id, "password", void), "password mode clears agent identity")
  expect(profiles.get(v, id).agentFingerprint == "", "cleared fingerprint stays empty after reload")
  expect(not keys.inUse(v, keyId), "a released key is no longer in use")

  privateKey = keys.loadPrivate(v, keyId)
  expect(privateKey == pair.privateKey, "private key decrypts to the original scalar")
  crypto.secureZero(privateKey)
  clientkey.close(pair)

  expect(profiles.remove(v, id), "profile deleted")
  expect(profiles.get(v, id) == void, "deleted profile is gone")
  expect(not vault.hasProfileSecret(v, id, "password"), "profile secrets are deleted with the profile")

  vault.lock(v)
  reopened = vault.unlock(path, "storage test password")
  expect(keys.get(reopened, keyId).label == "deploy-key", "keys survive lock and unlock")
  privateKey = keys.loadPrivate(reopened, keyId)
  expect(len(privateKey) == 32, "private key decrypts after unlock")
  crypto.secureZero(privateKey)
  vault.lock(reopened)

  // Preferences are plain key/value entries; a missing value returns the
  // caller's conservative default.
  v = vault.unlock(path, "storage test password")
  expect(vault.getSetting(v, "ui.terminal.font", "Consolas") == "Consolas", "missing setting returns the default")
  expect(vault.setSetting(v, "ui.terminal.font", "Courier New"), "setting stored")
  expect(vault.getSetting(v, "ui.terminal.font", "Consolas") == "Courier New", "setting roundtrips")

  // A second profile and an encrypted session log exercise the rekey path.
  keep = profiles.create(v, "web-2", "192.0.2.30", 22, "deploy", "password")
  expect(keep > id, "deleted profile identifiers are never reused")
  expect(keep > 0, "second profile created")
  vault.setProfileSecret(v, keep, "password", bytes("k3ep"))
  logId = "storage-test-log"
  logDir = path + ".logs"
  file.createDirectory(logDir)
  file.createDirectory(file.joinPath(logDir, "folder.mslog"))
  logPath = file.joinPath(logDir, logId + ".mslog")
  if fs.exists(logPath) then fs.delete(logPath) end if
  log = sessionlog.open(v, logId, logPath)
  expect(typeof(log) != "error", "session log opened")
  sessionlog.append(log, "out", "hello")
  sessionlog.append(log, "in", "world")
  expect(len(sessionlog.read(v, logId, logPath)) == 2, "log entries roundtrip")

  expect(typeof(try(vault.planPasswordChange(v, "wrong password", "rekeyed password 42"))) == "error", "wrong current password is rejected")
  expect(typeof(try(vault.planPasswordChange(v, "storage test password", "short"))) == "error", "short new password is rejected")
  secondLogId = "storage-second-log"
  secondLogPath = file.joinPath(logDir, secondLogId + ".mslog")
  secondLog = sessionlog.open(v, secondLogId, secondLogPath)
  sessionlog.append(secondLog, "event", "second log")
  sessionlog.close(secondLog)
  expect(passwordchange.change(v, logDir, "storage test password", "rekeyed password 42"), "password change committed")
  expect(file.fileExists(logPath) and file.fileExists(logPath + ".rekey"), "both generations survive until recovery")
  expect(file.atomicMove(secondLogPath + ".rekey", secondLogPath, true), "simulate interruption after one rename")
  vault.lock(v)
  v = vault.unlock(path, "rekeyed password 42")
  sqlite.exec(v.db, "create trigger fail_recovery before delete on log_replacements when old.session_id = 'storage-second-log' begin select raise(abort,'test'); end")
  failed = try(passwordchange.recover(v, logDir))
  sqlite.exec(v.db, "drop trigger fail_recovery")
  pending = sqlite.queryRow(v.db, "select count(*) from log_replacements", [])
  expect(typeof(failed) == "error" and pending[0] == 2, "failed recovery batch rolls back journal deletions")
  progress = passwordchange.newProgress()
  expect(passwordchange.recover(v, logDir, progress), "next unlock finishes the log replacement")
  expect(progress.done == 2 and progress.total == 2, "progress counts committed replacements only")
  progress.lock.close()
  expect(passwordchange.recover(v, logDir), "finished recovery is idempotent")
  expect(len(sessionlog.read(v, secondLogId, secondLogPath)) == 1, "already installed replacement is retained")
  expect(vault.getProfileSecret(v, keep, "password") == bytes("k3ep"), "profile secret readable after rekey")
  privateKey = keys.loadPrivate(v, keyId)
  expect(len(privateKey) == 32, "private key readable after rekey")
  crypto.secureZero(privateKey)
  expect(len(sessionlog.read(v, logId, logPath)) == 2, "log readable after rekey")

  vault.lock(v)
  stale = try(vault.unlock(path, "storage test password"))
  expect(typeof(stale) == "error", "old master password no longer opens the vault")
  changed = vault.unlock(path, "rekeyed password 42")
  expect(typeof(changed) != "error", "new master password opens the vault")
  expect(vault.getProfileSecret(changed, keep, "password") == bytes("k3ep"), "profile secret survives the password change")
  privateKey = keys.loadPrivate(changed, keyId)
  expect(len(privateKey) == 32, "private key survives the password change")
  crypto.secureZero(privateKey)
  expect(vault.getSetting(changed, "ui.terminal.font", "Consolas") == "Courier New", "settings survive the password change")
  expect(len(sessionlog.read(changed, logId, logPath)) == 2, "log survives the password change")
  fs.delete(logPath)
  fs.delete(secondLogPath)
  vault.lock(changed)

  print "storage: all checks passed"
  return 0
end function
