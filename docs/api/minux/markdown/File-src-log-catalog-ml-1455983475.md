# `src/log/catalog.ml`

[Home](README.md) · [Files](Files.md)

Package: [`log.catalog`](Package-log-catalog-1026283024.md)

Reachable from entry: **yes**

## Imports

- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/sort.ml` as `sort` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/sort.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency

## Declarations

<a id="function-function-log-catalog-describe-function-describe-v-directory-name-src-log-catalog-ml-635102323"></a>
### _describe

```ml
function _describe(v, directory, name)
```

Collect file metadata and infer the session start from the name or first entry.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `directory` | `dynamic` | — | Directory containing the session log files. |
| `name` | `dynamic` | — | Candidate log filename without the directory prefix. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L85)

<a id="function-function-log-catalog-firsttime-function-firsttime-v-id-path-src-log-catalog-ml-1027736009"></a>
### _firstTime

```ml
function _firstTime(v, id, path)
```

Read the timestamp of the first encrypted entry or zero for an empty log.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `id` | `dynamic` | — | Session identifier used to derive the log key. |
| `path` | `dynamic` | — | Path to the encrypted session log. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L73)

<a id="extern_function-extern-function-log-catalog-localtime-extern-function-localtime-stamp-as-bytes-result-as-bytes-from-libc-so-1-symbol-localtime-r-returns-ptr-src-log-catalog-ml-1018134929"></a>
### _localTime

```ml
extern function _localTime(stamp as bytes, result as bytes) from "libc.so.1" symbol "localtime_r" returns ptr
```

Convert an instant to local time in a caller-owned MinUX calendar buffer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stamp` | `bytes` | — | Buffer containing a 64-bit Unix timestamp in seconds. |
| `result` | `bytes` | — | Writable buffer for the local calendar fields. |


**Returns:** The populated time buffer or zero on MinUX conversion failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L174)

<a id="function-function-log-catalog-newer-function-newer-a-b-src-log-catalog-ml-854530566"></a>
### _newer

```ml
function _newer(a, b)
```

Order two log files by descending start time.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — | First log record to compare. |
| `b` | `dynamic` | — | Second log record to compare. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L112)

<a id="function-function-log-catalog-piece-function-piece-text-skip-src-log-catalog-ml-1299729025"></a>
### _piece

```ml
function _piece(text, skip)
```

Take a page-sized slice without splitting a UTF-8 character.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Decoded text of the oversized entry. |
| `skip` | `dynamic` | — | Number of UTF-8 bytes already consumed. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L214)

<a id="function-function-log-catalog-two-function-two-n-src-log-catalog-ml-791844247"></a>
### _two

```ml
function _two(n)
```

Pad single-digit date and time components with a leading zero.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — | Numeric date or time component. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L185)

<a id="function-function-log-catalog-cancelled-function-cancelled-state-src-log-catalog-ml-1275180950"></a>
### cancelled

```ml
function cancelled(state)
```

Check for a cancellation request, treating an absent scan as active.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Shared scan state, optional for synchronous enumeration. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L135)

- [log.catalog.Cursor](Type-log-catalog-cursor-1022945576.md) — struct
<a id="function-function-log-catalog-localtime-function-localtime-millis-german-src-log-catalog-ml-58898869"></a>
### localTime

```ml
function localTime(millis, german)
```

Format an epoch timestamp in the local time zone for the selected language.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `millis` | `dynamic` | — | UTC timestamp in milliseconds since the Unix epoch. |
| `german` | `dynamic` | — | True for day-month-year order, false for year-month-day. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L193)

- [log.catalog.LogFile](Type-log-catalog-logfile-1369031590.md) — struct
<a id="function-function-log-catalog-newscan-function-newscan-src-log-catalog-ml-779921887"></a>
### newScan

```ml
function newScan()
```

Create an empty, cancellable log scan.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L129)

- [log.catalog.Page](Type-log-catalog-page-1385857953.md) — struct
<a id="constant-constant-log-catalog-page-bytes-const-page-bytes-16384-src-log-catalog-ml-153386720"></a>
### PAGE_BYTES

```ml
const PAGE_BYTES = 16384
```

Byte budget for the text shown on one page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L17)

<a id="constant-constant-log-catalog-page-entries-const-page-entries-48-src-log-catalog-ml-965563170"></a>
### PAGE_ENTRIES

```ml
const PAGE_ENTRIES = 48
```

Maximum number of entries returned on a log viewer page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L15)

<a id="function-function-log-catalog-profilename-function-profilename-v-item-candidate-src-log-catalog-ml-1958730211"></a>
### profileName

```ml
function profileName(v, item, candidate)
```

Only trust the encrypted identity. Old logs can share a numeric ID with a later profile, so require a matching connection event for legacy names.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `item` | `dynamic` | — | Catalog record for the encrypted log. |
| `candidate` | `dynamic` | — | Current profile with the identifier inferred from the log name, if any. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L55)

<a id="function-function-log-catalog-readpage-function-readpage-v-item-cursor-src-log-catalog-ml-1648180390"></a>
### readPage

```ml
function readPage(v, item, cursor)
```

The file is open only for this page. In particular it must never prevent a concurrent session from appending events or a later password change.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `item` | `dynamic` | — | Catalog record for the encrypted log. |
| `cursor` | `dynamic` | — | Starting frame and intra-entry offset, or void for the first page. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L233)

<a id="function-function-log-catalog-scan-function-scan-v-directory-state-void-src-log-catalog-ml-1286396864"></a>
### scan

```ml
function scan(v, directory, state = void)
```

List session logs newest first, stopping early on cancellation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `directory` | `dynamic` | — | Directory containing the session log files. |
| `state` | `dynamic` | <code>void</code> | Shared scan state, optional for synchronous enumeration. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L146)

- [log.catalog.ScanState](Type-log-catalog-scanstate-226250304.md) — struct
