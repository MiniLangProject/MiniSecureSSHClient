# `src/ssh/clientkey.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.clientkey`](Package-ssh-clientkey-1761290637.md)

Reachable from entry: **yes**

## Imports

- `crypto/keyformats.ml` as `formats` → [src/crypto/keyformats.ml](File-src-crypto-keyformats-ml-954111876.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/ecdsa_p256.ml` as `ecdsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/ecdsa_p256.ml` — external dependency
- `std/encoding/base64.ml` as `base64` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-clientkey-close-function-close-key-src-ssh-clientkey-ml-1347637910"></a>
### close

```ml
function close(key)
```

Wipes the pair's private key and leaves an empty buffer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | The setting name or key material. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L133)

<a id="function-function-ssh-clientkey-fingerprint-function-fingerprint-blob-src-ssh-clientkey-ml-1407596340"></a>
### fingerprint

```ml
function fingerprint(blob)
```

Returns the SHA-256 fingerprint of a public key blob in OpenSSH form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — | The SSH key blob. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L59)

<a id="function-function-ssh-clientkey-generate-function-generate-label-comment-src-ssh-clientkey-ml-1183925817"></a>
### generate

```ml
function generate(label, comment = "")
```

Generates a new ECDSA P-256 key pair with label and comment.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `dynamic` | — | The key label. |
| `comment` | `dynamic` | <code>&#34;&#34;</code> | The public key comment. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L72)

<a id="function-function-ssh-clientkey-generateed-function-generateed-label-comment-src-ssh-clientkey-ml-1133421689"></a>
### generateEd

```ml
function generateEd(label, comment = "")
```

Generate a fresh Ed25519 login identity with a 32-byte random seed. Returns the key pair whose seed must be wiped by the caller.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `dynamic` | — | Local display name for the identity. |
| `comment` | `dynamic` | <code>&#34;&#34;</code> | Optional authorized_keys comment. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L85)

- [ssh.clientkey.KeyPair](Type-ssh-clientkey-keypair-974695508.md) — struct
<a id="function-function-ssh-clientkey-publicpoint-function-publicpoint-blob-src-ssh-clientkey-ml-1688639710"></a>
### publicPoint

```ml
function publicPoint(blob)
```

Extracts the 64-byte P-256 point (X||Y) from a stored public blob. Used by the login path, which has the public half in SQLite and needs the raw point for the SSH request. No private material is involved.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — | The SSH key blob. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/clientkey.ml#L115)
