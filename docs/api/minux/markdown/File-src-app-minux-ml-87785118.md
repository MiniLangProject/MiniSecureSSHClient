# `src/app/minux.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.minux`](Package-app-minux-1129056839.md)

Reachable from entry: **no**

## Imports

- `app/channel.ml` as `channel` → [src/app/channel.ml](File-src-app-channel-ml-397047760.md)
- `ssh/auth.ml` as `auth` → [src/ssh/auth.ml](File-src-ssh-auth-ml-540181426.md)
- `ssh/session.ml` as `session` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/sftp.ml` as `sftp` → [src/ssh/sftp.ml](File-src-ssh-sftp-ml-228722083.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/console.ml` as `console` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/console.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-app-minux-authenticate-function-authenticate-t-user-src-app-minux-ml-1565105350"></a>
### _authenticate

```ml
function _authenticate(t, user)
```

Prompt for the user's password and authenticate the MinUX session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `user` | `dynamic` | — | Remote login name. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L123)

<a id="function-function-app-minux-dimensions-function-dimensions-src-app-minux-ml-1998427527"></a>
### _dimensions

```ml
function _dimensions()
```

Query the local terminal size and fall back to a usable default.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L42)

<a id="extern_function-extern-function-app-minux-ioctl-extern-function-ioctl-fd-as-i32-request-as-u64-data-as-bytes-from-libc-so-1-symbol-ioctl-returns-i32-src-app-minux-ml-181609628"></a>
### _ioctl

```ml
extern function _ioctl(fd as i32, request as u64, data as bytes) from "libc.so.1" symbol "ioctl" returns i32
```

Read or update the MinUX terminal settings through a device request.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — | Local terminal file descriptor. |
| `request` | `u64` | — | Terminal operation code. |
| `data` | `bytes` | — | Buffer containing the device settings to read or change. |


**Returns:** The driver result, negative on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L21)

<a id="function-function-app-minux-output-function-output-data-src-app-minux-ml-1241681767"></a>
### _output

```ml
function _output(data)
```

Write remote output to the local terminal, handling partial writes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Output bytes received from the SSH channel. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L54)

<a id="extern_function-extern-function-app-minux-poll-extern-function-poll-items-as-bytes-count-as-u64-timeout-as-i32-from-libc-so-1-symbol-poll-returns-i32-src-app-minux-ml-928807245"></a>
### _poll

```ml
extern function _poll(items as bytes, count as u64, timeout as i32) from "libc.so.1" symbol "poll" returns i32
```

Wait for activity on MinUX file descriptors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `bytes` | — | Array of poll descriptors and their readiness flags. |
| `count` | `u64` | — | Number of descriptors in the poll array. |
| `timeout` | `i32` | — | Maximum poll wait in milliseconds. |


**Returns:** The number of ready descriptors, zero on timeout or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L27)

<a id="function-function-app-minux-port-function-port-text-src-app-minux-ml-151291416"></a>
### _port

```ml
function _port(text)
```

Parse a decimal TCP port and return zero for invalid input.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Port argument supplied on the command line. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L155)

<a id="function-function-app-minux-pump-function-pump-sess-size-src-app-minux-ml-1121800002"></a>
### _pump

```ml
function _pump(sess, size)
```

Relay terminal input and SSH output while tracking size changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — | Interactive SSH session shared by the reader and writer. |
| `size` | `dynamic` | — | Current terminal dimensions used to detect a resize. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L67)

<a id="extern_function-extern-function-app-minux-read-extern-function-read-fd-as-i32-data-as-bytes-count-as-u64-from-libc-so-1-symbol-read-returns-i64-src-app-minux-ml-1713040544"></a>
### _read

```ml
extern function _read(fd as i32, data as bytes, count as u64) from "libc.so.1" symbol "read" returns i64
```

Read a block of terminal input from a MinUX descriptor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — | Local terminal file descriptor. |
| `data` | `bytes` | — | Destination address for terminal input. |
| `count` | `u64` | — | Maximum number of bytes to transfer. |


**Returns:** Bytes read, zero at EOF or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L33)

<a id="function-function-app-minux-run-function-run-args-port-src-app-minux-ml-1675047441"></a>
### _run

```ml
function _run(args, port)
```

Connect to a pinned host and run the requested shell or file transfer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command arguments starting with host, port, user and pinned fingerprint. |
| `port` | `dynamic` | — | Validated TCP port for the SSH server. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L136)

<a id="function-function-app-minux-shell-function-shell-t-src-app-minux-ml-856164969"></a>
### _shell

```ml
function _shell(t)
```

Start an interactive shell and restore the local terminal mode on exit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L101)

<a id="function-function-app-minux-usage-function-usage-src-app-minux-ml-1430647335"></a>
### _usage

```ml
function _usage()
```

Print the accepted command forms and return the usage exit code.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L167)

<a id="extern_function-extern-function-app-minux-write-extern-function-write-fd-as-i32-data-as-ptr-count-as-u64-from-libc-so-1-symbol-write-returns-i64-src-app-minux-ml-1949705764"></a>
### _write

```ml
extern function _write(fd as i32, data as ptr, count as u64) from "libc.so.1" symbol "write" returns i64
```

Write a block of terminal output to a MinUX descriptor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — | Local terminal file descriptor. |
| `data` | `ptr` | — | Address of the terminal output bytes. |
| `count` | `u64` | — | Maximum number of bytes to transfer. |


**Returns:** Bytes written or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L39)

<a id="function-function-app-minux-run-function-run-args-src-app-minux-ml-859618852"></a>
### run

```ml
function run(args)
```

Validate MinUX console arguments and return the command exit status.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command arguments starting with host, port, user and pinned fingerprint. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L177)
