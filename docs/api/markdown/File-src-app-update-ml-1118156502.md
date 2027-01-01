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

Publish metadata only if the remote version is newer than the running client.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `delayMs` | `dynamic` | — | Milliseconds to wait before contacting the release API. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L369)

<a id="function-function-app-update-fetchrelease-function-fetchrelease-session-src-app-update-ml-220044387"></a>
### _fetchRelease

```ml
function _fetchRelease(session)
```

Create and close the WinHTTP connection for one release lookup.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `session` | `dynamic` | — | Open WinHTTP session for the release check. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L310)

<a id="global-global-app-update-info-synchronized-info-src-app-update-ml-49485521"></a>
### _info

```ml
synchronized _info
```

Newer release published by the background check, initially absent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L149)

<a id="function-function-app-update-readrelease-function-readrelease-request-src-app-update-ml-1630569860"></a>
### _readRelease

```ml
function _readRelease(request)
```

Send the Windows metadata query and enforce status, size and time limits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | WinHTTP handle for the release metadata request. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L267)

<a id="function-function-app-update-releaseinfo-function-releaseinfo-text-src-app-update-ml-1604406516"></a>
### _releaseInfo

```ml
function _releaseInfo(text)
```

Read stable release metadata even when the current platform has no asset.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | JSON body of the latest stable release response. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L233)

<a id="extern_function-extern-function-app-update-shellexecute-extern-function-shellexecute-owner-as-ptr-operation-as-wstr-file-as-wstr-parameters-as-ptr-directory-as-ptr-show-as-int-from-shell32-dll-symbol-shellexecutew-returns-ptr-src-app-update-ml-2080412061"></a>
### _shellExecute

```ml
extern function _shellExecute(owner as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr
```

Ask the Windows shell to open the release page.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `ptr` | — | Optional window handle for shell UI. |
| `operation` | `wstr` | — | Shell verb used to open the release page. |
| `file` | `wstr` | — | Canonical release page URL. |
| `parameters` | `ptr` | — | Optional command arguments. |
| `directory` | `ptr` | — | Optional working directory for the shell handler. |
| `show` | `int` | — | Window display mode for the launched application. |


**Returns:** A value above 32 on success or a shell error code.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L133)

<a id="global-global-app-update-started-synchronized-started-src-app-update-ml-1406300867"></a>
### _started

```ml
synchronized _started
```

Whether this process has already scheduled the update worker.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L151)

<a id="constant-constant-app-update-api-path-const-api-path-repos-version-repository-releases-latest-src-app-update-ml-612017086"></a>
### API_PATH

```ml
const API_PATH = "/repos/" + version.REPOSITORY + "/releases/latest"
```

Repository path used for the latest stable release request.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L20)

<a id="constant-constant-app-update-api-url-const-api-url-https-api-github-com-api-path-src-app-update-ml-1941890512"></a>
### API_URL

```ml
const API_URL = "https://api.github.com" + API_PATH
```

Absolute GitHub API endpoint for release discovery.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L22)

<a id="constant-constant-app-update-asset-suffix-const-asset-suffix-win-x64-setup-exe-src-app-update-ml-569431006"></a>
### ASSET_SUFFIX

```ml
const ASSET_SUFFIX = "-win-x64-setup.exe"
```

Installer name ending for Windows x64.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L37)

<a id="function-function-app-update-available-function-available-src-app-update-ml-36947923"></a>
### available

```ml
function available()
```

Read the latest update notification without making a network request.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L154)

<a id="function-function-app-update-compareversions-function-compareversions-left-right-src-app-update-ml-1947658360"></a>
### compareVersions

```ml
function compareVersions(left, right)
```

Compares two version texts; positive when `left` is newer. Garbage counts as 0.0.0 so a broken release tag never announces an update.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `left` | `dynamic` | — | First dotted version string. |
| `right` | `dynamic` | — | Second dotted version string. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L197)

<a id="function-function-app-update-fetchlatest-function-fetchlatest-src-app-update-ml-396020103"></a>
### fetchLatest

```ml
function fetchLatest()
```

Fetch stable release metadata using the Windows HTTP client.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L328)

<a id="extern_function-extern-function-app-update-gettickcount64-extern-function-gettickcount64-from-kernel32-dll-returns-u64-src-app-update-ml-818992434"></a>
### GetTickCount64

```ml
extern function GetTickCount64() from "kernel32.dll" returns u64
```

Read the Windows uptime clock for elapsed-time checks.


**Returns:** Milliseconds since system startup.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L124)

<a id="constant-constant-app-update-max-json-bytes-const-max-json-bytes-1048576-src-app-update-ml-566037701"></a>
### MAX_JSON_BYTES

```ml
const MAX_JSON_BYTES = 1048576
```

Largest release metadata response accepted in bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L26)

<a id="function-function-app-update-normalizedigest-function-normalizedigest-text-src-app-update-ml-1630088626"></a>
### normalizeDigest

```ml
function normalizeDigest(text)
```

Normalizes a GitHub asset digest ("sha256:ab..." or "ab...") to lowercase hex, or "" when the value is missing or malformed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Digest from the GitHub asset metadata. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L213)

<a id="function-function-app-update-openrelease-function-openrelease-info-src-app-update-ml-851408547"></a>
### openRelease

```ml
function openRelease(info)
```

Open the canonical release page on desktops with an external URI handler.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `info` | `dynamic` | — | Selected release and its source metadata. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L404)

<a id="function-function-app-update-parserelease-function-parserelease-text-src-app-update-ml-1826335200"></a>
### parseRelease

```ml
function parseRelease(text)
```

Select a matching platform package with a usable digest from release JSON.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | JSON body of the latest stable release response. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L258)

<a id="function-function-app-update-parseversion-function-parseversion-text-src-app-update-ml-2087815472"></a>
### parseVersion

```ml
function parseVersion(text)
```

Parse a dotted release version into numbers or return void for invalid input.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Candidate release version, optionally prefixed with v. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L161)

<a id="constant-constant-app-update-release-root-const-release-root-https-github-com-version-repository-releases-src-app-update-ml-847974221"></a>
### RELEASE_ROOT

```ml
const RELEASE_ROOT = "https://github.com/" + version.REPOSITORY + "/releases"
```

Trusted base for constructing browser links to releases.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L24)

<a id="function-function-app-update-releaseurl-function-releaseurl-info-src-app-update-ml-1280277989"></a>
### releaseUrl

```ml
function releaseUrl(info)
```

Construct the canonical repository link for a validated release version.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `info` | `dynamic` | — | Selected release and its source metadata. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L392)

<a id="function-function-app-update-startcheck-function-startcheck-delayms-2500-src-app-update-ml-1633771122"></a>
### startCheck

```ml
function startCheck(delayMs = 2500)
```

Schedule the delayed release lookup once per application run.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `delayMs` | `dynamic` | <code>2500</code> | Milliseconds to wait before contacting the release API. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L381)

<a id="constant-constant-app-update-timeout-ms-const-timeout-ms-8000-src-app-update-ml-1955098484"></a>
### TIMEOUT_MS

```ml
const TIMEOUT_MS = 8000
```

Network timeout for the release check in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L28)

- [app.update.UpdateInfo](Type-app-update-updateinfo-173707178.md) — struct
<a id="constant-constant-app-update-winhttp-access-type-automatic-proxy-const-winhttp-access-type-automatic-proxy-4-src-app-update-ml-801739804"></a>
### WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY

```ml
const WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY = 4
```

WinHTTP access mode that selects the system proxy automatically.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L39)

<a id="constant-constant-app-update-winhttp-flag-secure-const-winhttp-flag-secure-8388608-src-app-update-ml-50503249"></a>
### WINHTTP_FLAG_SECURE

```ml
const WINHTTP_FLAG_SECURE = 8388608
```

Request flag that enables HTTPS for the GitHub connection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L41)

<a id="constant-constant-app-update-winhttp-option-redirect-policy-const-winhttp-option-redirect-policy-88-src-app-update-ml-1460471636"></a>
### WINHTTP_OPTION_REDIRECT_POLICY

```ml
const WINHTTP_OPTION_REDIRECT_POLICY = 88
```

WinHTTP option used to disable redirects for release queries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L43)

<a id="constant-constant-app-update-winhttp-query-status-code-number-const-winhttp-query-status-code-number-536870931-src-app-update-ml-628014566"></a>
### WINHTTP_QUERY_STATUS_CODE_NUMBER

```ml
const WINHTTP_QUERY_STATUS_CODE_NUMBER = 536870931
```

Header query that retrieves the HTTP status as an integer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L45)

<a id="extern_function-extern-function-app-update-winhttpclosehandle-extern-function-winhttpclosehandle-handle-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-334923755"></a>
### WinHttpCloseHandle

```ml
extern function WinHttpCloseHandle(handle as ptr) from "winhttp.dll" returns bool
```

Release a request, connection or session handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | WinHTTP object to configure or release. |


**Returns:** True when WinHTTP closed the handle.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L121)

<a id="extern_function-extern-function-app-update-winhttpconnect-extern-function-winhttpconnect-session-as-ptr-name-as-wstr-port-as-u32-reserved-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-1973731311"></a>
### WinHttpConnect

```ml
extern function WinHttpConnect(session as ptr, name as wstr, port as u32, reserved as u32) from "winhttp.dll" returns ptr
```

Create a connection handle for the release API host.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `session` | `ptr` | — | Open WinHTTP session for the release check. |
| `name` | `wstr` | — | DNS name of the release API host. |
| `port` | `u32` | — | HTTPS service port. |
| `reserved` | `u32` | — | Reserved argument passed as zero. |


**Returns:** A connection handle or zero on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L61)

<a id="extern_function-extern-function-app-update-winhttpopen-extern-function-winhttpopen-agent-as-wstr-accesstype-as-u32-proxy-as-ptr-bypass-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-1495477007"></a>
### WinHttpOpen

```ml
extern function WinHttpOpen(agent as wstr, accessType as u32, proxy as ptr, bypass as ptr, flags as u32) from "winhttp.dll" returns ptr
```

Initialize a WinHTTP session for update discovery.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `agent` | `wstr` | — | HTTP user agent string for the update request. |
| `accessType` | `u32` | — | WinHTTP proxy selection mode. |
| `proxy` | `ptr` | — | Explicit proxy server list when required by the access mode. |
| `bypass` | `ptr` | — | Addresses excluded from proxy use. |
| `flags` | `u32` | — | WinHTTP session creation flags. |


**Returns:** A session handle or zero on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L54)

<a id="extern_function-extern-function-app-update-winhttpopenrequest-extern-function-winhttpopenrequest-connecthandle-as-ptr-verb-as-wstr-objectname-as-wstr-versiontext-as-ptr-referrer-as-ptr-accepttypes-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-535793938"></a>
### WinHttpOpenRequest

```ml
extern function WinHttpOpenRequest(connectHandle as ptr, verb as wstr, objectName as wstr, versionText as ptr, referrer as ptr, acceptTypes as ptr, flags as u32) from "winhttp.dll" returns ptr
```

Prepare a WinHTTP request for a resource on the connected host.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `connectHandle` | `ptr` | — | WinHTTP connection associated with the API host. |
| `verb` | `wstr` | — | HTTP method for the request. |
| `objectName` | `wstr` | — | Resource path relative to the API host. |
| `versionText` | `ptr` | — | Optional HTTP version string. |
| `referrer` | `ptr` | — | Optional referring page address. |
| `acceptTypes` | `ptr` | — | Optional array of accepted media types. |
| `flags` | `u32` | — | Request flags including secure transport. |


**Returns:** A request handle or zero on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L79)

<a id="extern_function-extern-function-app-update-winhttpqueryheaders-extern-function-winhttpqueryheaders-request-as-ptr-level-as-u32-name-as-ptr-buffer-as-bytes-length-as-bytes-index-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-489575241"></a>
### WinHttpQueryHeaders

```ml
extern function WinHttpQueryHeaders(request as ptr, level as u32, name as ptr, buffer as bytes, length as bytes, index as ptr) from "winhttp.dll" returns bool
```

Read a selected HTTP header into caller-owned storage.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — | WinHTTP handle for the release metadata request. |
| `level` | `u32` | — | Header selector and output format flags. |
| `name` | `ptr` | — | Optional name for a custom header. |
| `buffer` | `bytes` | — | Destination for the requested header value. |
| `length` | `bytes` | — | In-out pointer to the byte capacity and returned length. |
| `index` | `ptr` | — | Optional position among repeated header values. |


**Returns:** True when the query populated the buffer.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L110)

<a id="extern_function-extern-function-app-update-winhttpreaddata-extern-function-winhttpreaddata-request-as-ptr-buffer-as-ptr-count-as-u32-readcount-as-bytes-from-winhttp-dll-returns-bool-src-app-update-ml-1208528713"></a>
### WinHttpReadData

```ml
extern function WinHttpReadData(request as ptr, buffer as ptr, count as u32, readCount as bytes) from "winhttp.dll" returns bool
```

Read the next response chunk and report its byte count.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — | WinHTTP handle for the release metadata request. |
| `buffer` | `ptr` | — | Storage for the next chunk of response data. |
| `count` | `u32` | — | Maximum bytes to read into the buffer. |
| `readCount` | `bytes` | — | Address receiving the number of bytes read. |


**Returns:** True for a successful read, including end of stream.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L117)

<a id="extern_function-extern-function-app-update-winhttpreceiveresponse-extern-function-winhttpreceiveresponse-request-as-ptr-reserved-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-977709892"></a>
### WinHttpReceiveResponse

```ml
extern function WinHttpReceiveResponse(request as ptr, reserved as ptr) from "winhttp.dll" returns bool
```

Wait until the server response headers are available.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — | WinHTTP handle for the release metadata request. |
| `reserved` | `ptr` | — | Reserved argument passed as zero. |


**Returns:** True when the response can be queried.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L101)

<a id="extern_function-extern-function-app-update-winhttpsendrequest-extern-function-winhttpsendrequest-request-as-ptr-headers-as-wstr-headerlength-as-u32-optional-as-ptr-optionallength-as-u32-totallength-as-u32-context-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-1840494334"></a>
### WinHttpSendRequest

```ml
extern function WinHttpSendRequest(request as ptr, headers as wstr, headerLength as u32, optional as ptr, optionalLength as u32, totalLength as u32, context as ptr) from "winhttp.dll" returns bool
```

Send request headers and any initial body bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `ptr` | — | WinHTTP handle for the release metadata request. |
| `headers` | `wstr` | — | Additional HTTP header lines. |
| `headerLength` | `u32` | — | Length of the additional header string in characters. |
| `optional` | `ptr` | — | Optional initial request body address. |
| `optionalLength` | `u32` | — | Initial body size in bytes. |
| `totalLength` | `u32` | — | Total request body size in bytes. |
| `context` | `ptr` | — | Caller-defined request context. |


**Returns:** True when WinHTTP accepted the request.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L96)

<a id="extern_function-extern-function-app-update-winhttpsetoption-extern-function-winhttpsetoption-handle-as-ptr-option-as-u32-buffer-as-bytes-length-as-u32-from-winhttp-dll-returns-bool-src-app-update-ml-1616542345"></a>
### WinHttpSetOption

```ml
extern function WinHttpSetOption(handle as ptr, option as u32, buffer as bytes, length as u32) from "winhttp.dll" returns bool
```

Apply a binary option value to a WinHTTP handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | WinHTTP object to configure or release. |
| `option` | `u32` | — | WinHTTP setting to change. |
| `buffer` | `bytes` | — | Encoded option value. |
| `length` | `u32` | — | Size of the option value in bytes. |


**Returns:** True when the option was applied.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L86)

<a id="extern_function-extern-function-app-update-winhttpsettimeouts-extern-function-winhttpsettimeouts-handle-as-ptr-resolvems-as-i32-connectms-as-i32-sendms-as-i32-receivems-as-i32-from-winhttp-dll-returns-bool-src-app-update-ml-52904954"></a>
### WinHttpSetTimeouts

```ml
extern function WinHttpSetTimeouts(handle as ptr, resolveMs as i32, connectMs as i32, sendMs as i32, receiveMs as i32) from "winhttp.dll" returns bool
```

Set separate deadlines for name resolution and network operations.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | WinHTTP object to configure or release. |
| `resolveMs` | `i32` | — | Name resolution timeout in milliseconds. |
| `connectMs` | `i32` | — | Connection timeout in milliseconds. |
| `sendMs` | `i32` | — | Request send timeout in milliseconds. |
| `receiveMs` | `i32` | — | Response receive timeout in milliseconds. |


**Returns:** True when all timeouts were accepted.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L69)
