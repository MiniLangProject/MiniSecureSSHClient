# `src/crypto/cngfile.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.cngfile`](Package-crypto-cngfile-548786062.md)

Reachable from entry: **yes**

## Declarations

<a id="function-function-crypto-cngfile-unsupported-function-unsupported-src-crypto-cngfile-ml-22569471"></a>
### _unsupported

```ml
function _unsupported()
```

Non-Windows builds keep the module importable but refuse the file formats.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L318)

<a id="function-function-crypto-cngfile-aescbc-function-aescbc-encrypting-key-iv-input-src-crypto-cngfile-ml-1667159782"></a>
### aesCbc

```ml
function aesCbc(encrypting, key, iv, input)
```

Report that CNG file encryption is unavailable on this platform.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `encrypting` | `dynamic` | — | True for encryption and false for decryption. |
| `key` | `dynamic` | — | AES key bytes for the file operation. |
| `iv` | `dynamic` | — | Initialization vector for the cipher. |
| `input` | `dynamic` | — | Input block sequence. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L350)

<a id="function-function-crypto-cngfile-hmacsha1-function-hmacsha1-key-data-src-crypto-cngfile-ml-1066354570"></a>
### hmacSha1

```ml
function hmacSha1(key, data)
```

Report that the CNG file authentication provider is unavailable on this target.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Authentication key bytes. |
| `data` | `dynamic` | — | Bytes supplied to the file hash operation. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L331)

<a id="function-function-crypto-cngfile-pbkdf2-function-pbkdf2-hashname-password-salt-iterations-length-src-crypto-cngfile-ml-1286113613"></a>
### pbkdf2

```ml
function pbkdf2(hashName, password, salt, iterations, length)
```

Reject CNG password derivation on targets without the Windows provider.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hashName` | `dynamic` | — | Digest algorithm requested by the caller. |
| `password` | `dynamic` | — | Password bytes for the key file. |
| `salt` | `dynamic` | — | Salt bytes stored with the encrypted key. |
| `iterations` | `dynamic` | — | Requested derivation round count. |
| `length` | `dynamic` | — | Requested output length in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L341)

<a id="function-function-crypto-cngfile-rsasignpkcs1-function-rsasignpkcs1-n-e-d-p-q-dp-dq-qinv-digest-hashname-src-crypto-cngfile-ml-1603142781"></a>
### rsaSignPkcs1

```ml
function rsaSignPkcs1(n, e, d, p, q, dp, dq, qinv, digest, hashName)
```

Return the provider error for a CNG signing request outside Windows.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — | RSA modulus. |
| `e` | `dynamic` | — | Public exponent. |
| `d` | `dynamic` | — | Private exponent. |
| `p` | `dynamic` | — | First RSA prime factor. |
| `q` | `dynamic` | — | Second RSA prime factor. |
| `dp` | `dynamic` | — | Reduced exponent for the first prime. |
| `dq` | `dynamic` | — | Reduced exponent for the second prime. |
| `qinv` | `dynamic` | — | CRT coefficient for the second prime. |
| `digest` | `dynamic` | — | Precomputed message digest. |
| `hashName` | `dynamic` | — | Digest algorithm requested by the caller. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L365)

<a id="function-function-crypto-cngfile-sha1-function-sha1-data-src-crypto-cngfile-ml-2010923955"></a>
### sha1

```ml
function sha1(data)
```

Report that the CNG file hash provider is unavailable on this target.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Bytes supplied to the file hash operation. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L324)
