# `log.policy.Settings`

[Home](README.md) · [Source file](File-src-log-policy-ml-678687714.md)

<a id="struct-struct-log-policy-settings-struct-settings-src-log-policy-ml-494933792"></a>
## Settings

```ml
struct Settings
```

Preferences for console content, log size and automatic retention.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L12)

## Members

<a id="field-field-log-policy-settings-days-days-src-log-policy-ml-868519689"></a>
### days

```ml
days
```

Retention period in days, zero to disable automatic deletion.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L18)

<a id="field-field-log-policy-settings-full-full-src-log-policy-ml-505888529"></a>
### full

```ml
full
```

Whether to record the content of AI console reads and writes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L14)

<a id="field-field-log-policy-settings-maxbytes-maxbytes-src-log-policy-ml-370270381"></a>
### maxBytes

```ml
maxBytes
```

Per-session file size limit in bytes, zero for unlimited logging.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L16)
