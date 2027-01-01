# Package `storage.sqlite`

[Home](README.md) · [Packages](Packages.md)

## Files

- [src/storage/sqlite.ml](File-src-storage-sqlite-ml-92013215.md)

## Symbols

- [`storage.sqlite._copyMemory`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-copymemory-extern-function-copymemory-dst-as-ptr-src-as-ptr-n-as-u64-from-libc-so-1-symbol-memcpy-returns-ptr-src-storage-sqlite-ml-2115913321) — extern_function
- [`storage.sqlite.changes`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-changes-function-changes-db-src-storage-sqlite-ml-469459769) — function
- [`storage.sqlite.close`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-close-function-close-db-src-storage-sqlite-ml-781388867) — function
- [`storage.sqlite.COLUMN_INTEGER`](File-src-storage-sqlite-ml-92013215.md#constant-constant-storage-sqlite-column-integer-const-column-integer-1-src-storage-sqlite-ml-1881096813) — constant
- [`storage.sqlite.COLUMN_TEXT`](File-src-storage-sqlite-ml-92013215.md#constant-constant-storage-sqlite-column-text-const-column-text-3-src-storage-sqlite-ml-1776029735) — constant
- [`storage.sqlite.columnBlob`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnblob-function-columnblob-stmt-index-src-storage-sqlite-ml-182201915) — function
- [`storage.sqlite.columnInt`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnint-function-columnint-stmt-index-src-storage-sqlite-ml-1907800401) — function
- [`storage.sqlite.columnText`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntext-function-columntext-stmt-index-src-storage-sqlite-ml-1806795015) — function
- [`storage.sqlite.columnType`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntype-function-columntype-stmt-index-src-storage-sqlite-ml-2053533667) — function
- [`storage.sqlite.Db`](Type-storage-sqlite-db-1433913396.md) — struct
- [`storage.sqlite.exec`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-exec-function-exec-db-sql-src-storage-sqlite-ml-663612415) — function
- [`storage.sqlite.finalize`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-finalize-function-finalize-stmt-src-storage-sqlite-ml-588523931) — function
- [`storage.sqlite.lastInsertId`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-lastinsertid-function-lastinsertid-db-src-storage-sqlite-ml-305198923) — function
- [`storage.sqlite.open`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-open-function-open-path-src-storage-sqlite-ml-840512800) — function
- [`storage.sqlite.prepare`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-prepare-function-prepare-db-sql-src-storage-sqlite-ml-1749141417) — function
- [`storage.sqlite.queryRow`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-queryrow-function-queryrow-db-sql-parameters-src-storage-sqlite-ml-633997743) — function
- [`storage.sqlite.run`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-run-function-run-db-sql-parameters-src-storage-sqlite-ml-1793898965) — function
- [`storage.sqlite.sqlite3_bind_blob`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-bind-blob-extern-function-sqlite3-bind-blob-stmt-as-ptr-index-as-int-data-as-bytes-n-as-int-destructor-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1335796656) — extern_function
- [`storage.sqlite.sqlite3_bind_int64`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-bind-int64-extern-function-sqlite3-bind-int64-stmt-as-ptr-index-as-int-value-as-i64-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-547167371) — extern_function
- [`storage.sqlite.sqlite3_bind_null`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-bind-null-extern-function-sqlite3-bind-null-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1001427351) — extern_function
- [`storage.sqlite.sqlite3_bind_text`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-bind-text-extern-function-sqlite3-bind-text-stmt-as-ptr-index-as-int-value-as-cstr-n-as-int-destructor-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-34150226) — extern_function
- [`storage.sqlite.sqlite3_changes`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-changes-extern-function-sqlite3-changes-db-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1364059250) — extern_function
- [`storage.sqlite.sqlite3_close`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-close-extern-function-sqlite3-close-db-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-484786582) — extern_function
- [`storage.sqlite.sqlite3_column_blob`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-column-blob-extern-function-sqlite3-column-blob-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-ptr-src-storage-sqlite-ml-294643864) — extern_function
- [`storage.sqlite.sqlite3_column_bytes`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-column-bytes-extern-function-sqlite3-column-bytes-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-702298395) — extern_function
- [`storage.sqlite.sqlite3_column_count`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-column-count-extern-function-sqlite3-column-count-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1394250242) — extern_function
- [`storage.sqlite.sqlite3_column_int64`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-column-int64-extern-function-sqlite3-column-int64-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-i64-src-storage-sqlite-ml-1187178707) — extern_function
- [`storage.sqlite.sqlite3_column_text`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-column-text-extern-function-sqlite3-column-text-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-ptr-src-storage-sqlite-ml-1082471124) — extern_function
- [`storage.sqlite.sqlite3_column_type`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-column-type-extern-function-sqlite3-column-type-stmt-as-ptr-index-as-int-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-447884047) — extern_function
- [`storage.sqlite.sqlite3_errmsg`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-errmsg-extern-function-sqlite3-errmsg-db-as-ptr-from-libsqlite3-so-0-returns-cstr-src-storage-sqlite-ml-1654749729) — extern_function
- [`storage.sqlite.sqlite3_exec`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-exec-extern-function-sqlite3-exec-db-as-ptr-sql-as-cstr-cb-as-ptr-arg-as-ptr-errout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1445524238) — extern_function
- [`storage.sqlite.sqlite3_finalize`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-finalize-extern-function-sqlite3-finalize-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-26834114) — extern_function
- [`storage.sqlite.sqlite3_last_insert_rowid`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-last-insert-rowid-extern-function-sqlite3-last-insert-rowid-db-as-ptr-from-libsqlite3-so-0-returns-i64-src-storage-sqlite-ml-1481267106) — extern_function
- [`storage.sqlite.sqlite3_open`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-open-extern-function-sqlite3-open-filename-as-cstr-dbout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-416864789) — extern_function
- [`storage.sqlite.sqlite3_prepare_v2`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-prepare-v2-extern-function-sqlite3-prepare-v2-db-as-ptr-sql-as-cstr-nbyte-as-int-stmtout-as-ptr-tailout-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-737935237) — extern_function
- [`storage.sqlite.sqlite3_reset`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-reset-extern-function-sqlite3-reset-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-1082557338) — extern_function
- [`storage.sqlite.sqlite3_step`](File-src-storage-sqlite-ml-92013215.md#extern_function-extern-function-storage-sqlite-sqlite3-step-extern-function-sqlite3-step-stmt-as-ptr-from-libsqlite3-so-0-returns-int-src-storage-sqlite-ml-117994642) — extern_function
- [`storage.sqlite.SQLITE_DONE`](File-src-storage-sqlite-ml-92013215.md#constant-constant-storage-sqlite-sqlite-done-const-sqlite-done-101-src-storage-sqlite-ml-1618949726) — constant
- [`storage.sqlite.step`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-step-function-step-stmt-src-storage-sqlite-ml-1015103371) — function
- [`storage.sqlite.Stmt`](Type-storage-sqlite-stmt-2126078152.md) — struct
