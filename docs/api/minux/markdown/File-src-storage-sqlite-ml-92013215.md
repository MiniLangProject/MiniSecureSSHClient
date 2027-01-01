# `src/storage/sqlite.ml`

[Home](README.md) · [Files](Files.md)

Package: [`storage.sqlite`](Package-storage-sqlite-1946187700.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="extern_function-extern-function-storage-sqlite-copymemory-extern-function-copymemory-dst-as-ptr-src-as-ptr-n-as-u64-from-libc-so-1-symbol-memcpy-returns-ptr-src-storage-sqlite-ml-2115913321"></a>
### _copyMemory

```ml
extern function _copyMemory(dst as ptr, src as ptr, n as u64) from "libc.so.1" symbol "memcpy" returns ptr
```

Copy SQLite result bytes to a managed buffer on MinUX.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dst` | `ptr` | — | Destination address with room for the requested byte count. |
| `src` | `ptr` | — | Address of the first byte to copy. |
| `n` | `u64` | — | Number of bytes to copy. |


**Returns:** The destination address.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L180)

<a id="function-function-storage-sqlite-changes-function-changes-db-src-storage-sqlite-ml-469459769"></a>
### changes

```ml
function changes(db)
```

Returns the number of rows changed by the last statement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L381)

<a id="function-function-storage-sqlite-close-function-close-db-src-storage-sqlite-ml-781388867"></a>
### close

```ml
function close(db)
```

Closes a database handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L262)

<a id="constant-constant-storage-sqlite-column-integer-const-column-integer-1-src-storage-sqlite-ml-1881096813"></a>
### COLUMN_INTEGER

```ml
const COLUMN_INTEGER = 1
```

Column type id reported for integer values.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L201)

<a id="constant-constant-storage-sqlite-column-text-const-column-text-3-src-storage-sqlite-ml-1776029735"></a>
### COLUMN_TEXT

```ml
const COLUMN_TEXT = 3
```

Column type id reported for text values.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L205)

<a id="function-function-storage-sqlite-columnblob-function-columnblob-stmt-index-src-storage-sqlite-ml-182201915"></a>
### columnBlob

```ml
function columnBlob(stmt, index)
```

Reads a blob result column.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |
| `index` | `dynamic` | — | Zero-based index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L367)

<a id="function-function-storage-sqlite-columnint-function-columnint-stmt-index-src-storage-sqlite-ml-1907800401"></a>
### columnInt

```ml
function columnInt(stmt, index)
```

Reads an integer result column.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |
| `index` | `dynamic` | — | Zero-based index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L346)

<a id="function-function-storage-sqlite-columntext-function-columntext-stmt-index-src-storage-sqlite-ml-1806795015"></a>
### columnText

```ml
function columnText(stmt, index)
```

Reads a text result column as UTF-8.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |
| `index` | `dynamic` | — | Zero-based index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L353)

<a id="function-function-storage-sqlite-columntype-function-columntype-stmt-index-src-storage-sqlite-ml-2053533667"></a>
### columnType

```ml
function columnType(stmt, index)
```

Returns the SQLite type of a result column.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |
| `index` | `dynamic` | — | Zero-based index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L334)

- [storage.sqlite.Db](Type-storage-sqlite-db-1433913396.md) — struct
<a id="function-function-storage-sqlite-exec-function-exec-db-sql-src-storage-sqlite-ml-663612415"></a>
### exec

```ml
function exec(db, sql)
```

Execute a statement that returns no rows (DDL, pragma, insert without result).

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |
| `sql` | `dynamic` | — | The SQL statement. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L273)

<a id="function-function-storage-sqlite-finalize-function-finalize-stmt-src-storage-sqlite-ml-588523931"></a>
### finalize

```ml
function finalize(stmt)
```

Finalizes a prepared statement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L324)

<a id="function-function-storage-sqlite-lastinsertid-function-lastinsertid-db-src-storage-sqlite-ml-305198923"></a>
### lastInsertId

```ml
function lastInsertId(db)
```

Returns the rowid of the last insert.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L387)

<a id="function-function-storage-sqlite-open-function-open-path-src-storage-sqlite-ml-840512800"></a>
### open

```ml
function open(path)
```

Open (and create) a database file. Callers get a validated handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Filesystem path. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L246)

<a id="function-function-storage-sqlite-prepare-function-prepare-db-sql-src-storage-sqlite-ml-1749141417"></a>
### prepare

```ml
function prepare(db, sql)
```

Prepares a statement and returns it with its database.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |
| `sql` | `dynamic` | — | The SQL statement. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L281)

<a id="function-function-storage-sqlite-queryrow-function-queryrow-db-sql-parameters-src-storage-sqlite-ml-633997743"></a>
### queryRow

```ml
function queryRow(db, sql, parameters)
```

Convenience: run a single-row query and copy the first row into an array of column values (string, bytes, int or void). Returns void when there is no row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |
| `sql` | `dynamic` | — | The SQL statement. |
| `parameters` | `dynamic` | — | Positional SQL parameters. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L396)

<a id="function-function-storage-sqlite-run-function-run-db-sql-parameters-src-storage-sqlite-ml-1793898965"></a>
### run

```ml
function run(db, sql, parameters)
```

Convenience: run a statement with parameters and finalize it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |
| `sql` | `dynamic` | — | The SQL statement. |
| `parameters` | `dynamic` | — | Positional SQL parameters. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L426)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-blob-extern-function-sqlite3-bind-blob-stmt-as-ptr-index-as-int-data-as-bytes-n-as-int-destructor-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1335796656"></a>
### sqlite3_bind_blob

```ml
extern function sqlite3_bind_blob(stmt as ptr, index as int, data as bytes, n as int, destructor as ptr) from "libsqlite3.so.0" returns int
```

Bind a binary value with an explicit length and ownership policy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | One-based SQL parameter index. |
| `data` | `bytes` | — | Address of the binary value to bind. |
| `n` | `int` | — | Number of binary bytes to bind. |
| `destructor` | `ptr` | — | SQLite lifetime policy for the supplied bytes. |


**Returns:** SQLite binding status.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L124)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-int64-extern-function-sqlite3-bind-int64-stmt-as-ptr-index-as-int-value-as-i64-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-547167371"></a>
### sqlite3_bind_int64

```ml
extern function sqlite3_bind_int64(stmt as ptr, index as int, value as i64) from "libsqlite3.so.0" returns int
```

Bind a signed 64-bit integer to a statement parameter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | One-based SQL parameter index. |
| `value` | `i64` | — | Signed integer value to bind. |


**Returns:** SQLite binding status.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L108)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-null-extern-function-sqlite3-bind-null-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1001427351"></a>
### sqlite3_bind_null

```ml
extern function sqlite3_bind_null(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
```

Bind SQL NULL to a statement parameter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | One-based SQL parameter index. |


**Returns:** SQLite binding status.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L102)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-text-extern-function-sqlite3-bind-text-stmt-as-ptr-index-as-int-value-as-cstr-n-as-int-destructor-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-34150226"></a>
### sqlite3_bind_text

```ml
extern function sqlite3_bind_text(stmt as ptr, index as int, value as cstr, n as int, destructor as ptr) from "libsqlite3.so.0" returns int
```

Bind UTF-8 text with an explicit length and ownership policy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | One-based SQL parameter index. |
| `value` | `cstr` | — | UTF-8 bytes of the text value. |
| `n` | `int` | — | Length of the text in bytes. |
| `destructor` | `ptr` | — | SQLite lifetime policy for the supplied bytes. |


**Returns:** SQLite binding status.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L116)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-changes-extern-function-sqlite3-changes-db-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1364059250"></a>
### sqlite3_changes

```ml
extern function sqlite3_changes(db as ptr) from "libsqlite3.so.0" returns int
```

Count rows affected by the connection's most recent modifying statement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — | SQLite database connection handle. |


**Returns:** Number of directly modified rows.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L169)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-close-extern-function-sqlite3-close-db-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-484786582"></a>
### sqlite3_close

```ml
extern function sqlite3_close(db as ptr) from "libsqlite3.so.0" returns int
```

Close a database connection after its statements have been released.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — | SQLite database connection handle. |


**Returns:** SQLite status, including busy if resources remain open.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L77)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-blob-extern-function-sqlite3-column-blob-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-ptr-src-storage-sqlite-ml-294643864"></a>
### sqlite3_column_blob

```ml
extern function sqlite3_column_blob(stmt as ptr, index as int) from "libsqlite3.so.0" returns ptr
```

Access the binary representation of a result column.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | Zero-based result column index. |


**Returns:** A borrowed byte pointer, possibly zero for empty data.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L156)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-bytes-extern-function-sqlite3-column-bytes-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-702298395"></a>
### sqlite3_column_bytes

```ml
extern function sqlite3_column_bytes(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
```

Measure the current column's text or binary representation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | Zero-based result column index. |


**Returns:** Number of bytes excluding any text terminator.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L161)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-count-extern-function-sqlite3-column-count-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1394250242"></a>
### sqlite3_column_count

```ml
extern function sqlite3_column_count(stmt as ptr) from "libsqlite3.so.0" returns int
```

Inspect the width of the statement result.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |


**Returns:** Number of columns in each result row.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L165)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-int64-extern-function-sqlite3-column-int64-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-i64-src-storage-sqlite-ml-1187178707"></a>
### sqlite3_column_int64

```ml
extern function sqlite3_column_int64(stmt as ptr, index as int) from "libsqlite3.so.0" returns i64
```

Read an integer column from the current row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | Zero-based result column index. |


**Returns:** The value as a signed 64-bit integer.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L146)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-text-extern-function-sqlite3-column-text-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-ptr-src-storage-sqlite-ml-1082471124"></a>
### sqlite3_column_text

```ml
extern function sqlite3_column_text(stmt as ptr, index as int) from "libsqlite3.so.0" returns ptr
```

Access the UTF-8 representation of a result column.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | Zero-based result column index. |


**Returns:** A borrowed text pointer or zero for SQL NULL.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L151)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-type-extern-function-sqlite3-column-type-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-447884047"></a>
### sqlite3_column_type

```ml
extern function sqlite3_column_type(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
```

Inspect the storage class of the current column.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |
| `index` | `int` | — | Zero-based result column index. |


**Returns:** The SQLite type code.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L141)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-errmsg-extern-function-sqlite3-errmsg-db-as-ptr-from-libsqlite3-so-0-returns-cstr-src-storage-sqlite-ml-1654749729"></a>
### sqlite3_errmsg

```ml
extern function sqlite3_errmsg(db as ptr) from "libsqlite3.so.0" returns cstr
```

Read the connection's most recent SQLite diagnostic.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — | SQLite database connection handle. |


**Returns:** A connection-owned error message.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L81)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-exec-extern-function-sqlite3-exec-db-as-ptr-sql-as-cstr-cb-as-ptr-arg-as-ptr-errout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1445524238"></a>
### sqlite3_exec

```ml
extern function sqlite3_exec(db as ptr, sql as cstr, cb as ptr, arg as ptr, errOut as ptr) from "libsqlite3.so.0" returns int
```

Run SQL directly with an optional callback for result rows.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — | SQLite database connection handle. |
| `sql` | `cstr` | — | SQL text to execute or prepare. |
| `cb` | `ptr` | — | Optional row callback. |
| `arg` | `ptr` | — | User data passed to the row callback. |
| `errOut` | `ptr` | — | Optional output location for the SQLite error message. |


**Returns:** SQLite status for the executed SQL.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L89)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-finalize-extern-function-sqlite3-finalize-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-26834114"></a>
### sqlite3_finalize

```ml
extern function sqlite3_finalize(stmt as ptr) from "libsqlite3.so.0" returns int
```

Release a prepared statement and its resources.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |


**Returns:** SQLite finalization status.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L136)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-last-insert-rowid-extern-function-sqlite3-last-insert-rowid-db-as-ptr-from-libsqlite3-so-0-returns-i64-src-storage-sqlite-ml-1481267106"></a>
### sqlite3_last_insert_rowid

```ml
extern function sqlite3_last_insert_rowid(db as ptr) from "libsqlite3.so.0" returns i64
```

Look up the row ID from the last successful insert on this connection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — | SQLite database connection handle. |


**Returns:** The signed SQLite row identifier.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L173)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-open-extern-function-sqlite3-open-filename-as-cstr-dbout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-416864789"></a>
### sqlite3_open

```ml
extern function sqlite3_open(filename as cstr, dbOut as ptr) from "libsqlite3.so.0" returns int
```

Open or create the SQLite database at the given path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `filename` | `cstr` | — | SQLite database filename. |
| `dbOut` | `ptr` | — | Storage receiving the database connection pointer. |


**Returns:** SQLite status code for the open attempt.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L73)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-prepare-v2-extern-function-sqlite3-prepare-v2-db-as-ptr-sql-as-cstr-nbyte-as-int-stmtout-as-ptr-tailout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-737935237"></a>
### sqlite3_prepare_v2

```ml
extern function sqlite3_prepare_v2(db as ptr, sql as cstr, nByte as int, stmtOut as ptr, tailOut as ptr) from "libsqlite3.so.0" returns int
```

Compile the next SQL statement into a reusable handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — | SQLite database connection handle. |
| `sql` | `cstr` | — | SQL text to execute or prepare. |
| `nByte` | `int` | — | SQL byte length, or a negative value for a terminated string. |
| `stmtOut` | `ptr` | — | Address receiving the prepared statement handle. |
| `tailOut` | `ptr` | — | Optional output for the uncompiled portion of the SQL string. |


**Returns:** SQLite preparation status.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L97)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-reset-extern-function-sqlite3-reset-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1082557338"></a>
### sqlite3_reset

```ml
extern function sqlite3_reset(stmt as ptr) from "libsqlite3.so.0" returns int
```

Rewind a prepared statement for another execution.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |


**Returns:** SQLite status of the preceding execution.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L132)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-step-extern-function-sqlite3-step-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-117994642"></a>
### sqlite3_step

```ml
extern function sqlite3_step(stmt as ptr) from "libsqlite3.so.0" returns int
```

Advance a prepared statement by one result row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — | Prepared SQLite statement handle. |


**Returns:** A row, completion or error status from SQLite.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L128)

<a id="constant-constant-storage-sqlite-sqlite-done-const-sqlite-done-101-src-storage-sqlite-ml-1618949726"></a>
### SQLITE_DONE

```ml
const SQLITE_DONE = 101
```

Result of `sqlite3_step` when a statement has run to completion.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L196)

<a id="function-function-storage-sqlite-step-function-step-stmt-src-storage-sqlite-ml-1015103371"></a>
### step

```ml
function step(stmt)
```

100 = row available, 101 = done, anything else is an error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L316)

- [storage.sqlite.Stmt](Type-storage-sqlite-stmt-2126078152.md) — struct
