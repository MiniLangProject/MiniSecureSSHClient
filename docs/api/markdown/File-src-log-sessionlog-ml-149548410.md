# `src/log/sessionlog.ml`

[Home](README.md) · [Files](Files.md)

Package: [`log.sessionlog`](Package-log-sessionlog-36113167.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/aes_gcm.ml` as `gcm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/aes_gcm.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="function-function-log-sessionlog-append-function-append-log-kind-text-src-log-sessionlog-ml-1311804390"></a>
### append

```ml
function append(log, kind, text)
```

Appends one entry. The caller decides what goes in: the log never receives secrets because the app only passes text it would show on screen.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `log` | `dynamic` | — | The open session log. |
| `kind` | `dynamic` | — | The control, status or event kind. |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L101)

<a id="function-function-log-sessionlog-close-function-close-log-src-log-sessionlog-ml-753011337"></a>
### close

```ml
function close(log)
```

Wipes the key. Safe to call twice.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `log` | `dynamic` | — | The open session log. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L266)

- [log.sessionlog.Entry](Type-log-sessionlog-entry-2080641261.md) — struct
<a id="function-function-log-sessionlog-open-function-open-v-sessionid-path-src-log-sessionlog-ml-105102693"></a>
### open

```ml
function open(v, sessionId, path)
```

Starts (or resumes) the log for one session. The caller owns the key and must call close() when the session ends.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `sessionId` | `dynamic` | — | The session identifier. |
| `path` | `dynamic` | — | Filesystem path. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L84)

<a id="function-function-log-sessionlog-read-function-read-v-sessionid-path-src-log-sessionlog-ml-1250748361"></a>
### read

```ml
function read(v, sessionId, path)
```

Reads and verifies every entry. Any broken frame is an error, never a silently skipped record.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `sessionId` | `dynamic` | — | The session identifier. |
| `path` | `dynamic` | — | Filesystem path. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L212)

<a id="function-function-log-sessionlog-rekey-function-rekey-v-sessionid-path-outpath-newmasterkey-newsalt-src-log-sessionlog-ml-356373459"></a>
### rekey

```ml
function rekey(v, sessionId, path, outPath, newMasterKey, newSalt)
```

Re-encrypts one log file under new vault key material. The plaintext frames are preserved exactly, so entry times and kinds survive a password change. `outPath` receives the new file; the caller replaces the original atomically after the database transaction committed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `sessionId` | `dynamic` | — | The session identifier. |
| `path` | `dynamic` | — | Filesystem path. |
| `outPath` | `dynamic` | — | Path of the staged output file. |
| `newMasterKey` | `dynamic` | — | Master key derived from the new password. |
| `newSalt` | `dynamic` | — | Salt for the new password. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L138)

- [log.sessionlog.SessionLog](Type-log-sessionlog-sessionlog-1652706553.md) — struct
