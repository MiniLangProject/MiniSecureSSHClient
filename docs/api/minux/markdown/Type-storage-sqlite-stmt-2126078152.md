# `storage.sqlite.Stmt`

[Home](README.md) · [Source file](File-src-storage-sqlite-ml-92013215.md)

<a id="struct-struct-storage-sqlite-stmt-struct-stmt-src-storage-sqlite-ml-1876905528"></a>
## Stmt

```ml
struct Stmt
```

Prepared SQLite statement and its database.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L218)

## Members

<a id="field-field-storage-sqlite-stmt-db-db-src-storage-sqlite-ml-400268920"></a>
### db

```ml
db
```

Database handle the statement was prepared on.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L222)

<a id="field-field-storage-sqlite-stmt-handle-handle-src-storage-sqlite-ml-1530957784"></a>
### handle

```ml
handle
```

Native sqlite3_stmt pointer; reset to 0 by finalize.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/sqlite.ml#L220)
