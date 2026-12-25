# `src/crypto/pfx.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.pfx`](Package-crypto-pfx-81287856.md)

Reachable from entry: **yes**

## Imports

- `ssh/rsakey.ml` as `rsakey` → [src/ssh/rsakey.ml](File-src-ssh-rsakey-ml-1541376219.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="function-function-crypto-pfx-importkey-function-importkey-data-password-src-crypto-pfx-ml-1917484184"></a>
### importKey

```ml
function importKey(data, password)
```

Imports the first RSA private key of a PFX container. Returns ["pkcs1", der]; the temporary key container is removed again.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | PFX bytes. |
| `password` | `dynamic` | — | Container password, empty when none. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pfx.ml#L232)

<a id="function-function-crypto-pfx-ispfx-function-ispfx-data-src-crypto-pfx-ml-318728227"></a>
### isPfx

```ml
function isPfx(data)
```

True when the bytes look like a PKCS#12 container.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | File content. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pfx.ml#L138)
