# `src/ssh/transport.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.transport`](Package-ssh-transport-504014026.md)

Reachable from entry: **yes**

## Imports

- `crypto/gcm.ml` as `gcm` → [src/crypto/gcm.ml](File-src-crypto-gcm-ml-1817441504.md)
- `ssh/hostkey.ml` as `hostkey` → [src/ssh/hostkey.ml](File-src-ssh-hostkey-ml-1577477113.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/net.ml` as `net` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396"></a>
### _exchange

```ml
function _exchange(t, serverKex)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `serverKex` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L425)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L480)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L346)

<a id="function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517"></a>
### _handshake

```ml
function _handshake(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L394)

<a id="function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073"></a>
### _kexRead

```ml
function _kexRead(t, expected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `expected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L416)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L505)

<a id="function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177"></a>
### close

```ml
function close(t)
```

Closes the socket and wipes the transport key material.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L536)

<a id="function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-src-ssh-transport-ml-1917383764"></a>
### connect

```ml
function connect(host, port, timeoutMs = 15000)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `host` | `dynamic` | — |  |
| `port` | `dynamic` | — |  |
| `timeoutMs` | `dynamic` | `15000` |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L371)

<a id="function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375"></a>
### interrupt

```ml
function interrupt(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L529)

- [ssh.transport.KexInit](Type-ssh-transport-kexinit-1997239834.md) — struct
<a id="function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971"></a>
### receive

```ml
function receive(t)
```

Handle peer-initiated re-exchange in the read path. Application writes wait on this transport's send lock until both directions have switched keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L549)

<a id="function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775"></a>
### send

```ml
function send(t, payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L564)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L520)

- [ssh.transport.Transport](Type-ssh-transport-transport-1465202537.md) — struct
