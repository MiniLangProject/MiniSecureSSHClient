# `mcp.protocol.Call`

[Home](README.md) · [Source file](File-src-mcp-protocol-ml-2110800522.md)

<a id="struct-struct-mcp-protocol-call-struct-call-src-mcp-protocol-ml-303245912"></a>
## Call

```ml
struct Call
```

Parsed JSON-RPC request with id, method, tool name and arguments.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L42)

## Members

<a id="field-field-mcp-protocol-call-arguments-arguments-src-mcp-protocol-ml-65760362"></a>
### arguments

```ml
arguments
```

Raw parsed params.arguments object, or void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L50)

<a id="field-field-mcp-protocol-call-id-id-src-mcp-protocol-ml-623357012"></a>
### id

```ml
id
```

JSON-RPC id of the request; void for notifications.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L44)

<a id="field-field-mcp-protocol-call-method-method-src-mcp-protocol-ml-1522610420"></a>
### method

```ml
method
```

Method name such as "initialize" or "tools/call".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L46)

<a id="field-field-mcp-protocol-call-name-name-src-mcp-protocol-ml-425962888"></a>
### name

```ml
name
```

Tool name from params.name, void for non-tool methods.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L48)
