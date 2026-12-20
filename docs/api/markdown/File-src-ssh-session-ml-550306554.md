# `src/ssh/session.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.session`](Package-ssh-session-1856073471.md)

Reachable from entry: **yes**

## Imports

- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L424)

- [ssh.session.Event](Type-ssh-session-event-1185591569.md) — struct
<a id="function-function-ssh-session-open-function-open-t-src-ssh-session-ml-745445997"></a>
### open

```ml
function open(t)
```

Opens a session channel and waits for the server confirmation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L120)

<a id="function-function-ssh-session-pendingbytes-function-pendingbytes-ch-src-ssh-session-ml-1649280324"></a>
### pendingBytes

```ml
function pendingBytes(ch)
```

Bytes still waiting for server credit. A value that never drops means the server never granted a window and nothing will ever reach it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L321)

<a id="function-function-ssh-session-read-function-read-ch-src-ssh-session-ml-1022205892"></a>
### read

```ml
function read(ch)
```

Blocks until one channel event arrives. Kinds: "data", "stderr", "exit", "eof", "close". A "close" event is final.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L329)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L196)

<a id="function-function-ssh-session-requestshell-function-requestshell-ch-src-ssh-session-ml-1972401256"></a>
### requestShell

```ml
function requestShell(ch)
```

Starts the remote login shell on the channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | The session channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L218)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L262)
