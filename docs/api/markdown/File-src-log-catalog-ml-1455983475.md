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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L61)

<a id="function-function-log-catalog-firsttime-function-firsttime-v-id-path-src-log-catalog-ml-1027736009"></a>
### _firstTime

```ml
function _firstTime(v, id, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L53)

<a id="extern_function-extern-function-log-catalog-localtime-extern-function-localtime-result-as-bytes-stamp-as-bytes-from-ucrtbase-dll-symbol-localtime64-s-returns-i32-src-log-catalog-ml-1088570461"></a>
### _localTime

```ml
extern function _localTime(result as bytes, stamp as bytes) from "ucrtbase.dll" symbol "_localtime64_s" returns i32
```

Convert the actual instant, including its historical daylight-saving offset. Both x64 runtimes start struct tm with the same six integers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `result` | `bytes` | — |  |
| `stamp` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L126)

<a id="function-function-log-catalog-newer-function-newer-a-b-src-log-catalog-ml-854530566"></a>
### _newer

```ml
function _newer(a, b)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — |  |
| `b` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L85)

<a id="function-function-log-catalog-piece-function-piece-text-skip-src-log-catalog-ml-1299729025"></a>
### _piece

```ml
function _piece(text, skip)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `skip` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L156)

<a id="function-function-log-catalog-two-function-two-n-src-log-catalog-ml-791844247"></a>
### _two

```ml
function _two(n)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L133)

<a id="function-function-log-catalog-cancelled-function-cancelled-state-src-log-catalog-ml-1275180950"></a>
### cancelled

```ml
function cancelled(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L100)

- [log.catalog.Cursor](Type-log-catalog-cursor-1022945576.md) — struct
<a id="function-function-log-catalog-localtime-function-localtime-millis-german-src-log-catalog-ml-58898869"></a>
### localTime

```ml
function localTime(millis, german)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `millis` | `dynamic` | — |  |
| `german` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L138)

- [log.catalog.LogFile](Type-log-catalog-logfile-1369031590.md) — struct
<a id="function-function-log-catalog-newscan-function-newscan-src-log-catalog-ml-779921887"></a>
### newScan

```ml
function newScan()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L96)

- [log.catalog.Page](Type-log-catalog-page-1385857953.md) — struct
<a id="constant-constant-log-catalog-page-bytes-const-page-bytes-16384-src-log-catalog-ml-153386720"></a>
### PAGE_BYTES

```ml
const PAGE_BYTES = 16384
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L15)

<a id="constant-constant-log-catalog-page-entries-const-page-entries-48-src-log-catalog-ml-965563170"></a>
### PAGE_ENTRIES

```ml
const PAGE_ENTRIES = 48
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L14)

<a id="function-function-log-catalog-profilename-function-profilename-v-item-candidate-src-log-catalog-ml-1958730211"></a>
### profileName

```ml
function profileName(v, item, candidate)
```

Only trust the encrypted identity. Old logs can share a numeric ID with a later profile, so require a matching connection event for legacy names.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `item` | `dynamic` | — |  |
| `candidate` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L39)

<a id="function-function-log-catalog-readpage-function-readpage-v-item-cursor-src-log-catalog-ml-1648180390"></a>
### readPage

```ml
function readPage(v, item, cursor)
```

The file is open only for this page. In particular it must never prevent a concurrent session from appending events or a later password change.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `item` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L172)

<a id="function-function-log-catalog-scan-function-scan-v-directory-state-void-src-log-catalog-ml-1286396864"></a>
### scan

```ml
function scan(v, directory, state = void)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `state` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L107)

- [log.catalog.ScanState](Type-log-catalog-scanstate-226250304.md) — struct
