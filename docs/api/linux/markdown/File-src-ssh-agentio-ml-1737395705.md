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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `address` | `dynamic` | — |  |
| `length` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L95)

<a id="function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450"></a>
### _error

```ml
function _error(message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L15)

<a id="extern_function-extern-function-ssh-agentio-unixconnect-extern-function-unixconnect-handle-as-i32-address-as-bytes-size-as-i32-from-libc-so-6-symbol-connect-returns-i32-src-ssh-agentio-ml-1393864079"></a>
### _unixConnect

```ml
extern function _unixConnect(handle as i32, address as bytes, size as i32) from "libc.so.6" symbol "connect" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `i32` | — |  |
| `address` | `bytes` | — |  |
| `size` | `i32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L91)

<a id="extern_function-extern-function-ssh-agentio-unixrecv-extern-function-unixrecv-handle-as-i32-data-as-ptr-size-as-u64-flags-as-i32-from-libc-so-6-symbol-recv-returns-i64-src-ssh-agentio-ml-2019144337"></a>
### _unixRecv

```ml
extern function _unixRecv(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "recv" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `i32` | — |  |
| `data` | `ptr` | — |  |
| `size` | `u64` | — |  |
| `flags` | `i32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L92)

<a id="extern_function-extern-function-ssh-agentio-unixsend-extern-function-unixsend-handle-as-i32-data-as-ptr-size-as-u64-flags-as-i32-from-libc-so-6-symbol-send-returns-i64-src-ssh-agentio-ml-1283957963"></a>
### _unixSend

```ml
extern function _unixSend(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "send" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `i32` | — |  |
| `data` | `ptr` | — |  |
| `size` | `u64` | — |  |
| `flags` | `i32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L93)

<a id="extern_function-extern-function-ssh-agentio-unixsocket-extern-function-unixsocket-domain-as-i32-kind-as-i32-protocol-as-i32-from-libc-so-6-symbol-socket-returns-i32-src-ssh-agentio-ml-587711180"></a>
### _unixSocket

```ml
extern function _unixSocket(domain as i32, kind as i32, protocol as i32) from "libc.so.6" symbol "socket" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `domain` | `i32` | — |  |
| `kind` | `i32` | — |  |
| `protocol` | `i32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L90)

<a id="function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091"></a>
### close

```ml
function close(handle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L131)

<a id="constant-constant-ssh-agentio-io-timeout-const-io-timeout-15000-src-ssh-agentio-ml-1854852032"></a>
### IO_TIMEOUT

```ml
const IO_TIMEOUT = 15000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L13)

<a id="function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881"></a>
### open

```ml
function open()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L104)

<a id="function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034"></a>
### transfer

```ml
function transfer(handle, data, offset, length, writing)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |
| `offset` | `dynamic` | — |  |
| `length` | `dynamic` | — |  |
| `writing` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L125)
