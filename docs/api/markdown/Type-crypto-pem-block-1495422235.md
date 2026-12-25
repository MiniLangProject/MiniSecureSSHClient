# `crypto.pem.Block`

[Home](README.md) · [Source file](File-src-crypto-pem-ml-1631329257.md)

<a id="struct-struct-crypto-pem-block-struct-block-src-crypto-pem-ml-1184808330"></a>
## Block

```ml
struct Block
```

One PEM block.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L23)

## Members

<a id="field-field-crypto-pem-block-body-body-src-crypto-pem-ml-629942145"></a>
### body

```ml
body
```

Decoded body bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L29)

<a id="field-field-crypto-pem-block-headers-headers-src-crypto-pem-ml-878663249"></a>
### headers

```ml
headers
```

Header pairs as [name, value].


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L27)

<a id="field-field-crypto-pem-block-label-label-src-crypto-pem-ml-2060305169"></a>
### label

```ml
label
```

Label between BEGIN and END, e.g. "PRIVATE KEY".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/pem.ml#L25)
