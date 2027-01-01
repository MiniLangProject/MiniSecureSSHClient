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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `encrypting` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |
| `iv` | `dynamic` | — |  |
| `input` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L334)

<a id="function-function-crypto-cngfile-hmacsha1-function-hmacsha1-key-data-src-crypto-cngfile-ml-1066354570"></a>
### hmacSha1

```ml
function hmacSha1(key, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L326)

<a id="function-function-crypto-cngfile-pbkdf2-function-pbkdf2-hashname-password-salt-iterations-length-src-crypto-cngfile-ml-1286113613"></a>
### pbkdf2

```ml
function pbkdf2(hashName, password, salt, iterations, length)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hashName` | `dynamic` | — |  |
| `password` | `dynamic` | — |  |
| `salt` | `dynamic` | — |  |
| `iterations` | `dynamic` | — |  |
| `length` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L330)

<a id="function-function-crypto-cngfile-rsasignpkcs1-function-rsasignpkcs1-n-e-d-p-q-dp-dq-qinv-digest-hashname-src-crypto-cngfile-ml-1603142781"></a>
### rsaSignPkcs1

```ml
function rsaSignPkcs1(n, e, d, p, q, dp, dq, qinv, digest, hashName)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — |  |
| `e` | `dynamic` | — |  |
| `d` | `dynamic` | — |  |
| `p` | `dynamic` | — |  |
| `q` | `dynamic` | — |  |
| `dp` | `dynamic` | — |  |
| `dq` | `dynamic` | — |  |
| `qinv` | `dynamic` | — |  |
| `digest` | `dynamic` | — |  |
| `hashName` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L338)

<a id="function-function-crypto-cngfile-sha1-function-sha1-data-src-crypto-cngfile-ml-2010923955"></a>
### sha1

```ml
function sha1(data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/cngfile.ml#L322)
