# `storage.hostkeys.HostKeyRecord`

[Home](README.md) · [Source file](File-src-storage-hostkeys-ml-2088291033.md)

<a id="struct-struct-storage-hostkeys-hostkeyrecord-struct-hostkeyrecord-src-storage-hostkeys-ml-1288994718"></a>
## HostKeyRecord

```ml
struct HostKeyRecord
```

Known host key entry with endpoint, key type and fingerprint.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L25)

## Members

<a id="field-field-storage-hostkeys-hostkeyrecord-fingerprint-fingerprint-src-storage-hostkeys-ml-1423145130"></a>
### fingerprint

```ml
fingerprint
```

SHA-256 fingerprint accepted for that endpoint.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L31)

<a id="field-field-storage-hostkeys-hostkeyrecord-hostkey-hostkey-src-storage-hostkeys-ml-1911644194"></a>
### hostKey

```ml
hostKey
```

Endpoint key in the form "host:port".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L27)

<a id="field-field-storage-hostkeys-hostkeyrecord-keytype-keytype-src-storage-hostkeys-ml-1538620726"></a>
### keyType

```ml
keyType
```

SSH host key algorithm name such as "ssh-ed25519".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L29)
