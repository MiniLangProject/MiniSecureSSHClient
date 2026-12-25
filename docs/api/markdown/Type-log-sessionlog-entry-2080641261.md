# `log.sessionlog.Entry`

[Home](README.md) · [Source file](File-src-log-sessionlog-ml-149548410.md)

<a id="struct-struct-log-sessionlog-entry-struct-entry-src-log-sessionlog-ml-1026963682"></a>
## Entry

```ml
struct Entry
```

One decrypted log entry: timestamp, event kind and text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L57)

## Members

<a id="field-field-log-sessionlog-entry-atmillis-atmillis-src-log-sessionlog-ml-1745916410"></a>
### atMillis

```ml
atMillis
```

Entry time as Unix milliseconds UTC.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L59)

<a id="field-field-log-sessionlog-entry-kind-kind-src-log-sessionlog-ml-1965306336"></a>
### kind

```ml
kind
```

Entry kind: "input", "output" or "event".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L61)

<a id="field-field-log-sessionlog-entry-text-text-src-log-sessionlog-ml-1023997890"></a>
### text

```ml
text
```

Logged text as it was shown on screen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/sessionlog.ml#L63)
