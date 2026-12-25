/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH key store. Public halves live in clear columns, private halves only as
// AES-GCM ciphertext under a per-key vault subkey.
package storage.keys

import std.array as arr
import std.crypto as crypto
import std.encoding.base64 as base64
import std.time as clock
import storage.sqlite as sqlite
import vault.vault as vault
import ssh.clientkey as clientkey

// Stored key metadata without private material.
struct KeyRecord
  // Integer primary key of the ssh_keys row.
  id,
  // Unique label that identifies the key in the UI.
  label,
  // SSH key algorithm name such as "ssh-ed25519".
  keyType,
  // Raw OpenSSH wire encoding of the public key.
  publicBlob,
  // Optional comment appended to the public key line.
  comment,
  // Unix time in milliseconds when the key was stored.
  createdAt
end struct

// @internal
function _error(code, message)
  return error(code, "keys: " + message)
end function

// @internal
function _purpose(id)
  return "ssh-key:" + id
end function

// @internal
function _aad(id)
  return "ssh-key:" + id + ":private"
end function

// Stores a freshly generated key pair. The private scalar is encrypted before it
// touches SQLite and is wiped from the caller's key object afterwards.
// @param v The unlocked vault.
// @param key The setting name or key material.
function create(v, key)
  existing = try(sqlite.queryRow(v.db, "select count(*) from ssh_keys where label = ?", [key.label]))
  if typeof(existing) == "error" then return existing end if
  if typeof(existing) == "array" and existing[0] > 0 then return _error(4501, "key label already exists") end if
  placeholder = bytes(0)
  written = try(sqlite.run(v.db, "insert into ssh_keys(label, key_type, public_blob, private_nonce, private_sealed, created_at) values(?, ?, ?, ?, ?, ?)",
    [key.label, key.algorithm, key.publicBlob, placeholder, placeholder, clock.datetime.nowUnixMillisUtc()]))
  if typeof(written) == "error" then return written end if
  id = sqlite.lastInsertId(v.db)
  subkey = vault.subkey(v, _purpose(id))
  boxed = vault.sealWithKey(subkey, key.privateKey, _aad(id))
  crypto.secureZero(subkey)
  stored = try(sqlite.run(v.db, "update ssh_keys set private_nonce = ?, private_sealed = ? where id = ?", [boxed.nonce, boxed.sealed, id]))
  if typeof(stored) == "error" then return stored end if
  return id
end function

// Renames a stored key. The key material stays encrypted under the same
// subkey, so only the label changes.
// @param v The unlocked vault.
// @param id The record identifier.
// @param label The new label, already cleaned by the caller.
function rename(v, id, label)
  duplicate = try(sqlite.queryRow(v.db, "select count(*) from ssh_keys where label = ? and id <> ?", [label, id]))
  if typeof(duplicate) == "error" then return duplicate end if
  if typeof(duplicate) == "array" and duplicate[0] > 0 then
    return _error(4501, "key label already exists")
  end if
  written = try(sqlite.run(v.db, "update ssh_keys set label = ? where id = ?", [label, id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Loads one key record by id.
// @param v The unlocked vault.
// @param id The record or request identifier.
function get(v, id)
  row = try(sqlite.queryRow(v.db, "select id, label, key_type, public_blob, created_at from ssh_keys where id = ?", [id]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return KeyRecord(row[0], row[1], row[2], row[3], "", row[4])
end function

// @internal
function findByName(v, label)
  row = try(sqlite.queryRow(v.db, "select id, label, key_type, public_blob, created_at from ssh_keys where label = ?", [label]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return KeyRecord(row[0], row[1], row[2], row[3], "", row[4])
end function

// Lists all key records ordered by label.
// @param v The unlocked vault.
function list(v)
  stmt = try(sqlite.prepare(v.db, "select id, label, key_type, public_blob, created_at from ssh_keys order by label"))
  if typeof(stmt) == "error" then return stmt end if
  items = []
  while true
    rc = try(sqlite.step(stmt))
    if typeof(rc) == "error" then
      sqlite.finalize(stmt)
      return rc
    end if
    if rc == sqlite.SQLITE_DONE then break end if
    items = arr.append(items, KeyRecord(sqlite.columnInt(stmt, 0), sqlite.columnText(stmt, 1), sqlite.columnText(stmt, 2), sqlite.columnBlob(stmt, 3), "", sqlite.columnInt(stmt, 4)))
  end while
  sqlite.finalize(stmt)
  return items
end function

// Decrypts the private scalar for the SSH engine. Only the engine calls this,
// and it wipes the result after signing.
// @param v The unlocked vault.
// @param id The record or request identifier.
function loadPrivate(v, id)
  row = try(sqlite.queryRow(v.db, "select private_nonce, private_sealed from ssh_keys where id = ?", [id]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return _error(4502, "key not found") end if
  subkey = vault.subkey(v, _purpose(id))
  privateKey = vault.openWithKey(subkey, row[0], row[1], _aad(id))
  crypto.secureZero(subkey)
  return privateKey
end function

// Re-encrypts every private key under new vault key material. Runs inside the
// password-change transaction; the key file formats stay untouched.
// @param v The unlocked vault.
// @param plan The prepared password-change plan.
function rekey(v, plan)
  stmt = try(sqlite.prepare(v.db, "select id, private_nonce, private_sealed from ssh_keys"))
  if typeof(stmt) == "error" then return stmt end if
  rows = []
  while true
    rc = try(sqlite.step(stmt))
    if typeof(rc) == "error" then
      sqlite.finalize(stmt)
      return rc
    end if
    if rc == sqlite.SQLITE_DONE then break end if
    rows = arr.append(rows, [sqlite.columnInt(stmt, 0), sqlite.columnBlob(stmt, 1), sqlite.columnBlob(stmt, 2)])
  end while
  sqlite.finalize(stmt)
  for each row in rows
    id = row[0]
    if len(row[1]) > 0 and len(row[2]) > 0 then
      oldKey = vault.subkey(v, _purpose(id))
      newKey = vault.subkeyWith(plan.newKey, plan.newSalt, _purpose(id))
      plaintext = try(vault.openWithKey(oldKey, row[1], row[2], _aad(id)))
      crypto.secureZero(oldKey)
      if typeof(plaintext) == "error" then
        crypto.secureZero(newKey)
        return plaintext
      end if
      boxed = vault.sealWithKey(newKey, plaintext, _aad(id))
      crypto.secureZero(newKey)
      crypto.secureZero(plaintext)
      written = try(sqlite.run(v.db, "update ssh_keys set private_nonce = ?, private_sealed = ? where id = ?",
        [boxed.nonce, boxed.sealed, id]))
      if typeof(written) == "error" then return written end if
    end if
  end for
  return true
end function

// Renders a key record as an OpenSSH public key line.
// @param record The key record.
function publicLine(record)
  encoded = base64.toBase64(record.publicBlob)
  line = record.keyType + " " + encoded
  if record.comment != "" then line = line + " " + record.comment end if
  return line
end function

// Returns the SHA-256 fingerprint of a stored key.
// @param record The key record.
function fingerprint(record)
  return clientkey.fingerprint(record.publicBlob)
end function

// Deletes a key record.
// @param v The unlocked vault.
// @param id The record or request identifier.
function remove(v, id)
  written = try(sqlite.run(v.db, "delete from ssh_keys where id = ?", [id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// True while a profile authenticates with this key. The key manager refuses to
// delete such a key, so a profile never points at a missing key.
// @param v The unlocked vault.
// @param id The record or request identifier.
function inUse(v, id)
  row = try(sqlite.queryRow(v.db, "select count(*) from profiles where key_id = ?", [id]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return false end if
  return row[0] > 0
end function
