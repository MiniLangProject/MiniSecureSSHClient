# `app.channel.SshSession`

[Home](README.md) · [Source file](File-src-app-channel-ml-397047760.md)

<a id="struct-struct-app-channel-sshsession-struct-sshsession-src-app-channel-ml-2122846610"></a>
## SshSession

```ml
struct SshSession
```

Worker threads and shared queues for one interactive SSH tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L61)

## Members

<a id="field-field-app-channel-sshsession-channel-channel-src-app-channel-ml-836133636"></a>
### channel

```ml
channel
```

SSH channel carrying the pseudo-terminal traffic.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L63)

<a id="field-field-app-channel-sshsession-columns-columns-src-app-channel-ml-1219695280"></a>
### columns

```ml
columns
```

Most recently requested terminal width in cells.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L83)

<a id="field-field-app-channel-sshsession-credit-credit-src-app-channel-ml-13296610"></a>
### credit

```ml
credit
```

Consumed receive bytes awaiting a window credit update.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L89)

<a id="field-field-app-channel-sshsession-errortext-errortext-src-app-channel-ml-2087638404"></a>
### errorText

```ml
errorText
```

Diagnostic recorded when a worker fails.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L77)

<a id="field-field-app-channel-sshsession-events-events-src-app-channel-ml-304925178"></a>
### events

```ml
events
```

Pending exit status and end-of-stream notifications.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L73)

<a id="field-field-app-channel-sshsession-incoming-incoming-src-app-channel-ml-224216332"></a>
### incoming

```ml
incoming
```

Server output waiting for the terminal to drain it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L69)

<a id="field-field-app-channel-sshsession-lock-lock-src-app-channel-ml-1838165146"></a>
### lock

```ml
lock
```

Serializes access to buffers, state and pending control messages.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L65)

<a id="field-field-app-channel-sshsession-outgoing-outgoing-src-app-channel-ml-1685764852"></a>
### outgoing

```ml
outgoing
```

Local input waiting for the writer to send it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L71)

<a id="field-field-app-channel-sshsession-reader-reader-src-app-channel-ml-410033226"></a>
### reader

```ml
reader
```

Thread that receives and dispatches remote channel events.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L79)

<a id="field-field-app-channel-sshsession-resizepending-resizepending-src-app-channel-ml-1174604068"></a>
### resizePending

```ml
resizePending
```

Whether the writer still needs to send a window change.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L87)

<a id="field-field-app-channel-sshsession-rows-rows-src-app-channel-ml-1544022550"></a>
### rows

```ml
rows
```

Most recently requested terminal height in cells.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L85)

<a id="field-field-app-channel-sshsession-sawend-sawend-src-app-channel-ml-988900156"></a>
### sawEnd

```ml
sawEnd
```

Whether an exit or EOF event has already been queued.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L91)

<a id="field-field-app-channel-sshsession-state-state-src-app-channel-ml-939915616"></a>
### state

```ml
state
```

Lifecycle state shared by the reader, writer and UI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L75)

<a id="field-field-app-channel-sshsession-wake-wake-src-app-channel-ml-541692276"></a>
### wake

```ml
wake
```

Signals the writer when data or control work becomes available.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L67)

<a id="field-field-app-channel-sshsession-writer-writer-src-app-channel-ml-1377123858"></a>
### writer

```ml
writer
```

Thread that sends queued input and window updates.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L81)
