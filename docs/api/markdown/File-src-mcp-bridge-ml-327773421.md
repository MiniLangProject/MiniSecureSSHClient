# `src/mcp/bridge.ml`

[Home](README.md) · [Files](Files.md)

Package: [`mcp.bridge`](Package-mcp-bridge-1040652598.md)

Reachable from entry: **no**

## Imports

- `mcp/pipe.ml` as `pipe` → [src/mcp/pipe.ml](File-src-mcp-pipe-ml-981777458.md)
- `mcp/protocol.ml` as `protocol` → [src/mcp/protocol.ml](File-src-mcp-protocol-ml-2110800522.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="global-global-mcp-bridge-client-client-src-mcp-bridge-ml-140777163"></a>
### _client

```ml
_client
```

Connected pipe client, or void while the bridge has none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/bridge.ml#L35)

<a id="function-function-mcp-bridge-clientorconnect-function-clientorconnect-src-mcp-bridge-ml-12421161"></a>
### _clientOrConnect

```ml
function _clientOrConnect()
```

MiniLang re-raises an error value that a function returns, so this helper reports failure by returning void and keeps the text in `_lastError`.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/bridge.ml#L41)

<a id="global-global-mcp-bridge-lasterror-lasterror-src-mcp-bridge-ml-426212153"></a>
### _lastError

```ml
_lastError
```

Text of the last failed connection attempt.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/bridge.ml#L37)

<a id="function-function-mcp-bridge-serve-function-serve-src-mcp-bridge-ml-673107435"></a>
### serve

```ml
function serve()
```

Runs the stdio JSON-RPC loop that forwards tool calls to the GUI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/bridge.ml#L89)
