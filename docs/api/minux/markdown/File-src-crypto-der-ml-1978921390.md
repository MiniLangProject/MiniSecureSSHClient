# `src/crypto/der.ml`

[Home](README.md) · [Files](Files.md)

Package: [`crypto.der`](Package-crypto-der-452570829.md)

Reachable from entry: **yes**

## Imports

- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-crypto-der-bitstring-function-bitstring-r-src-crypto-der-ml-1301422751"></a>
### bitString

```ml
function bitString(r)
```

Reads a BIT STRING and returns its bytes. Unused bits are rejected.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L161)

<a id="function-function-crypto-der-context-function-context-r-number-src-crypto-der-ml-2045708410"></a>
### context

```ml
function context(r, number)
```

Reads a context-specific tag. Returns [constructed, content].

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |
| `number` | `dynamic` | — | Context tag number (0-30). |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L181)

<a id="function-function-crypto-der-expect-function-expect-r-tag-src-crypto-der-ml-691760249"></a>
### expect

```ml
function expect(r, tag)
```

Reads the next TLV and requires the given tag.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |
| `tag` | `dynamic` | — | Expected tag byte. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L121)

<a id="function-function-crypto-der-integer-function-integer-r-src-crypto-der-ml-1835869575"></a>
### integer

```ml
function integer(r)
```

Reads an unsigned INTEGER as minimal big-endian bytes. A leading zero that only clears the sign bit is removed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L139)

<a id="function-function-crypto-der-nullvalue-function-nullvalue-r-src-crypto-der-ml-1012478403"></a>
### nullValue

```ml
function nullValue(r)
```

Skips a NULL value.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L171)

<a id="function-function-crypto-der-octetstring-function-octetstring-r-src-crypto-der-ml-1199664899"></a>
### octetString

```ml
function octetString(r)
```

Reads an OCTET STRING.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L155)

<a id="function-function-crypto-der-oid-function-oid-r-src-crypto-der-ml-987017355"></a>
### oid

```ml
function oid(r)
```

Reads an OBJECT IDENTIFIER as dotted decimal text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L206)

<a id="function-function-crypto-der-oidencode-function-oidencode-text-src-crypto-der-ml-100926310"></a>
### oidEncode

```ml
function oidEncode(text)
```

Encodes an OBJECT IDENTIFIER from dotted decimal text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Dotted decimal OID. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L355)

<a id="function-function-crypto-der-peektag-function-peektag-r-src-crypto-der-ml-678666089"></a>
### peekTag

```ml
function peekTag(r)
```

Returns the tag of the next TLV without consuming it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L113)

<a id="function-function-crypto-der-read-function-read-r-src-crypto-der-ml-1195609211"></a>
### read

```ml
function read(r)
```

Reads the next TLV as [tag, content] and advances the cursor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L101)

<a id="function-function-crypto-der-reader-function-reader-data-src-crypto-der-ml-1791886163"></a>
### reader

```ml
function reader(data)
```

Wraps a DER buffer in a reader.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | DER bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L59)

- [crypto.der.Reader](Type-crypto-der-reader-556179058.md) — struct
<a id="function-function-crypto-der-remaining-function-remaining-r-src-crypto-der-ml-1523447475"></a>
### remaining

```ml
function remaining(r)
```

Remaining unread bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L66)

<a id="function-function-crypto-der-sequence-function-sequence-r-src-crypto-der-ml-1900386435"></a>
### sequence

```ml
function sequence(r)
```

Reads a SEQUENCE and returns a reader over its content.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | DER reader. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L130)

<a id="function-function-crypto-der-writebitstring-function-writebitstring-raw-src-crypto-der-ml-818709723"></a>
### writeBitString

```ml
function writeBitString(raw)
```

Encodes a BIT STRING with no unused bits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — | Payload bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L369)

<a id="function-function-crypto-der-writecontext-function-writecontext-number-content-src-crypto-der-ml-132958879"></a>
### writeContext

```ml
function writeContext(number, content)
```

Encodes a context-specific constructed tag, e.g. [0] EXPLICIT.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `number` | `dynamic` | — | Tag number. |
| `content` | `dynamic` | — | Content bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L376)

<a id="function-function-crypto-der-writecontextprimitive-function-writecontextprimitive-number-content-src-crypto-der-ml-1774341961"></a>
### writeContextPrimitive

```ml
function writeContextPrimitive(number, content)
```

Encodes a context-specific primitive tag, e.g. [0] IMPLICIT.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `number` | `dynamic` | — | Tag number. |
| `content` | `dynamic` | — | Content bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L384)

<a id="function-function-crypto-der-writeinteger-function-writeinteger-raw-src-crypto-der-ml-289260987"></a>
### writeInteger

```ml
function writeInteger(raw)
```

Encodes an unsigned INTEGER from minimal big-endian bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — | Unsigned value. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L330)

<a id="function-function-crypto-der-writenull-function-writenull-src-crypto-der-ml-1468740935"></a>
### writeNull

```ml
function writeNull()
```

Encodes a NULL.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L349)

<a id="function-function-crypto-der-writeoctetstring-function-writeoctetstring-raw-src-crypto-der-ml-1439165519"></a>
### writeOctetString

```ml
function writeOctetString(raw)
```

Encodes an OCTET STRING.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — | Payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L344)

<a id="function-function-crypto-der-writesequence-function-writesequence-content-src-crypto-der-ml-260902406"></a>
### writeSequence

```ml
function writeSequence(content)
```

Encodes a SEQUENCE.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `content` | `dynamic` | — | Content bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L324)

<a id="function-function-crypto-der-writetlv-function-writetlv-tag-content-src-crypto-der-ml-1218438128"></a>
### writeTlv

```ml
function writeTlv(tag, content)
```

Encodes one TLV.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tag` | `dynamic` | — | DER tag byte. |
| `content` | `dynamic` | — | Content bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/crypto/der.ml#L316)
