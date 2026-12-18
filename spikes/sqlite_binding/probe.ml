// Spike: proves that MiniLang can keep an AES-256-GCM sealed secret in SQLite
// and read it back, using only the platform building blocks we plan to use:
// winsqlite3.dll (SQLite 3.53.4, ships with Windows) and std.crypto.
//
// This is not application code. It is the feasibility proof for milestone M1
// (vault + profiles) and is kept as a regression baseline.
//
// Build and run (see docs/VALIDATION.md):
//   mlc_win64.exe spikes\sqlite_binding\probe.ml probe.exe -I <compiler root>
//   probe.exe

import std.bytes as b
import std.crypto as crypto
import std.crypto.aes_gcm as gcm

extern function sqlite3_libversion() from "winsqlite3.dll" returns cstr
extern function sqlite3_open(filename as cstr, dbOut as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_close(db as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_exec(db as ptr, sql as cstr, cb as ptr, arg as ptr, errOut as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_prepare_v2(db as ptr, sql as cstr, nByte as int, stmtOut as ptr, tailOut as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_bind_blob(stmt as ptr, index as int, data as bytes, n as int, destructor as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_step(stmt as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_column_blob(stmt as ptr, col as int) from "winsqlite3.dll" returns ptr
extern function sqlite3_column_bytes(stmt as ptr, col as int) from "winsqlite3.dll" returns int
extern function sqlite3_finalize(stmt as ptr) from "winsqlite3.dll" returns int
extern function RtlCopyMemory(dst as ptr, src as ptr, n as int) from "kernel32.dll" returns void

// SQLite returns an out-parameter through a pointer. MiniLang has no "read
// pointer" builtin, so we read the two halves of the 64-bit value.
function pointerFrom(buffer)
  return b.readU32LE(buffer, 0) + b.readU32LE(buffer, 4) * 4294967296
end function

// Copy a native buffer (returned by SQLite) into a MiniLang bytes value.
function bytesFromPointer(address, length)
  target = bytes(length, 0)
  RtlCopyMemory(nativeBytesPtr(target), address, length)
  return target
end function

function fail(label)
  print "[FAIL] " + label
  return error(1, label)
end function

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    return fail(label)
  end if
end function

function expectStatus(rc, expected, label)
  if rc == expected then
    print "[OK]   " + label
  else
    return fail(label + " (rc=" + rc + ", expected " + expected + ")")
  end if
end function

function openDatabase()
  handle = bytes(8, 0)
  rc = sqlite3_open(":memory:", nativeBytesPtr(handle))
  expectStatus(rc, 0, "sqlite3_open")
  db = pointerFrom(handle)
  if db == 0 then return fail("database handle is null") end if
  return db
end function

function main(args)
  print "sqlite3 " + sqlite3_libversion()
  db = openDatabase()

  rc = sqlite3_exec(db, "create table profile_secrets (id integer primary key, nonce blob not null, sealed blob not null, aad text not null)", void, void, void)
  expectStatus(rc, 0, "create table")

  key = crypto.secureRandom(32)
  nonce = crypto.secureRandom(12)
  plaintext = bytes("s3cr3t-password-placeholder")
  aad = bytes("profile:1:password")

  sealed = gcm.seal(key, nonce, plaintext, aad, 16)
  if typeof(sealed) == "error" then return sealed end if
  expect(len(sealed) == len(plaintext) + 16, "seal appends the 16 byte tag")

  insertHandle = bytes(8, 0)
  rc = sqlite3_prepare_v2(db, "insert into profile_secrets(nonce, sealed, aad) values(?, ?, 'profile:1:password')", -1, nativeBytesPtr(insertHandle), void)
  expectStatus(rc, 0, "prepare insert")
  insertStmt = pointerFrom(insertHandle)
  rc = sqlite3_bind_blob(insertStmt, 1, nonce, len(nonce), -1)
  expectStatus(rc, 0, "bind nonce")
  rc = sqlite3_bind_blob(insertStmt, 2, sealed, len(sealed), -1)
  expectStatus(rc, 0, "bind sealed")
  rc = sqlite3_step(insertStmt)
  expectStatus(rc, 101, "insert completes")
  rc = sqlite3_finalize(insertStmt)
  expectStatus(rc, 0, "finalize insert")

  selectHandle = bytes(8, 0)
  rc = sqlite3_prepare_v2(db, "select nonce, sealed from profile_secrets where id = 1", -1, nativeBytesPtr(selectHandle), void)
  expectStatus(rc, 0, "prepare select")
  selectStmt = pointerFrom(selectHandle)
  rc = sqlite3_step(selectStmt)
  expectStatus(rc, 100, "select returns a row")
  storedNonce = bytesFromPointer(sqlite3_column_blob(selectStmt, 0), sqlite3_column_bytes(selectStmt, 0))
  storedSealed = bytesFromPointer(sqlite3_column_blob(selectStmt, 1), sqlite3_column_bytes(selectStmt, 1))
  rc = sqlite3_finalize(selectStmt)
  expectStatus(rc, 0, "finalize select")

  expect(storedNonce == nonce, "nonce survives the roundtrip")
  expect(storedSealed == sealed, "ciphertext survives the roundtrip")

  recovered = try(gcm.open(key, storedNonce, storedSealed, aad, 16))
  expect(typeof(recovered) != "error", "sealed value decrypts")
  expect(recovered == plaintext, "plaintext matches")

  tampered = b.copy(storedSealed)
  tampered[0] = tampered[0] ^ 1
  rejected = try(gcm.open(key, storedNonce, tampered, aad, 16))
  expect(typeof(rejected) == "error", "tampered ciphertext is rejected")

  wrongAad = try(gcm.open(key, storedNonce, storedSealed, bytes("profile:2:password"), 16))
  expect(typeof(wrongAad) == "error", "wrong AAD is rejected")

  rc = sqlite3_close(db)
  expectStatus(rc, 0, "sqlite3_close")

  print "sqlite binding: all checks passed"
  return 0
end function
