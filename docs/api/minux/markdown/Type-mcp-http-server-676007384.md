# `mcp.http.Server`

[Home](README.md) · [Source file](File-src-mcp-http-ml-1663551526.md)

<a id="struct-struct-mcp-http-server-struct-server-src-mcp-http-ml-59501928"></a>
## Server

```ml
struct Server
```

Loopback listener and the approval state shared with the UI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L54)

## Members

<a id="field-field-mcp-http-server-generation-generation-src-mcp-http-ml-1934075433"></a>
### generation

```ml
generation
```

Generation number of the currently approved client.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L64)

<a id="field-field-mcp-http-server-listener-listener-src-mcp-http-ml-64497185"></a>
### listener

```ml
listener
```

Listening socket bound to the IPv4 loopback address.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L56)

<a id="field-field-mcp-http-server-lock-lock-src-mcp-http-ml-1964331599"></a>
### lock

```ml
lock
```

Guards updates to listener state, client identity and token.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L70)

<a id="field-field-mcp-http-server-nextgeneration-nextgeneration-src-mcp-http-ml-1522063043"></a>
### nextGeneration

```ml
nextGeneration
```

Next identifier to reserve for a new client handshake.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L66)

<a id="field-field-mcp-http-server-port-port-src-mcp-http-ml-1489057899"></a>
### port

```ml
port
```

TCP port used when validating the incoming Host header.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L58)

<a id="field-field-mcp-http-server-requests-requests-src-mcp-http-ml-2066614849"></a>
### requests

```ml
requests
```

Queue carrying parsed requests to the UI thread.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L60)

<a id="field-field-mcp-http-server-running-running-src-mcp-http-ml-851154645"></a>
### running

```ml
running
```

Whether the accept loop should continue serving connections.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L62)

<a id="field-field-mcp-http-server-thread-thread-src-mcp-http-ml-364328673"></a>
### thread

```ml
thread
```

Worker responsible for accepting HTTP connections.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L72)

<a id="field-field-mcp-http-server-token-token-src-mcp-http-ml-840752177"></a>
### token

```ml
token
```

Session token issued to the currently approved client.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L68)
