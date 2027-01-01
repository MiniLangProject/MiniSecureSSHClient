# `src/log/sessionlog.ml`

[Home](README.md) · [Files](Files.md)

Package: [`log.sessionlog`](Package-log-sessionlog-36113167.md)

Reachable from entry: **yes**

## Imports

- `crypto/gcm.ml` as `gcm` → [src/crypto/gcm.ml](File-src-crypto-gcm-ml-1817441504.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="function-function-log-sessionlog-readframe-function-readframe-reader-src-log-sessionlog-ml-1220769444"></a>
### _readFrame

```ml
function _readFrame(reader)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L171)

<a id="function-function-log-sessionlog-rewrite-function-rewrite-reader-output-newkey-src-log-sessionlog-ml-1316926216"></a>
### _rewrite

```ml
function _rewrite(reader, output, newKey)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — |  |
| `output` | `dynamic` | — |  |
| `newKey` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L204)

<a id="function-function-log-sessionlog-sealframe-function-sealframe-key-aad-plaintext-src-log-sessionlog-ml-580083497"></a>
### _sealFrame

```ml
function _sealFrame(key, aad, plaintext)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — |  |
| `aad` | `dynamic` | — |  |
| `plaintext` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L144)

<a id="function-function-log-sessionlog-append-function-append-log-kind-text-maxbytes-0-src-log-sessionlog-ml-302332852"></a>
### append

```ml
function append(log, kind, text, maxBytes = 0)
```

Appends one entry. Only the text field may contain arbitrary user content.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `log` | `dynamic` | — | The open session log. |
| `kind` | `dynamic` | — | The control, status or event kind. |
| `text` | `dynamic` | — | The text to display or inspect. |
| `maxBytes` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L123)

<a id="function-function-log-sessionlog-close-function-close-log-src-log-sessionlog-ml-753011337"></a>
### close

```ml
function close(log)
```

Wipes the key. Safe to call twice.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `log` | `dynamic` | — | The open session log. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L279)

<a id="function-function-log-sessionlog-closereader-function-closereader-reader-src-log-sessionlog-ml-1575429446"></a>
### closeReader

```ml
function closeReader(reader)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L199)

<a id="function-function-log-sessionlog-displaytext-function-displaytext-text-src-log-sessionlog-ml-875046774"></a>
### displayText

```ml
function displayText(text)
```

Keep the encrypted text intact. Render control bytes that could terminate a native text box or introduce an escape sequence in the console reader.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L71)

- [log.sessionlog.Entry](Type-log-sessionlog-entry-2080641261.md) — struct
<a id="constant-constant-log-sessionlog-limit-event-const-limit-event-logging-stopped-at-session-size-limit-src-log-sessionlog-ml-580396399"></a>
### LIMIT_EVENT

```ml
const LIMIT_EVENT = "logging stopped at session size limit"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L44)

<a id="constant-constant-log-sessionlog-max-legacy-entry-bytes-const-max-legacy-entry-bytes-4-max-entry-bytes-src-log-sessionlog-ml-2146551147"></a>
### MAX_LEGACY_ENTRY_BYTES

```ml
const MAX_LEGACY_ENTRY_BYTES = 4 * MAX_ENTRY_BYTES
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L45)

<a id="function-function-log-sessionlog-nextentry-function-nextentry-reader-src-log-sessionlog-ml-817530934"></a>
### nextEntry

```ml
function nextEntry(reader)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L191)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L98)

<a id="function-function-log-sessionlog-openreader-function-openreader-v-sessionid-path-src-log-sessionlog-ml-822703773"></a>
### openReader

```ml
function openReader(v, sessionId, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `sessionId` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L159)

<a id="function-function-log-sessionlog-read-function-read-v-sessionid-path-src-log-sessionlog-ml-1250748361"></a>
### read

```ml
function read(v, sessionId, path)
```

The logdump entry point uses nextEntry directly. This convenience API keeps the in-memory collection for callers that need it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `sessionId` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L247)

- [log.sessionlog.Reader](Type-log-sessionlog-reader-1996251132.md) — struct
<a id="function-function-log-sessionlog-rekey-function-rekey-v-sessionid-path-outpath-newmasterkey-newsalt-src-log-sessionlog-ml-356373459"></a>
### rekey

```ml
function rekey(v, sessionId, path, outPath, newMasterKey, newSalt)
```

Stage a replacement alongside the old log. Keep the existing frame format.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `sessionId` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |
| `outPath` | `dynamic` | — |  |
| `newMasterKey` | `dynamic` | — |  |
| `newSalt` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L219)

- [log.sessionlog.SessionLog](Type-log-sessionlog-sessionlog-1652706553.md) — struct
