# `mcp.http.Request`

[Home](README.md) · [Source file](File-src-mcp-http-ml-1663551526.md)

<a id="struct-struct-mcp-http-request-struct-request-src-mcp-http-ml-1796950236"></a>
## Request

```ml
struct Request
```

One local MCP invocation awaiting a decision on the UI thread.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L40)

## Members

<a id="field-field-mcp-http-request-client-client-src-mcp-http-ml-144063487"></a>
### client

```ml
client
```

Display label for the local caller in approval prompts.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L46)

<a id="field-field-mcp-http-request-deadline-deadline-src-mcp-http-ml-1697327649"></a>
### deadline

```ml
deadline
```

Monotonic time in milliseconds after which the request expires.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L50)

<a id="field-field-mcp-http-request-generation-generation-src-mcp-http-ml-768872345"></a>
### generation

```ml
generation
```

Client generation associated with this invocation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L48)

<a id="field-field-mcp-http-request-line-line-src-mcp-http-ml-753731969"></a>
### line

```ml
line
```

JSON request body passed to the protocol dispatcher.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L42)

<a id="field-field-mcp-http-request-reply-reply-src-mcp-http-ml-1059888669"></a>
### reply

```ml
reply
```

One-shot channel for the UI's response.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/http.ml#L44)
