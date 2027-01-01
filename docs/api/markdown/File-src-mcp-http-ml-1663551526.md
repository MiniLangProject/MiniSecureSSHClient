# `src/mcp/http.ml`

[Home](README.md) · [Files](Files.md)

Package: [`mcp.http`](Package-mcp-http-793087383.md)

Reachable from entry: **yes**

## Imports

- `mcp/protocol.ml` as `protocol` → [src/mcp/protocol.ml](File-src-mcp-protocol-ml-2110800522.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/concurrent/channel.ml` as `ch` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/concurrent/channel.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/json.ml` — external dependency
- `std/net.ml` as `net` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-mcp-http-decimal-function-decimal-value-src-mcp-http-ml-1463507184"></a>
### _decimal

```ml
function _decimal(value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L106)

<a id="function-function-mcp-http-error-function-error-message-src-mcp-http-ml-1328613718"></a>
### _error

```ml
function _error(message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L54)

<a id="function-function-mcp-http-header-function-header-lines-name-src-mcp-http-ml-908380883"></a>
### _header

```ml
function _header(lines, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `lines` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L136)

<a id="function-function-mcp-http-readrequest-function-readrequest-sock-port-src-mcp-http-ml-1136075276"></a>
### _readRequest

```ml
function _readRequest(sock, port)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `port` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L167)

<a id="function-function-mcp-http-receive-function-receive-sock-count-deadline-src-mcp-http-ml-2052759746"></a>
### _receive

```ml
function _receive(sock, count, deadline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |
| `deadline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L146)

<a id="function-function-mcp-http-reservegeneration-function-reservegeneration-server-src-mcp-http-ml-1119911296"></a>
### _reserveGeneration

```ml
function _reserveGeneration(server)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L77)

<a id="function-function-mcp-http-respond-function-respond-sock-code-reason-body-contenttype-application-json-sessiontoken-src-mcp-http-ml-268803029"></a>
### _respond

```ml
function _respond(sock, code, reason, body, contentType = "application/json", sessionToken = "")
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `code` | `dynamic` | — |  |
| `reason` | `dynamic` | — |  |
| `body` | `dynamic` | — |  |
| `contentType` | `dynamic` | <code>&#34;application&#47;json&#34;</code> |  |
| `sessionToken` | `dynamic` | <code>&#34;&#34;</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L113)

<a id="function-function-mcp-http-running-function-running-server-src-mcp-http-ml-1063146552"></a>
### _running

```ml
function _running(server)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L58)

<a id="function-function-mcp-http-serveclient-function-serveclient-server-sock-src-mcp-http-ml-248019372"></a>
### _serveClient

```ml
function _serveClient(server, sock)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |
| `sock` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L211)

<a id="function-function-mcp-http-session-function-session-server-src-mcp-http-ml-1984269932"></a>
### _session

```ml
function _session(server)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L71)

<a id="function-function-mcp-http-setrunning-function-setrunning-server-value-src-mcp-http-ml-1256962363"></a>
### _setRunning

```ml
function _setRunning(server, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L64)

<a id="function-function-mcp-http-tokenfor-function-tokenfor-server-generation-src-mcp-http-ml-1402702444"></a>
### _tokenFor

```ml
function _tokenFor(server, generation)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |
| `generation` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L85)

<a id="function-function-mcp-http-active-function-active-server-generation-src-mcp-http-ml-1240877706"></a>
### active

```ml
function active(server, generation)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |
| `generation` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L296)

<a id="function-function-mcp-http-authorize-function-authorize-server-generation-src-mcp-http-ml-30539976"></a>
### authorize

```ml
function authorize(server, generation)
```

Called only after the user accepts a GUI connection prompt. A new approved client replaces the old token; tab grants follow its new generation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |
| `generation` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L94)

<a id="constant-constant-mcp-http-deadline-ms-const-deadline-ms-180000-src-mcp-http-ml-1575784235"></a>
### DEADLINE_MS

```ml
const DEADLINE_MS = 180000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L32)

<a id="constant-constant-mcp-http-io-timeout-ms-const-io-timeout-ms-2000-src-mcp-http-ml-948172308"></a>
### IO_TIMEOUT_MS

```ml
const IO_TIMEOUT_MS = 2000
```

A loopback client has a short budget for the complete HTTP frame. The separate, longer deadline below allows time for interactive approval.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L31)

<a id="constant-constant-mcp-http-max-body-const-max-body-65536-src-mcp-http-ml-737982553"></a>
### MAX_BODY

```ml
const MAX_BODY = 65536
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L28)

<a id="constant-constant-mcp-http-max-header-const-max-header-8192-src-mcp-http-ml-1788314748"></a>
### MAX_HEADER

```ml
const MAX_HEADER = 8192
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L27)

<a id="constant-constant-mcp-http-path-const-path-mcp-src-mcp-http-ml-783100359"></a>
### PATH

```ml
const PATH = "/mcp"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L26)

<a id="constant-constant-mcp-http-port-const-port-42871-src-mcp-http-ml-427112062"></a>
### PORT

```ml
const PORT = 42871
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L25)

- [mcp.http.Request](Type-mcp-http-request-1916101252.md) — struct
<a id="function-function-mcp-http-respond-function-respond-request-answer-src-mcp-http-ml-1610798320"></a>
### respond

```ml
function respond(request, answer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |
| `answer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L290)

<a id="function-function-mcp-http-serveloop-function-serveloop-server-src-mcp-http-ml-429644902"></a>
### serveLoop

```ml
function serveLoop(server)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L247)

- [mcp.http.Server](Type-mcp-http-server-676007384.md) — struct
<a id="function-function-mcp-http-start-function-start-port-port-src-mcp-http-ml-749013506"></a>
### start

```ml
function start(port = PORT)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `port` | `dynamic` | <code>PORT</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L266)

<a id="function-function-mcp-http-stop-function-stop-server-src-mcp-http-ml-1059502456"></a>
### stop

```ml
function stop(server)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L302)

<a id="function-function-mcp-http-take-function-take-server-src-mcp-http-ml-133672708"></a>
### take

```ml
function take(server)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L283)
