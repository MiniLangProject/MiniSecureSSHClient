# `src/crypto/keyformats.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.keyformats`](Package-crypto-keyformats-2059243527.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/aes_ctr.ml` as `ctr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/aes_ctr.ml` — external dependency

## Declarations

<a id="function-function-crypto-keyformats-opensshctr-function-opensshctr-passphrase-salt-rounds-input-src-crypto-keyformats-ml-2053828808"></a>
### openSshCtr

```ml
function openSshCtr(passphrase, salt, rounds, input)
```

Transform an OpenSSH private section with bcrypt_pbkdf and AES-256-CTR. Returns the transformed section of the same length.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `passphrase` | `dynamic` | — | Key file password. |
| `salt` | `dynamic` | — | Binary bcrypt salt. |
| `rounds` | `dynamic` | — | Bounded iteration count from the KDF options. |
| `input` | `dynamic` | — | Padded plaintext or ciphertext. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/keyformats.ml#L67)

<a id="function-function-crypto-keyformats-ppkcbc-function-ppkcbc-material-input-encrypting-src-crypto-keyformats-ml-914848039"></a>
### ppkCbc

```ml
function ppkCbc(material, input, encrypting)
```

Apply PuTTY AES-256-CBC to a block-aligned private section. Returns the encrypted or decrypted private section.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `material` | `dynamic` | — | The 80-byte Argon2 output. |
| `input` | `dynamic` | — | Complete private section including PuTTY padding. |
| `encrypting` | `dynamic` | — | True for export and false for import. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/keyformats.ml#L116)

<a id="function-function-crypto-keyformats-ppkmaterial-function-ppkmaterial-passphrase-salt-memory-passes-lanes-variant-src-crypto-keyformats-ml-422574151"></a>
### ppkMaterial

```ml
function ppkMaterial(passphrase, salt, memory, passes, lanes, variant)
```

Derive the PuTTY v3 encryption key, IV and MAC key as a single buffer. Returns the 80 bytes of key material to wipe after use.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `passphrase` | `dynamic` | — | Key file password. |
| `salt` | `dynamic` | — | Binary Argon2 salt. |
| `memory` | `dynamic` | — | Working memory in KiB. |
| `passes` | `dynamic` | — | Number of passes over the working memory. |
| `lanes` | `dynamic` | — | Parallelism encoded by PuTTY. |
| `variant` | `dynamic` | — | Argon2 variant name from the file. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/keyformats.ml#L94)

<a id="function-function-crypto-keyformats-publiced-function-publiced-seed-src-crypto-keyformats-ml-857097072"></a>
### publicEd

```ml
function publicEd(seed)
```

Derive a public Ed25519 point from a stored seed with Monocypher. Returns the compressed public point.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `seed` | `dynamic` | — | Raw 32-byte private seed. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/keyformats.ml#L43)

<a id="function-function-crypto-keyformats-signed-function-signed-seed-message-src-crypto-keyformats-ml-329915875"></a>
### signEd

```ml
function signEd(seed, message)
```

Sign an SSH authentication transcript with the native Ed25519 provider. Returns a detached 64-byte signature.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `seed` | `dynamic` | — | Raw 32-byte private seed. |
| `message` | `dynamic` | — | Session-bound authentication data. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/keyformats.ml#L54)
