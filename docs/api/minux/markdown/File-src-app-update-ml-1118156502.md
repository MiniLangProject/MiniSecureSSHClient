# `src/app/update.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.update`](Package-app-update-1052113231.md)

Reachable from entry: **yes**

## Imports

- `app/version.ml` as `version` → [src/app/version.ml](File-src-app-version-ml-1578317913.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/json.ml` — external dependency
- `std/net/http.ml` as `http` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net/http.ml` — external dependency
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

<a id="global-global-app-update-info-synchronized-info-src-app-update-ml-49485521"></a>
### _info

```ml
synchronized _info
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L56)

<a id="function-function-app-update-minuxbody-function-minuxbody-limit-src-app-update-ml-256757254"></a>
### _minuxBody

```ml
function _minuxBody(limit)
```

std.net.http makes one request with peer and hostname verification. Do not follow redirects or read an error response as a release.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `limit` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L231)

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

<a id="constant-constant-app-update-asset-suffix-const-asset-suffix-minux-x64-tar-gz-src-app-update-ml-1876333997"></a>
### ASSET_SUFFIX

```ml
const ASSET_SUFFIX = "-minux-x64.tar.gz"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L25)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L240)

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
