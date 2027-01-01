# `src/ssh/session.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.session`](Package-ssh-session-1856073471.md)

Reachable from entry: **yes**

## Imports

- `ssh/metrics.ml` as `metrics` → [src/ssh/metrics.ml](File-src-ssh-metrics-ml-2110431289.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency

## Declarations

- [ssh.session.Channel](Type-ssh-session-channel-1586949994.md) — struct
<a id="function-function-ssh-session-close-function-close-ch-src-ssh-session-ml-608176508"></a>
### close

```ml
function close(ch)
```

Sends a channel close packet once and marks the channel closed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L480)

<a id="function-function-ssh-session-consume-function-consume-ch-count-src-ssh-session-ml-513235303"></a>
### consume

```ml
function consume(ch, count)
```

Grant back only the bytes the consumer has processed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Open SSH session channel. |
| `count` | `dynamic` | — | Number of bytes consumed by the application. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L292)

- [ssh.session.Event](Type-ssh-session-event-1185591569.md) — struct
<a id="constant-constant-ssh-session-max-outgoing-const-max-outgoing-1048576-src-ssh-session-ml-91627739"></a>
### MAX_OUTGOING

```ml
const MAX_OUTGOING = 1048576
```

Maximum unsent channel payload buffered locally in bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L26)

<a id="function-function-ssh-session-open-function-open-t-src-ssh-session-ml-745445997"></a>
### open

```ml
function open(t)
```

Opens a session channel and waits for the server confirmation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L133)

<a id="function-function-ssh-session-pendingbytes-function-pendingbytes-ch-src-ssh-session-ml-1649280324"></a>
### pendingBytes

```ml
function pendingBytes(ch)
```

Bytes still waiting for server credit. A value that never drops means the server never granted a window and nothing will ever reach it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L372)

<a id="function-function-ssh-session-read-function-read-ch-autocredit-true-observeprobe-false-src-ssh-session-ml-1137602921"></a>
### read

```ml
function read(ch, autoCredit = true, observeProbe = false)
```

Blocks until one channel event arrives. A "close" event is final. A caller that sends global RTT probes can opt in to observing their replies.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Open SSH session channel. |
| `autoCredit` | `dynamic` | <code>true</code> | Whether to replenish the channel receive window automatically. |
| `observeProbe` | `dynamic` | <code>false</code> | Whether to expose latency probe replies as channel events. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L388)

<a id="function-function-ssh-session-requestpty-function-requestpty-ch-term-columns-rows-src-ssh-session-ml-604043432"></a>
### requestPty

```ml
function requestPty(ch, term, columns, rows)
```

Requests a PTY with the given terminal type and window size.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |
| `term` | `dynamic` | — | The terminal type name. |
| `columns` | `dynamic` | — | Terminal width in columns. |
| `rows` | `dynamic` | — | Number of rows. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L215)

<a id="function-function-ssh-session-requestshell-function-requestshell-ch-src-ssh-session-ml-1972401256"></a>
### requestShell

```ml
function requestShell(ch)
```

Starts the remote login shell on the channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L237)

<a id="function-function-ssh-session-requestsubsystem-function-requestsubsystem-ch-name-src-ssh-session-ml-2142189167"></a>
### requestSubsystem

```ml
function requestSubsystem(ch, name)
```

Request a named SSH subsystem on the open channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Open SSH session channel. |
| `name` | `dynamic` | — | Server subsystem name, such as sftp. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L244)

<a id="function-function-ssh-session-resize-function-resize-ch-columns-rows-src-ssh-session-ml-973984098"></a>
### resize

```ml
function resize(ch, columns, rows)
```

Sends a window-change request for the channel PTY.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |
| `columns` | `dynamic` | — | Terminal width in columns. |
| `rows` | `dynamic` | — | Number of rows. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L307)

<a id="function-function-ssh-session-sendprobe-function-sendprobe-ch-src-ssh-session-ml-827563628"></a>
### sendProbe

```ml
function sendProbe(ch)
```

Ask for a reply on the established SSH transport without running a command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Open SSH session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L379)

<a id="function-function-ssh-session-write-function-write-ch-data-src-ssh-session-ml-1268362646"></a>
### write

```ml
function write(ch, data)
```

Queue terminal input until the peer grants enough window credit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Open SSH session channel. |
| `data` | `dynamic` | — | Application payload to queue for the remote channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L355)
