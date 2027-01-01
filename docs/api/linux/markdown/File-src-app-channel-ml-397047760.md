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

<a id="extern_function-extern-function-app-channel-copy-extern-function-copy-dest-as-ptr-source-as-ptr-count-as-i64-from-libc-so-6-symbol-memmove-returns-ptr-src-app-channel-ml-1914866948"></a>
### _copy

```ml
extern function _copy(dest as ptr, source as ptr, count as i64) from "libc.so.6" symbol "memmove" returns ptr
```

Copy a possibly overlapping span of bytes with the Linux C library.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dest` | `ptr` | — | Destination address with room for the requested byte count. |
| `source` | `ptr` | — | Address of the first byte to copy. |
| `count` | `i64` | — | Number of bytes to copy. |


**Returns:** The destination address.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L40)

<a id="function-function-app-channel-error-function-error-message-src-app-channel-ml-652590710"></a>
### _error

```ml
function _error(message)
```

Build a session error with the channel subsystem prefix.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic describing the failure. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L96)

<a id="function-function-app-channel-readloop-function-readloop-sess-src-app-channel-ml-32427119"></a>
### _readLoop

```ml
function _readLoop(sess)
```

Receive channel events and buffer terminal data until the peer closes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L134)

<a id="function-function-app-channel-ringtake-function-ringtake-ring-limit-src-app-channel-ml-1467662600"></a>
### _ringTake

```ml
function _ringTake(ring, limit)
```

Remove up to the requested byte count in FIFO order.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ring` | `dynamic` | — | Circular queue whose read or write cursor will advance. |
| `limit` | `dynamic` | — | Maximum bytes to remove from the ring. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L118)

<a id="function-function-app-channel-ringwrite-function-ringwrite-ring-data-src-app-channel-ml-889420977"></a>
### _ringWrite

```ml
function _ringWrite(ring, data)
```

Append the entire byte slice or return false without modifying the queue.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ring` | `dynamic` | — | Circular queue whose read or write cursor will advance. |
| `data` | `dynamic` | — | Bytes to append as a single unit. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L103)

<a id="function-function-app-channel-writeloop-function-writeloop-sess-src-app-channel-ml-169483741"></a>
### _writeLoop

```ml
function _writeLoop(sess)
```

Drain pending input, resize requests and receive credits on the transport.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L202)

- [app.channel.ByteRing](Type-app-channel-bytering-520915209.md) — struct
<a id="function-function-app-channel-close-function-close-sess-src-app-channel-ml-840725605"></a>
### close

```ml
function close(sess)
```

Request shutdown, interrupt transport I/O and wake the writer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L410)

<a id="function-function-app-channel-consume-function-consume-sess-count-src-app-channel-ml-388821212"></a>
### consume

```ml
function consume(sess, count)
```

Schedule a receive window adjustment after processing buffered bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |
| `count` | `dynamic` | — | Number of bytes consumed by the application. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L303)

<a id="function-function-app-channel-dimensions-function-dimensions-sess-src-app-channel-ml-449728165"></a>
### dimensions

```ml
function dimensions(sess)
```

Return the requested column and row counts as a pair.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L361)

<a id="function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739"></a>
### dispose

```ml
function dispose(sess)
```

Request closure and release the reader thread handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L424)

<a id="function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293"></a>
### errorMessage

```ml
function errorMessage(sess)
```

Return the last worker diagnostic or an empty string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L346)

<a id="function-function-app-channel-feed-function-feed-sess-autocredit-true-src-app-channel-ml-2052196376"></a>
### feed

```ml
function feed(sess, autoCredit = true)
```

Drain a batch of server output and optionally restore receive credit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |
| `autoCredit` | `dynamic` | <code>true</code> | Whether to replenish the channel receive window automatically. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L290)

<a id="constant-constant-app-channel-feed-bytes-const-feed-bytes-16384-src-app-channel-ml-1557834998"></a>
### FEED_BYTES

```ml
const FEED_BYTES = 16384
```

Maximum bytes delivered to the terminal in one feed call.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L24)

<a id="function-function-app-channel-hasoutput-function-hasoutput-sess-src-app-channel-ml-1404274231"></a>
### hasOutput

```ml
function hasOutput(sess)
```

Check whether the terminal has unread server output.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L316)

<a id="function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605"></a>
### isOpen

```ml
function isOpen(sess)
```

Test whether the tab still accepts terminal input.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L355)

<a id="function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243"></a>
### pending

```ml
function pending(sess)
```

Count unsent bytes in both the local queue and the SSH channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L385)

<a id="constant-constant-app-channel-queue-limit-const-queue-limit-1048576-src-app-channel-ml-429551507"></a>
### QUEUE_LIMIT

```ml
const QUEUE_LIMIT = 1048576
```

Capacity in bytes of the outgoing terminal queue.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L26)

<a id="function-function-app-channel-readerloop-function-readerloop-sess-src-app-channel-ml-1202974625"></a>
### readerLoop

```ml
function readerLoop(sess)
```

Run the receive worker and report termination to the tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L161)

<a id="function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101"></a>
### resize

```ml
function resize(sess, columns, rows)
```

Coalesce a terminal size change for the send worker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |
| `columns` | `dynamic` | — | New terminal width in cells. |
| `rows` | `dynamic` | — | New terminal height in cells. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L396)

<a id="function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545"></a>
### send

```ml
function send(sess, data)
```

Enqueue terminal input and return the number of bytes accepted.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |
| `data` | `dynamic` | — | UTF-8 input or raw terminal bytes for the remote shell. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L371)

- [app.channel.SshSession](Type-app-channel-sshsession-1973352267.md) — struct
<a id="function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602"></a>
### start

```ml
function start(channel)
```

Wrap an open SSH channel in bounded queues and start both workers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `channel` | `dynamic` | — | Open SSH session channel to manage. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L254)

<a id="function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999"></a>
### state

```ml
function state(sess)
```

Read the synchronized lifecycle state, treating an absent session as closed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L337)

<a id="function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877"></a>
### takeEvents

```ml
function takeEvents(sess)
```

Return the queued status events and clear the session event list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L325)

<a id="function-function-app-channel-writerloop-function-writerloop-sess-src-app-channel-ml-332825141"></a>
### writerLoop

```ml
function writerLoop(sess)
```

Run the send worker and propagate failures to the session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L241)
