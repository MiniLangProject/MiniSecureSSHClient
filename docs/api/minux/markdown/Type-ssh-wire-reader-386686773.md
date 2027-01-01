# `ssh.wire.Reader`

[Home](README.md) · [Source file](File-src-ssh-wire-ml-1784833683.md)

<a id="struct-struct-ssh-wire-reader-struct-reader-src-ssh-wire-ml-523191292"></a>
## Reader

```ml
struct Reader
```

Cursor over an SSH packet buffer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L26)

## Members

<a id="field-field-ssh-wire-reader-data-data-src-ssh-wire-ml-953556233"></a>
### data

```ml
data
```

Byte buffer the reader consumes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L28)

<a id="field-field-ssh-wire-reader-pos-pos-src-ssh-wire-ml-1248897721"></a>
### pos

```ml
pos
```

Offset of the next unread byte inside data.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L30)
