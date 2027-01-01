# `src/ssh/wire.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.wire`](Package-ssh-wire-1134659984.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-wire-bool-function-bool-value-src-ssh-wire-ml-113951798"></a>
### bool

```ml
function bool(value)
```

Encodes a boolean as one SSH byte.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | The value to store or encode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L78)

<a id="function-function-ssh-wire-byte-function-byte-value-src-ssh-wire-ml-1094924454"></a>
### byte

```ml
function byte(value)
```

Encodes a single byte.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | The value to store or encode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L70)

<a id="function-function-ssh-wire-mpint-function-mpint-raw-src-ssh-wire-ml-1757511315"></a>
### mpint

```ml
function mpint(raw)
```

mpint: two's complement, minimal length, positive values only. A leading zero byte is added when the highest bit is set (RFC 4251 section 5).

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — | The raw byte string. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L106)

<a id="function-function-ssh-wire-mpintbytes-function-mpintbytes-r-src-ssh-wire-ml-1928185363"></a>
### mpintBytes

```ml
function mpintBytes(r)
```

Decode a positive mpint into the minimal unsigned big-endian bytes. A zero value becomes an empty byte buffer, matching SSH's integer encoding.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L206)

<a id="function-function-ssh-wire-namelist-function-namelist-names-src-ssh-wire-ml-1920781201"></a>
### nameList

```ml
function nameList(names)
```

Encodes a list of names as a comma-separated name-list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `names` | `dynamic` | — | The names to join. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L99)

<a id="function-function-ssh-wire-readbool-function-readbool-r-src-ssh-wire-ml-274664423"></a>
### readBool

```ml
function readBool(r)
```

Reads a boolean byte.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L169)

<a id="function-function-ssh-wire-readbyte-function-readbyte-r-src-ssh-wire-ml-1578333635"></a>
### readByte

```ml
function readByte(r)
```

Reads one byte and advances the cursor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L143)

<a id="function-function-ssh-wire-reader-function-reader-data-src-ssh-wire-ml-194354389"></a>
### reader

```ml
function reader(data)
```

Creates a wire reader over the given buffer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | The byte payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L120)

- [ssh.wire.Reader](Type-ssh-wire-reader-386686773.md) — struct
<a id="function-function-ssh-wire-readnamelist-function-readnamelist-r-src-ssh-wire-ml-1115980915"></a>
### readNameList

```ml
function readNameList(r)
```

Reads a comma-separated name-list into a list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L191)

<a id="function-function-ssh-wire-readstring-function-readstring-r-src-ssh-wire-ml-607944827"></a>
### readString

```ml
function readString(r)
```

Reads a length-prefixed byte string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L175)

<a id="function-function-ssh-wire-readtext-function-readtext-r-src-ssh-wire-ml-878266915"></a>
### readText

```ml
function readText(r)
```

Reads a length-prefixed UTF-8 string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L183)

<a id="function-function-ssh-wire-readu32-function-readu32-r-src-ssh-wire-ml-2133301795"></a>
### readU32

```ml
function readU32(r)
```

Reads a 32-bit integer and advances the cursor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L152)

<a id="function-function-ssh-wire-remaining-function-remaining-r-src-ssh-wire-ml-1573754107"></a>
### remaining

```ml
function remaining(r)
```

Returns the number of unread bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | The wire reader cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L127)

<a id="function-function-ssh-wire-string-function-string-data-src-ssh-wire-ml-1266356837"></a>
### string

```ml
function string(data)
```

Length-prefixed byte string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | The byte payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L85)

<a id="function-function-ssh-wire-text-function-text-value-src-ssh-wire-ml-8868418"></a>
### text

```ml
function text(value)
```

Encodes a UTF-8 string as an SSH string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | The value to store or encode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L93)

<a id="function-function-ssh-wire-u32-function-u32-value-src-ssh-wire-ml-1431105286"></a>
### u32

```ml
function u32(value)
```

Encodes a 32-bit integer in network byte order.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | The value to store or encode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/wire.ml#L49)
