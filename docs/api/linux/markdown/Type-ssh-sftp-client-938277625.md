# `ssh.sftp.Client`

[Home](README.md) · [Source file](File-src-ssh-sftp-ml-228722083.md)

<a id="struct-struct-ssh-sftp-client-struct-client-src-ssh-sftp-ml-1026094556"></a>
## Client

```ml
struct Client
```

State of a negotiated SFTP subsystem on a single SSH channel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L78)

## Members

<a id="field-field-ssh-sftp-client-channel-channel-src-ssh-sftp-ml-850971525"></a>
### channel

```ml
channel
```

SSH session channel carrying the binary SFTP stream.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L80)

<a id="field-field-ssh-sftp-client-nextid-nextid-src-ssh-sftp-ml-1958388405"></a>
### nextId

```ml
nextId
```

Request identifier to assign to the next outgoing operation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L86)

<a id="field-field-ssh-sftp-client-offset-offset-src-ssh-sftp-ml-794481535"></a>
### offset

```ml
offset
```

First unread byte in the pending input buffer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L84)

<a id="field-field-ssh-sftp-client-pending-pending-src-ssh-sftp-ml-86500269"></a>
### pending

```ml
pending
```

Received channel bytes awaiting packet decoding.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L82)

<a id="field-field-ssh-sftp-client-posixrename-posixrename-src-ssh-sftp-ml-535828625"></a>
### posixRename

```ml
posixRename
```

Whether the server advertised the POSIX rename extension.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L88)
