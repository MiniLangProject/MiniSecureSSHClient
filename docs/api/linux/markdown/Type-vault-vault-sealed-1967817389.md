# `vault.vault.Sealed`

[Home](README.md) · [Source file](File-src-vault-vault-ml-1920187336.md)

<a id="struct-struct-vault-vault-sealed-struct-sealed-src-vault-vault-ml-275555466"></a>
## Sealed

```ml
struct Sealed
```

AES-GCM payload with the nonce it was sealed under.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L59)

## Members

<a id="field-field-vault-vault-sealed-nonce-nonce-src-vault-vault-ml-1401521510"></a>
### nonce

```ml
nonce
```

Fresh random 12-byte AES-GCM nonce.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L61)

<a id="field-field-vault-vault-sealed-sealed-sealed-src-vault-vault-ml-667593850"></a>
### sealed

```ml
sealed
```

Ciphertext with the 16-byte GCM tag appended.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L63)
