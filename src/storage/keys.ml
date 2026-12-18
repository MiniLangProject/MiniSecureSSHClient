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

struct KeyRecord
  id,
  label,
  keyType,
  publicBlob,
  comment,
  createdAt
end struct

function _error(code, message)
  return error(code, "keys: " + message)
end function

function _purpose(id)
  return "ssh-key:" + id
end function

function _aad(id)
  return "ssh-key:" + id + ":private"
end function

// Stores a freshly generated key pair. The private scalar is encrypted before it
// touches SQLite and is wiped from the caller's key object afterwards.
function create(v, key)
  existing = sqlite.queryRow(v.db, "select count(*) from ssh_keys where label = ?", [key.label])
  if typeof(existing) == "array" and existing[0] > 0 then return _error(4501, "key label already exists") end if
  placeholder = bytes(0)
  sqlite.run(v.db, "insert into ssh_keys(label, key_type, public_blob, private_nonce, private_sealed, created_at) values(?, ?, ?, ?, ?, ?)",
    [key.label, key.algorithm, key.publicBlob, placeholder, placeholder, clock.datetime.nowUnixMillisUtc()])
  id = sqlite.lastInsertId(v.db)
  subkey = vault.subkey(v, _purpose(id))
  boxed = vault.sealWithKey(subkey, key.privateKey, _aad(id))
  crypto.secureZero(subkey)
  sqlite.run(v.db, "update ssh_keys set private_nonce = ?, private_sealed = ? where id = ?", [boxed.nonce, boxed.sealed, id])
  return id
end function

function get(v, id)
  row = sqlite.queryRow(v.db, "select id, label, key_type, public_blob, created_at from ssh_keys where id = ?", [id])
  if typeof(row) != "array" then return void end if
  return KeyRecord(row[0], row[1], row[2], row[3], "", row[4])
end function

function findByName(v, label)
  row = sqlite.queryRow(v.db, "select id, label, key_type, public_blob, created_at from ssh_keys where label = ?", [label])
  if typeof(row) != "array" then return void end if
  return KeyRecord(row[0], row[1], row[2], row[3], "", row[4])
end function

function list(v)
  stmt = sqlite.prepare(v.db, "select id, label, key_type, public_blob, created_at from ssh_keys order by label")
  items = []
  while true
    rc = sqlite.step(stmt)
    if rc == sqlite.SQLITE_DONE then break end if
    items = arr.append(items, KeyRecord(sqlite.columnInt(stmt, 0), sqlite.columnText(stmt, 1), sqlite.columnText(stmt, 2), sqlite.columnBlob(stmt, 3), "", sqlite.columnInt(stmt, 4)))
  end while
  sqlite.finalize(stmt)
  return items
end function

// Decrypts the private scalar for the SSH engine. Only the engine calls this,
// and it wipes the result after signing.
function loadPrivate(v, id)
  row = sqlite.queryRow(v.db, "select private_nonce, private_sealed from ssh_keys where id = ?", [id])
  if typeof(row) != "array" then return _error(4502, "key not found") end if
  subkey = vault.subkey(v, _purpose(id))
  privateKey = vault.openWithKey(subkey, row[0], row[1], _aad(id))
  crypto.secureZero(subkey)
  return privateKey
end function

function publicLine(record)
  encoded = base64.toBase64(record.publicBlob)
  line = record.keyType + " " + encoded
  if record.comment != "" then line = line + " " + record.comment end if
  return line
end function

function fingerprint(record)
  return clientkey.fingerprint(record.publicBlob)
end function

function remove(v, id)
  sqlite.run(v.db, "delete from ssh_keys where id = ?", [id])
  return sqlite.changes(v.db) > 0
end function
