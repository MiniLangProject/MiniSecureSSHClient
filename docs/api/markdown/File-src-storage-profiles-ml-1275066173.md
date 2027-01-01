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

<a id="function-function-storage-profiles-store-function-store-v-id-name-host-port-user-method-keyid-fingerprint-mode-allowlist-seconds-password-src-storage-profiles-ml-1207253550"></a>
### _store

```ml
function _store(v, id, name, host, port, user, method, keyId, fingerprint, mode, allowlist, seconds, password)
```

Persist connection details, authentication choices and delegation settings together.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `id` | `dynamic` | — | Profile identifier, negative to create a new profile. |
| `name` | `dynamic` | — | Profile display name. |
| `host` | `dynamic` | — | SSH server hostname or IP address. |
| `port` | `dynamic` | — | TCP port of the SSH service. |
| `user` | `dynamic` | — | Remote login name. |
| `method` | `dynamic` | — | Authentication method selected for this profile. |
| `keyId` | `dynamic` | — | Identifier of the stored login key, or void without a vault key. |
| `fingerprint` | `dynamic` | — | Fingerprint of the selected agent key, empty for other methods. |
| `mode` | `dynamic` | — | Sudo delegation mode for the saved connection. |
| `allowlist` | `dynamic` | — | Commands permitted by the profile's sudo policy. |
| `seconds` | `dynamic` | — | Sudo confirmation reuse interval in seconds. |
| `password` | `dynamic` | — | Password supplied for the profile update. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L117)

<a id="function-function-storage-profiles-create-function-create-v-name-host-port-username-authmethod-keyid-void-agentfingerprint-src-storage-profiles-ml-2058147839"></a>
### create

```ml
function create(v, name, host, port, username, authMethod, keyId = void, agentFingerprint = "")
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
| `keyId` | `dynamic` | <code>void</code> | Identifier of the stored login key, or void without a vault key. |
| `agentFingerprint` | `dynamic` | <code>&#34;&#34;</code> | Fingerprint of the selected agent key, empty for other methods. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L87)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L165)

<a id="function-function-storage-profiles-list-function-list-v-src-storage-profiles-ml-1383120415"></a>
### list

```ml
function list(v)
```

Lists all profiles ordered by name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L182)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L265)

<a id="function-function-storage-profiles-sametarget-function-sametarget-a-other-src-storage-profiles-ml-1956423776"></a>
### sameTarget

```ml
function sameTarget(a, other)
```

Compare profile ID, host, port and user to determine whether saved credentials still apply.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — | Original server profile. |
| `other` | `dynamic` | — | Candidate profile to compare with the original. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L98)

<a id="function-function-storage-profiles-save-function-save-v-id-name-host-port-user-method-keyid-fingerprint-mode-allowlist-seconds-password-src-storage-profiles-ml-1726368546"></a>
### save

```ml
function save(v, id, name, host, port, user, method, keyId, fingerprint, mode, allowlist, seconds, password)
```

A failed secret write must also roll back changes to the target and policy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `id` | `dynamic` | — | Profile identifier, negative to create a new profile. |
| `name` | `dynamic` | — | Profile display name. |
| `host` | `dynamic` | — | SSH server hostname or IP address. |
| `port` | `dynamic` | — | TCP port of the SSH service. |
| `user` | `dynamic` | — | Remote login name. |
| `method` | `dynamic` | — | Authentication method selected for this profile. |
| `keyId` | `dynamic` | — | Identifier of the stored login key, or void without a vault key. |
| `fingerprint` | `dynamic` | — | Fingerprint of the selected agent key, empty for other methods. |
| `mode` | `dynamic` | — | Sudo delegation mode for the saved connection. |
| `allowlist` | `dynamic` | — | Commands permitted by the profile's sudo policy. |
| `seconds` | `dynamic` | — | Sudo confirmation reuse interval in seconds. |
| `password` | `dynamic` | — | Password supplied for the profile update. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L155)

<a id="function-function-storage-profiles-setauth-function-setauth-v-id-authmethod-keyid-agentfingerprint-src-storage-profiles-ml-25234283"></a>
### setAuth

```ml
function setAuth(v, id, authMethod, keyId, agentFingerprint = "")
```

Binds the profile to an authentication method. `keyId` is void for password profiles and the ssh_keys id for publickey profiles.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `id` | `dynamic` | — | The record or request identifier. |
| `authMethod` | `dynamic` | — | The authentication method. |
| `keyId` | `dynamic` | — | The key identifier or void. |
| `agentFingerprint` | `dynamic` | <code>&#34;&#34;</code> | Fingerprint of the selected agent key, empty for other methods. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L240)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L255)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L226)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L213)
