# `mcp.pipe.Request`

[Home](README.md) · [Source file](File-src-mcp-pipe-ml-981777458.md)

<a id="struct-struct-mcp-pipe-request-struct-request-src-mcp-pipe-ml-601861740"></a>
## Request

```ml
struct Request
```

Queued request line and the mailbox the GUI answers on.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L71)

## Members

<a id="field-field-mcp-pipe-request-line-line-src-mcp-pipe-ml-1874800841"></a>
### line

```ml
line
```

One raw JSON-RPC message line read from the pipe.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L73)

<a id="field-field-mcp-pipe-request-reply-reply-src-mcp-pipe-ml-1590192141"></a>
### reply

```ml
reply
```

Single-slot channel on which the UI thread sends the response.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L75)
