# `src/vault/vault.ml`

[Home](README.md) · [Files](Files.md)

Package: [`vault.vault`](Package-vault-vault-2118720373.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/aes_gcm.ml` as `gcm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/aes_gcm.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `storage/sqlite.ml` as `sqlite` → [src/storage/sqlite.ml](File-src-storage-sqlite-ml-92013215.md)

## Declarations

<a id="function-function-vault-vault-create-function-create-path-password-src-vault-vault-ml-1286835969"></a>
### create

```ml
function create(path, password)
```

Create a new vault. Fails if the file already holds a vault.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Filesystem path. |
| `password` | `dynamic` | — | The password value. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L189)

<a id="function-function-vault-vault-getprofilesecret-function-getprofilesecret-vault-profileid-field-src-vault-vault-ml-602463601"></a>
### getProfileSecret

```ml
function getProfileSecret(vault, profileId, field)
```

Decrypts one profile secret.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `profileId` | `dynamic` | — | The profile identifier. |
| `field` | `dynamic` | — | The secret field name. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L485)

<a id="function-function-vault-vault-getsetting-function-getsetting-vault-key-fallback-src-vault-vault-ml-1456904206"></a>
### getSetting

```ml
function getSetting(vault, key, fallback)
```

Plain application preferences. They contain no secrets, so they stay readable without a key; the vault still protects the profiles and credentials.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `key` | `dynamic` | — | The setting name or key material. |
| `fallback` | `dynamic` | — | Value used when the argument is absent. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L520)

<a id="function-function-vault-vault-hasprofilesecret-function-hasprofilesecret-vault-profileid-field-src-vault-vault-ml-867455025"></a>
### hasProfileSecret

```ml
function hasProfileSecret(vault, profileId, field)
```

Reports whether a profile secret exists.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `profileId` | `dynamic` | — | The profile identifier. |
| `field` | `dynamic` | — | The secret field name. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L500)

<a id="function-function-vault-vault-lock-function-lock-vault-src-vault-vault-ml-1356143581"></a>
### lock

```ml
function lock(vault)
```

Drop all key material and close the database.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L277)

<a id="function-function-vault-vault-openwithkey-function-openwithkey-key-nonce-sealed-aad-src-vault-vault-ml-1999980015"></a>
### openWithKey

```ml
function openWithKey(key, nonce, sealed, aad)
```

Decrypts an AES-256-GCM payload and verifies its tag.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | The setting name or key material. |
| `nonce` | `dynamic` | — | The AES-GCM nonce. |
| `sealed` | `dynamic` | — | The ciphertext with its tag. |
| `aad` | `dynamic` | — | Additional authenticated data. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L328)

- [vault.vault.PasswordPlan](Type-vault-vault-passwordplan-2122280655.md) — struct
<a id="function-function-vault-vault-planpasswordchange-function-planpasswordchange-vault-currentpassword-newpassword-src-vault-vault-ml-86900870"></a>
### planPasswordChange

```ml
function planPasswordChange(vault, currentPassword, newPassword)
```

Prepares a password change. The current password is verified and a fresh salt plus master key are derived; nothing is written yet.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `currentPassword` | `dynamic` | — | The current master password. |
| `newPassword` | `dynamic` | — | The new master password. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L355)

<a id="function-function-vault-vault-rekeyabort-function-rekeyabort-vault-src-vault-vault-ml-423456021"></a>
### rekeyAbort

```ml
function rekeyAbort(vault)
```

Rolls back an interrupted password change.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L448)

<a id="function-function-vault-vault-rekeycommit-function-rekeycommit-vault-plan-src-vault-vault-ml-1277612960"></a>
### rekeyCommit

```ml
function rekeyCommit(vault, plan)
```

Commits the re-encryption and swaps the in-memory master key. After this the old password no longer opens the vault.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `plan` | `dynamic` | — | The prepared password-change plan. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L435)

<a id="function-function-vault-vault-rekeymeta-function-rekeymeta-vault-plan-src-vault-vault-ml-93871452"></a>
### rekeyMeta

```ml
function rekeyMeta(vault, plan)
```

Writes the verifier and KDF parameters for the new password. Must run inside the transaction opened by rekeyStart.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `plan` | `dynamic` | — | The prepared password-change plan. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L422)

<a id="function-function-vault-vault-rekeyprofilesecrets-function-rekeyprofilesecrets-vault-plan-src-vault-vault-ml-198723126"></a>
### rekeyProfileSecrets

```ml
function rekeyProfileSecrets(vault, plan)
```

Re-encrypts profile_secrets inside the open transaction. The caller must also rekey the key store and the verifier before committing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `plan` | `dynamic` | — | The prepared password-change plan. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L383)

<a id="function-function-vault-vault-rekeystart-function-rekeystart-vault-src-vault-vault-ml-852908585"></a>
### rekeyStart

```ml
function rekeyStart(vault)
```

Opens the transaction that re-encrypts every row under the new key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L371)

- [vault.vault.Sealed](Type-vault-vault-sealed-1967817389.md) — struct
<a id="function-function-vault-vault-sealwithkey-function-sealwithkey-key-plaintext-aad-src-vault-vault-ml-1387470741"></a>
### sealWithKey

```ml
function sealWithKey(key, plaintext, aad)
```

Encrypts bytes with AES-256-GCM and a fresh nonce.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | The setting name or key material. |
| `plaintext` | `dynamic` | — | The plaintext bytes. |
| `aad` | `dynamic` | — | Additional authenticated data. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L317)

<a id="function-function-vault-vault-setprofilesecret-function-setprofilesecret-vault-profileid-field-value-src-vault-vault-ml-1640676258"></a>
### setProfileSecret

```ml
function setProfileSecret(vault, profileId, field, value)
```

Store (or replace) one encrypted profile secret. Only the vault can read it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `profileId` | `dynamic` | — | The profile identifier. |
| `field` | `dynamic` | — | The secret field name. |
| `value` | `dynamic` | — | The value to store or encode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L468)

<a id="function-function-vault-vault-setsetting-function-setsetting-vault-key-value-src-vault-vault-ml-886656057"></a>
### setSetting

```ml
function setSetting(vault, key, value)
```

Stores or replaces a plain preference value.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `key` | `dynamic` | — | The setting name or key material. |
| `value` | `dynamic` | — | The value to store or encode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L533)

<a id="function-function-vault-vault-subkey-function-subkey-vault-purpose-src-vault-vault-ml-1751639813"></a>
### subkey

```ml
function subkey(vault, purpose)
```

Purpose-separated subkey, so one leaked subkey cannot decrypt another purpose.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vault` | `dynamic` | — | The unlocked vault. |
| `purpose` | `dynamic` | — | HKDF purpose label. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L298)

<a id="function-function-vault-vault-subkeywith-function-subkeywith-masterkey-salt-purpose-src-vault-vault-ml-519918106"></a>
### subkeyWith

```ml
function subkeyWith(masterKey, salt, purpose)
```

Purpose subkey for explicit key material. The password change uses it to derive the new subkeys before the Vault switches to them.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `masterKey` | `dynamic` | — | The master key bytes. |
| `salt` | `dynamic` | — | The KDF salt. |
| `purpose` | `dynamic` | — | HKDF purpose label. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L309)

<a id="function-function-vault-vault-unlock-function-unlock-path-password-src-vault-vault-ml-2009542561"></a>
### unlock

```ml
function unlock(path, password)
```

Open and unlock an existing vault. A wrong password fails before any data is read.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Filesystem path. |
| `password` | `dynamic` | — | The password value. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/vault/vault.ml#L227)

- [vault.vault.Vault](Type-vault-vault-vault-1784756579.md) — struct
