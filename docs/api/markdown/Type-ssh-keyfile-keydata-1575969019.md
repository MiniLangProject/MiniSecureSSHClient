# `ssh.keyfile.KeyData`

[Home](README.md) · [Source file](File-src-ssh-keyfile-ml-1029528877.md)

<a id="struct-struct-ssh-keyfile-keydata-struct-keydata-src-ssh-keyfile-ml-762209780"></a>
## KeyData

```ml
struct KeyData
```

One imported or exported private key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L40)

## Members

<a id="field-field-ssh-keyfile-keydata-algorithm-algorithm-src-ssh-keyfile-ml-691264905"></a>
### algorithm

```ml
algorithm
```

SSH algorithm name, ecdsa-sha2-nistp256, ssh-ed25519 or ssh-rsa.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L44)

<a id="field-field-ssh-keyfile-keydata-comment-comment-src-ssh-keyfile-ml-1735479093"></a>
### comment

```ml
comment
```

Comment from the file, may be empty.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L52)

<a id="field-field-ssh-keyfile-keydata-format-format-src-ssh-keyfile-ml-1402100351"></a>
### format

```ml
format
```

Source or target format name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L54)

<a id="field-field-ssh-keyfile-keydata-label-label-src-ssh-keyfile-ml-93309193"></a>
### label

```ml
label
```

Suggested or stored label.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L42)

<a id="field-field-ssh-keyfile-keydata-privatekey-privatekey-src-ssh-keyfile-ml-148764577"></a>
### privateKey

```ml
privateKey
```

ECDSA scalar, Ed25519 seed or RSA PKCS#1 DER.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L46)

<a id="field-field-ssh-keyfile-keydata-publicblob-publicblob-src-ssh-keyfile-ml-1015614585"></a>
### publicBlob

```ml
publicBlob
```

OpenSSH public key blob.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L50)

<a id="field-field-ssh-keyfile-keydata-publickey-publickey-src-ssh-keyfile-ml-1324661133"></a>
### publicKey

```ml
publicKey
```

ECDSA point X||Y or Ed25519 public key, void for RSA.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L48)
