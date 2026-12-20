# `src/ssh/transport.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.transport`](Package-ssh-transport-504014026.md)

Reachable from entry: **yes**

## Imports

- `ssh/hostkey.ml` as `hostkey` → [src/ssh/hostkey.ml](File-src-ssh-hostkey-ml-1577477113.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/aes_gcm.ml` as `gcm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/aes_gcm.ml` — external dependency
- `std/net.ml` as `net` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177"></a>
### close

```ml
function close(t)
```

Closes the socket and wipes the transport key material.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L444)

<a id="function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-src-ssh-transport-ml-1917383764"></a>
### connect

```ml
function connect(host, port, timeoutMs = 15000)
```

Opens the socket, exchanges versions and completes one key exchange. The returned transport is encrypted in both directions and authenticated as far as the host key signature can prove.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `host` | `dynamic` | — | Target host name or address. |
| `port` | `dynamic` | — | TCP port number. |
| `timeoutMs` | `dynamic` | `15000` | Timeout in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L329)

- [ssh.transport.KexInit](Type-ssh-transport-kexinit-1997239834.md) — struct
<a id="function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971"></a>
### receive

```ml
function receive(t)
```

Reads one packet and returns its payload. The caller owns the bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L457)

- [ssh.transport.Transport](Type-ssh-transport-transport-1465202537.md) — struct
