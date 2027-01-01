# `ssh.sftp.Attributes`

[Home](README.md) · [Source file](File-src-ssh-sftp-ml-228722083.md)

<a id="struct-struct-ssh-sftp-attributes-struct-attributes-src-ssh-sftp-ml-809635480"></a>
## Attributes

```ml
struct Attributes
```

Subset of remote file metadata used when browsing or replacing files.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L100)

## Members

<a id="field-field-ssh-sftp-attributes-kind-kind-src-ssh-sftp-ml-1679584391"></a>
### kind

```ml
kind
```

File category inferred from the remote mode bits.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L104)

<a id="field-field-ssh-sftp-attributes-owner-owner-src-ssh-sftp-ml-1006653635"></a>
### owner

```ml
owner
```

Numeric owner ID from the attributes, when present.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L108)

<a id="field-field-ssh-sftp-attributes-permissions-permissions-src-ssh-sftp-ml-1111311339"></a>
### permissions

```ml
permissions
```

Remote permission bits used for replacement checks.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L106)

<a id="field-field-ssh-sftp-attributes-size-size-src-ssh-sftp-ml-1595820693"></a>
### size

```ml
size
```

File length in bytes, when supplied by the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L102)
