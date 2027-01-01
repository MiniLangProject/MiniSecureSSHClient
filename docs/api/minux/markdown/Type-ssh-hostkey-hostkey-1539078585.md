# `ssh.hostkey.HostKey`

[Home](README.md) · [Source file](File-src-ssh-hostkey-ml-1577477113.md)

<a id="struct-struct-ssh-hostkey-hostkey-struct-hostkey-src-ssh-hostkey-ml-1475378884"></a>
## HostKey

```ml
struct HostKey
```

Parsed host key with algorithm, raw blob and SHA-256 fingerprint.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/hostkey.ml#L31)

## Members

<a id="field-field-ssh-hostkey-hostkey-algorithm-algorithm-src-ssh-hostkey-ml-2145229291"></a>
### algorithm

```ml
algorithm
```

Key type name read from the front of the blob.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/hostkey.ml#L33)

<a id="field-field-ssh-hostkey-hostkey-blob-blob-src-ssh-hostkey-ml-714966181"></a>
### blob

```ml
blob
```

Raw host key blob exactly as the server sent it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/hostkey.ml#L35)

<a id="field-field-ssh-hostkey-hostkey-fingerprint-fingerprint-src-ssh-hostkey-ml-1997748547"></a>
### fingerprint

```ml
fingerprint
```

SHA256: prefixed base64 digest of the blob.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/hostkey.ml#L37)
