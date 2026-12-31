/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// MiniSecureSSHClient - the encrypted vault.
//
// One master password, everything else follows from it:
//   master key      = PBKDF2-HMAC-SHA-256(password, salt, iterations)
//   purpose subkey  = HKDF-SHA-256(master key, salt, "<purpose>:<id>")
//   secret storage  = AES-256-GCM(subkey, random nonce, plaintext, AAD)
//
// The master key exists only in memory and is wiped on lock. Nothing else in the
// application ever sees the password again after unlock.
package vault.vault

import std.bytes as b
import std.array as arr
import std.crypto as crypto
import crypto.gcm as gcm
import std.time as clock
import storage.sqlite as sqlite

// @internal
const SCHEMA_VERSION = 1
// @internal
const KDF_PBKDF2_SHA256 = "pbkdf2-sha256"
// @internal
const DEFAULT_ITERATIONS = 250000
// @internal
const NONCE_LENGTH = 12
// @internal
const TAG_LENGTH = 16
// @internal
const VERIFIER_TEXT = "MiniSecureSSHClient verifier v1"
// @internal
const VERIFIER_AAD = "vault-verifier"

// Unlocked vault handle: database, master key, salt, KDF iterations and lock flag.
struct Vault
  // Open SQLite handle of the vault database file.
  db,
  // 32-byte master key derived from the password; wiped on lock.
  masterKey,
  // 16-byte PBKDF2 salt that is stored in the vault metadata.
  salt,
  // PBKDF2-HMAC-SHA-256 work factor used for the master key.
  iterations,
  // True while the master key in this handle may be used.
  unlocked
end struct

// AES-GCM payload with the nonce it was sealed under.
struct Sealed
  // Fresh random 12-byte AES-GCM nonce.
  nonce,
  // Ciphertext with the 16-byte GCM tag appended.
  sealed
end struct

// New key material for a master-password change. The old key stays in the Vault
// until rekeyCommit swaps it, so a failed change leaves the vault untouched.
struct PasswordPlan
  // Newly derived 32-byte master key for the new password.
  newKey,
  // Freshly generated 16-byte salt that replaces the stored one.
  newSalt,
  // Work factor carried over from the current vault.
  iterations
end struct

// @internal
function _error(code, message)
  return error(code, "vault: " + message)
end function

// @internal
function _now()
  return clock.datetime.nowUnixMillisUtc()
end function

// @internal
function _deriveMasterKey(password, salt, iterations)
  return crypto.pbkdf2Sha256(bytes(password), salt, iterations, 32)
end function

// Runs one schema statement and returns the first error instead of letting a
// failed statement propagate as an unhandled error value.
// @internal
function _execChecked(db, sql)
  result = try(sqlite.exec(db, sql))
  if typeof(result) == "error" then return result end if
  return 0
end function

// @internal
function _ensureSchema(db)
  // Migrate atomically. A single transaction also avoids a filesystem
  // lock and journal sync for every statement on MinUX.
  sqlite.exec(db, "begin immediate")
  migrated = try(_applySchema(db))
  if typeof(migrated) != "error" then migrated = try(sqlite.exec(db, "commit")) end if
  if typeof(migrated) == "error" then
    try(sqlite.exec(db, "rollback"))
    return migrated
  end if
  return 0
end function

// @internal
function _applySchema(db)
  statements = [
    "create table if not exists vault_meta (" +
      "id integer primary key check (id = 1), " +
      "schema_version integer not null, " +
      "kdf text not null, " +
      "salt blob not null, " +
      "iterations integer not null, " +
      "verifier_nonce blob not null, " +
      "verifier blob not null, " +
      "created_at integer not null)",
    "create table if not exists profiles (" +
      "id integer primary key, " +
      "name text not null unique, " +
      "host text not null, " +
      "port integer not null, " +
      "username text not null, " +
      "auth_method text not null, " +
      "key_id integer, " +
      "notes text, " +
      "sudo_mode text not null default 'manual', " +
      "sudo_allowlist text not null default '', " +
      "sudo_window_seconds integer not null default 0, " +
      "created_at integer not null, " +
      "updated_at integer not null, " +
      "last_connected_at integer, " +
      "os_id text, " +
      "os_name text, " +
      "host_fingerprint text, " +
      "agent_fingerprint text not null default '')",
    // Keep the high-water mark across deletions, including upgraded vaults.
    "create table if not exists profile_sequence (slot integer primary key check(slot=1), last_id integer not null)",
    "insert or ignore into profile_sequence select 1, coalesce(max(id), 0) from profiles",
    "create trigger if not exists track_profile_id after insert on profiles begin " +
      "update profile_sequence set last_id = max(last_id, new.id) where slot = 1; end",
    "create table if not exists profile_secrets (" +
      "profile_id integer not null references profiles(id) on delete cascade, " +
      "field text not null, " +
      "nonce blob not null, " +
      "sealed blob not null, " +
      "primary key (profile_id, field))",
    "create table if not exists host_keys (" +
      "host_key text primary key, " +
      "key_type text not null, " +
      "fingerprint text not null, " +
      "first_seen integer not null, " +
      "last_seen integer not null)",
    "create table if not exists ssh_keys (" +
      "id integer primary key, " +
      "label text not null unique, " +
      "key_type text not null, " +
      "public_blob blob not null, " +
      "private_nonce blob not null, " +
      "private_sealed blob not null, " +
      "created_at integer not null)",
    "create table if not exists audit_log (" +
      "id integer primary key, " +
      "at_time integer not null, " +
      "actor text not null, " +
      "tool text not null, " +
      "arguments text, " +
      "result text, " +
      "session_id text)",
    "create table if not exists sessions_meta (" +
      "id text primary key, " +
      "profile_id integer not null references profiles(id) on delete cascade, " +
      "opened_at integer not null, " +
      "closed_at integer, " +
      "log_path text)",
    "create table if not exists log_replacements (session_id text primary key)",
    "create table if not exists settings (" +
      "key text primary key, " +
      "value text not null)"
  ]
  for each statement in statements
    result = _execChecked(db, statement)
    if typeof(result) == "error" then return result end if
  end for
  // Migration for vaults created before the server overview tracked connection
  // metadata. Adding an existing column fails with a duplicate-column error,
  // which is exactly the no-op this needs.
  try(sqlite.exec(db, "alter table profiles add column last_connected_at integer"))
  try(sqlite.exec(db, "alter table profiles add column os_id text"))
  try(sqlite.exec(db, "alter table profiles add column os_name text"))
  try(sqlite.exec(db, "alter table profiles add column host_fingerprint text"))
  try(sqlite.exec(db, "alter table profiles add column agent_fingerprint text not null default ''"))
  // Sudo delegation policy (M7), same idempotent migration pattern.
  try(sqlite.exec(db, "alter table profiles add column sudo_allowlist text not null default ''"))
  try(sqlite.exec(db, "alter table profiles add column sudo_window_seconds integer not null default 0"))
  // Create after the metadata migration. Even non-UI profile updates must
  // invalidate the old destination's credentials in the same statement.
  _execChecked(db, "create trigger if not exists profile_target_change after update of host, port, username on profiles " +
    "when old.host <> new.host or old.port <> new.port or old.username <> new.username begin " +
    "delete from profile_secrets where profile_id = old.id and field = 'password'; " +
    "update profiles set last_connected_at=null, os_id=null, os_name=null, host_fingerprint=null where id=new.id; end")
  return 0
end function

// Create a new vault. Fails if the file already holds a vault.
// @param path Filesystem path.
// @param password The password value.
function create(path, password)
  if typeof(password) != "string" or len(password) < 8 then
    return _error(4200, "master password must have at least 8 characters")
  end if
  db = try(sqlite.open(path))
  if typeof(db) == "error" then return db end if
  existing = try(sqlite.queryRow(db, "select count(*) from sqlite_master where type = 'table' and name = 'vault_meta'", []))
  if typeof(existing) == "error" then
    sqlite.close(db)
    return existing
  end if
  if typeof(existing) == "array" and existing[0] > 0 then
    sqlite.close(db)
    return _error(4201, "a vault already exists in " + path)
  end if
  schema = try(_ensureSchema(db))
  if typeof(schema) == "error" then
    sqlite.close(db)
    return schema
  end if
  salt = crypto.secureRandom(16)
  iterations = DEFAULT_ITERATIONS
  masterKey = _deriveMasterKey(password, salt, iterations)
  nonce = crypto.secureRandom(NONCE_LENGTH)
  sealed = gcm.seal(masterKey, nonce, bytes(VERIFIER_TEXT), bytes(VERIFIER_AAD), TAG_LENGTH)
  written = try(sqlite.run(db, "insert into vault_meta(id, schema_version, kdf, salt, iterations, verifier_nonce, verifier, created_at) values(1, ?, ?, ?, ?, ?, ?, ?)",
    [SCHEMA_VERSION, KDF_PBKDF2_SHA256, salt, iterations, nonce, sealed, _now()]))
  if typeof(written) == "error" then
    crypto.secureZero(masterKey)
    sqlite.close(db)
    return written
  end if
  return Vault(db, masterKey, salt, iterations, true)
end function

// Open and unlock an existing vault. A wrong password fails before any data is read.
// @param path Filesystem path.
// @param password The password value.
function unlock(path, password)
  db = try(sqlite.open(path))
  if typeof(db) == "error" then return db end if
  // A fresh database has no vault_meta table; the query itself fails, not just
  // the lookup. That case means "no vault here" and maps to 4202.
  row = try(sqlite.queryRow(db, "select schema_version, kdf, salt, iterations, verifier_nonce, verifier from vault_meta where id = 1", []))
  if typeof(row) != "array" then
    sqlite.close(db)
    return _error(4202, "no vault metadata in " + path)
  end if
  version = row[0]
  kdf = row[1]
  salt = row[2]
  iterations = row[3]
  nonce = row[4]
  sealed = row[5]
  if version != SCHEMA_VERSION then
    sqlite.close(db)
    return _error(4203, "unsupported vault schema version " + version)
  end if
  if kdf != KDF_PBKDF2_SHA256 then
    sqlite.close(db)
    return _error(4204, "unsupported key derivation " + kdf)
  end if
  masterKey = _deriveMasterKey(password, salt, iterations)
  plaintext = try(gcm.open(masterKey, nonce, sealed, bytes(VERIFIER_AAD), TAG_LENGTH))
  if typeof(plaintext) == "error" then
    crypto.secureZero(masterKey)
    sqlite.close(db)
    return _error(4205, "wrong master password")
  end if
  matches = crypto.constantTimeEquals(plaintext, bytes(VERIFIER_TEXT))
  crypto.secureZero(plaintext)
  if not matches then
    crypto.secureZero(masterKey)
    sqlite.close(db)
    return _error(4205, "wrong master password")
  end if
  // Apply idempotent column migrations to vaults created by older builds.
  schema = try(_ensureSchema(db))
  if typeof(schema) == "error" then
    crypto.secureZero(masterKey)
    sqlite.close(db)
    return schema
  end if
  return Vault(db, masterKey, salt, iterations, true)
end function

// Drop all key material and close the database.
// @param vault The unlocked vault.
function lock(vault)
  if vault == void then return 0 end if
  if typeof(vault.masterKey) == "bytes" then
    crypto.secureZero(vault.masterKey)
  end if
  vault.masterKey = bytes(32, 0)
  vault.unlocked = false
  sqlite.close(vault.db)
  vault.db = void
  return 0
end function

// @internal
function _requireUnlocked(vault)
  if vault == void or not vault.unlocked then return _error(4206, "vault is locked") end if
  return true
end function

// Purpose-separated subkey, so one leaked subkey cannot decrypt another purpose.
// @param vault The unlocked vault.
// @param purpose HKDF purpose label.
function subkey(vault, purpose)
  check = _requireUnlocked(vault)
  if typeof(check) == "error" then return check end if
  return subkeyWith(vault.masterKey, vault.salt, purpose)
end function

// Purpose subkey for explicit key material. The password change uses it to
// derive the new subkeys before the Vault switches to them.
// @param masterKey The master key bytes.
// @param salt The KDF salt.
// @param purpose HKDF purpose label.
function subkeyWith(masterKey, salt, purpose)
  return crypto.hkdfSha256(masterKey, salt, bytes(purpose), 32)
end function

// Encrypts bytes with AES-256-GCM and a fresh nonce.
// @param key The setting name or key material.
// @param plaintext The plaintext bytes.
// @param aad Additional authenticated data.
function sealWithKey(key, plaintext, aad)
  nonce = crypto.secureRandom(NONCE_LENGTH)
  sealed = gcm.seal(key, nonce, plaintext, bytes(aad), TAG_LENGTH)
  return Sealed(nonce, sealed)
end function

// Decrypts an AES-256-GCM payload and verifies its tag.
// @param key The setting name or key material.
// @param nonce The AES-GCM nonce.
// @param sealed The ciphertext with its tag.
// @param aad Additional authenticated data.
function openWithKey(key, nonce, sealed, aad)
  return gcm.open(key, nonce, sealed, bytes(aad), TAG_LENGTH)
end function

// True when the password reproduces the stored verifier. It derives a key and
// decrypts the verifier exactly like unlock, but keeps the current key.
// @internal
function verifyPassword(vault, password)
  check = _requireUnlocked(vault)
  if typeof(check) == "error" then return false end if
  if typeof(password) != "string" then return false end if
  row = try(sqlite.queryRow(vault.db, "select verifier_nonce, verifier from vault_meta where id = 1", []))
  if typeof(row) != "array" then return false end if
  key = _deriveMasterKey(password, vault.salt, vault.iterations)
  plaintext = try(gcm.open(key, row[0], row[1], bytes(VERIFIER_AAD), TAG_LENGTH))
  crypto.secureZero(key)
  if typeof(plaintext) == "error" then return false end if
  matches = crypto.constantTimeEquals(plaintext, bytes(VERIFIER_TEXT))
  crypto.secureZero(plaintext)
  return matches
end function

// Prepares a password change. The current password is verified and a fresh salt
// plus master key are derived; nothing is written yet.
// @param vault The unlocked vault.
// @param currentPassword The current master password.
// @param newPassword The new master password.
function planPasswordChange(vault, currentPassword, newPassword)
  check = _requireUnlocked(vault)
  if typeof(check) == "error" then return check end if
  if typeof(newPassword) != "string" or len(newPassword) < 8 then
    return _error(4210, "the new master password must have at least 8 characters")
  end if
  if not verifyPassword(vault, currentPassword) then
    return _error(4211, "current master password is wrong")
  end if
  newSalt = crypto.secureRandom(16)
  newKey = _deriveMasterKey(newPassword, newSalt, vault.iterations)
  return PasswordPlan(newKey, newSalt, vault.iterations)
end function

// Opens the transaction that re-encrypts every row under the new key.
// @param vault The unlocked vault.
function rekeyStart(vault)
  check = _requireUnlocked(vault)
  if typeof(check) == "error" then return check end if
  started = try(sqlite.exec(vault.db, "begin immediate"))
  if typeof(started) == "error" then return started end if
  return true
end function

// Re-encrypts profile_secrets inside the open transaction. The caller must also
// rekey the key store and the verifier before committing.
// @param vault The unlocked vault.
// @param plan The prepared password-change plan.
function rekeyProfileSecrets(vault, plan)
  stmt = try(sqlite.prepare(vault.db, "select profile_id, field, nonce, sealed from profile_secrets"))
  if typeof(stmt) == "error" then return stmt end if
  rows = []
  while true
    rc = try(sqlite.step(stmt))
    if typeof(rc) == "error" then
      sqlite.finalize(stmt)
      return rc
    end if
    if rc == sqlite.SQLITE_DONE then break end if
    rows = arr.append(rows, [sqlite.columnInt(stmt, 0), sqlite.columnText(stmt, 1), sqlite.columnBlob(stmt, 2), sqlite.columnBlob(stmt, 3)])
  end while
  sqlite.finalize(stmt)
  for each row in rows
    profileId = row[0]
    field = row[1]
    oldKey = subkey(vault, _secretPurpose(profileId))
    newKey = subkeyWith(plan.newKey, plan.newSalt, _secretPurpose(profileId))
    plaintext = try(openWithKey(oldKey, row[2], row[3], _secretAad(profileId, field)))
    crypto.secureZero(oldKey)
    if typeof(plaintext) == "error" then
      crypto.secureZero(newKey)
      return plaintext
    end if
    boxed = sealWithKey(newKey, plaintext, _secretAad(profileId, field))
    crypto.secureZero(newKey)
    crypto.secureZero(plaintext)
    written = try(sqlite.run(vault.db, "update profile_secrets set nonce = ?, sealed = ? where profile_id = ? and field = ?",
      [boxed.nonce, boxed.sealed, profileId, field]))
    if typeof(written) == "error" then return written end if
  end for
  return true
end function

// Writes the verifier and KDF parameters for the new password. Must run inside
// the transaction opened by rekeyStart.
// @param vault The unlocked vault.
// @param plan The prepared password-change plan.
function rekeyMeta(vault, plan)
  nonce = crypto.secureRandom(NONCE_LENGTH)
  sealed = gcm.seal(plan.newKey, nonce, bytes(VERIFIER_TEXT), bytes(VERIFIER_AAD), TAG_LENGTH)
  written = try(sqlite.run(vault.db, "update vault_meta set salt = ?, iterations = ?, verifier_nonce = ?, verifier = ? where id = 1",
    [plan.newSalt, plan.iterations, nonce, sealed]))
  if typeof(written) == "error" then return written end if
  return true
end function

// Commits the re-encryption and swaps the in-memory master key. After this the
// old password no longer opens the vault.
// @param vault The unlocked vault.
// @param plan The prepared password-change plan.
function rekeyCommit(vault, plan)
  committed = try(sqlite.exec(vault.db, "commit"))
  if typeof(committed) == "error" then return committed end if
  crypto.secureZero(vault.masterKey)
  vault.masterKey = plan.newKey
  vault.salt = plan.newSalt
  vault.iterations = plan.iterations
  plan.newKey = bytes(0)
  return true
end function

// Rolls back an interrupted password change.
// @param vault The unlocked vault.
function rekeyAbort(vault)
  try(sqlite.exec(vault.db, "rollback"))
  return 0
end function

// @internal
function _secretPurpose(profileId)
  return "profile-secret:" + profileId
end function

// @internal
function _secretAad(profileId, field)
  return "profile:" + profileId + ":" + field
end function

// Store (or replace) one encrypted profile secret. Only the vault can read it.
// @param vault The unlocked vault.
// @param profileId The profile identifier.
// @param field The secret field name.
// @param value The value to store or encode.
function setProfileSecret(vault, profileId, field, value)
  _requireUnlocked(vault)
  if typeof(value) == "string" then value = bytes(value) end if
  if typeof(value) != "bytes" then return _error(4207, "secret must be bytes or string") end if
  key = subkey(vault, _secretPurpose(profileId))
  boxed = sealWithKey(key, value, _secretAad(profileId, field))
  crypto.secureZero(key)
  written = try(sqlite.run(vault.db, "insert or replace into profile_secrets(profile_id, field, nonce, sealed) values(?, ?, ?, ?)",
    [profileId, field, boxed.nonce, boxed.sealed]))
  if typeof(written) == "error" then return written end if
  return true
end function

// Decrypts one profile secret.
// @param vault The unlocked vault.
// @param profileId The profile identifier.
// @param field The secret field name.
function getProfileSecret(vault, profileId, field)
  _requireUnlocked(vault)
  row = try(sqlite.queryRow(vault.db, "select nonce, sealed from profile_secrets where profile_id = ? and field = ?", [profileId, field]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  key = subkey(vault, _secretPurpose(profileId))
  plaintext = openWithKey(key, row[0], row[1], _secretAad(profileId, field))
  crypto.secureZero(key)
  return plaintext
end function

// Reports whether a profile secret exists.
// @param vault The unlocked vault.
// @param profileId The profile identifier.
// @param field The secret field name.
function hasProfileSecret(vault, profileId, field)
  _requireUnlocked(vault)
  row = try(sqlite.queryRow(vault.db, "select count(*) from profile_secrets where profile_id = ? and field = ?", [profileId, field]))
  if typeof(row) == "error" then return row end if
  return typeof(row) == "array" and row[0] > 0
end function

// @internal
function clearProfileSecret(vault, profileId, field)
  _requireUnlocked(vault)
  removed = try(sqlite.run(vault.db, "delete from profile_secrets where profile_id = ? and field = ?", [profileId, field]))
  if typeof(removed) == "error" then return removed end if
  return true
end function

// Plain application preferences. They contain no secrets, so they stay readable
// without a key; the vault still protects the profiles and credentials.
// @param vault The unlocked vault.
// @param key The setting name or key material.
// @param fallback Value used when the argument is absent.
function getSetting(vault, key, fallback)
  check = _requireUnlocked(vault)
  if typeof(check) == "error" then return check end if
  row = try(sqlite.queryRow(vault.db, "select value from settings where key = ?", [key]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" or typeof(row[0]) != "string" then return fallback end if
  return row[0]
end function

// Stores or replaces a plain preference value.
// @param vault The unlocked vault.
// @param key The setting name or key material.
// @param value The value to store or encode.
function setSetting(vault, key, value)
  check = _requireUnlocked(vault)
  if typeof(check) == "error" then return check end if
  written = try(sqlite.run(vault.db, "insert or replace into settings(key, value) values(?, ?)", [key, value]))
  if typeof(written) == "error" then return written end if
  return true
end function

// @internal
function audit(vault, actor, tool, arguments, result, sessionId)
  if vault == void or vault.db == void then return false end if
  written = try(sqlite.run(vault.db, "insert into audit_log(at_time, actor, tool, arguments, result, session_id) values(?, ?, ?, ?, ?, ?)",
    [_now(), actor, tool, arguments, result, sessionId]))
  if typeof(written) == "error" then return false end if
  return true
end function
