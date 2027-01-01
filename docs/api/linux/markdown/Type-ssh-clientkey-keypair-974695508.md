# `ssh.clientkey.KeyPair`

[Home](README.md) · [Source file](File-src-ssh-clientkey-ml-881228504.md)

<a id="struct-struct-ssh-clientkey-keypair-struct-keypair-src-ssh-clientkey-ml-184717906"></a>
## KeyPair

```ml
struct KeyPair
```

Generated ECDSA P-256 or Ed25519 key pair with label, keys, public blob and comment.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L31)

## Members

<a id="field-field-ssh-clientkey-keypair-algorithm-algorithm-src-ssh-clientkey-ml-1489664053"></a>
### algorithm

```ml
algorithm
```

SSH algorithm name for the generated identity.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L35)

<a id="field-field-ssh-clientkey-keypair-comment-comment-src-ssh-clientkey-ml-1698172985"></a>
### comment

```ml
comment
```

Optional comment appended to the authorized_keys line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L43)

<a id="field-field-ssh-clientkey-keypair-label-label-src-ssh-clientkey-ml-2004083205"></a>
### label

```ml
label
```

User-visible label of this key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L33)

<a id="field-field-ssh-clientkey-keypair-privatekey-privatekey-src-ssh-clientkey-ml-618518789"></a>
### privateKey

```ml
privateKey
```

32-byte ECDSA P-256 private scalar or Ed25519 seed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L37)

<a id="field-field-ssh-clientkey-keypair-publicblob-publicblob-src-ssh-clientkey-ml-1126944117"></a>
### publicBlob

```ml
publicBlob
```

SSH wire blob of the public key, as stored and exported.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L41)

<a id="field-field-ssh-clientkey-keypair-publickey-publickey-src-ssh-clientkey-ml-1728064889"></a>
### publicKey

```ml
publicKey
```

P-256 point X followed by Y, or a compressed Ed25519 point.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L39)
