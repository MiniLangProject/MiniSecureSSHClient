# `vault.vault.PasswordPlan`

[Home](README.md) · [Source file](File-src-vault-vault-ml-1920187336.md)

<a id="struct-struct-vault-vault-passwordplan-struct-passwordplan-src-vault-vault-ml-858465914"></a>
## PasswordPlan

```ml
struct PasswordPlan
```

New key material for a master-password change. The old key stays in the Vault until rekeyCommit swaps it, so a failed change leaves the vault untouched.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L68)

## Members

<a id="field-field-vault-vault-passwordplan-iterations-iterations-src-vault-vault-ml-1219701392"></a>
### iterations

```ml
iterations
```

Work factor carried over from the current vault.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L74)

<a id="field-field-vault-vault-passwordplan-newkey-newkey-src-vault-vault-ml-1100928850"></a>
### newKey

```ml
newKey
```

Newly derived 32-byte master key for the new password.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L70)

<a id="field-field-vault-vault-passwordplan-newsalt-newsalt-src-vault-vault-ml-1172508592"></a>
### newSalt

```ml
newSalt
```

Freshly generated 16-byte salt that replaces the stored one.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L72)
