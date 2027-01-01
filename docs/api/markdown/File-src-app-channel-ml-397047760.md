# `src/app/channel.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.channel`](Package-app-channel-2143961377.md)

Reachable from entry: **yes**

## Imports

- `ssh/metrics.ml` as `metrics` → [src/ssh/metrics.ml](File-src-ssh-metrics-ml-2110431289.md)
- `ssh/session.ml` as `sshsess` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="extern_function-extern-function-app-channel-copy-extern-function-copy-dest-as-ptr-source-as-ptr-count-as-i64-from-kernel32-dll-symbol-rtlmovememory-returns-void-src-app-channel-ml-1649548048"></a>
### _copy

```ml
extern function _copy(dest as ptr, source as ptr, count as i64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dest` | `ptr` | — |  |
| `source` | `ptr` | — |  |
| `count` | `i64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L27)

<a id="function-function-app-channel-error-function-error-message-src-app-channel-ml-652590710"></a>
### _error

```ml
function _error(message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L58)

<a id="function-function-app-channel-readloop-function-readloop-sess-src-app-channel-ml-32427119"></a>
### _readLoop

```ml
function _readLoop(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L88)

<a id="function-function-app-channel-ringtake-function-ringtake-ring-limit-src-app-channel-ml-1467662600"></a>
### _ringTake

```ml
function _ringTake(ring, limit)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ring` | `dynamic` | — |  |
| `limit` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L74)

<a id="function-function-app-channel-ringwrite-function-ringwrite-ring-data-src-app-channel-ml-889420977"></a>
### _ringWrite

```ml
function _ringWrite(ring, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ring` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L62)

<a id="function-function-app-channel-writeloop-function-writeloop-sess-src-app-channel-ml-169483741"></a>
### _writeLoop

```ml
function _writeLoop(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L152)

- [app.channel.ByteRing](Type-app-channel-bytering-520915209.md) — struct
<a id="function-function-app-channel-close-function-close-sess-src-app-channel-ml-840725605"></a>
### close

```ml
function close(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L327)

<a id="function-function-app-channel-consume-function-consume-sess-count-src-app-channel-ml-388821212"></a>
### consume

```ml
function consume(sess, count)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L243)

<a id="function-function-app-channel-dimensions-function-dimensions-sess-src-app-channel-ml-449728165"></a>
### dimensions

```ml
function dimensions(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L289)

<a id="function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739"></a>
### dispose

```ml
function dispose(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L339)

<a id="function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293"></a>
### errorMessage

```ml
function errorMessage(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L278)

<a id="function-function-app-channel-feed-function-feed-sess-autocredit-true-src-app-channel-ml-2052196376"></a>
### feed

```ml
function feed(sess, autoCredit = true)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |
| `autoCredit` | `dynamic` | <code>true</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L233)

<a id="constant-constant-app-channel-feed-bytes-const-feed-bytes-16384-src-app-channel-ml-1557834998"></a>
### FEED_BYTES

```ml
const FEED_BYTES = 16384
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L23)

<a id="function-function-app-channel-hasoutput-function-hasoutput-sess-src-app-channel-ml-1404274231"></a>
### hasOutput

```ml
function hasOutput(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L254)

<a id="function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605"></a>
### isOpen

```ml
function isOpen(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L285)

<a id="function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243"></a>
### pending

```ml
function pending(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L308)

<a id="constant-constant-app-channel-queue-limit-const-queue-limit-1048576-src-app-channel-ml-429551507"></a>
### QUEUE_LIMIT

```ml
const QUEUE_LIMIT = 1048576
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L24)

<a id="function-function-app-channel-readerloop-function-readerloop-sess-src-app-channel-ml-1202974625"></a>
### readerLoop

```ml
function readerLoop(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L113)

<a id="function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101"></a>
### resize

```ml
function resize(sess, columns, rows)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |
| `columns` | `dynamic` | — |  |
| `rows` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L315)

<a id="function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545"></a>
### send

```ml
function send(sess, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L296)

- [app.channel.SshSession](Type-app-channel-sshsession-1973352267.md) — struct
<a id="function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602"></a>
### start

```ml
function start(channel)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `channel` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L200)

<a id="function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999"></a>
### state

```ml
function state(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L271)

<a id="function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877"></a>
### takeEvents

```ml
function takeEvents(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L261)

<a id="function-function-app-channel-writerloop-function-writerloop-sess-src-app-channel-ml-332825141"></a>
### writerLoop

```ml
function writerLoop(sess)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L189)
