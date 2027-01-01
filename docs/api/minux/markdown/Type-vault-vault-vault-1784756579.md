# `vault.vault.Vault`

[Home](README.md) · [Source file](File-src-vault-vault-ml-1920187336.md)

<a id="struct-struct-vault-vault-vault-struct-vault-src-vault-vault-ml-620669780"></a>
## Vault

```ml
struct Vault
```

Unlocked vault handle: database, master key, salt, KDF iterations and lock flag.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L45)

## Members

<a id="field-field-vault-vault-vault-db-db-src-vault-vault-ml-195211892"></a>
### db

```ml
db
```

Open SQLite handle of the vault database file.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L47)

<a id="field-field-vault-vault-vault-iterations-iterations-src-vault-vault-ml-848826132"></a>
### iterations

```ml
iterations
```

PBKDF2-HMAC-SHA-256 work factor used for the master key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L53)

<a id="field-field-vault-vault-vault-masterkey-masterkey-src-vault-vault-ml-1751384212"></a>
### masterKey

```ml
masterKey
```

32-byte master key derived from the password; wiped on lock.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L49)

<a id="field-field-vault-vault-vault-salt-salt-src-vault-vault-ml-803241076"></a>
### salt

```ml
salt
```

16-byte PBKDF2 salt that is stored in the vault metadata.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L51)

<a id="field-field-vault-vault-vault-unlocked-unlocked-src-vault-vault-ml-256664150"></a>
### unlocked

```ml
unlocked
```

True while the master key in this handle may be used.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L55)
