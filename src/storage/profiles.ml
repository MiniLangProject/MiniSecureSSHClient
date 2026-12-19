// Profile metadata. Secrets never live here - they go through vault.setProfileSecret
// so that only the vault can decrypt them.
package storage.profiles

import std.array as arr
import std.time as clock
import storage.sqlite as sqlite
import vault.vault as vault

struct Profile
  id,
  name,
  host,
  port,
  username,
  authMethod,
  keyId,
  notes,
  sudoMode,
  sudoAllowlist,
  sudoWindowSeconds,
  createdAt,
  updatedAt,
  lastConnectedAt,
  osId,
  osName,
  hostFingerprint
end struct

function _error(code, message)
  return error(code, "profiles: " + message)
end function

function _now()
  return clock.datetime.nowUnixMillisUtc()
end function

function _rowToProfile(row)
  return Profile(row[0], row[1], row[2], row[3], row[4], row[5], row[6], row[7], row[8], row[9], row[10], row[11], row[12], row[13], row[14], row[15], row[16])
end function

const SELECT_COLUMNS = "id, name, host, port, username, auth_method, key_id, notes, sudo_mode, sudo_allowlist, sudo_window_seconds, created_at, updated_at, last_connected_at, os_id, os_name, host_fingerprint"

function create(v, name, host, port, username, authMethod)
  timestamp = _now()
  written = try(sqlite.run(v.db, "insert into profiles(name, host, port, username, auth_method, key_id, notes, sudo_mode, sudo_allowlist, sudo_window_seconds, created_at, updated_at) values(?, ?, ?, ?, ?, null, null, 'manual', '', 0, ?, ?)",
    [name, host, port, username, authMethod, timestamp, timestamp]))
  if typeof(written) == "error" then return written end if
  return sqlite.lastInsertId(v.db)
end function

function get(v, id)
  row = try(sqlite.queryRow(v.db, "select " + SELECT_COLUMNS + " from profiles where id = ?", [id]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return _rowToProfile(row)
end function

function findByName(v, name)
  row = try(sqlite.queryRow(v.db, "select " + SELECT_COLUMNS + " from profiles where name = ?", [name]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return _rowToProfile(row)
end function

function list(v)
  stmt = try(sqlite.prepare(v.db, "select " + SELECT_COLUMNS + " from profiles order by name"))
  if typeof(stmt) == "error" then return stmt end if
  items = []
  while true
    rc = try(sqlite.step(stmt))
    if typeof(rc) == "error" then
      sqlite.finalize(stmt)
      return rc
    end if
    if rc == sqlite.SQLITE_DONE then break end if
    row = []
    for index = 0 to 16
      kind = sqlite.columnType(stmt, index)
      if kind == sqlite.COLUMN_INTEGER then
        row = arr.append(row, sqlite.columnInt(stmt, index))
      else if kind == sqlite.COLUMN_TEXT then
        row = arr.append(row, sqlite.columnText(stmt, index))
      else
        row = arr.append(row, void)
      end if
    end for
    items = arr.append(items, _rowToProfile(row))
  end while
  sqlite.finalize(stmt)
  return items
end function

function update(v, profile)
  written = try(sqlite.run(v.db, "update profiles set name = ?, host = ?, port = ?, username = ?, auth_method = ?, key_id = ?, notes = ?, sudo_mode = ?, sudo_allowlist = ?, sudo_window_seconds = ?, updated_at = ? where id = ?",
    [profile.name, profile.host, profile.port, profile.username, profile.authMethod, profile.keyId, profile.notes, profile.sudoMode, profile.sudoAllowlist, profile.sudoWindowSeconds, _now(), profile.id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Stores the sudo-delegation policy that is edited on the profile page.
function setSudoPolicy(v, id, mode, allowlist, windowSeconds)
  written = try(sqlite.run(v.db, "update profiles set sudo_mode = ?, sudo_allowlist = ?, sudo_window_seconds = ?, updated_at = ? where id = ?",
    [mode, allowlist, windowSeconds, _now(), id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Binds the profile to an authentication method. `keyId` is void for password
// profiles and the ssh_keys id for publickey profiles.
function setAuth(v, id, authMethod, keyId)
  written = try(sqlite.run(v.db, "update profiles set auth_method = ?, key_id = ?, updated_at = ? where id = ?",
    [authMethod, keyId, _now(), id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Records the metadata learned from a successful connection: when it happened,
// the server operating system and the host key fingerprint that was verified.
function setConnectionInfo(v, id, connectedAt, osId, osName, fingerprint)
  written = try(sqlite.run(v.db, "update profiles set last_connected_at = ?, os_id = ?, os_name = ?, host_fingerprint = ? where id = ?",
    [connectedAt, osId, osName, fingerprint, id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

function remove(v, id)
  written = try(sqlite.run(v.db, "delete from profiles where id = ?", [id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

function count(v)
  row = try(sqlite.queryRow(v.db, "select count(*) from profiles", []))
  if typeof(row) != "array" then return 0 end if
  return row[0]
end function
