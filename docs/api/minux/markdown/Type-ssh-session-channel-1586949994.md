# `ssh.session.Channel`

[Home](README.md) · [Source file](File-src-ssh-session-ml-550306554.md)

<a id="struct-struct-ssh-session-channel-struct-channel-src-ssh-session-ml-1914533370"></a>
## Channel

```ml
struct Channel
```

State of one session channel: transport, ids, window credits, buffers and exit status.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L30)

## Members

<a id="field-field-ssh-session-channel-closed-closed-src-ssh-session-ml-1213074689"></a>
### closed

```ml
closed
```

True once the channel was closed locally or by the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L42)

<a id="field-field-ssh-session-channel-eofseen-eofseen-src-ssh-session-ml-535981721"></a>
### eofSeen

```ml
eofSeen
```

True after the server sent CHANNEL_EOF.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L52)

<a id="field-field-ssh-session-channel-exitcode-exitcode-src-ssh-session-ml-778226463"></a>
### exitCode

```ml
exitCode
```

Exit status reported by the server, void until it arrives.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L44)

<a id="field-field-ssh-session-channel-exitsignal-exitsignal-src-ssh-session-ml-1809233705"></a>
### exitSignal

```ml
exitSignal
```

Signal name when the remote process died from a signal, else void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L46)

<a id="field-field-ssh-session-channel-flowlock-flowlock-src-ssh-session-ml-1651779839"></a>
### flowLock

```ml
flowLock
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L54)

<a id="field-field-ssh-session-channel-localid-localid-src-ssh-session-ml-1654787489"></a>
### localId

```ml
localId
```

Client-side channel number the server addresses in its replies.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L34)

<a id="field-field-ssh-session-channel-localwindow-localwindow-src-ssh-session-ml-308106541"></a>
### localWindow

```ml
localWindow
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L53)

<a id="field-field-ssh-session-channel-meter-meter-void-src-ssh-session-ml-175133960"></a>
### meter

```ml
meter = void
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L56)

<a id="field-field-ssh-session-channel-outgoing-outgoing-src-ssh-session-ml-2140312369"></a>
### outgoing

```ml
outgoing
```

Bytes queued until the server grants more window credit.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L50)

<a id="field-field-ssh-session-channel-pending-pending-src-ssh-session-ml-1963356489"></a>
### pending

```ml
pending
```

Events read while a request reply was still outstanding.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L48)

<a id="field-field-ssh-session-channel-remoteid-remoteid-src-ssh-session-ml-2097435167"></a>
### remoteId

```ml
remoteId
```

Server-side channel number used in every packet we send.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L36)

<a id="field-field-ssh-session-channel-remotemaxpacket-remotemaxpacket-src-ssh-session-ml-255975817"></a>
### remoteMaxPacket

```ml
remoteMaxPacket
```

Largest channel data packet the server accepts.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L40)

<a id="field-field-ssh-session-channel-remotewindow-remotewindow-src-ssh-session-ml-1473622497"></a>
### remoteWindow

```ml
remoteWindow
```

Bytes the server currently allows us to send before it grants more.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L38)

<a id="field-field-ssh-session-channel-sendlock-sendlock-src-ssh-session-ml-158571175"></a>
### sendLock

```ml
sendLock
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L55)

<a id="field-field-ssh-session-channel-transport-transport-src-ssh-session-ml-1296423881"></a>
### transport

```ml
transport
```

Transport that carries this channel's packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/session.ml#L32)
