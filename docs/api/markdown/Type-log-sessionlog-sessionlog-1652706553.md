# `log.sessionlog.SessionLog`

[Home](README.md) · [Source file](File-src-log-sessionlog-ml-149548410.md)

<a id="struct-struct-log-sessionlog-sessionlog-struct-sessionlog-src-log-sessionlog-ml-1718345084"></a>
## SessionLog

```ml
struct SessionLog
```

Open session log: path, session id and the derived log key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L47)

## Members

<a id="field-field-log-sessionlog-sessionlog-key-key-src-log-sessionlog-ml-340558900"></a>
### key

```ml
key
```

32-byte HKDF subkey that seals the entries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L53)

<a id="field-field-log-sessionlog-sessionlog-path-path-src-log-sessionlog-ml-1525784278"></a>
### path

```ml
path
```

Filesystem path of the append-only log file.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L49)

<a id="field-field-log-sessionlog-sessionlog-sessionid-sessionid-src-log-sessionlog-ml-813428860"></a>
### sessionId

```ml
sessionId
```

Session identifier, bound into every entry as AAD.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L51)
