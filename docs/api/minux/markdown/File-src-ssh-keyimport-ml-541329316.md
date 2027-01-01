# `src/ssh/keyimport.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.keyimport`](Package-ssh-keyimport-504626121.md)

Reachable from entry: **yes**

## Imports

- `crypto/cngfile.ml` as `cngfile` → [src/crypto/cngfile.ml](File-src-crypto-cngfile-ml-2092990283.md)
- `crypto/der.ml` as `der` → [src/crypto/der.ml](File-src-crypto-der-ml-1978921390.md)
- `crypto/keyformats.ml` as `formats` → [src/crypto/keyformats.ml](File-src-crypto-keyformats-ml-954111876.md)
- `crypto/pem.ml` as `pem` → [src/crypto/pem.ml](File-src-crypto-pem-ml-1631329257.md)
- `crypto/pfx.ml` as `pfx` → [src/crypto/pfx.ml](File-src-crypto-pfx-ml-764567697.md)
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

<a id="function-function-ssh-keyimport-detect-function-detect-data-src-ssh-keyimport-ml-1557056343"></a>
### detect

```ml
function detect(data)
```

Detects the container format of a key file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | File content. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyimport.ml#L617)

<a id="function-function-ssh-keyimport-parse-function-parse-data-passphrase-src-ssh-keyimport-ml-1680907266"></a>
### parse

```ml
function parse(data, passphrase = "")
```

Parses a key file into KeyData. The passphrase may be empty for unencrypted files; encrypted files return ERR_PASSPHRASE_REQUIRED.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | File content. |
| `passphrase` | `dynamic` | <code>&#34;&#34;</code> | Passphrase, empty when none. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/keyimport.ml#L632)
