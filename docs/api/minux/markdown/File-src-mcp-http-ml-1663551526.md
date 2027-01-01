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

Parse a bounded request length or return minus one for an invalid value.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | Candidate HTTP content length. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L145)

<a id="function-function-mcp-http-error-function-error-message-src-mcp-http-ml-1328613718"></a>
### _error

```ml
function _error(message)
```

Wrap a local transport failure in an MCP HTTP error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic describing the failure. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L77)

<a id="function-function-mcp-http-header-function-header-lines-name-src-mcp-http-ml-908380883"></a>
### _header

```ml
function _header(lines, name)
```

Look up a request header by name in the parsed header lines.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `lines` | `dynamic` | — | Parsed HTTP request lines. |
| `name` | `dynamic` | — | Header name to retrieve. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L185)

<a id="function-function-mcp-http-readrequest-function-readrequest-sock-port-src-mcp-http-ml-1136075276"></a>
### _readRequest

```ml
function _readRequest(sock, port)
```

Parse a loopback HTTP request and validate its destination and size.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | Connected loopback client socket. |
| `port` | `dynamic` | — | TCP port of the loopback MCP endpoint. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L223)

<a id="function-function-mcp-http-receive-function-receive-sock-count-deadline-src-mcp-http-ml-2052759746"></a>
### _receive

```ml
function _receive(sock, count, deadline)
```

Receive a bounded chunk within the remaining request time budget.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | Connected loopback client socket. |
| `count` | `dynamic` | — | Maximum bytes to receive in this read. |
| `deadline` | `dynamic` | — | Absolute monotonic read deadline in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L199)

<a id="function-function-mcp-http-reservegeneration-function-reservegeneration-server-src-mcp-http-ml-1119911296"></a>
### _reserveGeneration

```ml
function _reserveGeneration(server)
```

Allocate a distinct generation number for a pending initialization.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L109)

<a id="function-function-mcp-http-respond-function-respond-sock-code-reason-body-contenttype-application-json-sessiontoken-src-mcp-http-ml-268803029"></a>
### _respond

```ml
function _respond(sock, code, reason, body, contentType = "application/json", sessionToken = "")
```

Write an HTTP status, optional session header and response body.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | Connected loopback client socket. |
| `code` | `dynamic` | — | HTTP response status code. |
| `reason` | `dynamic` | — | Short reason phrase accompanying the status. |
| `body` | `dynamic` | — | Serialized response content. |
| `contentType` | `dynamic` | <code>&#34;application&#47;json&#34;</code> | Media type of the response body. |
| `sessionToken` | `dynamic` | <code>&#34;&#34;</code> | Optional session identifier for the response header. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L159)

<a id="function-function-mcp-http-running-function-running-server-src-mcp-http-ml-1063146552"></a>
### _running

```ml
function _running(server)
```

Read the listener's running flag under its lock.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L83)

<a id="function-function-mcp-http-serveclient-function-serveclient-server-sock-src-mcp-http-ml-248019372"></a>
### _serveClient

```ml
function _serveClient(server, sock)
```

Route one local request through the approval queue and wait for its response.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |
| `sock` | `dynamic` | — | Connected loopback client socket. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L270)

<a id="function-function-mcp-http-session-function-session-server-src-mcp-http-ml-1984269932"></a>
### _session

```ml
function _session(server)
```

Snapshot the current generation and session token together.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L101)

<a id="function-function-mcp-http-setrunning-function-setrunning-server-value-src-mcp-http-ml-1256962363"></a>
### _setRunning

```ml
function _setRunning(server, value)
```

Update the flag controlling the accept loop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |
| `value` | `dynamic` | — | New value of the running flag. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L92)

<a id="function-function-mcp-http-tokenfor-function-tokenfor-server-generation-src-mcp-http-ml-1402702444"></a>
### _tokenFor

```ml
function _tokenFor(server, generation)
```

Look up the token only if the caller still owns the active generation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |
| `generation` | `dynamic` | — | Client generation assigned during initialization. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L120)

<a id="function-function-mcp-http-active-function-active-server-generation-src-mcp-http-ml-1240877706"></a>
### active

```ml
function active(server, generation)
```

Check that a generation still has a token on a running listener.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |
| `generation` | `dynamic` | — | Client generation assigned during initialization. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L367)

<a id="function-function-mcp-http-authorize-function-authorize-server-generation-src-mcp-http-ml-30539976"></a>
### authorize

```ml
function authorize(server, generation)
```

Called only after the user accepts a GUI connection prompt. A new approved client replaces the old token; tab grants follow its new generation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |
| `generation` | `dynamic` | — | Client generation assigned during initialization. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L131)

<a id="constant-constant-mcp-http-deadline-ms-const-deadline-ms-180000-src-mcp-http-ml-1575784235"></a>
### DEADLINE_MS

```ml
const DEADLINE_MS = 180000
```

Time budget in milliseconds for the UI to answer a queued request.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L37)

<a id="constant-constant-mcp-http-io-timeout-ms-const-io-timeout-ms-2000-src-mcp-http-ml-948172308"></a>
### IO_TIMEOUT_MS

```ml
const IO_TIMEOUT_MS = 2000
```

A loopback client has a short budget for the complete HTTP frame. The separate, longer deadline below allows time for interactive approval.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L35)

<a id="constant-constant-mcp-http-max-body-const-max-body-65536-src-mcp-http-ml-737982553"></a>
### MAX_BODY

```ml
const MAX_BODY = 65536
```

Maximum JSON request body length in bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L32)

<a id="constant-constant-mcp-http-max-header-const-max-header-8192-src-mcp-http-ml-1788314748"></a>
### MAX_HEADER

```ml
const MAX_HEADER = 8192
```

Upper bound in bytes for the HTTP header section.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L30)

<a id="constant-constant-mcp-http-path-const-path-mcp-src-mcp-http-ml-783100359"></a>
### PATH

```ml
const PATH = "/mcp"
```

HTTP request path accepted by the MCP endpoint.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L28)

<a id="constant-constant-mcp-http-port-const-port-42871-src-mcp-http-ml-427112062"></a>
### PORT

```ml
const PORT = 42871
```

Default loopback port for the local MCP listener.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L26)

- [mcp.http.Request](Type-mcp-http-request-1916101252.md) — struct
<a id="function-function-mcp-http-respond-function-respond-request-answer-src-mcp-http-ml-1610798320"></a>
### respond

```ml
function respond(request, answer)
```

Offer the UI's answer to the waiting worker without blocking.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | Pending invocation carrying the reply channel. |
| `answer` | `dynamic` | — | Serialized protocol response for the caller. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L358)

<a id="function-function-mcp-http-serveloop-function-serveloop-server-src-mcp-http-ml-429644902"></a>
### serveLoop

```ml
function serveLoop(server)
```

Accept loopback clients and isolate individual connection failures.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L308)

- [mcp.http.Server](Type-mcp-http-server-676007384.md) — struct
<a id="function-function-mcp-http-start-function-start-port-port-src-mcp-http-ml-749013506"></a>
### start

```ml
function start(port = PORT)
```

Bind the local endpoint and start its request worker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `port` | `dynamic` | <code>PORT</code> | TCP port of the loopback MCP endpoint. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L329)

<a id="function-function-mcp-http-stop-function-stop-server-src-mcp-http-ml-1059502456"></a>
### stop

```ml
function stop(server)
```

Stop accepting connections and shut down the loopback socket.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L375)

<a id="function-function-mcp-http-take-function-take-server-src-mcp-http-ml-133672708"></a>
### take

```ml
function take(server)
```

Take a pending invocation without blocking the UI, or return void.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | Local MCP server whose state is shared with the UI. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L348)
