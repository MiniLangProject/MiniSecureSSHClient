// MiniSecureSSHClient - thin binding for the SQLite that ships with Windows.
//
// winsqlite3.dll exports the normal sqlite3 C API, so no import library and no
// C toolchain are needed. Only what this project uses is declared here.
//
// Rules for callers:
//   - every prepared statement must be finalized (use the helpers below or
//     finalize explicitly), otherwise the database file stays locked
//   - errors are returned as MiniLang error values, never as silent defaults
package storage.sqlite

import std.bytes as b
import std.array as arr

extern function sqlite3_open(filename as cstr, dbOut as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_close(db as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_errmsg(db as ptr) from "winsqlite3.dll" returns cstr
extern function sqlite3_exec(db as ptr, sql as cstr, cb as ptr, arg as ptr, errOut as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_prepare_v2(db as ptr, sql as cstr, nByte as int, stmtOut as ptr, tailOut as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_bind_null(stmt as ptr, index as int) from "winsqlite3.dll" returns int
extern function sqlite3_bind_int64(stmt as ptr, index as int, value as i64) from "winsqlite3.dll" returns int
extern function sqlite3_bind_text(stmt as ptr, index as int, value as cstr, n as int, destructor as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_bind_blob(stmt as ptr, index as int, data as bytes, n as int, destructor as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_step(stmt as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_reset(stmt as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_finalize(stmt as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_column_type(stmt as ptr, index as int) from "winsqlite3.dll" returns int
extern function sqlite3_column_int64(stmt as ptr, index as int) from "winsqlite3.dll" returns i64
extern function sqlite3_column_text(stmt as ptr, index as int) from "winsqlite3.dll" returns ptr
extern function sqlite3_column_blob(stmt as ptr, index as int) from "winsqlite3.dll" returns ptr
extern function sqlite3_column_bytes(stmt as ptr, index as int) from "winsqlite3.dll" returns int
extern function sqlite3_column_count(stmt as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_changes(db as ptr) from "winsqlite3.dll" returns int
extern function sqlite3_last_insert_rowid(db as ptr) from "winsqlite3.dll" returns i64
extern function RtlCopyMemory(dst as ptr, src as ptr, n as int) from "kernel32.dll" returns void

const SQLITE_OK = 0
const SQLITE_ROW = 100
const SQLITE_DONE = 101
const SQLITE_TRANSIENT = -1

const COLUMN_INTEGER = 1
const COLUMN_FLOAT = 2
const COLUMN_TEXT = 3
const COLUMN_BLOB = 4
const COLUMN_NULL = 5

struct Db
  handle
end struct

struct Stmt
  handle,
  db
end struct

function _error(code, message)
  return error(code, "sqlite: " + message)
end function

function _message(db)
  if db == void then return "unknown error" end if
  text = sqlite3_errmsg(db.handle)
  if typeof(text) != "string" then return "unknown error" end if
  return text
end function

function _checkRc(db, rc, operation)
  if rc == SQLITE_OK then return rc end if
  return _error(4100, operation + " failed: " + _message(db))
end function

// Open (and create) a database file. Callers get a validated handle.
function open(path)
  pointerBuffer = bytes(8, 0)
  rc = sqlite3_open(path, nativeBytesPtr(pointerBuffer))
  handle = b.readU64LE(pointerBuffer, 0)
  if rc != SQLITE_OK then
    if handle != 0 then sqlite3_close(handle) end if
    return _error(4101, "cannot open database " + path + " (rc=" + rc + ")")
  end if
  db = Db(handle)
  _checkRc(db, sqlite3_exec(handle, "pragma foreign_keys = on", void, void, void), "enable foreign keys")
  _checkRc(db, sqlite3_exec(handle, "pragma busy_timeout = 5000", void, void, void), "set busy timeout")
  return db
end function

function close(db)
  if db == void then return 0 end if
  if db.handle == 0 then return 0 end if
  handle = db.handle
  db.handle = 0
  return sqlite3_close(handle)
end function

// Execute a statement that returns no rows (DDL, pragma, insert without result).
function exec(db, sql)
  rc = sqlite3_exec(db.handle, sql, void, void, void)
  return _checkRc(db, rc, "exec \"" + sql + "\"")
end function

function prepare(db, sql)
  pointerBuffer = bytes(8, 0)
  rc = sqlite3_prepare_v2(db.handle, sql, -1, nativeBytesPtr(pointerBuffer), void)
  if rc != SQLITE_OK then return _error(4102, "prepare failed: " + _message(db) + " in \"" + sql + "\"") end if
  handle = b.readU64LE(pointerBuffer, 0)
  if handle == 0 then return _error(4103, "prepare returned no statement for \"" + sql + "\"") end if
  return Stmt(handle, db)
end function

function bindText(stmt, index, value)
  rc = sqlite3_bind_text(stmt.handle, index, value, -1, SQLITE_TRANSIENT)
  return _checkRc(stmt.db, rc, "bind text " + index)
end function

function bindBlob(stmt, index, value)
  rc = sqlite3_bind_blob(stmt.handle, index, value, len(value), SQLITE_TRANSIENT)
  return _checkRc(stmt.db, rc, "bind blob " + index)
end function

function bindInt(stmt, index, value)
  rc = sqlite3_bind_int64(stmt.handle, index, value)
  return _checkRc(stmt.db, rc, "bind int " + index)
end function

function bindNull(stmt, index)
  rc = sqlite3_bind_null(stmt.handle, index)
  return _checkRc(stmt.db, rc, "bind null " + index)
end function

// 100 = row available, 101 = done, anything else is an error.
function step(stmt)
  rc = sqlite3_step(stmt.handle)
  if rc == SQLITE_ROW or rc == SQLITE_DONE then return rc end if
  return _error(4104, "step failed: " + _message(stmt.db))
end function

function finalize(stmt)
  if stmt == void then return 0 end if
  handle = stmt.handle
  stmt.handle = 0
  return sqlite3_finalize(handle)
end function

function columnType(stmt, index)
  return sqlite3_column_type(stmt.handle, index)
end function

function columnIsNull(stmt, index)
  return sqlite3_column_type(stmt.handle, index) == COLUMN_NULL
end function

function columnInt(stmt, index)
  return sqlite3_column_int64(stmt.handle, index)
end function

function columnText(stmt, index)
  kind = sqlite3_column_type(stmt.handle, index)
  if kind == COLUMN_NULL then return void end if
  address = sqlite3_column_text(stmt.handle, index)
  length = sqlite3_column_bytes(stmt.handle, index)
  if address == 0 then return void end if
  data = bytes(length, 0)
  RtlCopyMemory(nativeBytesPtr(data), address, length)
  return b.decodeUtf8(data)
end function

function columnBlob(stmt, index)
  kind = sqlite3_column_type(stmt.handle, index)
  if kind == COLUMN_NULL then return void end if
  address = sqlite3_column_blob(stmt.handle, index)
  length = sqlite3_column_bytes(stmt.handle, index)
  if length == 0 then return bytes(0) end if
  if address == 0 then return void end if
  data = bytes(length, 0)
  RtlCopyMemory(nativeBytesPtr(data), address, length)
  return data
end function

function changes(db)
  return sqlite3_changes(db.handle)
end function

function lastInsertId(db)
  return sqlite3_last_insert_rowid(db.handle)
end function

// Convenience: run a single-row query and copy the first row into an array of
// column values (string, bytes, int or void). Returns void when there is no row.
function queryRow(db, sql, parameters)
  stmt = prepare(db, sql)
  _bindAll(stmt, parameters)
  rc = step(stmt)
  if rc == SQLITE_DONE then
    finalize(stmt)
    return void
  end if
  count = sqlite3_column_count(stmt.handle)
  values = []
  for index = 0 to count - 1
    kind = columnType(stmt, index)
    if kind == COLUMN_INTEGER then
      values = arr.append(values, columnInt(stmt, index))
    else if kind == COLUMN_TEXT then
      values = arr.append(values, columnText(stmt, index))
    else if kind == COLUMN_BLOB then
      values = arr.append(values, columnBlob(stmt, index))
    else
      values = arr.append(values, void)
    end if
  end for
  finalize(stmt)
  return values
end function

// Convenience: run a statement with parameters and finalize it.
function run(db, sql, parameters)
  stmt = prepare(db, sql)
  _bindAll(stmt, parameters)
  rc = step(stmt)
  finalize(stmt)
  return rc
end function

function _bindAll(stmt, parameters)
  index = 1
  for each parameter in parameters
    if typeof(parameter) == "string" then
      bindText(stmt, index, parameter)
    else if typeof(parameter) == "bytes" then
      bindBlob(stmt, index, parameter)
    else if typeof(parameter) == "int" then
      bindInt(stmt, index, parameter)
    else
      bindNull(stmt, index)
    end if
    index = index + 1
  end for
end function
