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

Report that PKCS#12 import needs the Windows certificate store on this target.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Encoded key container bytes. |
| `password` | `dynamic` | — | Passphrase for the key container. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pfx.ml#L287)

<a id="function-function-crypto-pfx-ispfx-function-ispfx-data-src-crypto-pfx-ml-318728227"></a>
### isPfx

```ml
function isPfx(data)
```

Non-Windows builds refuse PFX.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Encoded key container bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pfx.ml#L280)
