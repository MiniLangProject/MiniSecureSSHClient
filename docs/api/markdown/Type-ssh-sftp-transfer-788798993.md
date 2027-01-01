# `ssh.sftp.Transfer`

[Home](README.md) · [Source file](File-src-ssh-sftp-ml-228722083.md)

<a id="struct-struct-ssh-sftp-transfer-struct-transfer-src-ssh-sftp-ml-1509739960"></a>
## Transfer

```ml
struct Transfer
```

Cancellation flag and progress counters shared with the transfer UI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L122)

## Members

<a id="field-field-ssh-sftp-transfer-canceled-canceled-src-ssh-sftp-ml-870423067"></a>
### canceled

```ml
canceled
```

Whether the user has asked the operation to stop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L126)

<a id="field-field-ssh-sftp-transfer-lock-lock-src-ssh-sftp-ml-1090618319"></a>
### lock

```ml
lock
```

Protects progress and cancellation across worker and UI threads.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L124)

<a id="field-field-ssh-sftp-transfer-total-total-src-ssh-sftp-ml-1053506921"></a>
### total

```ml
total
```

Expected payload size in bytes when known.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L130)

<a id="field-field-ssh-sftp-transfer-transferred-transferred-src-ssh-sftp-ml-1632186737"></a>
### transferred

```ml
transferred
```

Number of payload bytes processed so far.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L128)
