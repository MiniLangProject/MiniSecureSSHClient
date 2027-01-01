# `src/app/update_linux.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.update_linux`](Package-app-update-linux-1670723654.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="extern_function-extern-function-app-update-linux-appendheader-extern-function-appendheader-list-as-ptr-header-as-cstr-from-libcurl-so-4-symbol-curl-slist-append-returns-ptr-src-app-update-linux-ml-1116069634"></a>
### _appendHeader

```ml
extern function _appendHeader(list as ptr, header as cstr) from "libcurl.so.4" symbol "curl_slist_append" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `ptr` | — |  |
| `header` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L17)

<a id="extern_function-extern-function-app-update-linux-closestream-extern-function-closestream-stream-as-ptr-from-libc-so-6-symbol-fclose-returns-i32-src-app-update-linux-ml-866031489"></a>
### _closeStream

```ml
extern function _closeStream(stream as ptr) from "libc.so.6" symbol "fclose" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stream` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L23)

<a id="function-function-app-update-linux-configure-function-configure-handle-url-headers-stream-connecttimeoutms-src-app-update-linux-ml-1031698491"></a>
### _configure

```ml
function _configure(handle, url, headers, stream, connectTimeoutMs)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `url` | `dynamic` | — |  |
| `headers` | `dynamic` | — |  |
| `stream` | `dynamic` | — |  |
| `connectTimeoutMs` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L55)

<a id="extern_function-extern-function-app-update-linux-curlinit-extern-function-curlinit-flags-as-i64-from-libcurl-so-4-symbol-curl-global-init-returns-i32-src-app-update-linux-ml-61709351"></a>
### _curlInit

```ml
extern function _curlInit(flags as i64) from "libcurl.so.4" symbol "curl_global_init" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `flags` | `i64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L9)

<a id="extern_function-extern-function-app-update-linux-easycleanup-extern-function-easycleanup-handle-as-ptr-from-libcurl-so-4-symbol-curl-easy-cleanup-returns-void-src-app-update-linux-ml-1816053010"></a>
### _easyCleanup

```ml
extern function _easyCleanup(handle as ptr) from "libcurl.so.4" symbol "curl_easy_cleanup" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L11)

<a id="extern_function-extern-function-app-update-linux-easyinit-extern-function-easyinit-from-libcurl-so-4-symbol-curl-easy-init-returns-ptr-src-app-update-linux-ml-2067552126"></a>
### _easyInit

```ml
extern function _easyInit() from "libcurl.so.4" symbol "curl_easy_init" returns ptr
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L10)

<a id="extern_function-extern-function-app-update-linux-freeheaders-extern-function-freeheaders-list-as-ptr-from-libcurl-so-4-symbol-curl-slist-free-all-returns-void-src-app-update-linux-ml-215179345"></a>
### _freeHeaders

```ml
extern function _freeHeaders(list as ptr) from "libcurl.so.4" symbol "curl_slist_free_all" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L18)

<a id="function-function-app-update-linux-initialize-synchronized-function-initialize-src-app-update-linux-ml-1736512519"></a>
### _initialize

```ml
synchronized function _initialize()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L41)

<a id="global-global-app-update-linux-initialized-synchronized-initialized-src-app-update-linux-ml-1786327175"></a>
### _initialized

```ml
synchronized _initialized
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L39)

<a id="extern_function-extern-function-app-update-linux-launchuri-extern-function-launchuri-uri-as-cstr-context-as-ptr-detail-as-ptr-from-libgio-2-0-so-0-symbol-g-app-info-launch-default-for-uri-returns-i32-src-app-update-linux-ml-1990359759"></a>
### _launchUri

```ml
extern function _launchUri(uri as cstr, context as ptr, detail as ptr) from "libgio-2.0.so.0" symbol "g_app_info_launch_default_for_uri" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `uri` | `cstr` | — |  |
| `context` | `ptr` | — |  |
| `detail` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L24)

<a id="extern_function-extern-function-app-update-linux-openmemory-extern-function-openmemory-buffer-as-ptr-capacity-as-u64-mode-as-cstr-from-libc-so-6-symbol-fmemopen-returns-ptr-src-app-update-linux-ml-1742940110"></a>
### _openMemory

```ml
extern function _openMemory(buffer as ptr, capacity as u64, mode as cstr) from "libc.so.6" symbol "fmemopen" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `buffer` | `ptr` | — |  |
| `capacity` | `u64` | — |  |
| `mode` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L20)

<a id="extern_function-extern-function-app-update-linux-perform-extern-function-perform-handle-as-ptr-from-libcurl-so-4-symbol-curl-easy-perform-returns-i32-src-app-update-linux-ml-827009879"></a>
### _perform

```ml
extern function _perform(handle as ptr) from "libcurl.so.4" symbol "curl_easy_perform" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L16)

<a id="extern_function-extern-function-app-update-linux-position-extern-function-position-stream-as-ptr-from-libc-so-6-symbol-ftell-returns-i64-src-app-update-linux-ml-592218337"></a>
### _position

```ml
extern function _position(stream as ptr) from "libc.so.6" symbol "ftell" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stream` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L22)

<a id="function-function-app-update-linux-requireoption-function-requireoption-result-src-app-update-linux-ml-1740713138"></a>
### _requireOption

```ml
function _requireOption(result)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `result` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L50)

<a id="extern_function-extern-function-app-update-linux-responseinfo-extern-function-responseinfo-handle-as-ptr-option-as-i32-value-as-bytes-from-libcurl-so-4-symbol-curl-easy-getinfo-returns-i32-src-app-update-linux-ml-930167451"></a>
### _responseInfo

```ml
extern function _responseInfo(handle as ptr, option as i32, value as bytes) from "libcurl.so.4" symbol "curl_easy_getinfo" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `option` | `i32` | — |  |
| `value` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L15)

<a id="extern_function-extern-function-app-update-linux-setbuffer-extern-function-setbuffer-stream-as-ptr-buffer-as-ptr-mode-as-i32-size-as-u64-from-libc-so-6-symbol-setvbuf-returns-i32-src-app-update-linux-ml-632472009"></a>
### _setBuffer

```ml
extern function _setBuffer(stream as ptr, buffer as ptr, mode as i32, size as u64) from "libc.so.6" symbol "setvbuf" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stream` | `ptr` | — |  |
| `buffer` | `ptr` | — |  |
| `mode` | `i32` | — |  |
| `size` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L21)

<a id="extern_function-extern-function-app-update-linux-setlong-extern-function-setlong-handle-as-ptr-option-as-i32-value-as-i64-from-libcurl-so-4-symbol-curl-easy-setopt-returns-i32-src-app-update-linux-ml-1925371668"></a>
### _setLong

```ml
extern function _setLong(handle as ptr, option as i32, value as i64) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `option` | `i32` | — |  |
| `value` | `i64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L12)

<a id="extern_function-extern-function-app-update-linux-setpointer-extern-function-setpointer-handle-as-ptr-option-as-i32-value-as-ptr-from-libcurl-so-4-symbol-curl-easy-setopt-returns-i32-src-app-update-linux-ml-1795372511"></a>
### _setPointer

```ml
extern function _setPointer(handle as ptr, option as i32, value as ptr) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `option` | `i32` | — |  |
| `value` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L14)

<a id="extern_function-extern-function-app-update-linux-settext-extern-function-settext-handle-as-ptr-option-as-i32-value-as-cstr-from-libcurl-so-4-symbol-curl-easy-setopt-returns-i32-src-app-update-linux-ml-342088739"></a>
### _setText

```ml
extern function _setText(handle as ptr, option as i32, value as cstr) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `option` | `i32` | — |  |
| `value` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L13)

<a id="constant-constant-app-update-linux-curl-global-default-const-curl-global-default-3-src-app-update-linux-ml-1981285655"></a>
### CURL_GLOBAL_DEFAULT

```ml
const CURL_GLOBAL_DEFAULT = 3
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L26)

<a id="constant-constant-app-update-linux-curlinfo-response-code-const-curlinfo-response-code-2097154-src-app-update-linux-ml-7100"></a>
### CURLINFO_RESPONSE_CODE

```ml
const CURLINFO_RESPONSE_CODE = 2097154
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L35)

<a id="constant-constant-app-update-linux-curlopt-connecttimeout-ms-const-curlopt-connecttimeout-ms-156-src-app-update-linux-ml-1402753118"></a>
### CURLOPT_CONNECTTIMEOUT_MS

```ml
const CURLOPT_CONNECTTIMEOUT_MS = 156
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L33)

<a id="constant-constant-app-update-linux-curlopt-followlocation-const-curlopt-followlocation-52-src-app-update-linux-ml-1609729255"></a>
### CURLOPT_FOLLOWLOCATION

```ml
const CURLOPT_FOLLOWLOCATION = 52
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L31)

<a id="constant-constant-app-update-linux-curlopt-httpheader-const-curlopt-httpheader-10023-src-app-update-linux-ml-1070809506"></a>
### CURLOPT_HTTPHEADER

```ml
const CURLOPT_HTTPHEADER = 10023
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L30)

<a id="constant-constant-app-update-linux-curlopt-nosignal-const-curlopt-nosignal-99-src-app-update-linux-ml-1986297624"></a>
### CURLOPT_NOSIGNAL

```ml
const CURLOPT_NOSIGNAL = 99
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L32)

<a id="constant-constant-app-update-linux-curlopt-timeout-ms-const-curlopt-timeout-ms-155-src-app-update-linux-ml-580174401"></a>
### CURLOPT_TIMEOUT_MS

```ml
const CURLOPT_TIMEOUT_MS = 155
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L34)

<a id="constant-constant-app-update-linux-curlopt-url-const-curlopt-url-10002-src-app-update-linux-ml-1846608259"></a>
### CURLOPT_URL

```ml
const CURLOPT_URL = 10002
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L27)

<a id="constant-constant-app-update-linux-curlopt-useragent-const-curlopt-useragent-10018-src-app-update-linux-ml-41963368"></a>
### CURLOPT_USERAGENT

```ml
const CURLOPT_USERAGENT = 10018
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L29)

<a id="constant-constant-app-update-linux-curlopt-writedata-const-curlopt-writedata-10001-src-app-update-linux-ml-454013298"></a>
### CURLOPT_WRITEDATA

```ml
const CURLOPT_WRITEDATA = 10001
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L28)

<a id="function-function-app-update-linux-fetchbody-function-fetchbody-url-limit-connecttimeoutms-src-app-update-linux-ml-829876170"></a>
### fetchBody

```ml
function fetchBody(url, limit, connectTimeoutMs)
```

libcurl uses its default TLS verification and the system trust store. Its default writer writes into a bounded unbuffered stream over our bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |
| `limit` | `dynamic` | — |  |
| `connectTimeoutMs` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L69)

<a id="function-function-app-update-linux-openpage-function-openpage-url-src-app-update-linux-ml-2134926546"></a>
### openPage

```ml
function openPage(url)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L101)

<a id="constant-constant-app-update-linux-request-timeout-ms-const-request-timeout-ms-20000-src-app-update-linux-ml-1798377838"></a>
### REQUEST_TIMEOUT_MS

```ml
const REQUEST_TIMEOUT_MS = 20000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L37)

<a id="constant-constant-app-update-linux-unbuffered-const-unbuffered-2-src-app-update-linux-ml-1337748666"></a>
### UNBUFFERED

```ml
const UNBUFFERED = 2
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update_linux.ml#L36)
