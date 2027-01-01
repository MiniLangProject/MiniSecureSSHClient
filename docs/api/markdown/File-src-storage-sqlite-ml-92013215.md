# `src/storage/sqlite.ml`

[Home](README.md) · [Files](Files.md)

Package: [`storage.sqlite`](Package-storage-sqlite-1946187700.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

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
