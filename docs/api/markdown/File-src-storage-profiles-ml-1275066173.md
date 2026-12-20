# `src/storage/profiles.ml`

[Home](README.md) · [Files](Files.md)

Package: [`storage.profiles`](Package-storage-profiles-385803146.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `storage/sqlite.ml` as `sqlite` → [src/storage/sqlite.ml](File-src-storage-sqlite-ml-92013215.md)
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="function-function-storage-profiles-create-function-create-v-name-host-port-username-authmethod-src-storage-profiles-ml-334298852"></a>
### create

```ml
function create(v, name, host, port, username, authMethod)
```

Inserts a profile and returns its new id.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `name` | `dynamic` | — | The display name. |
| `host` | `dynamic` | — | Target host name or address. |
| `port` | `dynamic` | — | TCP port number. |
| `username` | `dynamic` | — | The login user name. |
| `authMethod` | `dynamic` | — | The authentication method. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L83)

<a id="function-function-storage-profiles-get-function-get-v-id-src-storage-profiles-ml-23159896"></a>
### get

```ml
function get(v, id)
```

Loads one profile by id.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L94)

<a id="function-function-storage-profiles-list-function-list-v-src-storage-profiles-ml-1383120415"></a>
### list

```ml
function list(v)
```

Lists all profiles ordered by name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L111)

- [storage.profiles.Profile](Type-storage-profiles-profile-206288281.md) — struct
<a id="function-function-storage-profiles-remove-function-remove-v-id-src-storage-profiles-ml-874326332"></a>
### remove

```ml
function remove(v, id)
```

Deletes a profile and its stored secrets.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L193)

<a id="function-function-storage-profiles-setauth-function-setauth-v-id-authmethod-keyid-src-storage-profiles-ml-1572350635"></a>
### setAuth

```ml
function setAuth(v, id, authMethod, keyId)
```

Binds the profile to an authentication method. `keyId` is void for password profiles and the ssh_keys id for publickey profiles.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |
| `authMethod` | `dynamic` | — | The authentication method. |
| `keyId` | `dynamic` | — | The key identifier or void. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L168)

<a id="function-function-storage-profiles-setconnectioninfo-function-setconnectioninfo-v-id-connectedat-osid-osname-fingerprint-src-storage-profiles-ml-2028476372"></a>
### setConnectionInfo

```ml
function setConnectionInfo(v, id, connectedAt, osId, osName, fingerprint)
```

Records the metadata learned from a successful connection: when it happened, the server operating system and the host key fingerprint that was verified.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |
| `connectedAt` | `dynamic` | — | Timestamp of the last connection. |
| `osId` | `dynamic` | — | Detected operating system id. |
| `osName` | `dynamic` | — | Detected operating system name. |
| `fingerprint` | `dynamic` | — | The SHA-256 host key fingerprint. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L183)

<a id="function-function-storage-profiles-setsudopolicy-function-setsudopolicy-v-id-mode-allowlist-windowseconds-src-storage-profiles-ml-1895504837"></a>
### setSudoPolicy

```ml
function setSudoPolicy(v, id, mode, allowlist, windowSeconds)
```

Stores the sudo-delegation policy that is edited on the profile page.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |
| `mode` | `dynamic` | — | The sudo mode. |
| `allowlist` | `dynamic` | — | Comma-separated command allowlist. |
| `windowSeconds` | `dynamic` | — | Approval window in seconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L155)

<a id="function-function-storage-profiles-update-function-update-v-profile-src-storage-profiles-ml-1266600832"></a>
### update

```ml
function update(v, profile)
```

Writes all editable profile fields back to the database.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `profile` | `dynamic` | — | The profile record. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L142)
