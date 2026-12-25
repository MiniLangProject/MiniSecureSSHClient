# `src/crypto/cngfile.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.cngfile`](Package-crypto-cngfile-548786062.md)

Reachable from entry: **yes**

## Imports

- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency

## Declarations

<a id="function-function-crypto-cngfile-aescbc-function-aescbc-encrypting-key-iv-input-src-crypto-cngfile-ml-1667159782"></a>
### aesCbc

```ml
function aesCbc(encrypting, key, iv, input)
```

AES-CBC without padding. The caller applies and removes PKCS#7 padding, so the exact byte count on the wire stays under its control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `encrypting` | `dynamic` | — | True to encrypt, false to decrypt. |
| `key` | `dynamic` | — | 16, 24 or 32 byte AES key. |
| `iv` | `dynamic` | — | 16 byte initialization vector. |
| `input` | `dynamic` | — | Whole AES blocks. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L175)

<a id="function-function-crypto-cngfile-hmacsha1-function-hmacsha1-key-data-src-crypto-cngfile-ml-1066354570"></a>
### hmacSha1

```ml
function hmacSha1(key, data)
```

HMAC-SHA-1 of the input. Used only by the PuTTY PPK v2 file format.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | HMAC key. |
| `data` | `dynamic` | — | Bytes to authenticate. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L125)

<a id="function-function-crypto-cngfile-pbkdf2-function-pbkdf2-hashname-password-salt-iterations-length-src-crypto-cngfile-ml-1286113613"></a>
### pbkdf2

```ml
function pbkdf2(hashName, password, salt, iterations, length)
```

PBKDF2 for the PKCS#8 PBES2 key derivation. The hash name is SHA1, SHA256, SHA384 or SHA512.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hashName` | `dynamic` | — | Name of the HMAC hash. |
| `password` | `dynamic` | — | Password bytes. |
| `salt` | `dynamic` | — | Salt bytes. |
| `iterations` | `dynamic` | — | Iteration count. |
| `length` | `dynamic` | — | Requested output length in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L144)

<a id="function-function-crypto-cngfile-rsasignpkcs1-function-rsasignpkcs1-n-e-d-p-q-dp-dq-qinv-digest-hashname-src-crypto-cngfile-ml-1603142781"></a>
### rsaSignPkcs1

```ml
function rsaSignPkcs1(n, e, d, p, q, dp, dq, qinv, digest, hashName)
```

Sign a digest with an RSA PKCS#1 v1.5 key through CNG. The private key exists only as the imported CNG key object; no portable modular exponentiation runs on it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — | Modulus, big-endian. |
| `e` | `dynamic` | — | Public exponent, big-endian. |
| `d` | `dynamic` | — | Private exponent, big-endian. |
| `p` | `dynamic` | — | First prime, big-endian. |
| `q` | `dynamic` | — | Second prime, big-endian. |
| `dp` | `dynamic` | — | d mod (p-1), big-endian. |
| `dq` | `dynamic` | — | d mod (q-1), big-endian. |
| `qinv` | `dynamic` | — | q^-1 mod p, big-endian. |
| `digest` | `dynamic` | — | Digest to sign. |
| `hashName` | `dynamic` | — | SHA256 or SHA512. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L241)

<a id="function-function-crypto-cngfile-sha1-function-sha1-data-src-crypto-cngfile-ml-2010923955"></a>
### sha1

```ml
function sha1(data)
```

SHA-1 of the input. Used only by the PuTTY PPK v2 file format.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Bytes to hash. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L111)
