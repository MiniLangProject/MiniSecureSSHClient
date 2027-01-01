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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dst` | `ptr` | — |  |
| `src` | `ptr` | — |  |
| `n` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L90)

<a id="function-function-storage-sqlite-changes-function-changes-db-src-storage-sqlite-ml-469459769"></a>
### changes

```ml
function changes(db)
```

Returns the number of rows changed by the last statement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L286)

<a id="function-function-storage-sqlite-close-function-close-db-src-storage-sqlite-ml-781388867"></a>
### close

```ml
function close(db)
```

Closes a database handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L167)

<a id="constant-constant-storage-sqlite-column-integer-const-column-integer-1-src-storage-sqlite-ml-1881096813"></a>
### COLUMN_INTEGER

```ml
const COLUMN_INTEGER = 1
```

Column type id reported for integer values.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L106)

<a id="constant-constant-storage-sqlite-column-text-const-column-text-3-src-storage-sqlite-ml-1776029735"></a>
### COLUMN_TEXT

```ml
const COLUMN_TEXT = 3
```

Column type id reported for text values.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L110)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L272)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L251)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L258)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L239)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L178)

<a id="function-function-storage-sqlite-finalize-function-finalize-stmt-src-storage-sqlite-ml-588523931"></a>
### finalize

```ml
function finalize(stmt)
```

Finalizes a prepared statement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L229)

<a id="function-function-storage-sqlite-lastinsertid-function-lastinsertid-db-src-storage-sqlite-ml-305198923"></a>
### lastInsertId

```ml
function lastInsertId(db)
```

Returns the rowid of the last insert.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `dynamic` | — | The open database handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L292)

<a id="function-function-storage-sqlite-open-function-open-path-src-storage-sqlite-ml-840512800"></a>
### open

```ml
function open(path)
```

Open (and create) a database file. Callers get a validated handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Filesystem path. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L151)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L186)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L301)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L331)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-blob-extern-function-sqlite3-bind-blob-stmt-as-ptr-index-as-int-data-as-bytes-n-as-int-destructor-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1335796656"></a>
### sqlite3_bind_blob

```ml
extern function sqlite3_bind_blob(stmt as ptr, index as int, data as bytes, n as int, destructor as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |
| `data` | `bytes` | — |  |
| `n` | `int` | — |  |
| `destructor` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L77)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-int64-extern-function-sqlite3-bind-int64-stmt-as-ptr-index-as-int-value-as-i64-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-547167371"></a>
### sqlite3_bind_int64

```ml
extern function sqlite3_bind_int64(stmt as ptr, index as int, value as i64) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |
| `value` | `i64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L75)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-null-extern-function-sqlite3-bind-null-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1001427351"></a>
### sqlite3_bind_null

```ml
extern function sqlite3_bind_null(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L74)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-bind-text-extern-function-sqlite3-bind-text-stmt-as-ptr-index-as-int-value-as-cstr-n-as-int-destructor-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-34150226"></a>
### sqlite3_bind_text

```ml
extern function sqlite3_bind_text(stmt as ptr, index as int, value as cstr, n as int, destructor as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |
| `value` | `cstr` | — |  |
| `n` | `int` | — |  |
| `destructor` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L76)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-changes-extern-function-sqlite3-changes-db-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1364059250"></a>
### sqlite3_changes

```ml
extern function sqlite3_changes(db as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L87)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-close-extern-function-sqlite3-close-db-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-484786582"></a>
### sqlite3_close

```ml
extern function sqlite3_close(db as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L70)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-blob-extern-function-sqlite3-column-blob-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-ptr-src-storage-sqlite-ml-294643864"></a>
### sqlite3_column_blob

```ml
extern function sqlite3_column_blob(stmt as ptr, index as int) from "libsqlite3.so.0" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L84)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-bytes-extern-function-sqlite3-column-bytes-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-702298395"></a>
### sqlite3_column_bytes

```ml
extern function sqlite3_column_bytes(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L85)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-count-extern-function-sqlite3-column-count-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1394250242"></a>
### sqlite3_column_count

```ml
extern function sqlite3_column_count(stmt as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L86)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-int64-extern-function-sqlite3-column-int64-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-i64-src-storage-sqlite-ml-1187178707"></a>
### sqlite3_column_int64

```ml
extern function sqlite3_column_int64(stmt as ptr, index as int) from "libsqlite3.so.0" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L82)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-text-extern-function-sqlite3-column-text-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-ptr-src-storage-sqlite-ml-1082471124"></a>
### sqlite3_column_text

```ml
extern function sqlite3_column_text(stmt as ptr, index as int) from "libsqlite3.so.0" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L83)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-column-type-extern-function-sqlite3-column-type-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-447884047"></a>
### sqlite3_column_type

```ml
extern function sqlite3_column_type(stmt as ptr, index as int) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L81)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-errmsg-extern-function-sqlite3-errmsg-db-as-ptr-from-libsqlite3-so-0-returns-cstr-src-storage-sqlite-ml-1654749729"></a>
### sqlite3_errmsg

```ml
extern function sqlite3_errmsg(db as ptr) from "libsqlite3.so.0" returns cstr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L71)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-exec-extern-function-sqlite3-exec-db-as-ptr-sql-as-cstr-cb-as-ptr-arg-as-ptr-errout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1445524238"></a>
### sqlite3_exec

```ml
extern function sqlite3_exec(db as ptr, sql as cstr, cb as ptr, arg as ptr, errOut as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — |  |
| `sql` | `cstr` | — |  |
| `cb` | `ptr` | — |  |
| `arg` | `ptr` | — |  |
| `errOut` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L72)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-finalize-extern-function-sqlite3-finalize-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-26834114"></a>
### sqlite3_finalize

```ml
extern function sqlite3_finalize(stmt as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L80)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-last-insert-rowid-extern-function-sqlite3-last-insert-rowid-db-as-ptr-from-libsqlite3-so-0-returns-i64-src-storage-sqlite-ml-1481267106"></a>
### sqlite3_last_insert_rowid

```ml
extern function sqlite3_last_insert_rowid(db as ptr) from "libsqlite3.so.0" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L88)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-open-extern-function-sqlite3-open-filename-as-cstr-dbout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-416864789"></a>
### sqlite3_open

```ml
extern function sqlite3_open(filename as cstr, dbOut as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `filename` | `cstr` | — |  |
| `dbOut` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L69)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-prepare-v2-extern-function-sqlite3-prepare-v2-db-as-ptr-sql-as-cstr-nbyte-as-int-stmtout-as-ptr-tailout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-737935237"></a>
### sqlite3_prepare_v2

```ml
extern function sqlite3_prepare_v2(db as ptr, sql as cstr, nByte as int, stmtOut as ptr, tailOut as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `db` | `ptr` | — |  |
| `sql` | `cstr` | — |  |
| `nByte` | `int` | — |  |
| `stmtOut` | `ptr` | — |  |
| `tailOut` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L73)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-reset-extern-function-sqlite3-reset-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1082557338"></a>
### sqlite3_reset

```ml
extern function sqlite3_reset(stmt as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L79)

<a id="extern_function-extern-function-storage-sqlite-sqlite3-step-extern-function-sqlite3-step-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-117994642"></a>
### sqlite3_step

```ml
extern function sqlite3_step(stmt as ptr) from "libsqlite3.so.0" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L78)

<a id="constant-constant-storage-sqlite-sqlite-done-const-sqlite-done-101-src-storage-sqlite-ml-1618949726"></a>
### SQLITE_DONE

```ml
const SQLITE_DONE = 101
```

Result of `sqlite3_step` when a statement has run to completion.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L101)

<a id="function-function-storage-sqlite-step-function-step-stmt-src-storage-sqlite-ml-1015103371"></a>
### step

```ml
function step(stmt)
```

100 = row available, 101 = done, anything else is an error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stmt` | `dynamic` | — | The prepared statement. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L221)

- [storage.sqlite.Stmt](Type-storage-sqlite-stmt-2126078152.md) — struct
