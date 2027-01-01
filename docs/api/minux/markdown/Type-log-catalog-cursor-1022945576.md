# `log.catalog.Cursor`

[Home](README.md) · [Source file](File-src-log-catalog-ml-1455983475.md)

<a id="struct-struct-log-catalog-cursor-struct-cursor-src-log-catalog-ml-831077140"></a>
## Cursor

```ml
struct Cursor
```

A position in the encrypted file plus an optional byte position within one large legacy entry. Never keep a decrypted page in the history.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L35)

## Members

<a id="field-field-log-catalog-cursor-offset-offset-src-log-catalog-ml-2083452676"></a>
### offset

```ml
offset
```

Byte position of the next encrypted frame to read.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L37)

<a id="field-field-log-catalog-cursor-skip-skip-src-log-catalog-ml-1114617536"></a>
### skip

```ml
skip
```

Bytes of an oversized entry already displayed on earlier pages.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L39)
