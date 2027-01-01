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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `address` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L484)

<a id="function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396"></a>
### _exchange

```ml
function _exchange(t, serverKex)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `serverKex` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L544)

<a id="function-function-ssh-transport-exchangekeys-function-exchangekeys-t-privatekey-initial-selectedhost-src-ssh-transport-ml-669800012"></a>
### _exchangeKeys

```ml
function _exchangeKeys(t, privateKey, initial, selectedHost)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `privateKey` | `dynamic` | — |  |
| `initial` | `dynamic` | — |  |
| `selectedHost` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L599)

<a id="function-function-ssh-transport-finishconnect-function-finishconnect-sock-address-deadline-src-ssh-transport-ml-1757021957"></a>
### _finishConnect

```ml
function _finishConnect(sock, address, deadline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `address` | `dynamic` | — |  |
| `deadline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L411)

<a id="extern_function-extern-function-ssh-transport-getsockopt-extern-function-getsockopt-sock-as-i32-level-as-i32-option-as-i32-data-as-bytes-size-as-bytes-from-libc-so-6-symbol-getsockopt-returns-i32-src-ssh-transport-ml-927785412"></a>
### _getSockOpt

```ml
extern function _getSockOpt(sock as i32, level as i32, option as i32, data as bytes, size as bytes) from "libc.so.6" symbol "getsockopt" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `i32` | — |  |
| `level` | `i32` | — |  |
| `option` | `i32` | — |  |
| `data` | `bytes` | — |  |
| `size` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L354)

<a id="function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517"></a>
### _handshake

```ml
function _handshake(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L513)

<a id="function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073"></a>
### _kexRead

```ml
function _kexRead(t, expected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `expected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L535)

<a id="function-function-ssh-transport-readconnectoption-function-readconnectoption-sock-data-size-src-ssh-transport-ml-389382752"></a>
### _readConnectOption

```ml
function _readConnectOption(sock, data, size)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L378)

<a id="function-function-ssh-transport-receivetimeout-function-receivetimeout-sock-milliseconds-src-ssh-transport-ml-166478965"></a>
### _receiveTimeout

```ml
function _receiveTimeout(sock, milliseconds)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `milliseconds` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L370)

<a id="function-function-ssh-transport-releasedial-function-releasedial-dial-src-ssh-transport-ml-2056686527"></a>
### _releaseDial

```ml
function _releaseDial(dial)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dial` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L476)

<a id="function-function-ssh-transport-sendtimeout-function-sendtimeout-sock-milliseconds-src-ssh-transport-ml-2048542027"></a>
### _sendTimeout

```ml
function _sendTimeout(sock, milliseconds)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `milliseconds` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L374)

<a id="function-function-ssh-transport-sockettimeout-function-sockettimeout-sock-option-milliseconds-src-ssh-transport-ml-2044079106"></a>
### _socketTimeout

```ml
function _socketTimeout(sock, option, milliseconds)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sock` | `dynamic` | — |  |
| `option` | `dynamic` | — |  |
| `milliseconds` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L358)

<a id="function-function-ssh-transport-trackdial-function-trackdial-dial-sock-src-ssh-transport-ml-1098884363"></a>
### _trackDial

```ml
function _trackDial(dial, sock)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dial` | `dynamic` | — |  |
| `sock` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L467)

<a id="function-function-ssh-transport-verifiedkeys-function-verifiedkeys-t-hostkeyblob-signature-clientpublic-serverpublic-shared-initial-src-ssh-transport-ml-1563340732"></a>
### _verifiedKeys

```ml
function _verifiedKeys(t, hostKeyBlob, signature, clientPublic, serverPublic, shared, initial)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `hostKeyBlob` | `dynamic` | — |  |
| `signature` | `dynamic` | — |  |
| `clientPublic` | `dynamic` | — |  |
| `serverPublic` | `dynamic` | — |  |
| `shared` | `dynamic` | — |  |
| `initial` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L624)

<a id="function-function-ssh-transport-canceldial-function-canceldial-dial-src-ssh-transport-ml-868933471"></a>
### cancelDial

```ml
function cancelDial(dial)
```

Shutdown only while the worker still owns this socket. A canceled DNS lookup can finish in the background without creating a connection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dial` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L459)

<a id="function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177"></a>
### close

```ml
function close(t)
```

Closes the socket and wipes the transport key material.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L655)

<a id="function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-dial-void-src-ssh-transport-ml-945367679"></a>
### connect

```ml
function connect(host, port, timeoutMs = 15000, dial = void)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `host` | `dynamic` | — |  |
| `port` | `dynamic` | — |  |
| `timeoutMs` | `dynamic` | <code>15000</code> |  |
| `dial` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L489)

<a id="constant-constant-ssh-transport-connect-pending-const-connect-pending-115-src-ssh-transport-ml-636809939"></a>
### CONNECT_PENDING

```ml
const CONNECT_PENDING = 115
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L355)

- [ssh.transport.Dial](Type-ssh-transport-dial-565102558.md) — struct
<a id="function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375"></a>
### interrupt

```ml
function interrupt(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L648)

- [ssh.transport.KexInit](Type-ssh-transport-kexinit-1997239834.md) — struct
<a id="function-function-ssh-transport-newdial-function-newdial-src-ssh-transport-ml-785602205"></a>
### newDial

```ml
function newDial()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L453)

<a id="function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971"></a>
### receive

```ml
function receive(t)
```

Handle peer-initiated re-exchange in the read path. Application writes wait on this transport's send lock until both directions have switched keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L668)

<a id="function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775"></a>
### send

```ml
function send(t, payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L683)

<a id="function-function-ssh-transport-setdeadline-function-setdeadline-t-timeoutms-src-ssh-transport-ml-2114682654"></a>
### setDeadline

```ml
function setDeadline(t, timeoutMs)
```

Reset the phase timer after a local dialog. A live session has idle reads.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `timeoutMs` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L639)

<a id="constant-constant-ssh-transport-so-error-const-so-error-4-src-ssh-transport-ml-1843280412"></a>
### SO_ERROR

```ml
const SO_ERROR = 4
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L356)

- [ssh.transport.Transport](Type-ssh-transport-transport-1465202537.md) — struct
