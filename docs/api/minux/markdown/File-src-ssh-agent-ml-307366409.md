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

Read the leading algorithm identifier from an SSH public key blob.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — | SSH wire representation of an agent public key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L82)

<a id="function-function-ssh-agent-all-function-all-handle-buffer-writing-src-ssh-agent-ml-882852085"></a>
### _all

```ml
function _all(handle, buffer, writing)
```

Read or write the entire buffer, allowing partial transfers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Open connection to the local SSH agent. |
| `buffer` | `dynamic` | — | Complete message buffer to send or fill. |
| `writing` | `dynamic` | — | True to send bytes, false to receive them. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L49)

<a id="function-function-ssh-agent-error-function-error-message-src-ssh-agent-ml-1638237418"></a>
### _error

```ml
function _error(message)
```

Create an error scoped to the local SSH agent protocol.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic describing the failure. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L41)

<a id="function-function-ssh-agent-exchange-function-exchange-payload-src-ssh-agent-ml-307070527"></a>
### _exchange

```ml
function _exchange(payload)
```

Open a local agent connection for one request and close it afterwards.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `payload` | `dynamic` | — | Encoded agent request before adding its length prefix. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L72)

<a id="function-function-ssh-agent-request-function-request-handle-payload-src-ssh-agent-ml-6082585"></a>
### _request

```ml
function _request(handle, payload)
```

Frame one request and read a bounded reply on an open agent connection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Open connection to the local SSH agent. |
| `payload` | `dynamic` | — | Encoded agent request before adding its length prefix. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L62)

<a id="function-function-ssh-agent-find-function-find-fingerprint-src-ssh-agent-ml-698100777"></a>
### find

```ml
function find(fingerprint)
```

Find the advertised key matching the stored fingerprint or report its absence.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fingerprint` | `dynamic` | — | Public key fingerprint selected in the profile. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L117)

<a id="function-function-ssh-agent-identities-function-identities-src-ssh-agent-ml-857458437"></a>
### identities

```ml
function identities()
```

Request and decode the public identities currently offered by the agent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L97)

<a id="constant-constant-ssh-agent-identities-answer-const-identities-answer-12-src-ssh-agent-ml-1433215761"></a>
### IDENTITIES_ANSWER

```ml
const IDENTITIES_ANSWER = 12
```

Reply opcode introducing an identity list.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L21)

- [ssh.agent.Identity](Type-ssh-agent-identity-1235839298.md) — struct
<a id="constant-constant-ssh-agent-max-frame-const-max-frame-262144-src-ssh-agent-ml-595289183"></a>
### MAX_FRAME

```ml
const MAX_FRAME = 262144
```

Largest accepted agent protocol message in bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L15)

<a id="constant-constant-ssh-agent-max-identities-const-max-identities-512-src-ssh-agent-ml-128639404"></a>
### MAX_IDENTITIES

```ml
const MAX_IDENTITIES = 512
```

Maximum identity count accepted from the local agent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L17)

<a id="constant-constant-ssh-agent-request-identities-const-request-identities-11-src-ssh-agent-ml-1111985660"></a>
### REQUEST_IDENTITIES

```ml
const REQUEST_IDENTITIES = 11
```

Agent opcode requesting available public identities.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L19)

<a id="function-function-ssh-agent-sign-function-sign-identity-authrequest-src-ssh-agent-ml-427663248"></a>
### sign

```ml
function sign(identity, authRequest)
```

Internal authentication path. No private key leaves the agent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `identity` | `dynamic` | — | Public identity whose matching private key is held by the agent. |
| `authRequest` | `dynamic` | — | SSH authentication data to sign. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L127)

<a id="constant-constant-ssh-agent-sign-request-const-sign-request-13-src-ssh-agent-ml-1373457788"></a>
### SIGN_REQUEST

```ml
const SIGN_REQUEST = 13
```

Agent opcode requesting a signature over an SSH authentication payload.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L23)

<a id="constant-constant-ssh-agent-sign-response-const-sign-response-14-src-ssh-agent-ml-1291194631"></a>
### SIGN_RESPONSE

```ml
const SIGN_RESPONSE = 14
```

Reply opcode carrying the signature returned by the agent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L25)
