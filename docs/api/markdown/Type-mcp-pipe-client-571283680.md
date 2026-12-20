# `mcp.pipe.Client`

[Home](README.md) · [Source file](File-src-mcp-pipe-ml-981777458.md)

<a id="struct-struct-mcp-pipe-client-struct-client-src-mcp-pipe-ml-856715720"></a>
## Client

```ml
struct Client
```

Connected MCP client pipe with its handle and full pipe name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L97)

## Members

<a id="field-field-mcp-pipe-client-handle-handle-src-mcp-pipe-ml-2144647677"></a>
### handle

```ml
handle
```

Native handle returned by CreateFileW for the pipe.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L99)

<a id="field-field-mcp-pipe-client-name-name-src-mcp-pipe-ml-1408420059"></a>
### name

```ml
name
```

Pipe name the client connected to, without the prefix.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/pipe.ml#L101)
