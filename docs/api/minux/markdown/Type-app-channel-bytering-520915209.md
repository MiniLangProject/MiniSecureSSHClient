# `app.channel.ByteRing`

[Home](README.md) · [Source file](File-src-app-channel-ml-397047760.md)

<a id="struct-struct-app-channel-bytering-struct-bytering-src-app-channel-ml-761818670"></a>
## ByteRing

```ml
struct ByteRing
```

Fixed-capacity FIFO with wraparound reads and writes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L51)

## Members

<a id="field-field-app-channel-bytering-data-data-src-app-channel-ml-578881650"></a>
### data

```ml
data
```

Backing storage whose length determines the capacity.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L53)

<a id="field-field-app-channel-bytering-start-start-src-app-channel-ml-58419802"></a>
### start

```ml
start
```

Offset of the first unread byte.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L55)

<a id="field-field-app-channel-bytering-used-used-src-app-channel-ml-377836064"></a>
### used

```ml
used
```

Number of queued bytes, including any wrapped segment.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L57)
