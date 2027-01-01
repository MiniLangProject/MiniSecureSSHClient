# `src/ssh/hostkey.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.hostkey`](Package-ssh-hostkey-82764622.md)

Reachable from entry: **yes**

## Imports

- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/ecdsa_p256.ml` as `ecdsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/ecdsa_p256.ml` — external dependency
- `std/crypto/ed25519.ml` as `ed25519` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/ed25519.ml` — external dependency
- `std/crypto/rsa.ml` as `rsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/rsa.ml` — external dependency
- `std/encoding/base64.ml` as `base64` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-hostkey-describe-function-describe-blob-src-ssh-hostkey-ml-238493490"></a>
### describe

```ml
function describe(blob)
```

Parses a host key blob into algorithm, blob and fingerprint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — | The SSH key blob. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/hostkey.ml#L75)

- [ssh.hostkey.HostKey](Type-ssh-hostkey-hostkey-1539078585.md) — struct
<a id="function-function-ssh-hostkey-verify-function-verify-keyblob-signatureblob-data-src-ssh-hostkey-ml-1048210820"></a>
### verify

```ml
function verify(keyBlob, signatureBlob, data)
```

Verifies a signature over `data` with the public key in `keyBlob`.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `keyBlob` | `dynamic` | — | The host key blob. |
| `signatureBlob` | `dynamic` | — | The signature blob from the server. |
| `data` | `dynamic` | — | The byte payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/hostkey.ml#L153)
