# `app.channel.SshSession`

[Home](README.md) · [Source file](File-src-app-channel-ml-397047760.md)

<a id="struct-struct-app-channel-sshsession-struct-sshsession-src-app-channel-ml-2122846610"></a>
## SshSession

```ml
struct SshSession
```

State of one SSH session: channel, lock, buffered bytes, queued events and reader thread.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L26)

## Members

<a id="field-field-app-channel-sshsession-channel-channel-src-app-channel-ml-836133636"></a>
### channel

```ml
channel
```

Connected SSH channel used for reads and writes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L28)

<a id="field-field-app-channel-sshsession-columns-columns-src-app-channel-ml-1219695280"></a>
### columns

```ml
columns
```

Terminal width in columns last sent to the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L42)

<a id="field-field-app-channel-sshsession-errortext-errortext-src-app-channel-ml-2087638404"></a>
### errorText

```ml
errorText
```

Error text of a failed session; empty otherwise.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L38)

<a id="field-field-app-channel-sshsession-events-events-src-app-channel-ml-304925178"></a>
### events

```ml
events
```

Queued status events such as "exit:0" or "close:0".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L34)

<a id="field-field-app-channel-sshsession-incoming-incoming-src-app-channel-ml-224216332"></a>
### incoming

```ml
incoming
```

Received byte chunks not yet drained by feed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L32)

<a id="field-field-app-channel-sshsession-lock-lock-src-app-channel-ml-1838165146"></a>
### lock

```ml
lock
```

Lock that guards incoming, events and state.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L30)

<a id="field-field-app-channel-sshsession-reader-reader-src-app-channel-ml-410033226"></a>
### reader

```ml
reader
```

Thread object running readerLoop, void until started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L40)

<a id="field-field-app-channel-sshsession-rows-rows-src-app-channel-ml-1544022550"></a>
### rows

```ml
rows
```

Terminal height in rows last sent to the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L44)

<a id="field-field-app-channel-sshsession-sawend-sawend-src-app-channel-ml-988900156"></a>
### sawEnd

```ml
sawEnd
```

True once the server reported exit, eof or close.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L46)

<a id="field-field-app-channel-sshsession-state-state-src-app-channel-ml-939915616"></a>
### state

```ml
state
```

Lifecycle name: "open", "closing", "closed" or "failed".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L36)
