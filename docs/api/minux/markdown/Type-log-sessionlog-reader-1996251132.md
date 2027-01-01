# `log.sessionlog.Reader`

[Home](README.md) · [Source file](File-src-log-sessionlog-ml-149548410.md)

<a id="struct-struct-log-sessionlog-reader-struct-reader-src-log-sessionlog-ml-2141022392"></a>
## Reader

```ml
struct Reader
```

Sequential reader that authenticates encrypted session entries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L163)

## Members

<a id="field-field-log-sessionlog-reader-aad-aad-src-log-sessionlog-ml-592323949"></a>
### aad

```ml
aad
```

Associated data binding each frame to the session identity.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L169)

<a id="field-field-log-sessionlog-reader-input-input-src-log-sessionlog-ml-871960113"></a>
### input

```ml
input
```

Open input stream for the session log.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L165)

<a id="field-field-log-sessionlog-reader-key-key-src-log-sessionlog-ml-1865650841"></a>
### key

```ml
key
```

Derived key for this session's encrypted frames.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L167)

<a id="field-field-log-sessionlog-reader-offset-offset-src-log-sessionlog-ml-926940995"></a>
### offset

```ml
offset
```

Byte offset of the next frame in the encrypted file.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L171)
