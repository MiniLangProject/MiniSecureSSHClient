# `src/ssh/forward.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.forward`](Package-ssh-forward-69358114.md)

Reachable from entry: **yes**

## Imports

- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/net.ml` as `net` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/net.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-ssh-forward-ended-function-ended-t-src-ssh-forward-ml-1557602473"></a>
### ended

```ml
function ended(t)
```

Check whether the background worker has ended without blocking the GUI.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | Local forward owned by a tab. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L340)

<a id="function-function-ssh-forward-loopbackavailable-function-loopbackavailable-src-ssh-forward-ml-171642769"></a>
### loopbackAvailable

```ml
function loopbackAvailable()
```

Check whether this MinUX kernel accepts an IPv4 loopback listener. A failed bind must never cause a retry on another network interface.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L58)

<a id="function-function-ssh-forward-start-function-start-connection-port-host-target-src-ssh-forward-ml-2062775573"></a>
### start

```ml
function start(connection, port, host, target)
```

Start one loopback forward on a dedicated, authenticated SSH connection. Ownership of the transport transfers to the worker only on success. Returns the tunnel handle to monitor and stop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `connection` | `dynamic` | — | Verified transport without any open channels. |
| `port` | `dynamic` | — | Local port or zero to choose an available port. |
| `host` | `dynamic` | — | Destination resolved by the SSH server. |
| `target` | `dynamic` | — | Destination TCP port. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L308)

<a id="function-function-ssh-forward-stop-function-stop-t-src-ssh-forward-ml-257935009"></a>
### stop

```ml
function stop(t)
```

Stop forwarding, wake any SSH read and erase the connection keys after the worker exits. Returns the worker result, including any connection error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The tunnel being removed. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L347)

<a id="function-function-ssh-forward-takerefusals-function-takerefusals-t-src-ssh-forward-ml-511522877"></a>
### takeRefusals

```ml
function takeRefusals(t)
```

Return the number of connection requests refused by the server since the last check.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | Running local TCP forward. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L330)

- [ssh.forward.Tunnel](Type-ssh-forward-tunnel-268516526.md) — struct
<a id="function-function-ssh-forward-valid-function-valid-port-host-target-src-ssh-forward-ml-1791914485"></a>
### valid

```ml
function valid(port, host, target)
```

Check a single destination and both TCP ports before opening a listener.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `port` | `dynamic` | — | Local port, zero to allocate a free loopback port. |
| `host` | `dynamic` | — | Destination host as a name or an unbracketed IP address. |
| `target` | `dynamic` | — | Destination port in the range 1 through 65535. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L70)
