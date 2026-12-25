# `src/crypto/pem.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.pem`](Package-crypto-pem-2044762148.md)

Reachable from entry: **yes**

## Imports

- `std/encoding/base64.ml` as `base64` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

- [crypto.pem.Block](Type-crypto-pem-block-1495422235.md) — struct
<a id="function-function-crypto-pem-legacyencrypted-function-legacyencrypted-block-src-crypto-pem-ml-1020206370"></a>
### legacyEncrypted

```ml
function legacyEncrypted(block)
```

True when a PEM header carries the legacy OpenSSL encryption marker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `block` | `dynamic` | — | PEM block. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L91)

<a id="function-function-crypto-pem-parse-function-parse-text-src-crypto-pem-ml-590265064"></a>
### parse

```ml
function parse(text)
```

Parses the first PEM block in the text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | PEM text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L48)

<a id="function-function-crypto-pem-render-function-render-label-body-src-crypto-pem-ml-786863197"></a>
### render

```ml
function render(label, body)
```

Renders a PEM block with 64-character base64 lines and LF endings.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `dynamic` | — | PEM label. |
| `body` | `dynamic` | — | Body bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L101)
