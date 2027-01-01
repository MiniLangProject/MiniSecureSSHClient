/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Profile metadata. Secrets never live here - they go through vault.setProfileSecret
// so that only the vault can decrypt them.
package storage.profiles

import std.array as arr
import std.time as clock
import storage.sqlite as sqlite
import vault.vault as vault

// Connection profile with target, auth method, notes, sudo policy and last connection data.
struct Profile
  // Integer primary key of the profile row.
  id,
  // Unique display name chosen by the user.
  name,
  // Host name or IP address of the SSH server.
  host,
  // TCP port of the SSH service.
  port,
  // Login user name sent during authentication.
  username,
  // Authentication method: "password" or "publickey".
  authMethod,
  // ssh_keys id for publickey profiles, void for password profiles.
  keyId,
  // Free-text notes that contain no secret material.
  notes,
  // Sudo delegation mode: "manual", "assist" or "nopasswd".
  sudoMode,
  // Comma-separated commands allowed without a fresh approval.
  sudoAllowlist,
  // Seconds an approval stays valid; 0 disables the window.
  sudoWindowSeconds,
  // Unix time in milliseconds when the profile was inserted.
  createdAt,
  // Unix time in milliseconds of the last metadata write.
  updatedAt,
  // Unix time in milliseconds of the last successful connect, or void.
  lastConnectedAt,
  // Detected server OS identifier such as "debian", or void.
  osId,
  // Human-readable detected server OS name, or void.
  osName,
  // SHA-256 fingerprint of the verified host key, or void.
  hostFingerprint,
  // Public fingerprint of the specific locally managed SSH agent identity.
  agentFingerprint
end struct

// @internal
function _error(code, message)
  return error(code, "profiles: " + message)
end function

// @internal
function _now()
  return clock.datetime.nowUnixMillisUtc()
end function

// @internal
function _rowToProfile(row)
  return Profile(row[0], row[1], row[2], row[3], row[4], row[5], row[6], row[7], row[8], row[9], row[10], row[11], row[12], row[13], row[14], row[15], row[16], row[17])
end function

// @internal
const SELECT_COLUMNS = "id, name, host, port, username, auth_method, key_id, notes, sudo_mode, sudo_allowlist, sudo_window_seconds, created_at, updated_at, last_connected_at, os_id, os_name, host_fingerprint, agent_fingerprint"

// Inserts a profile and returns its new id.
// @param v The unlocked vault.
// @param name The display name.
// @param host Target host name or address.
// @param port TCP port number.
// @param username The login user name.
// @param authMethod The authentication method.
// @param keyId Identifier of the stored login key, or void without a vault key.
// @param agentFingerprint Fingerprint of the selected agent key, empty for other methods.
function create(v, name, host, port, username, authMethod, keyId = void, agentFingerprint = "")
  timestamp = _now()
  written = try(sqlite.run(v.db, "insert into profiles(id, name, host, port, username, auth_method, key_id, agent_fingerprint, notes, sudo_mode, sudo_allowlist, sudo_window_seconds, created_at, updated_at) values((select last_id + 1 from profile_sequence where slot=1), ?, ?, ?, ?, ?, ?, ?, null, 'manual', '', 0, ?, ?)",
    [name, host, port, username, authMethod, keyId, agentFingerprint, timestamp, timestamp]))
  if typeof(written) == "error" then return written end if
  return sqlite.lastInsertId(v.db)
end function

// Compare profile ID, host, port and user to determine whether saved credentials still apply.
// @param a Original server profile.
// @param other Candidate profile to compare with the original.
function sameTarget(a, other)
  if a is void or other is void then return false end if
  return a.id == other.id and a.host == other.host and a.port == other.port and a.username == other.username
end function

// Persist connection details, authentication choices and delegation settings together.
// @param v Unlocked vault providing the database and session key material.
// @param id Profile identifier, negative to create a new profile.
// @param name Profile display name.
// @param host SSH server hostname or IP address.
// @param port TCP port of the SSH service.
// @param user Remote login name.
// @param method Authentication method selected for this profile.
// @param keyId Identifier of the stored login key, or void without a vault key.
// @param fingerprint Fingerprint of the selected agent key, empty for other methods.
// @param mode Sudo delegation mode for the saved connection.
// @param allowlist Commands permitted by the profile's sudo policy.
// @param seconds Sudo confirmation reuse interval in seconds.
// @param password Password supplied for the profile update.
function _store(v, id, name, host, port, user, method, keyId, fingerprint, mode, allowlist, seconds, password)
  if id < 0 then
    id = create(v, name, host, port, user, method, keyId, fingerprint)
    setSudoPolicy(v, id, mode, allowlist, seconds)
  else
    profile = get(v, id)
    if profile is void then return _error(4208, "profile no longer exists") end if
    profile.name = name
    profile.host = host
    profile.port = port
    profile.username = user
    profile.authMethod = method
    profile.keyId = keyId
    profile.agentFingerprint = fingerprint
    profile.sudoMode = mode
    profile.sudoAllowlist = allowlist
    profile.sudoWindowSeconds = seconds
    if not update(v, profile) then return _error(4208, "profile update failed") end if
  end if
  if len(password) > 0 then vault.setProfileSecret(v, id, "password", password) end if
  sqlite.exec(v.db, "commit")
  return id
end function

// A failed secret write must also roll back changes to the target and policy.
// @param v Unlocked vault providing the database and session key material.
// @param id Profile identifier, negative to create a new profile.
// @param name Profile display name.
// @param host SSH server hostname or IP address.
// @param port TCP port of the SSH service.
// @param user Remote login name.
// @param method Authentication method selected for this profile.
// @param keyId Identifier of the stored login key, or void without a vault key.
// @param fingerprint Fingerprint of the selected agent key, empty for other methods.
// @param mode Sudo delegation mode for the saved connection.
// @param allowlist Commands permitted by the profile's sudo policy.
// @param seconds Sudo confirmation reuse interval in seconds.
// @param password Password supplied for the profile update.
function save(v, id, name, host, port, user, method, keyId, fingerprint, mode, allowlist, seconds, password)
  sqlite.exec(v.db, "begin immediate")
  result = try(_store(v, id, name, host, port, user, method, keyId, fingerprint, mode, allowlist, seconds, password))
  if typeof(result) == "error" then try(sqlite.exec(v.db, "rollback")) end if
  return result
end function

// Loads one profile by id.
// @param v The unlocked vault.
// @param id The record or request identifier.
function get(v, id)
  row = try(sqlite.queryRow(v.db, "select " + SELECT_COLUMNS + " from profiles where id = ?", [id]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return _rowToProfile(row)
end function

// @internal
function findByName(v, name)
  row = try(sqlite.queryRow(v.db, "select " + SELECT_COLUMNS + " from profiles where name = ?", [name]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return _rowToProfile(row)
end function

// Lists all profiles ordered by name.
// @param v The unlocked vault.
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
    for index = 0 to 17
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

// Writes all editable profile fields back to the database.
// @param v The unlocked vault.
// @param profile The profile record.
function update(v, profile)
  written = try(sqlite.run(v.db, "update profiles set name = ?, host = ?, port = ?, username = ?, auth_method = ?, key_id = ?, agent_fingerprint = ?, notes = ?, sudo_mode = ?, sudo_allowlist = ?, sudo_window_seconds = ?, updated_at = ? where id = ?",
    [profile.name, profile.host, profile.port, profile.username, profile.authMethod, profile.keyId, profile.agentFingerprint, profile.notes, profile.sudoMode, profile.sudoAllowlist, profile.sudoWindowSeconds, _now(), profile.id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Stores the sudo-delegation policy that is edited on the profile page.
// @param v The unlocked vault.
// @param id The record or request identifier.
// @param mode The sudo mode.
// @param allowlist Comma-separated command allowlist.
// @param windowSeconds Approval window in seconds.
function setSudoPolicy(v, id, mode, allowlist, windowSeconds)
  written = try(sqlite.run(v.db, "update profiles set sudo_mode = ?, sudo_allowlist = ?, sudo_window_seconds = ?, updated_at = ? where id = ?",
    [mode, allowlist, windowSeconds, _now(), id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Binds the profile to an authentication method. `keyId` is void for password
// profiles and the ssh_keys id for publickey profiles.
// @param v The unlocked vault.
// @param id The record or request identifier.
// @param authMethod The authentication method.
// @param keyId The key identifier or void.
// @param agentFingerprint Fingerprint of the selected agent key, empty for other methods.
function setAuth(v, id, authMethod, keyId, agentFingerprint = "")
  written = try(sqlite.run(v.db, "update profiles set auth_method = ?, key_id = ?, agent_fingerprint = ?, updated_at = ? where id = ?",
    [authMethod, keyId, agentFingerprint, _now(), id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Records the metadata learned from a successful connection: when it happened,
// the server operating system and the host key fingerprint that was verified.
// @param v The unlocked vault.
// @param id The record or request identifier.
// @param connectedAt Timestamp of the last connection.
// @param osId Detected operating system id.
// @param osName Detected operating system name.
// @param fingerprint The SHA-256 host key fingerprint.
function setConnectionInfo(v, id, connectedAt, osId, osName, fingerprint)
  written = try(sqlite.run(v.db, "update profiles set last_connected_at = ?, os_id = ?, os_name = ?, host_fingerprint = ? where id = ?",
    [connectedAt, osId, osName, fingerprint, id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// Deletes a profile and its stored secrets.
// @param v The unlocked vault.
// @param id The record or request identifier.
function remove(v, id)
  written = try(sqlite.run(v.db, "delete from profiles where id = ?", [id]))
  if typeof(written) == "error" then return written end if
  return sqlite.changes(v.db) > 0
end function

// @internal
function count(v)
  row = try(sqlite.queryRow(v.db, "select count(*) from profiles", []))
  if typeof(row) != "array" then return 0 end if
  return row[0]
end function
