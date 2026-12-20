# `storage.keys.KeyRecord`

[Home](README.md) · [Source file](File-src-storage-keys-ml-1654973639.md)

<a id="struct-struct-storage-keys-keyrecord-struct-keyrecord-src-storage-keys-ml-2025712274"></a>
## KeyRecord

```ml
struct KeyRecord
```

Stored key metadata without private material.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L24)

## Members

<a id="field-field-storage-keys-keyrecord-comment-comment-src-storage-keys-ml-296599904"></a>
### comment

```ml
comment
```

Optional comment appended to the public key line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L34)

<a id="field-field-storage-keys-keyrecord-createdat-createdat-src-storage-keys-ml-1538578912"></a>
### createdAt

```ml
createdAt
```

Unix time in milliseconds when the key was stored.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L36)

<a id="field-field-storage-keys-keyrecord-id-id-src-storage-keys-ml-845527686"></a>
### id

```ml
id
```

Integer primary key of the ssh_keys row.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L26)

<a id="field-field-storage-keys-keyrecord-keytype-keytype-src-storage-keys-ml-1570879880"></a>
### keyType

```ml
keyType
```

SSH key algorithm name such as "ssh-ed25519".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L30)

<a id="field-field-storage-keys-keyrecord-label-label-src-storage-keys-ml-1834545204"></a>
### label

```ml
label
```

Unique label that identifies the key in the UI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L28)

<a id="field-field-storage-keys-keyrecord-publicblob-publicblob-src-storage-keys-ml-325004548"></a>
### publicBlob

```ml
publicBlob
```

Raw OpenSSH wire encoding of the public key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L32)
