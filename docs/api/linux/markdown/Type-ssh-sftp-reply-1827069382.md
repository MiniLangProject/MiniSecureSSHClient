# `ssh.sftp.Reply`

[Home](README.md) · [Source file](File-src-ssh-sftp-ml-228722083.md)

<a id="struct-struct-ssh-sftp-reply-struct-reply-src-ssh-sftp-ml-1805934974"></a>
## Reply

```ml
struct Reply
```

Decoded response header with the payload still available for reading.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L92)

## Members

<a id="field-field-ssh-sftp-reply-kind-kind-src-ssh-sftp-ml-28712570"></a>
### kind

```ml
kind
```

SFTP packet type identifying the reply format.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L94)

<a id="field-field-ssh-sftp-reply-reader-reader-src-ssh-sftp-ml-969901304"></a>
### reader

```ml
reader
```

Wire reader positioned after the response type and request ID.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L96)
