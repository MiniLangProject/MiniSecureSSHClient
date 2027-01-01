# `log.passwordchange.Progress`

[Home](README.md) · [Source file](File-src-log-passwordchange-ml-855080747.md)

<a id="struct-struct-log-passwordchange-progress-struct-progress-src-log-passwordchange-ml-682146316"></a>
## Progress

```ml
struct Progress
```

Tracks completion of pending log replacements after a password change.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L69)

## Members

<a id="field-field-log-passwordchange-progress-done-done-0-src-log-passwordchange-ml-731517450"></a>
### done

```ml
done = 0
```

Number of replacements already processed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L75)

<a id="field-field-log-passwordchange-progress-lock-lock-src-log-passwordchange-ml-1530733607"></a>
### lock

```ml
lock
```

Protects the progress counters shared with the UI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L71)

<a id="field-field-log-passwordchange-progress-total-total-0-src-log-passwordchange-ml-1423493850"></a>
### total

```ml
total = 0
```

Number of replacements to complete.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/passwordchange.ml#L73)
