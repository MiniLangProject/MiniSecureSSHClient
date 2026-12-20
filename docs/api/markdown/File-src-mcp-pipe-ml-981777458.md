# `src/mcp/pipe.ml`

[Home](README.md) · [Files](Files.md)

Package: [`mcp.pipe`](Package-mcp-pipe-858244795.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/concurrent/channel.ml` as `ch` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/concurrent/channel.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency

## Declarations

- [mcp.pipe.Client](Type-mcp-pipe-client-571283680.md) — struct
<a id="function-function-mcp-pipe-connect-function-connect-pipename-src-mcp-pipe-ml-1532367060"></a>
### connect

```ml
function connect(pipeName)
```

Connects to the application MCP pipe.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `pipeName` | `dynamic` | — | The pipe name without the prefix. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L267)

<a id="function-function-mcp-pipe-disconnect-function-disconnect-client-src-mcp-pipe-ml-1214089048"></a>
### disconnect

```ml
function disconnect(client)
```

Closes a connected client pipe.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | The connected client pipe. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L296)

<a id="function-function-mcp-pipe-exchange-function-exchange-client-line-src-mcp-pipe-ml-1980438042"></a>
### exchange

```ml
function exchange(client, line)
```

Sends one request line and returns the response line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | The connected client pipe. |
| `line` | `dynamic` | — | The input line or prompt text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L286)

<a id="function-function-mcp-pipe-readline-function-readline-handle-src-mcp-pipe-ml-509092111"></a>
### readLine

```ml
function readLine(handle)
```

Shared line helpers for stdio handles used by the bridge.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | The native window or pipe handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L241)

- [mcp.pipe.Request](Type-mcp-pipe-request-1779533872.md) — struct
<a id="function-function-mcp-pipe-respond-function-respond-request-text-src-mcp-pipe-ml-399136979"></a>
### respond

```ml
function respond(request, text)
```

Delivers the JSON-RPC response for one queued request.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | The queued pipe request. |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L233)

- [mcp.pipe.Server](Type-mcp-pipe-server-1589930084.md) — struct
<a id="function-function-mcp-pipe-start-function-start-pipename-src-mcp-pipe-ml-1760897848"></a>
### start

```ml
function start(pipeName)
```

Creates the named-pipe server and starts its accept thread.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `pipeName` | `dynamic` | — | The pipe name without the prefix. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L191)

<a id="function-function-mcp-pipe-stop-function-stop-server-src-mcp-pipe-ml-1953952312"></a>
### stop

```ml
function stop(server)
```

Stops the accept thread and closes the server handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | The pipe server state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L254)

<a id="function-function-mcp-pipe-take-function-take-server-src-mcp-pipe-ml-1681340844"></a>
### take

```ml
function take(server)
```

The UI thread calls this once per pump iteration; void means "nothing to do".

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — | The pipe server state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L223)

<a id="function-function-mcp-pipe-writeline-function-writeline-handle-text-src-mcp-pipe-ml-1339753544"></a>
### writeLine

```ml
function writeLine(handle, text)
```

Writes one newline-terminated line to a pipe handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | The native window or pipe handle. |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L248)
