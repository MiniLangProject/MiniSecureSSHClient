# `src/mcp/protocol.ml`

[Home](README.md) · [Files](Files.md)

Package: [`mcp.protocol`](Package-mcp-protocol-1036542579.md)

Reachable from entry: **yes**

## Imports

- `app/version.ml` as `version` → [src/app/version.ml](File-src-app-version-ml-1578317913.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-mcp-protocol-argumentint-function-argumentint-call-key-fallback-src-mcp-protocol-ml-1669222584"></a>
### argumentInt

```ml
function argumentInt(call, key, fallback)
```

Reads an integer tool argument, or the fallback when it is absent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `call` | `dynamic` | — | The parsed tool call. |
| `key` | `dynamic` | — | The setting name or key material. |
| `fallback` | `dynamic` | — | Value used when the argument is absent. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L295)

<a id="function-function-mcp-protocol-argumenttext-function-argumenttext-call-key-src-mcp-protocol-ml-325645118"></a>
### argumentText

```ml
function argumentText(call, key)
```

Reads a string tool argument, or an empty string when it is absent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `call` | `dynamic` | — | The parsed tool call. |
| `key` | `dynamic` | — | The setting name or key material. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L304)

<a id="function-function-mcp-protocol-automaticconnection-function-automaticconnection-defaultprompt-choice-src-mcp-protocol-ml-1733113585"></a>
### automaticConnection

```ml
function automaticConnection(defaultPrompt, choice)
```

Resolve connection approval separately from the permission to use a tool. Only an explicit automatic choice can skip the prompt.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `defaultPrompt` | `dynamic` | — | Global connection policy, ask or auto. |
| `choice` | `dynamic` | — | Tab policy, inherit, ask or auto. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L68)

- [mcp.protocol.Call](Type-mcp-protocol-call-538405463.md) — struct
<a id="function-function-mcp-protocol-canautoconnect-function-canautoconnect-globalmode-defaultprompt-tabs-src-mcp-protocol-ml-636619962"></a>
### canAutoConnect

```ml
function canAutoConnect(globalMode, defaultPrompt, tabs)
```

Decide whether initialization can succeed with limited access. No tab is specified at this stage, so each grant must still be checked separately.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `globalMode` | `dynamic` | — | Application-wide default console access. |
| `defaultPrompt` | `dynamic` | — | Global connection policy, ask or auto. |
| `tabs` | `dynamic` | — | Terminal tabs with access and connection choices. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L77)

<a id="function-function-mcp-protocol-connectiongrant-function-connectiongrant-defaultprompt-choice-generation-confirmed-src-mcp-protocol-ml-94534120"></a>
### connectionGrant

```ml
function connectionGrant(defaultPrompt, choice, generation, confirmed)
```

Bind a scope to the new client only after manual or automatic approval.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `defaultPrompt` | `dynamic` | — | Global connection policy, ask or auto. |
| `choice` | `dynamic` | — | Use inherit for global tools, otherwise the tab's policy. |
| `generation` | `dynamic` | — | Current token generation. |
| `confirmed` | `dynamic` | — | Whether the operator approved this scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L90)

<a id="function-function-mcp-protocol-failure-function-failure-id-code-message-src-mcp-protocol-ml-1039291810"></a>
### failure

```ml
function failure(id, code, message)
```

Builds a JSON-RPC error response with code and message.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `id` | `dynamic` | — | The record or request identifier. |
| `code` | `dynamic` | — | Numeric result or error code. |
| `message` | `dynamic` | — | The human-readable message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L167)

<a id="function-function-mcp-protocol-initializeresult-function-initializeresult-src-mcp-protocol-ml-756946157"></a>
### initializeResult

```ml
function initializeResult()
```

Returns the initialize result with protocol version, server info and tool capability.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L177)

<a id="constant-constant-mcp-protocol-internal-error-const-internal-error-32603-src-mcp-protocol-ml-1373684009"></a>
### INTERNAL_ERROR

```ml
const INTERNAL_ERROR = -32603
```

JSON-RPC error code for a tool call that failed inside the application.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L38)

<a id="constant-constant-mcp-protocol-method-not-found-const-method-not-found-32601-src-mcp-protocol-ml-177737343"></a>
### METHOD_NOT_FOUND

```ml
const METHOD_NOT_FOUND = -32601
```

JSON-RPC error code for a method the server does not implement.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L34)

<a id="function-function-mcp-protocol-ok-function-ok-id-result-src-mcp-protocol-ml-706142269"></a>
### ok

```ml
function ok(id, result)
```

Builds a JSON-RPC success response for one id.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `id` | `dynamic` | — | The record or request identifier. |
| `result` | `dynamic` | — | The JSON result value. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L157)

<a id="function-function-mcp-protocol-parse-function-parse-line-src-mcp-protocol-ml-181401385"></a>
### parse

```ml
function parse(line)
```

Parses one newline-delimited JSON-RPC message. Notifications (no id) parse as well; the transport decides whether a response is sent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | The input line or prompt text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L121)

<a id="constant-constant-mcp-protocol-parse-error-const-parse-error-32700-src-mcp-protocol-ml-393093537"></a>
### PARSE_ERROR

```ml
const PARSE_ERROR = -32700
```

JSON-RPC error code for a request body that is not valid JSON.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L30)

<a id="function-function-mcp-protocol-taballows-function-taballows-mode-grantgeneration-activegeneration-writing-src-mcp-protocol-ml-386265202"></a>
### tabAllows

```ml
function tabAllows(mode, grantGeneration, activeGeneration, writing)
```

A grant belongs to one approved connection generation and one live tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mode` | `dynamic` | — | Effective console access after resolving inheritance. |
| `grantGeneration` | `dynamic` | — | Generation associated with the tab's authorization. |
| `activeGeneration` | `dynamic` | — | Generation of the currently approved AI client. |
| `writing` | `dynamic` | — | True if the requested operation changes console input. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L107)

<a id="function-function-mcp-protocol-tabmode-function-tabmode-globalmode-choice-src-mcp-protocol-ml-114038044"></a>
### tabMode

```ml
function tabMode(globalMode, choice)
```

The UI can configure tabs before any client connects. Only an explicit inheritance choice follows subsequent changes of the global default.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `globalMode` | `dynamic` | — | Application-wide default console access. |
| `choice` | `dynamic` | — | Explicit tab setting or the inheritance option. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L56)

<a id="function-function-mcp-protocol-tabtool-function-tabtool-name-src-mcp-protocol-ml-768352262"></a>
### tabTool

```ml
function tabTool(name)
```

An exception with the default off shares only that terminal. Each of these tools additionally checks the grant for the requested session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — | MCP tool name to classify. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L98)

<a id="function-function-mcp-protocol-textresult-function-textresult-text-iserror-src-mcp-protocol-ml-334853958"></a>
### textResult

```ml
function textResult(text, isError)
```

MCP tools return content blocks; structured data travels as a JSON string in one text block so every client can display it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | The text to display or inspect. |
| `isError` | `dynamic` | — | True for a tool error result. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L274)

<a id="function-function-mcp-protocol-tools-function-tools-src-mcp-protocol-ml-845819639"></a>
### tools

```ml
function tools()
```

The fixed catalogue. Adding a tool means adding it here and in the UI dispatcher; the negative test asserts that no name suggests a secret.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L215)

<a id="function-function-mcp-protocol-toolsresult-function-toolsresult-src-mcp-protocol-ml-1505917473"></a>
### toolsResult

```ml
function toolsResult()
```

Wraps the tool catalogue in its MCP result envelope.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/mcp/protocol.ml#L264)
