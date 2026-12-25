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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/gcm.ml#L19)

<a id="function-function-crypto-gcm-open-function-open-key-nonce-sealed-aad-taglength-src-crypto-gcm-ml-360975787"></a>
### open

```ml
function open(key, nonce, sealed, aad, tagLength)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — |  |
| `nonce` | `dynamic` | — |  |
| `sealed` | `dynamic` | — |  |
| `aad` | `dynamic` | — |  |
| `tagLength` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/gcm.ml#L29)

<a id="function-function-crypto-gcm-seal-function-seal-key-nonce-plaintext-aad-taglength-src-crypto-gcm-ml-1133794492"></a>
### seal

```ml
function seal(key, nonce, plaintext, aad, tagLength)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — |  |
| `nonce` | `dynamic` | — |  |
| `plaintext` | `dynamic` | — |  |
| `aad` | `dynamic` | — |  |
| `tagLength` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/gcm.ml#L21)
