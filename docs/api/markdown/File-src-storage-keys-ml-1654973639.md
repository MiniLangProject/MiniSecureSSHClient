# `src/storage/keys.ml`

[Home](README.md) · [Files](Files.md)

Package: [`storage.keys`](Package-storage-keys-259875484.md)

Reachable from entry: **yes**

## Imports

- `ssh/clientkey.ml` as `clientkey` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/encoding/base64.ml` as `base64` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `storage/sqlite.ml` as `sqlite` → [src/storage/sqlite.ml](File-src-storage-sqlite-ml-92013215.md)
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="function-function-storage-keys-create-function-create-v-key-src-storage-keys-ml-241542038"></a>
### create

```ml
function create(v, key)
```

Stores a freshly generated key pair. The private scalar is encrypted before it touches SQLite and is wiped from the caller's key object afterwards.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `key` | `dynamic` | — | The setting name or key material. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L58)

<a id="function-function-storage-keys-fingerprint-function-fingerprint-record-src-storage-keys-ml-931067018"></a>
### fingerprint

```ml
function fingerprint(record)
```

Returns the SHA-256 fingerprint of a stored key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `record` | `dynamic` | — | The key record. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L193)

<a id="function-function-storage-keys-get-function-get-v-id-src-storage-keys-ml-601322108"></a>
### get

```ml
function get(v, id)
```

Loads one key record by id.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L94)

<a id="function-function-storage-keys-inuse-function-inuse-v-id-src-storage-keys-ml-1011253040"></a>
### inUse

```ml
function inUse(v, id)
```

True while a profile authenticates with this key. The key manager refuses to delete such a key, so a profile never points at a missing key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L210)

- [storage.keys.KeyRecord](Type-storage-keys-keyrecord-689858660.md) — struct
<a id="function-function-storage-keys-list-function-list-v-src-storage-keys-ml-1128185583"></a>
### list

```ml
function list(v)
```

Lists all key records ordered by label.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L111)

<a id="function-function-storage-keys-loadprivate-function-loadprivate-v-id-src-storage-keys-ml-526152146"></a>
### loadPrivate

```ml
function loadPrivate(v, id)
```

Decrypts the private scalar for the SSH engine. Only the engine calls this, and it wipes the result after signing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L132)

<a id="function-function-storage-keys-publicline-function-publicline-record-src-storage-keys-ml-612029198"></a>
### publicLine

```ml
function publicLine(record)
```

Renders a key record as an OpenSSH public key line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `record` | `dynamic` | — | The key record. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L184)

<a id="function-function-storage-keys-rekey-function-rekey-v-plan-src-storage-keys-ml-741815178"></a>
### rekey

```ml
function rekey(v, plan)
```

Re-encrypts every private key under new vault key material. Runs inside the password-change transaction; the key file formats stay untouched.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `plan` | `dynamic` | — | The prepared password-change plan. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L146)

<a id="function-function-storage-keys-remove-function-remove-v-id-src-storage-keys-ml-1331242152"></a>
### remove

```ml
function remove(v, id)
```

Deletes a key record.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L200)

<a id="function-function-storage-keys-rename-function-rename-v-id-label-src-storage-keys-ml-35811692"></a>
### rename

```ml
function rename(v, id, label)
```

Renames a stored key. The key material stays encrypted under the same subkey, so only the label changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record identifier. |
| `label` | `dynamic` | — | The new label, already cleaned by the caller. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/keys.ml#L80)
