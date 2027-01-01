# `src/ssh/keyexport.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.keyexport`](Package-ssh-keyexport-967530482.md)

Reachable from entry: **yes**

## Imports

- `crypto/cngfile.ml` as `cngfile` → [src/crypto/cngfile.ml](File-src-crypto-cngfile-ml-2092990283.md)
- `crypto/der.ml` as `der` → [src/crypto/der.ml](File-src-crypto-der-ml-1978921390.md)
- `crypto/keyformats.ml` as `formats` → [src/crypto/keyformats.ml](File-src-crypto-keyformats-ml-954111876.md)
- `crypto/pem.ml` as `pem` → [src/crypto/pem.ml](File-src-crypto-pem-ml-1631329257.md)
- `ssh/clientkey.ml` as `clientkey` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `ssh/keyfile.ml` as `keyfile` → [src/ssh/keyfile.ml](File-src-ssh-keyfile-ml-1029528877.md)
- `ssh/rsakey.ml` as `rsakey` → [src/ssh/rsakey.ml](File-src-ssh-rsakey-ml-1541376219.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/encoding/base64.ml` as `base64` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/encoding/hex.ml` as `hex` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/encoding/hex.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-keyexport-openssh-function-openssh-key-comment-passphrase-src-ssh-keyexport-ml-886342715"></a>
### openssh

```ml
function openssh(key, comment = "", passphrase = "")
```

Render an OpenSSH private key with optional bcrypt and AES-256-CTR protection. Returns the armored OpenSSH document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Key to export. |
| `comment` | `dynamic` | <code>&#34;&#34;</code> | Comment stored inside the file. |
| `passphrase` | `dynamic` | <code>&#34;&#34;</code> | Encryption passphrase, empty for an unencrypted file. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyexport.ml#L205)

<a id="function-function-ssh-keyexport-pkcs1pem-function-pkcs1pem-key-src-ssh-keyexport-ml-310154106"></a>
### pkcs1Pem

```ml
function pkcs1Pem(key)
```

Renders an RSA key as a PKCS#1 PEM block. Offered for tools that still expect the legacy container.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Key to export. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyexport.ml#L407)

<a id="function-function-ssh-keyexport-pkcs8pem-function-pkcs8pem-key-passphrase-src-ssh-keyexport-ml-455113381"></a>
### pkcs8Pem

```ml
function pkcs8Pem(key, passphrase = "")
```

Renders the key as a PKCS#8 PEM block. With an empty passphrase the block is an unencrypted "PRIVATE KEY"; otherwise it is an "ENCRYPTED PRIVATE KEY" using PBES2 with PBKDF2-HMAC-SHA256 and AES-256-CBC.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Key to export. |
| `passphrase` | `dynamic` | <code>&#34;&#34;</code> | Encryption passphrase, empty for none. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyexport.ml#L387)

<a id="function-function-ssh-keyexport-ppk-function-ppk-key-comment-passphrase-src-ssh-keyexport-ml-616322833"></a>
### ppk

```ml
function ppk(key, comment = "", passphrase = "")
```

Renders the key as a PuTTY PPK version 2 file. An empty passphrase writes an unencrypted file, any other value encrypts the private blob with AES-256-CBC exactly like PuTTY does.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Key to export. |
| `comment` | `dynamic` | <code>&#34;&#34;</code> | Comment shown by PuTTY. |
| `passphrase` | `dynamic` | <code>&#34;&#34;</code> | Encryption passphrase, empty for none. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyexport.ml#L292)

<a id="function-function-ssh-keyexport-ppk3-function-ppk3-key-comment-passphrase-src-ssh-keyexport-ml-248212083"></a>
### ppk3

```ml
function ppk3(key, comment = "", passphrase = "")
```

Export a PuTTY v3 document using Argon2id for password-protected keys. Returns the complete PPK v3 document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | SSH identity to serialize. |
| `comment` | `dynamic` | <code>&#34;&#34;</code> | Comment stored in the authenticated header. |
| `passphrase` | `dynamic` | <code>&#34;&#34;</code> | Password for encryption, empty for an unencrypted file. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyexport.ml#L243)

<a id="function-function-ssh-keyexport-publicline-function-publicline-key-comment-src-ssh-keyexport-ml-865830484"></a>
### publicLine

```ml
function publicLine(key, comment = "")
```

Renders the OpenSSH public key line, e.g. "ssh-rsa AAAA... comment".

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Imported or stored key. |
| `comment` | `dynamic` | <code>&#34;&#34;</code> | Optional comment. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyexport.ml#L167)
