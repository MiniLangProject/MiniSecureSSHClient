# `ssh.metrics.Sample`

[Home](README.md) · [Source file](File-src-ssh-metrics-ml-2110431289.md)

<a id="struct-struct-ssh-metrics-sample-struct-sample-src-ssh-metrics-ml-15230820"></a>
## Sample

```ml
struct Sample
```

Point in time containing latency and transfer rates for one tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L35)

## Members

<a id="field-field-ssh-metrics-sample-down-down-src-ssh-metrics-ml-2116706646"></a>
### down

```ml
down
```

Combined terminal and SFTP download rate in bytes per second.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L43)

<a id="field-field-ssh-metrics-sample-ping-ping-src-ssh-metrics-ml-1609853930"></a>
### ping

```ml
ping
```

Round-trip measurement in milliseconds, or void if no recent reply is available.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L39)

<a id="field-field-ssh-metrics-sample-sftpdown-sftpdown-src-ssh-metrics-ml-1330249736"></a>
### sftpDown

```ml
sftpDown
```

Download rate attributable to SFTP, in bytes per second.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L47)

<a id="field-field-ssh-metrics-sample-sftpup-sftpup-src-ssh-metrics-ml-186787586"></a>
### sftpUp

```ml
sftpUp
```

Upload rate attributable to SFTP, in bytes per second.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L45)

<a id="field-field-ssh-metrics-sample-timestamp-timestamp-src-ssh-metrics-ml-2053129538"></a>
### timestamp

```ml
timestamp
```

Monotonic sample time in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L37)

<a id="field-field-ssh-metrics-sample-up-up-src-ssh-metrics-ml-888940296"></a>
### up

```ml
up
```

Combined terminal and SFTP upload rate in bytes per second.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L41)
