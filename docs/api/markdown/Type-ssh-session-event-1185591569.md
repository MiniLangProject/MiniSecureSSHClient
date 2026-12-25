# `ssh.session.Event`

[Home](README.md) · [Source file](File-src-ssh-session-ml-550306554.md)

<a id="struct-struct-ssh-session-event-struct-event-src-ssh-session-ml-1750501320"></a>
## Event

```ml
struct Event
```

Event read from a channel: kind, payload and optional exit code.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L58)

## Members

<a id="field-field-ssh-session-event-code-code-src-ssh-session-ml-1435268678"></a>
### code

```ml
code
```

Exit status, extended-data stream number or -1, per event kind.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L64)

<a id="field-field-ssh-session-event-data-data-src-ssh-session-ml-2000399592"></a>
### data

```ml
data
```

Payload bytes of a data or stderr event, empty otherwise.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L62)

<a id="field-field-ssh-session-event-kind-kind-src-ssh-session-ml-1220932380"></a>
### kind

```ml
kind
```

Event type: "data", "stderr", "exit", "eof" or "close".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L60)
