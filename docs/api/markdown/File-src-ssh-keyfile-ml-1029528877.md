# `src/ssh/keyfile.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.keyfile`](Package-ssh-keyfile-298189298.md)

Reachable from entry: **yes**

## Imports

- `crypto/keyformats.ml` as `formats` → [src/crypto/keyformats.ml](File-src-crypto-keyformats-ml-954111876.md)
- `ssh/clientkey.ml` as `clientkey` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/ecdsa_p256.ml` as `ecdsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/ecdsa_p256.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-keyfile-cleanlabel-function-cleanlabel-text-src-ssh-keyfile-ml-1748392730"></a>
### cleanLabel

```ml
function cleanLabel(text)
```

Normalizes a user-visible label: trims, drops control characters, collapses runs of blanks and limits the result to 80 characters.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Raw label or comment. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L158)

<a id="function-function-ssh-keyfile-close-function-close-key-src-ssh-keyfile-ml-315843926"></a>
### close

```ml
function close(key)
```

Wipes private material of an imported key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Imported key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L146)

<a id="function-function-ssh-keyfile-ecdsakey-function-ecdsakey-label-rawscalar-blob-comment-format-src-ssh-keyfile-ml-444997522"></a>
### ecdsaKey

```ml
function ecdsaKey(label, rawScalar, blob, comment, format)
```

Builds the KeyData for an ECDSA P-256 key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `dynamic` | — | Suggested label. |
| `rawScalar` | `dynamic` | — | Big-endian private scalar. |
| `blob` | `dynamic` | — | OpenSSH public key blob. |
| `comment` | `dynamic` | — | Key comment. |
| `format` | `dynamic` | — | Source format name. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L103)

<a id="function-function-ssh-keyfile-ecpublicparts-function-ecpublicparts-blob-src-ssh-keyfile-ml-1840795480"></a>
### ecPublicParts

```ml
function ecPublicParts(blob)
```

Splits an OpenSSH ECDSA public blob into curve name, point and blob.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — | OpenSSH public key blob. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L81)

<a id="function-function-ssh-keyfile-edkey-function-edkey-label-seed-blob-format-src-ssh-keyfile-ml-78297114"></a>
### edKey

```ml
function edKey(label, seed, blob, format)
```

Build an Ed25519 key only if the seed reproduces the advertised public blob. Returns a validated Ed25519 identity.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `dynamic` | — | Clean display label from the key file. |
| `seed` | `dynamic` | — | Raw private seed, transferred to the result on success. |
| `blob` | `dynamic` | — | Advertised SSH public key blob. |
| `format` | `dynamic` | — | Container name for the import result. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L135)

<a id="constant-constant-ssh-keyfile-err-encryption-const-err-encryption-4905-src-ssh-keyfile-ml-1349194376"></a>
### ERR_ENCRYPTION

```ml
const ERR_ENCRYPTION = 4905
```

The encryption variant needs a primitive this build does not provide.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L31)

<a id="constant-constant-ssh-keyfile-err-format-const-err-format-4903-src-ssh-keyfile-ml-532573250"></a>
### ERR_FORMAT

```ml
const ERR_FORMAT = 4903
```

File format could not be recognized.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L23)

<a id="constant-constant-ssh-keyfile-err-key-type-const-err-key-type-4907-src-ssh-keyfile-ml-2115069340"></a>
### ERR_KEY_TYPE

```ml
const ERR_KEY_TYPE = 4907
```

The key type cannot be used for SSH login by this build.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L35)

<a id="constant-constant-ssh-keyfile-err-malformed-const-err-malformed-4904-src-ssh-keyfile-ml-753445269"></a>
### ERR_MALFORMED

```ml
const ERR_MALFORMED = 4904
```

File is structurally invalid or truncated.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L25)

<a id="constant-constant-ssh-keyfile-err-not-exportable-const-err-not-exportable-4906-src-ssh-keyfile-ml-1411693997"></a>
### ERR_NOT_EXPORTABLE

```ml
const ERR_NOT_EXPORTABLE = 4906
```

The container has no exportable private key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L33)

<a id="constant-constant-ssh-keyfile-err-passphrase-required-const-err-passphrase-required-4901-src-ssh-keyfile-ml-1596212672"></a>
### ERR_PASSPHRASE_REQUIRED

```ml
const ERR_PASSPHRASE_REQUIRED = 4901
```

The passphrase is required before the key can be read.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L27)

<a id="constant-constant-ssh-keyfile-err-passphrase-wrong-const-err-passphrase-wrong-4902-src-ssh-keyfile-ml-487284645"></a>
### ERR_PASSPHRASE_WRONG

```ml
const ERR_PASSPHRASE_WRONG = 4902
```

The passphrase did not decrypt the key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L29)

<a id="constant-constant-ssh-keyfile-err-too-large-const-err-too-large-4908-src-ssh-keyfile-ml-1553549845"></a>
### ERR_TOO_LARGE

```ml
const ERR_TOO_LARGE = 4908
```

The file is larger than the importer accepts.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L37)

- [ssh.keyfile.KeyData](Type-ssh-keyfile-keydata-1575969019.md) — struct
<a id="function-function-ssh-keyfile-scalar-function-scalar-raw-src-ssh-keyfile-ml-1385207283"></a>
### scalar

```ml
function scalar(raw)
```

Left-pads a P-256 scalar to 32 bytes and rejects a zero value.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — | Big-endian scalar. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyfile.ml#L64)
