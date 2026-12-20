# `mcp.pipe.Server`

[Home](README.md) · [Source file](File-src-mcp-pipe-ml-981777458.md)

<a id="struct-struct-mcp-pipe-server-struct-server-src-mcp-pipe-ml-1819898144"></a>
## Server

```ml
struct Server
```

Named-pipe server state: handle, request queue, accept thread and client flag.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L79)

## Members

<a id="field-field-mcp-pipe-server-connected-connected-src-mcp-pipe-ml-300151977"></a>
### connected

```ml
connected
```

True while a client is attached to the pipe.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L93)

<a id="field-field-mcp-pipe-server-handle-handle-src-mcp-pipe-ml-1497360329"></a>
### handle

```ml
handle
```

Native handle of the listening named-pipe instance.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L81)

<a id="field-field-mcp-pipe-server-lock-lock-src-mcp-pipe-ml-1452123927"></a>
### lock

```ml
lock
```

Lock that guards the running flag.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L89)

<a id="field-field-mcp-pipe-server-name-name-src-mcp-pipe-ml-261520935"></a>
### name

```ml
name
```

Pipe name without the "\\.\pipe\" prefix.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L83)

<a id="field-field-mcp-pipe-server-requests-requests-src-mcp-pipe-ml-1714970969"></a>
### requests

```ml
requests
```

Bounded channel of requests waiting for the UI thread.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L85)

<a id="field-field-mcp-pipe-server-running-running-src-mcp-pipe-ml-20130853"></a>
### running

```ml
running
```

Accept-loop flag; false makes the thread exit.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L87)

<a id="field-field-mcp-pipe-server-thread-thread-src-mcp-pipe-ml-284945305"></a>
### thread

```ml
thread
```

Thread object running the accept loop, or void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L91)
