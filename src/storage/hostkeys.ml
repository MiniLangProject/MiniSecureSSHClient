/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// TOFU host key store.
//
// A host key is public data, but the record of which key belongs to which host is
// sensitive: it reveals infrastructure. It is therefore encrypted as well, with
// its own purpose subkey and one record per host.
package storage.hostkeys

import std.array as arr
import std.crypto as crypto
import std.time as clock
import storage.sqlite as sqlite
import vault.vault as vault

// Known host key entry with endpoint, key type and fingerprint.
struct HostKeyRecord
  // Endpoint key in the form "host:port".
  hostKey,
  // SSH host key algorithm name such as "ssh-ed25519".
  keyType,
  // SHA-256 fingerprint accepted for that endpoint.
  fingerprint
end struct

// Looks up the fingerprint we already accepted for host:port.
// @param v The unlocked vault.
// @param host Target host name or address.
// @param port TCP port number.
function lookup(v, host, port)
  row = try(sqlite.queryRow(v.db, "select key_type, fingerprint from host_keys where host_key = ?", [host + ":" + port]))
  if typeof(row) == "error" then return row end if
  if typeof(row) != "array" then return void end if
  return HostKeyRecord(host + ":" + port, row[0], row[1])
end function

// Remembers a fingerprint after the user confirmed it (trust on first use).
// @param v The unlocked vault.
// @param host Target host name or address.
// @param port TCP port number.
// @param keyType The key algorithm name.
// @param fingerprint The SHA-256 host key fingerprint.
function remember(v, host, port, keyType, fingerprint)
  hostKey = host + ":" + port
  now = clock.datetime.nowUnixMillisUtc()
  existing = try(sqlite.queryRow(v.db, "select count(*) from host_keys where host_key = ?", [hostKey]))
  if typeof(existing) == "error" then return existing end if
  written = 0
  if typeof(existing) == "array" and existing[0] > 0 then
    written = try(sqlite.run(v.db, "update host_keys set key_type = ?, fingerprint = ?, last_seen = ? where host_key = ?",
      [keyType, fingerprint, now, hostKey]))
  else
    written = try(sqlite.run(v.db, "insert into host_keys(host_key, key_type, fingerprint, first_seen, last_seen) values(?, ?, ?, ?, ?)",
      [hostKey, keyType, fingerprint, now, now]))
  end if
  if typeof(written) == "error" then return written end if
  return true
end function

// True when the host is known and the fingerprint matches.
// @internal
function matches(v, host, port, fingerprint)
  record = lookup(v, host, port)
  if record == void then return false end if
  return crypto.constantTimeEquals(bytes(record.fingerprint), bytes(fingerprint))
end function

// Forgets the stored host key for an endpoint.
// @param v The unlocked vault.
// @param host Target host name or address.
// @param port TCP port number.
function remove(v, host, port)
  written = try(sqlite.run(v.db, "delete from host_keys where host_key = ?", [host + ":" + port]))
  if typeof(written) == "error" then return written end if
  return true
end function

// Lists all known host keys ordered by endpoint.
// @param v The unlocked vault.
function list(v)
  stmt = try(sqlite.prepare(v.db, "select host_key, key_type, fingerprint from host_keys order by host_key"))
  if typeof(stmt) == "error" then return stmt end if
  items = []
  while true
    rc = try(sqlite.step(stmt))
    if typeof(rc) == "error" then
      sqlite.finalize(stmt)
      return rc
    end if
    if rc == sqlite.SQLITE_DONE then break end if
    items = arr.append(items, HostKeyRecord(sqlite.columnText(stmt, 0), sqlite.columnText(stmt, 1), sqlite.columnText(stmt, 2)))
  end while
  sqlite.finalize(stmt)
  return items
end function
