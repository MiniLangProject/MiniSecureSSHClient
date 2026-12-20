# `src/storage/hostkeys.ml`

[Home](README.md) · [Files](Files.md)

Package: [`storage.hostkeys`](Package-storage-hostkeys-1246030134.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `storage/sqlite.ml` as `sqlite` → [src/storage/sqlite.ml](File-src-storage-sqlite-ml-92013215.md)
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

- [storage.hostkeys.HostKeyRecord](Type-storage-hostkeys-hostkeyrecord-441132880.md) — struct
<a id="function-function-storage-hostkeys-list-function-list-v-src-storage-hostkeys-ml-213908727"></a>
### list

```ml
function list(v)
```

Lists all known host keys ordered by endpoint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L88)

<a id="function-function-storage-hostkeys-lookup-function-lookup-v-host-port-src-storage-hostkeys-ml-1731997764"></a>
### lookup

```ml
function lookup(v, host, port)
```

Looks up the fingerprint we already accepted for host:port.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `host` | `dynamic` | — | Target host name or address. |
| `port` | `dynamic` | — | TCP port number. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L38)

<a id="function-function-storage-hostkeys-remember-function-remember-v-host-port-keytype-fingerprint-src-storage-hostkeys-ml-1686939719"></a>
### remember

```ml
function remember(v, host, port, keyType, fingerprint)
```

Remembers a fingerprint after the user confirmed it (trust on first use).

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `host` | `dynamic` | — | Target host name or address. |
| `port` | `dynamic` | — | TCP port number. |
| `keyType` | `dynamic` | — | The key algorithm name. |
| `fingerprint` | `dynamic` | — | The SHA-256 host key fingerprint. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L51)

<a id="function-function-storage-hostkeys-remove-function-remove-v-host-port-src-storage-hostkeys-ml-13296900"></a>
### remove

```ml
function remove(v, host, port)
```

Forgets the stored host key for an endpoint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | The unlocked vault. |
| `host` | `dynamic` | — | Target host name or address. |
| `port` | `dynamic` | — | TCP port number. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/hostkeys.ml#L80)
