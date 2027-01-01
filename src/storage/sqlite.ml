/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Shared SQLite binding for Windows, Linux and MinUX.
//
// The MinUX package includes its own build of SQLite with the Unix VFS.
// All three targets use the standard sqlite3 C API.
//
// Rules for callers:
//   - every prepared statement must be finalized (use the helpers below or
//     finalize explicitly), otherwise the database file stays locked
//   - errors are returned as MiniLang error values, never as silent defaults
package storage.sqlite

import std.bytes as b
import std.array as arr

#if TARGET_OS == "windows"
// @internal
extern function sqlite3_open(filename as cstr, dbOut as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_close(db as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_errmsg(db as ptr) from "winsqlite3.dll" returns cstr
// @internal
extern function sqlite3_exec(db as ptr, sql as cstr, cb as ptr, arg as ptr, errOut as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_prepare_v2(db as ptr, sql as cstr, nByte as int, stmtOut as ptr, tailOut as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_bind_null(stmt as ptr, index as int) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_bind_int64(stmt as ptr, index as int, value as i64) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_bind_text(stmt as ptr, index as int, value as cstr, n as int, destructor as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_bind_blob(stmt as ptr, index as int, data as bytes, n as int, destructor as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_step(stmt as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_reset(stmt as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_finalize(stmt as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_column_type(stmt as ptr, index as int) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_column_int64(stmt as ptr, index as int) from "winsqlite3.dll" returns i64
// @internal
extern function sqlite3_column_text(stmt as ptr, index as int) from "winsqlite3.dll" returns ptr
// @internal
extern function sqlite3_column_blob(stmt as ptr, index as int) from "winsqlite3.dll" returns ptr
// @internal
extern function sqlite3_column_bytes(stmt as ptr, index as int) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_column_count(stmt as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_changes(db as ptr) from "winsqlite3.dll" returns int
// @internal
extern function sqlite3_last_insert_rowid(db as ptr) from "winsqlite3.dll" returns i64
// @internal
extern function _copyMemory(dst as ptr, src as ptr, n as u64) from "kernel32.dll" symbol "RtlCopyMemory" returns void
#elif TARGET_OS == "linux" or TARGET_OS == "minux"
// Open or create the SQLite database at the given path.
// @param filename SQLite database filename.
// @param dbOut Storage receiving the database connection pointer.
// @returns SQLite status code for the open attempt.
extern function sqlite3_open(filename as cstr, dbOut as ptr) from "libsqlite3.so.0" returns int
// Close a database connection after its statements have been released.
// @param db SQLite database connection handle.
// @returns SQLite status, including busy if resources remain open.
extern function sqlite3_close(db as ptr) from "libsqlite3.so.0" returns int
// Read the connection's most recent SQLite diagnostic.
// @param db SQLite database connection handle.
// @returns A connection-owned error message.
extern function sqlite3_errmsg(db as ptr) from "libsqlite3.so.0" returns cstr
// Run SQL directly with an optional callback for result rows.
// @param db SQLite database connection handle.
// @param sql SQL text to execute or prepare.
// @param cb Optional row callback.
// @param arg User data passed to the row callback.
// @param errOut Optional output location for the SQLite error message.
// @returns SQLite status for the executed SQL.
extern function sqlite3_exec(db as ptr, sql as cstr, cb as ptr, arg as ptr, errOut as ptr) from "libsqlite3.so.0" returns int
// Compile the next SQL statement into a reusable handle.
// @param db SQLite database connection handle.
// @param sql SQL text to execute or prepare.
// @param nByte SQL byte length, or a negative value for a terminated string.
// @param stmtOut Address receiving the prepared statement handle.
// @param tailOut Optional output for the uncompiled portion of the SQL string.
// @returns SQLite preparation status.
extern function sqlite3_prepare_v2(db as ptr, sql as cstr, nByte as int, stmtOut as ptr, tailOut as ptr) from "libsqlite3.so.0" returns int
// Bind SQL NULL to a statement parameter.
// @param stmt Prepared SQLite statement handle.
// @param index One-based SQL parameter index.
// @returns SQLite binding status.
extern function sqlite3_bind_null(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
// Bind a signed 64-bit integer to a statement parameter.
// @param stmt Prepared SQLite statement handle.
// @param index One-based SQL parameter index.
// @param value Signed integer value to bind.
// @returns SQLite binding status.
extern function sqlite3_bind_int64(stmt as ptr, index as int, value as i64) from "libsqlite3.so.0" returns int
// Bind UTF-8 text with an explicit length and ownership policy.
// @param stmt Prepared SQLite statement handle.
// @param index One-based SQL parameter index.
// @param value UTF-8 bytes of the text value.
// @param n Length of the text in bytes.
// @param destructor SQLite lifetime policy for the supplied bytes.
// @returns SQLite binding status.
extern function sqlite3_bind_text(stmt as ptr, index as int, value as cstr, n as int, destructor as ptr) from "libsqlite3.so.0" returns int
// Bind a binary value with an explicit length and ownership policy.
// @param stmt Prepared SQLite statement handle.
// @param index One-based SQL parameter index.
// @param data Address of the binary value to bind.
// @param n Number of binary bytes to bind.
// @param destructor SQLite lifetime policy for the supplied bytes.
// @returns SQLite binding status.
extern function sqlite3_bind_blob(stmt as ptr, index as int, data as bytes, n as int, destructor as ptr) from "libsqlite3.so.0" returns int
// Advance a prepared statement by one result row.
// @param stmt Prepared SQLite statement handle.
// @returns A row, completion or error status from SQLite.
extern function sqlite3_step(stmt as ptr) from "libsqlite3.so.0" returns int
// Rewind a prepared statement for another execution.
// @param stmt Prepared SQLite statement handle.
// @returns SQLite status of the preceding execution.
extern function sqlite3_reset(stmt as ptr) from "libsqlite3.so.0" returns int
// Release a prepared statement and its resources.
// @param stmt Prepared SQLite statement handle.
// @returns SQLite finalization status.
extern function sqlite3_finalize(stmt as ptr) from "libsqlite3.so.0" returns int
// Inspect the storage class of the current column.
// @param stmt Prepared SQLite statement handle.
// @param index Zero-based result column index.
// @returns The SQLite type code.
extern function sqlite3_column_type(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
// Read an integer column from the current row.
// @param stmt Prepared SQLite statement handle.
// @param index Zero-based result column index.
// @returns The value as a signed 64-bit integer.
extern function sqlite3_column_int64(stmt as ptr, index as int) from "libsqlite3.so.0" returns i64
// Access the UTF-8 representation of a result column.
// @param stmt Prepared SQLite statement handle.
// @param index Zero-based result column index.
// @returns A borrowed text pointer or zero for SQL NULL.
extern function sqlite3_column_text(stmt as ptr, index as int) from "libsqlite3.so.0" returns ptr
// Access the binary representation of a result column.
// @param stmt Prepared SQLite statement handle.
// @param index Zero-based result column index.
// @returns A borrowed byte pointer, possibly zero for empty data.
extern function sqlite3_column_blob(stmt as ptr, index as int) from "libsqlite3.so.0" returns ptr
// Measure the current column's text or binary representation.
// @param stmt Prepared SQLite statement handle.
// @param index Zero-based result column index.
// @returns Number of bytes excluding any text terminator.
extern function sqlite3_column_bytes(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
// Inspect the width of the statement result.
// @param stmt Prepared SQLite statement handle.
// @returns Number of columns in each result row.
extern function sqlite3_column_count(stmt as ptr) from "libsqlite3.so.0" returns int
// Count rows affected by the connection's most recent modifying statement.
// @param db SQLite database connection handle.
// @returns Number of directly modified rows.
extern function sqlite3_changes(db as ptr) from "libsqlite3.so.0" returns int
// Look up the row ID from the last successful insert on this connection.
// @param db SQLite database connection handle.
// @returns The signed SQLite row identifier.
extern function sqlite3_last_insert_rowid(db as ptr) from "libsqlite3.so.0" returns i64
#if TARGET_OS == "minux"
// Copy SQLite result bytes to a managed buffer on MinUX.
// @param dst Destination address with room for the requested byte count.
// @param src Address of the first byte to copy.
// @param n Number of bytes to copy.
// @returns The destination address.
extern function _copyMemory(dst as ptr, src as ptr, n as u64) from "libc.so.1" symbol "memcpy" returns ptr
#else
// Copy SQLite result bytes to a managed buffer on Linux.
// @param dst Destination address with room for the requested byte count.
// @param src Address of the first byte to copy.
// @param n Number of bytes to copy.
// @returns The destination address.
extern function _copyMemory(dst as ptr, src as ptr, n as u64) from "libc.so.6" symbol "memcpy" returns ptr
#endif
#endif

// @internal
const SQLITE_OK = 0
// @internal
const SQLITE_ROW = 100
// Result of `sqlite3_step` when a statement has run to completion.
const SQLITE_DONE = 101
// @internal
const SQLITE_TRANSIENT = -1

// Column type id reported for integer values.
const COLUMN_INTEGER = 1
// @internal
const COLUMN_FLOAT = 2
// Column type id reported for text values.
const COLUMN_TEXT = 3
// @internal
const COLUMN_BLOB = 4
// @internal
const COLUMN_NULL = 5

// Open SQLite database handle.
struct Db
  // Native sqlite3 pointer as an unsigned 64-bit address; 0 when closed.
  handle
end struct

// Prepared SQLite statement and its database.
struct Stmt
  // Native sqlite3_stmt pointer; reset to 0 by finalize.
  handle,
  // Database handle the statement was prepared on.
  db
end struct

// @internal
function _error(code, message)
  return error(code, "sqlite: " + message)
end function

// @internal
function _message(db)
  if db == void then return "unknown error" end if
  text = sqlite3_errmsg(db.handle)
  if typeof(text) != "string" then return "unknown error" end if
  return text
end function

// @internal
function _checkRc(db, rc, operation)
  if rc == SQLITE_OK then return rc end if
  return _error(4100, operation + " failed: " + _message(db))
end function

// Open (and create) a database file. Callers get a validated handle.
// @param path Filesystem path.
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

// Closes a database handle.
// @param db The open database handle.
function close(db)
  if db == void then return 0 end if
  if db.handle == 0 then return 0 end if
  handle = db.handle
  db.handle = 0
  return sqlite3_close(handle)
end function

// Execute a statement that returns no rows (DDL, pragma, insert without result).
// @param db The open database handle.
// @param sql The SQL statement.
function exec(db, sql)
  rc = sqlite3_exec(db.handle, sql, void, void, void)
  return _checkRc(db, rc, "exec \"" + sql + "\"")
end function

// Prepares a statement and returns it with its database.
// @param db The open database handle.
// @param sql The SQL statement.
function prepare(db, sql)
  pointerBuffer = bytes(8, 0)
  rc = sqlite3_prepare_v2(db.handle, sql, -1, nativeBytesPtr(pointerBuffer), void)
  if rc != SQLITE_OK then return _error(4102, "prepare failed: " + _message(db) + " in \"" + sql + "\"") end if
  handle = b.readU64LE(pointerBuffer, 0)
  if handle == 0 then return _error(4103, "prepare returned no statement for \"" + sql + "\"") end if
  return Stmt(handle, db)
end function

// @internal
function bindText(stmt, index, value)
  rc = sqlite3_bind_text(stmt.handle, index, value, -1, SQLITE_TRANSIENT)
  return _checkRc(stmt.db, rc, "bind text " + index)
end function

// @internal
function bindBlob(stmt, index, value)
  rc = sqlite3_bind_blob(stmt.handle, index, value, len(value), SQLITE_TRANSIENT)
  return _checkRc(stmt.db, rc, "bind blob " + index)
end function

// @internal
function bindInt(stmt, index, value)
  rc = sqlite3_bind_int64(stmt.handle, index, value)
  return _checkRc(stmt.db, rc, "bind int " + index)
end function

// @internal
function bindNull(stmt, index)
  rc = sqlite3_bind_null(stmt.handle, index)
  return _checkRc(stmt.db, rc, "bind null " + index)
end function

// 100 = row available, 101 = done, anything else is an error.
// @param stmt The prepared statement.
function step(stmt)
  rc = sqlite3_step(stmt.handle)
  if rc == SQLITE_ROW or rc == SQLITE_DONE then return rc end if
  return _error(4104, "step failed: " + _message(stmt.db))
end function

// Finalizes a prepared statement.
// @param stmt The prepared statement.
function finalize(stmt)
  if stmt == void then return 0 end if
  handle = stmt.handle
  stmt.handle = 0
  return sqlite3_finalize(handle)
end function

// Returns the SQLite type of a result column.
// @param stmt The prepared statement.
// @param index Zero-based index.
function columnType(stmt, index)
  return sqlite3_column_type(stmt.handle, index)
end function

// @internal
function columnIsNull(stmt, index)
  return sqlite3_column_type(stmt.handle, index) == COLUMN_NULL
end function

// Reads an integer result column.
// @param stmt The prepared statement.
// @param index Zero-based index.
function columnInt(stmt, index)
  return sqlite3_column_int64(stmt.handle, index)
end function

// Reads a text result column as UTF-8.
// @param stmt The prepared statement.
// @param index Zero-based index.
function columnText(stmt, index)
  kind = sqlite3_column_type(stmt.handle, index)
  if kind == COLUMN_NULL then return void end if
  address = sqlite3_column_text(stmt.handle, index)
  length = sqlite3_column_bytes(stmt.handle, index)
  if address == 0 then return void end if
  data = bytes(length, 0)
  _copyMemory(nativeBytesPtr(data), address, length)
  return b.decodeUtf8(data)
end function

// Reads a blob result column.
// @param stmt The prepared statement.
// @param index Zero-based index.
function columnBlob(stmt, index)
  kind = sqlite3_column_type(stmt.handle, index)
  if kind == COLUMN_NULL then return void end if
  address = sqlite3_column_blob(stmt.handle, index)
  length = sqlite3_column_bytes(stmt.handle, index)
  if length == 0 then return bytes(0) end if
  if address == 0 then return void end if
  data = bytes(length, 0)
  _copyMemory(nativeBytesPtr(data), address, length)
  return data
end function

// Returns the number of rows changed by the last statement.
// @param db The open database handle.
function changes(db)
  return sqlite3_changes(db.handle)
end function

// Returns the rowid of the last insert.
// @param db The open database handle.
function lastInsertId(db)
  return sqlite3_last_insert_rowid(db.handle)
end function

// Convenience: run a single-row query and copy the first row into an array of
// column values (string, bytes, int or void). Returns void when there is no row.
// @param db The open database handle.
// @param sql The SQL statement.
// @param parameters Positional SQL parameters.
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
// @param db The open database handle.
// @param sql The SQL statement.
// @param parameters Positional SQL parameters.
function run(db, sql, parameters)
  stmt = prepare(db, sql)
  bound = try(_bindAll(stmt, parameters))
  if typeof(bound) == "error" then
    finalize(stmt)
    return bound
  end if
  rc = try(step(stmt))
  finalize(stmt)
  return rc
end function

// @internal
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
