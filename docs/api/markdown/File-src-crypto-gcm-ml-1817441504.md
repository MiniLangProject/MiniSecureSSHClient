# `src/crypto/gcm.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.gcm`](Package-crypto-gcm-251591315.md)

Reachable from entry: **yes**

## Imports

- `std/crypto/aes_gcm.ml` as `native` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/aes_gcm.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency

## Declarations

<a id="global-global-crypto-gcm-lock-lock-src-crypto-gcm-ml-1648063875"></a>
### _lock

```ml
_lock
```

Serializes access to the shared authenticated encryption backend.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/gcm.ml#L20)

<a id="function-function-crypto-gcm-open-function-open-key-nonce-sealed-aad-taglength-src-crypto-gcm-ml-360975787"></a>
### open

```ml
function open(key, nonce, sealed, aad, tagLength)
```

Authenticate the sealed bytes and return the recovered plaintext on success.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Symmetric key for this protected value. |
| `nonce` | `dynamic` | — | Nonce associated with this ciphertext. |
| `sealed` | `dynamic` | — | Ciphertext and accompanying authentication tag. |
| `aad` | `dynamic` | — | Additional data authenticated with the payload. |
| `tagLength` | `dynamic` | — | Authentication tag length in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/gcm.ml#L42)

<a id="function-function-crypto-gcm-seal-function-seal-key-nonce-plaintext-aad-taglength-src-crypto-gcm-ml-1133794492"></a>
### seal

```ml
function seal(key, nonce, plaintext, aad, tagLength)
```

Seal plaintext with associated data and append the authentication tag.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Symmetric key for this protected value. |
| `nonce` | `dynamic` | — | Nonce associated with this ciphertext. |
| `plaintext` | `dynamic` | — | Plaintext bytes to protect. |
| `aad` | `dynamic` | — | Additional data authenticated with the payload. |
| `tagLength` | `dynamic` | — | Authentication tag length in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/gcm.ml#L28)
