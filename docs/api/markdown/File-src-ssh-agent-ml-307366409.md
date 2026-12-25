# `src/ssh/agent.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.agent`](Package-ssh-agent-806939214.md)

Reachable from entry: **yes**

## Imports

- `ssh/agentio.ml` as `io` → [src/ssh/agentio.ml](File-src-ssh-agentio-ml-1737395705.md)
- `ssh/clientkey.ml` as `keys` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="function-function-ssh-agent-algorithm-function-algorithm-blob-src-ssh-agent-ml-2115946678"></a>
### _algorithm

```ml
function _algorithm(blob)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L58)

<a id="function-function-ssh-agent-all-function-all-handle-buffer-writing-src-ssh-agent-ml-882852085"></a>
### _all

```ml
function _all(handle, buffer, writing)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `buffer` | `dynamic` | — |  |
| `writing` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L32)

<a id="function-function-ssh-agent-error-function-error-message-src-ssh-agent-ml-1638237418"></a>
### _error

```ml
function _error(message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L28)

<a id="function-function-ssh-agent-exchange-function-exchange-payload-src-ssh-agent-ml-307070527"></a>
### _exchange

```ml
function _exchange(payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L50)

<a id="function-function-ssh-agent-request-function-request-handle-payload-src-ssh-agent-ml-6082585"></a>
### _request

```ml
function _request(handle, payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L42)

<a id="function-function-ssh-agent-find-function-find-fingerprint-src-ssh-agent-ml-698100777"></a>
### find

```ml
function find(fingerprint)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fingerprint` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L90)

<a id="function-function-ssh-agent-identities-function-identities-src-ssh-agent-ml-857458437"></a>
### identities

```ml
function identities()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L72)

<a id="constant-constant-ssh-agent-identities-answer-const-identities-answer-12-src-ssh-agent-ml-1433215761"></a>
### IDENTITIES_ANSWER

```ml
const IDENTITIES_ANSWER = 12
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L17)

- [ssh.agent.Identity](Type-ssh-agent-identity-1235839298.md) — struct
<a id="constant-constant-ssh-agent-max-frame-const-max-frame-262144-src-ssh-agent-ml-595289183"></a>
### MAX_FRAME

```ml
const MAX_FRAME = 262144
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L14)

<a id="constant-constant-ssh-agent-max-identities-const-max-identities-512-src-ssh-agent-ml-128639404"></a>
### MAX_IDENTITIES

```ml
const MAX_IDENTITIES = 512
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L15)

<a id="constant-constant-ssh-agent-request-identities-const-request-identities-11-src-ssh-agent-ml-1111985660"></a>
### REQUEST_IDENTITIES

```ml
const REQUEST_IDENTITIES = 11
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L16)

<a id="function-function-ssh-agent-sign-function-sign-identity-authrequest-src-ssh-agent-ml-427663248"></a>
### sign

```ml
function sign(identity, authRequest)
```

Internal authentication path. No private key leaves the agent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `identity` | `dynamic` | — |  |
| `authRequest` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L98)

<a id="constant-constant-ssh-agent-sign-request-const-sign-request-13-src-ssh-agent-ml-1373457788"></a>
### SIGN_REQUEST

```ml
const SIGN_REQUEST = 13
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L18)

<a id="constant-constant-ssh-agent-sign-response-const-sign-response-14-src-ssh-agent-ml-1291194631"></a>
### SIGN_RESPONSE

```ml
const SIGN_RESPONSE = 14
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L19)
