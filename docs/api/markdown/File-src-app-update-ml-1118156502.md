# `src/app/update.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.update`](Package-app-update-1052113231.md)

Reachable from entry: **yes**

## Imports

- `app/version.ml` as `version` → [src/app/version.ml](File-src-app-version-ml-1578317913.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-app-update-checkworker-function-checkworker-delayms-src-app-update-ml-2097558106"></a>
### _checkWorker

```ml
function _checkWorker(delayMs)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `delayMs` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L257)

<a id="function-function-app-update-fetchrelease-function-fetchrelease-session-src-app-update-ml-220044387"></a>
### _fetchRelease

```ml
function _fetchRelease(session)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `session` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L203)

<a id="global-global-app-update-info-synchronized-info-src-app-update-ml-49485521"></a>
### _info

```ml
synchronized _info
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L56)

<a id="function-function-app-update-readrelease-function-readrelease-request-src-app-update-ml-1630569860"></a>
### _readRelease

```ml
function _readRelease(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L162)

<a id="function-function-app-update-releaseinfo-function-releaseinfo-text-src-app-update-ml-1604406516"></a>
### _releaseInfo

```ml
function _releaseInfo(text)
```

Read stable release metadata even when the current platform has no asset.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L132)

<a id="extern_function-extern-function-app-update-shellexecute-extern-function-shellexecute-owner-as-ptr-operation-as-wstr-file-as-wstr-parameters-as-ptr-directory-as-ptr-show-as-int-from-shell32-dll-symbol-shellexecutew-returns-ptr-src-app-update-ml-2080412061"></a>
### _shellExecute

```ml
extern function _shellExecute(owner as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `ptr` | — |  |
| `operation` | `wstr` | — |  |
| `file` | `wstr` | — |  |
| `parameters` | `ptr` | — |  |
| `directory` | `ptr` | — |  |
| `show` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L46)

<a id="global-global-app-update-started-synchronized-started-src-app-update-ml-1406300867"></a>
### _started

```ml
synchronized _started
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L57)

<a id="constant-constant-app-update-api-path-const-api-path-repos-version-repository-releases-latest-src-app-update-ml-612017086"></a>
### API_PATH

```ml
const API_PATH = "/repos/" + version.REPOSITORY + "/releases/latest"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L19)

<a id="constant-constant-app-update-api-url-const-api-url-https-api-github-com-api-path-src-app-update-ml-1941890512"></a>
### API_URL

```ml
const API_URL = "https://api.github.com" + API_PATH
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L20)

<a id="constant-constant-app-update-asset-suffix-const-asset-suffix-win-x64-setup-exe-src-app-update-ml-569431006"></a>
### ASSET_SUFFIX

```ml
const ASSET_SUFFIX = "-win-x64-setup.exe"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L29)

<a id="function-function-app-update-available-function-available-src-app-update-ml-36947923"></a>
### available

```ml
function available()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L59)

<a id="function-function-app-update-compareversions-function-compareversions-left-right-src-app-update-ml-1947658360"></a>
### compareVersions

```ml
function compareVersions(left, right)
```

Compares two version texts; positive when `left` is newer. Garbage counts as 0.0.0 so a broken release tag never announces an update.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `left` | `dynamic` | — |  |
| `right` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L98)

<a id="function-function-app-update-fetchlatest-function-fetchlatest-src-app-update-ml-396020103"></a>
### fetchLatest

```ml
function fetchLatest()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L220)

<a id="extern_function-extern-function-app-update-gettickcount64-extern-function-gettickcount64-from-kernel32-dll-returns-u64-src-app-update-ml-818992434"></a>
### GetTickCount64

```ml
extern function GetTickCount64() from "kernel32.dll" returns u64
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L45)

<a id="constant-constant-app-update-max-json-bytes-const-max-json-bytes-1048576-src-app-update-ml-566037701"></a>
### MAX_JSON_BYTES

```ml
const MAX_JSON_BYTES = 1048576
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L22)

<a id="function-function-app-update-normalizedigest-function-normalizedigest-text-src-app-update-ml-1630088626"></a>
### normalizeDigest

```ml
function normalizeDigest(text)
```

Normalizes a GitHub asset digest ("sha256:ab..." or "ab...") to lowercase hex, or "" when the value is missing or malformed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L113)

<a id="function-function-app-update-openrelease-function-openrelease-info-src-app-update-ml-851408547"></a>
### openRelease

```ml
function openRelease(info)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `info` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L286)

<a id="function-function-app-update-parserelease-function-parserelease-text-src-app-update-ml-1826335200"></a>
### parseRelease

```ml
function parseRelease(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L155)

<a id="function-function-app-update-parseversion-function-parseversion-text-src-app-update-ml-2087815472"></a>
### parseVersion

```ml
function parseVersion(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L64)

<a id="constant-constant-app-update-release-root-const-release-root-https-github-com-version-repository-releases-src-app-update-ml-847974221"></a>
### RELEASE_ROOT

```ml
const RELEASE_ROOT = "https://github.com/" + version.REPOSITORY + "/releases"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L21)

<a id="function-function-app-update-releaseurl-function-releaseurl-info-src-app-update-ml-1280277989"></a>
### releaseUrl

```ml
function releaseUrl(info)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `info` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L276)

<a id="function-function-app-update-startcheck-function-startcheck-delayms-2500-src-app-update-ml-1633771122"></a>
### startCheck

```ml
function startCheck(delayMs = 2500)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `delayMs` | `dynamic` | <code>2500</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L267)

<a id="constant-constant-app-update-timeout-ms-const-timeout-ms-8000-src-app-update-ml-1955098484"></a>
### TIMEOUT_MS

```ml
const TIMEOUT_MS = 8000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L23)

- [app.update.UpdateInfo](Type-app-update-updateinfo-173707178.md) — struct
<a id="constant-constant-app-update-winhttp-access-type-automatic-proxy-const-winhttp-access-type-automatic-proxy-4-src-app-update-ml-801739804"></a>
### WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY

```ml
const WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY = 4
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L30)

<a id="constant-constant-app-update-winhttp-flag-secure-const-winhttp-flag-secure-8388608-src-app-update-ml-50503249"></a>
### WINHTTP_FLAG_SECURE

```ml
const WINHTTP_FLAG_SECURE = 8388608
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L31)

<a id="constant-constant-app-update-winhttp-option-redirect-policy-const-winhttp-option-redirect-policy-88-src-app-update-ml-1460471636"></a>
### WINHTTP_OPTION_REDIRECT_POLICY

```ml
const WINHTTP_OPTION_REDIRECT_POLICY = 88
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L32)

<a id="constant-constant-app-update-winhttp-query-status-code-number-const-winhttp-query-status-code-number-536870931-src-app-update-ml-628014566"></a>
### WINHTTP_QUERY_STATUS_CODE_NUMBER

```ml
const WINHTTP_QUERY_STATUS_CODE_NUMBER = 536870931
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L33)

<a id="extern_function-extern-function-app-update-winhttpclosehandle-extern-function-winhttpclosehandle-handle-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-334923755"></a>
### WinHttpCloseHandle

```ml
extern function WinHttpCloseHandle(handle as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L44)

<a id="extern_function-extern-function-app-update-winhttpconnect-extern-function-winhttpconnect-session-as-ptr-name-as-wstr-port-as-u32-reserved-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-1973731311"></a>
### WinHttpConnect

```ml
extern function WinHttpConnect(session as ptr, name as wstr, port as u32, reserved as u32) from "winhttp.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `session` | `ptr` | — |  |
| `name` | `wstr` | — |  |
| `port` | `u32` | — |  |
| `reserved` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L36)

<a id="extern_function-extern-function-app-update-winhttpopen-extern-function-winhttpopen-agent-as-wstr-accesstype-as-u32-proxy-as-ptr-bypass-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-1495477007"></a>
### WinHttpOpen

```ml
extern function WinHttpOpen(agent as wstr, accessType as u32, proxy as ptr, bypass as ptr, flags as u32) from "winhttp.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `agent` | `wstr` | — |  |
| `accessType` | `u32` | — |  |
| `proxy` | `ptr` | — |  |
| `bypass` | `ptr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L35)

<a id="extern_function-extern-function-app-update-winhttpopenrequest-extern-function-winhttpopenrequest-connecthandle-as-ptr-verb-as-wstr-objectname-as-wstr-versiontext-as-ptr-referrer-as-ptr-accepttypes-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-535793938"></a>
### WinHttpOpenRequest

```ml
extern function WinHttpOpenRequest(connectHandle as ptr, verb as wstr, objectName as wstr, versionText as ptr, referrer as ptr, acceptTypes as ptr, flags as u32) from "winhttp.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `connectHandle` | `ptr` | — |  |
| `verb` | `wstr` | — |  |
| `objectName` | `wstr` | — |  |
| `versionText` | `ptr` | — |  |
| `referrer` | `ptr` | — |  |
| `acceptTypes` | `ptr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L38)

<a id="extern_function-extern-function-app-update-winhttpqueryheaders-extern-function-winhttpqueryheaders-request-as-ptr-level-as-u32-name-as-ptr-buffer-as-bytes-length-as-bytes-index-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-489575241"></a>
### WinHttpQueryHeaders

```ml
extern function WinHttpQueryHeaders(request as ptr, level as u32, name as ptr, buffer as bytes, length as bytes, index as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — |  |
| `level` | `u32` | — |  |
| `name` | `ptr` | — |  |
| `buffer` | `bytes` | — |  |
| `length` | `bytes` | — |  |
| `index` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L42)

<a id="extern_function-extern-function-app-update-winhttpreaddata-extern-function-winhttpreaddata-request-as-ptr-buffer-as-ptr-count-as-u32-readcount-as-bytes-from-winhttp-dll-returns-bool-src-app-update-ml-1208528713"></a>
### WinHttpReadData

```ml
extern function WinHttpReadData(request as ptr, buffer as ptr, count as u32, readCount as bytes) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — |  |
| `buffer` | `ptr` | — |  |
| `count` | `u32` | — |  |
| `readCount` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L43)

<a id="extern_function-extern-function-app-update-winhttpreceiveresponse-extern-function-winhttpreceiveresponse-request-as-ptr-reserved-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-977709892"></a>
### WinHttpReceiveResponse

```ml
extern function WinHttpReceiveResponse(request as ptr, reserved as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — |  |
| `reserved` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L41)

<a id="extern_function-extern-function-app-update-winhttpsendrequest-extern-function-winhttpsendrequest-request-as-ptr-headers-as-wstr-headerlength-as-u32-optional-as-ptr-optionallength-as-u32-totallength-as-u32-context-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-1840494334"></a>
### WinHttpSendRequest

```ml
extern function WinHttpSendRequest(request as ptr, headers as wstr, headerLength as u32, optional as ptr, optionalLength as u32, totalLength as u32, context as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — |  |
| `headers` | `wstr` | — |  |
| `headerLength` | `u32` | — |  |
| `optional` | `ptr` | — |  |
| `optionalLength` | `u32` | — |  |
| `totalLength` | `u32` | — |  |
| `context` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L40)

<a id="extern_function-extern-function-app-update-winhttpsetoption-extern-function-winhttpsetoption-handle-as-ptr-option-as-u32-buffer-as-bytes-length-as-u32-from-winhttp-dll-returns-bool-src-app-update-ml-1616542345"></a>
### WinHttpSetOption

```ml
extern function WinHttpSetOption(handle as ptr, option as u32, buffer as bytes, length as u32) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `option` | `u32` | — |  |
| `buffer` | `bytes` | — |  |
| `length` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L39)

<a id="extern_function-extern-function-app-update-winhttpsettimeouts-extern-function-winhttpsettimeouts-handle-as-ptr-resolvems-as-i32-connectms-as-i32-sendms-as-i32-receivems-as-i32-from-winhttp-dll-returns-bool-src-app-update-ml-52904954"></a>
### WinHttpSetTimeouts

```ml
extern function WinHttpSetTimeouts(handle as ptr, resolveMs as i32, connectMs as i32, sendMs as i32, receiveMs as i32) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `resolveMs` | `i32` | — |  |
| `connectMs` | `i32` | — |  |
| `sendMs` | `i32` | — |  |
| `receiveMs` | `i32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L37)
