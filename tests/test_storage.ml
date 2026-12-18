// Storage integration test: profiles, encrypted profile secrets, host keys and
// the encrypted SSH key store. Usage: test_storage.exe <database path>
import vault.vault as vault
import storage.profiles as profiles
import storage.hostkeys as hostkeys
import storage.keys as keys
import ssh.clientkey as clientkey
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
  if len(args) < 1 then return error(1, "usage: test_storage.exe <database path>") end if
  path = args[0]
  v = vault.create(path, "storage test password")

  id = profiles.create(v, "web-1", "192.0.2.10", 22, "deploy", "password")
  expect(id > 0, "profile created")
  profile = profiles.get(v, id)
  expect(profile.name == "web-1" and profile.port == 22, "profile roundtrips")
  expect(profiles.findByName(v, "web-1").id == id, "profile can be found by name")

  duplicate = try(profiles.create(v, "web-1", "192.0.2.11", 22, "deploy", "password"))
  expect(typeof(duplicate) == "error", "duplicate profile name is rejected")

  profile.host = "192.0.2.20"
  profile.username = "root"
  profile.notes = "primary"
  expect(profiles.update(v, profile), "profile updated")
  expect(profiles.get(v, id).host == "192.0.2.20", "profile change persists")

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
  expect(keys.findByName(v, "deploy-key").id == keyId, "key can be found by label")
  line = keys.publicLine(stored)
  expect(len(line) > 40, "OpenSSH public line is rendered")
  expect(len(keys.list(v)) == 1, "key list has one entry")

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

  print "storage: all checks passed"
  return 0
end function
