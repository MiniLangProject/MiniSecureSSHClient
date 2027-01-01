# `src/ssh/agentio.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.agentio`](Package-ssh-agentio-1562120382.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/net.ml` as `net` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/process.ml` — external dependency

## Declarations

<a id="function-function-ssh-agentio-connectunix-function-connectunix-handle-address-length-src-ssh-agentio-ml-379189039"></a>
### _connectUnix

```ml
function _connectUnix(handle, address, length)
```

Connect the local socket and install receive and send deadlines.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Unix domain socket connected or being connected to the agent. |
| `address` | `dynamic` | — | Encoded Unix socket address including the local path. |
| `length` | `dynamic` | — | Encoded address length in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L190)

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

<a id="extern_function-extern-function-ssh-agentio-unixconnect-extern-function-unixconnect-handle-as-i32-address-as-bytes-size-as-i32-from-libc-so-6-symbol-connect-returns-i32-src-ssh-agentio-ml-1393864079"></a>
### _unixConnect

```ml
extern function _unixConnect(handle as i32, address as bytes, size as i32) from "libc.so.6" symbol "connect" returns i32
```

Connect a Linux socket to the agent's Unix address.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `i32` | — | Unix domain socket connected or being connected to the agent. |
| `address` | `bytes` | — | Encoded Unix socket address including the local path. |
| `size` | `i32` | — | Length of the socket address in bytes. |


**Returns:** Zero on success or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L170)

<a id="extern_function-extern-function-ssh-agentio-unixrecv-extern-function-unixrecv-handle-as-i32-data-as-ptr-size-as-u64-flags-as-i32-from-libc-so-6-symbol-recv-returns-i64-src-ssh-agentio-ml-2019144337"></a>
### _unixRecv

```ml
extern function _unixRecv(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "recv" returns i64
```

Receive agent reply bytes from a connected Unix socket.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `i32` | — | Unix domain socket connected or being connected to the agent. |
| `data` | `ptr` | — | Address of writable space in the receive buffer. |
| `size` | `u64` | — | Byte count for this socket operation. |
| `flags` | `i32` | — | Native socket transfer flags. |


**Returns:** Bytes received, zero on peer closure or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L177)

<a id="extern_function-extern-function-ssh-agentio-unixsend-extern-function-unixsend-handle-as-i32-data-as-ptr-size-as-u64-flags-as-i32-from-libc-so-6-symbol-send-returns-i64-src-ssh-agentio-ml-1283957963"></a>
### _unixSend

```ml
extern function _unixSend(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "send" returns i64
```

Send agent request bytes on a connected Unix socket.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `i32` | — | Unix domain socket connected or being connected to the agent. |
| `data` | `ptr` | — | Address of the first message byte to send. |
| `size` | `u64` | — | Byte count for this socket operation. |
| `flags` | `i32` | — | Native socket transfer flags. |


**Returns:** Bytes sent or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L184)

<a id="extern_function-extern-function-ssh-agentio-unixsocket-extern-function-unixsocket-domain-as-i32-kind-as-i32-protocol-as-i32-from-libc-so-6-symbol-socket-returns-i32-src-ssh-agentio-ml-587711180"></a>
### _unixSocket

```ml
extern function _unixSocket(domain as i32, kind as i32, protocol as i32) from "libc.so.6" symbol "socket" returns i32
```

Allocate a Linux socket for local agent communication.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `domain` | `i32` | — | Socket address family for local IPC. |
| `kind` | `i32` | — | Socket type requested from the Linux runtime. |
| `protocol` | `i32` | — | Protocol number, zero for the default. |


**Returns:** A socket descriptor or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L164)

<a id="function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091"></a>
### close

```ml
function close(handle)
```

Close the Linux agent socket descriptor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Unix domain socket connected or being connected to the agent. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L235)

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

Validate the absolute SSH_AUTH_SOCK path and open a Unix socket.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L200)

<a id="function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034"></a>
### transfer

```ml
function transfer(handle, data, offset, length, writing)
```

Read or write part of the agent buffer through a Unix socket.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Unix domain socket connected or being connected to the agent. |
| `data` | `dynamic` | — | Agent message buffer containing the selected byte range. |
| `offset` | `dynamic` | — | Zero-based offset of the first byte to transfer. |
| `length` | `dynamic` | — | Length of the requested byte range. |
| `writing` | `dynamic` | — | True to send bytes, false to receive them. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L227)
