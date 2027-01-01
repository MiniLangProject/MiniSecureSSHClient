# `src/ssh/agentio.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.agentio`](Package-ssh-agentio-1562120382.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/process.ml` — external dependency

## Declarations

<a id="function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450"></a>
### _error

```ml
function _error(message)
```

Report an error from the platform's agent transport.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic describing the failure. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L18)

<a id="function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091"></a>
### close

```ml
function close(handle)
```

Finish cleanup when no native agent handle exists.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Agent handle supplied to the platform-independent interface. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L257)

<a id="constant-constant-ssh-agentio-io-timeout-const-io-timeout-15000-src-ssh-agentio-ml-1854852032"></a>
### IO_TIMEOUT

```ml
const IO_TIMEOUT = 15000
```

Maximum wait for a local agent I/O operation in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L14)

<a id="function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881"></a>
### open

```ml
function open()
```

Report that this target has no local SSH agent transport.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L241)

<a id="function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034"></a>
### transfer

```ml
function transfer(handle, data, offset, length, writing)
```

Reject agent transfers on platforms without a transport backend.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Agent handle supplied to the platform-independent interface. |
| `data` | `dynamic` | — | Agent message buffer containing the selected byte range. |
| `offset` | `dynamic` | — | Zero-based offset of the first byte to transfer. |
| `length` | `dynamic` | — | Length of the requested byte range. |
| `writing` | `dynamic` | — | True to send bytes, false to receive them. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L251)
