# `ui.sftp.Operation`

[Home](README.md) · [Source file](File-src-ui-sftp-ml-53176863.md)

<a id="struct-struct-ui-sftp-operation-struct-operation-src-ui-sftp-ml-1274122578"></a>
## Operation

```ml
struct Operation
```

One file browser job, including its worker and cancellation state.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L24)

## Members

<a id="field-field-ui-sftp-operation-cancelling-cancelling-false-src-ui-sftp-ml-1666784757"></a>
### cancelling

```ml
cancelling = false
```

Whether cancellation is pending while the worker finishes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L42)

<a id="field-field-ui-sftp-operation-connection-connection-src-ui-sftp-ml-1426272809"></a>
### connection

```ml
connection
```

SFTP client used for the operation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L38)

<a id="field-field-ui-sftp-operation-kind-kind-src-ui-sftp-ml-1110970093"></a>
### kind

```ml
kind
```

Operation requested from the SFTP worker.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L26)

<a id="field-field-ui-sftp-operation-localpath-localpath-src-ui-sftp-ml-1280319393"></a>
### localPath

```ml
localPath
```

Local source or destination path for the transfer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L28)

<a id="field-field-ui-sftp-operation-progress-progress-src-ui-sftp-ml-2382651"></a>
### progress

```ml
progress
```

Shared byte counters and cancellation signal for the worker.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L34)

<a id="field-field-ui-sftp-operation-remotepath-remotepath-src-ui-sftp-ml-200575075"></a>
### remotePath

```ml
remotePath
```

Remote directory, source or destination for the operation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L30)

<a id="field-field-ui-sftp-operation-replace-replace-src-ui-sftp-ml-159979377"></a>
### replace

```ml
replace
```

Whether the user approved replacing an existing file.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L32)

<a id="field-field-ui-sftp-operation-reported-reported-0-src-ui-sftp-ml-1622506874"></a>
### reported

```ml
reported = 0
```

Bytes already added to the session throughput meter.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L40)

<a id="field-field-ui-sftp-operation-thread-thread-src-ui-sftp-ml-2032580057"></a>
### thread

```ml
thread
```

Background thread executing this job.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L36)
