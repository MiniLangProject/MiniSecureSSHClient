# `src/log/passwordchange.ml`

[Home](README.md) · [Files](Files.md)

Package: [`log.passwordchange`](Package-log-passwordchange-1653919208.md)

Reachable from entry: **yes**

## Imports

- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `storage/keys.ml` as `keys` → [src/storage/keys.ml](File-src-storage-keys-ml-1654973639.md)
- `storage/sqlite.ml` as `sqlite` → [src/storage/sqlite.ml](File-src-storage-sqlite-ml-92013215.md)
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="function-function-log-passwordchange-checklog-function-checklog-v-id-path-src-log-passwordchange-ml-1350936307"></a>
### _checkLog

```ml
function _checkLog(v, id, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L28)

<a id="function-function-log-passwordchange-commit-function-commit-v-directory-plan-src-log-passwordchange-ml-225691287"></a>
### _commit

```ml
function _commit(v, directory, plan)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `plan` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L109)

<a id="function-function-log-passwordchange-logpath-function-logpath-directory-id-src-log-passwordchange-ml-629120783"></a>
### _logPath

```ml
function _logPath(directory, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L15)

<a id="function-function-log-passwordchange-recoverbatch-function-recoverbatch-v-directory-src-log-passwordchange-ml-1900605228"></a>
### _recoverBatch

```ml
function _recoverBatch(v, directory)
```

Once the journal is visible, the vault uses the new key. A missing stage can only be cleared after the installed log opens under that key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L38)

<a id="function-function-log-passwordchange-stage-function-stage-v-directory-plan-src-log-passwordchange-ml-645963123"></a>
### _stage

```ml
function _stage(v, directory, plan)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `plan` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L96)

<a id="function-function-log-passwordchange-change-function-change-v-directory-current-fresh-src-log-passwordchange-ml-523019483"></a>
### change

```ml
function change(v, directory, current, fresh)
```

The encrypted replacements are flushed before SQLite commits the verifier and journal. The caller then invokes recover, also safe on the next launch.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `current` | `dynamic` | — |  |
| `fresh` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L119)

<a id="function-function-log-passwordchange-newprogress-function-newprogress-src-log-passwordchange-ml-570490975"></a>
### newProgress

```ml
function newProgress()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L65)

- [log.passwordchange.Progress](Type-log-passwordchange-progress-1511827469.md) — struct
<a id="function-function-log-passwordchange-recover-function-recover-v-directory-progress-void-src-log-passwordchange-ml-276847274"></a>
### recover

```ml
function recover(v, directory, progress = void)
```

A crash can replay an entire batch. Already moved files are verified under the new key before the replay clears their journal entries.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `progress` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L71)
