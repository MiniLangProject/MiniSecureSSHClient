# `ssh.sftp.Entry`

[Home](README.md) · [Source file](File-src-ssh-sftp-ml-228722083.md)

<a id="struct-struct-ssh-sftp-entry-struct-entry-src-ssh-sftp-ml-1636841878"></a>
## Entry

```ml
struct Entry
```

One remote directory row derived from an SFTP name record.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L112)

## Members

<a id="field-field-ssh-sftp-entry-kind-kind-src-ssh-sftp-ml-1858318570"></a>
### kind

```ml
kind
```

Category used to distinguish directories, files and other entries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L118)

<a id="field-field-ssh-sftp-entry-name-name-src-ssh-sftp-ml-599058380"></a>
### name

```ml
name
```

Filename returned by the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L114)

<a id="field-field-ssh-sftp-entry-size-size-src-ssh-sftp-ml-868654940"></a>
### size

```ml
size
```

Reported byte length of the directory entry.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L116)
