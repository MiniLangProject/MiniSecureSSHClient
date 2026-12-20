# `src/app/channel.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.channel`](Package-app-channel-2143961377.md)

Reachable from entry: **yes**

## Imports

- `ssh/session.ml` as `sshsess` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency

## Declarations

<a id="function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739"></a>
### dispose

```ml
function dispose(sess)
```

Stops the reader thread and closes the session channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L228)

<a id="function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293"></a>
### errorMessage

```ml
function errorMessage(sess)
```

Returns the session error text or an empty string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L159)

<a id="function-function-app-channel-feed-function-feed-sess-src-app-channel-ml-38866469"></a>
### feed

```ml
function feed(sess)
```

Concatenates and clears the received bytes. Safe on the GUI thread.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L125)

<a id="function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605"></a>
### isOpen

```ml
function isOpen(sess)
```

Reports whether the session channel is still open.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L166)

<a id="function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243"></a>
### pending

```ml
function pending(sess)
```

Bytes written locally that the server has not accepted yet (its window is exhausted). Zero for normal interactive input.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L192)

<a id="function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101"></a>
### resize

```ml
function resize(sess, columns, rows)
```

Sends a new window size to the server and records it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |
| `columns` | `dynamic` | — | Terminal width in columns. |
| `rows` | `dynamic` | — | Number of rows. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L201)

<a id="function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545"></a>
### send

```ml
function send(sess, data)
```

Writes bytes to the session channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |
| `data` | `dynamic` | — | The byte payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L181)

- [app.channel.SshSession](Type-app-channel-sshsession-1973352267.md) — struct
<a id="function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602"></a>
### start

```ml
function start(channel)
```

Starts the reader loop that feeds one connected channel into the session buffers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `channel` | `dynamic` | — | The connected SSH channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L104)

<a id="function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999"></a>
### state

```ml
function state(sess)
```

Returns the name of the session state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L152)

<a id="function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877"></a>
### takeEvents

```ml
function takeEvents(sess)
```

Returns queued status events ("exit:0", "close:0", "error:...") and clears the queue.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | The channel session. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/channel.ml#L140)
