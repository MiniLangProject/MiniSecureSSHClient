# `ssh.transport.Dial`

[Home](README.md) · [Source file](File-src-ssh-transport-ml-815528325.md)

<a id="struct-struct-ssh-transport-dial-struct-dial-src-ssh-transport-ml-930234404"></a>
## Dial

```ml
struct Dial
```

Shared state for cancelling a connection attempt from another thread.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L501)

## Members

<a id="field-field-ssh-transport-dial-cancelled-cancelled-false-src-ssh-transport-ml-1947884958"></a>
### cancelled

```ml
cancelled = false
```

Whether cancellation was requested before the handshake completed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L507)

<a id="field-field-ssh-transport-dial-lock-lock-src-ssh-transport-ml-1339253864"></a>
### lock

```ml
lock
```

Serializes socket registration, cancellation and release.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L503)

<a id="field-field-ssh-transport-dial-socket-socket-void-src-ssh-transport-ml-581421041"></a>
### socket

```ml
socket = void
```

Socket currently owned by the connection attempt, if any.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L505)
