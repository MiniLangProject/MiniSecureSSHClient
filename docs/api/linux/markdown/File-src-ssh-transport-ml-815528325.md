# `src/ssh/transport.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.transport`](Package-ssh-transport-504014026.md)

Reachable from entry: **yes**

## Imports

- `crypto/gcm.ml` as `gcm` → [src/crypto/gcm.ml](File-src-crypto-gcm-ml-1817441504.md)
- `ssh/hostkey.ml` as `hostkey` → [src/ssh/hostkey.ml](File-src-ssh-hostkey-ml-1577477113.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypt` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/net.ml` as `net` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-ssh-transport-dialhandshake-function-dialhandshake-t-address-src-ssh-transport-ml-1198846741"></a>
### _dialHandshake

```ml
function _dialHandshake(t, address)
```

Complete TCP connection setup and begin the SSH handshake.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `address` | `dynamic` | — | Resolved socket address for the remote endpoint. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L551)

<a id="function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396"></a>
### _exchange

```ml
function _exchange(t, serverKex)
```

Negotiate transport algorithms and activate the agreed packet keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `serverKex` | `dynamic` | — | Server negotiation payload, or void when initiating the exchange. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L624)

<a id="function-function-ssh-transport-exchangekeys-function-exchangekeys-t-privatekey-initial-selectedhost-src-ssh-transport-ml-669800012"></a>
### _exchangeKeys

```ml
function _exchangeKeys(t, privateKey, initial, selectedHost)
```

Process the peer's key exchange reply and return verified transport keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `privateKey` | `dynamic` | — | Ephemeral client key for this exchange. |
| `initial` | `dynamic` | — | True for the first exchange and false for a later rekey. |
| `selectedHost` | `dynamic` | — | Negotiated host key algorithm name. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L684)

<a id="function-function-ssh-transport-finishconnect-function-finishconnect-sock-address-deadline-src-ssh-transport-ml-1757021957"></a>
### _finishConnect

```ml
function _finishConnect(sock, address, deadline)
```

Complete a nonblocking connection within the remaining time budget.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | TCP socket used for the SSH connection. |
| `address` | `dynamic` | — | Resolved socket address for the remote endpoint. |
| `deadline` | `dynamic` | — | Absolute connection deadline in monotonic milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L464)

<a id="extern_function-extern-function-ssh-transport-getsockopt-extern-function-getsockopt-sock-as-i32-level-as-i32-option-as-i32-data-as-bytes-size-as-bytes-from-libc-so-6-symbol-getsockopt-returns-i32-src-ssh-transport-ml-927785412"></a>
### _getSockOpt

```ml
extern function _getSockOpt(sock as i32, level as i32, option as i32, data as bytes, size as bytes) from "libc.so.6" symbol "getsockopt" returns i32
```

Read a Linux socket option into a caller-provided buffer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `i32` | — | TCP socket used for the SSH connection. |
| `level` | `i32` | — | Protocol level owning the socket option. |
| `option` | `i32` | — | Socket option identifier. |
| `data` | `bytes` | — | Output buffer for the numeric socket error. |
| `size` | `bytes` | — | In-out buffer holding the option size in bytes. |


**Returns:** Zero on success or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L364)

<a id="function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517"></a>
### _handshake

```ml
function _handshake(t)
```

Exchange SSH version strings and begin initial key negotiation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L587)

<a id="function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073"></a>
### _kexRead

```ml
function _kexRead(t, expected)
```

Read the expected key exchange message while handling transport control packets.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `expected` | `dynamic` | — | SSH packet type required at this step. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L612)

<a id="function-function-ssh-transport-readconnectoption-function-readconnectoption-sock-data-size-src-ssh-transport-ml-389382752"></a>
### _readConnectOption

```ml
function _readConnectOption(sock, data, size)
```

Read the pending Linux connection error from the socket.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | TCP socket used for the SSH connection. |
| `data` | `dynamic` | — | Output buffer for the numeric socket error. |
| `size` | `dynamic` | — | In-out buffer holding the option size in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L404)

<a id="function-function-ssh-transport-receivetimeout-function-receivetimeout-sock-milliseconds-src-ssh-transport-ml-166478965"></a>
### _receiveTimeout

```ml
function _receiveTimeout(sock, milliseconds)
```

Configure the Linux blocking receive timeout.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | TCP socket used for the SSH connection. |
| `milliseconds` | `dynamic` | — | Timeout to apply in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L389)

<a id="function-function-ssh-transport-releasedial-function-releasedial-dial-src-ssh-transport-ml-2056686527"></a>
### _releaseDial

```ml
function _releaseDial(dial)
```

Clear the tracked socket when the connection attempt finishes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dial` | `dynamic` | — | Optional connection attempt state shared with the cancelling thread. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L540)

<a id="function-function-ssh-transport-sendtimeout-function-sendtimeout-sock-milliseconds-src-ssh-transport-ml-2048542027"></a>
### _sendTimeout

```ml
function _sendTimeout(sock, milliseconds)
```

Configure the Linux blocking send timeout.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | TCP socket used for the SSH connection. |
| `milliseconds` | `dynamic` | — | Timeout to apply in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L396)

<a id="function-function-ssh-transport-sockettimeout-function-sockettimeout-sock-option-milliseconds-src-ssh-transport-ml-2044079106"></a>
### _socketTimeout

```ml
function _socketTimeout(sock, option, milliseconds)
```

Set a Linux socket timeout using an integral seconds and microseconds pair.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — | TCP socket used for the SSH connection. |
| `option` | `dynamic` | — | Socket option identifier. |
| `milliseconds` | `dynamic` | — | Timeout to apply in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L374)

<a id="function-function-ssh-transport-trackdial-function-trackdial-dial-sock-src-ssh-transport-ml-1098884363"></a>
### _trackDial

```ml
function _trackDial(dial, sock)
```

Register the pending socket unless cancellation has already been requested.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dial` | `dynamic` | — | Optional connection attempt state shared with the cancelling thread. |
| `sock` | `dynamic` | — | TCP socket used for the SSH connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L529)

<a id="function-function-ssh-transport-verifiedkeys-function-verifiedkeys-t-hostkeyblob-signature-clientpublic-serverpublic-shared-initial-src-ssh-transport-ml-1563340732"></a>
### _verifiedKeys

```ml
function _verifiedKeys(t, hostKeyBlob, signature, clientPublic, serverPublic, shared, initial)
```

Verify the host signature over the exchange transcript before deriving session keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `hostKeyBlob` | `dynamic` | — | Server host public key in SSH wire format. |
| `signature` | `dynamic` | — | Server signature over the exchange hash. |
| `clientPublic` | `dynamic` | — | Client's ephemeral public value. |
| `serverPublic` | `dynamic` | — | Server's ephemeral public value. |
| `shared` | `dynamic` | — | Shared value supplied by the negotiated exchange. |
| `initial` | `dynamic` | — | True for the first exchange and false for a later rekey. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L717)

<a id="function-function-ssh-transport-canceldial-function-canceldial-dial-src-ssh-transport-ml-868933471"></a>
### cancelDial

```ml
function cancelDial(dial)
```

Shutdown only while the worker still owns this socket. A canceled DNS lookup can finish in the background without creating a connection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dial` | `dynamic` | — | Optional connection attempt state shared with the cancelling thread. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L518)

<a id="function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177"></a>
### close

```ml
function close(t)
```

Closes the socket and wipes the transport key material.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L752)

<a id="function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-dial-void-src-ssh-transport-ml-945367679"></a>
### connect

```ml
function connect(host, port, timeoutMs = 15000, dial = void)
```

Open an SSH transport with a configurable timeout and optional cancellation handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `host` | `dynamic` | — | SSH server hostname or IP address. |
| `port` | `dynamic` | — | TCP port of the SSH service. |
| `timeoutMs` | `dynamic` | <code>15000</code> | Time budget for connection setup in milliseconds. |
| `dial` | `dynamic` | <code>void</code> | Optional connection attempt state shared with the cancelling thread. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L561)

<a id="constant-constant-ssh-transport-connect-pending-const-connect-pending-115-src-ssh-transport-ml-636809939"></a>
### CONNECT_PENDING

```ml
const CONNECT_PENDING = 115
```

Linux connect status indicating that completion is pending.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L366)

- [ssh.transport.Dial](Type-ssh-transport-dial-565102558.md) — struct
<a id="function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375"></a>
### interrupt

```ml
function interrupt(t)
```

Interrupt blocked transport operations by shutting down the socket.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L745)

- [ssh.transport.KexInit](Type-ssh-transport-kexinit-1997239834.md) — struct
<a id="function-function-ssh-transport-newdial-function-newdial-src-ssh-transport-ml-785602205"></a>
### newDial

```ml
function newDial()
```

Create an independent cancellation handle for a new connection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L511)

<a id="function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971"></a>
### receive

```ml
function receive(t)
```

Handle peer-initiated re-exchange in the read path. Application writes wait on this transport's send lock until both directions have switched keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L766)

<a id="function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775"></a>
### send

```ml
function send(t, payload)
```

Serialize an outgoing SSH payload with other transport writes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `payload` | `dynamic` | — | Encoded SSH message before packet framing. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L784)

<a id="function-function-ssh-transport-setdeadline-function-setdeadline-t-timeoutms-src-ssh-transport-ml-2114682654"></a>
### setDeadline

```ml
function setDeadline(t, timeoutMs)
```

Reset the phase timer after a local dialog. A live session has idle reads.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `timeoutMs` | `dynamic` | — | New phase timeout in milliseconds, zero to clear the deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L734)

<a id="constant-constant-ssh-transport-so-error-const-so-error-4-src-ssh-transport-ml-1843280412"></a>
### SO_ERROR

```ml
const SO_ERROR = 4
```

Linux socket option reporting the asynchronous connect result.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L368)

- [ssh.transport.Transport](Type-ssh-transport-transport-1465202537.md) — struct
