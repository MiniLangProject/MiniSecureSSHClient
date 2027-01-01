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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `user` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L92)

<a id="function-function-app-minux-dimensions-function-dimensions-src-app-minux-ml-1998427527"></a>
### _dimensions

```ml
function _dimensions()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L21)

<a id="extern_function-extern-function-app-minux-ioctl-extern-function-ioctl-fd-as-i32-request-as-u64-data-as-bytes-from-libc-so-1-symbol-ioctl-returns-i32-src-app-minux-ml-181609628"></a>
### _ioctl

```ml
extern function _ioctl(fd as i32, request as u64, data as bytes) from "libc.so.1" symbol "ioctl" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — |  |
| `request` | `u64` | — |  |
| `data` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L16)

<a id="function-function-app-minux-output-function-output-data-src-app-minux-ml-1241681767"></a>
### _output

```ml
function _output(data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L31)

<a id="extern_function-extern-function-app-minux-poll-extern-function-poll-items-as-bytes-count-as-u64-timeout-as-i32-from-libc-so-1-symbol-poll-returns-i32-src-app-minux-ml-928807245"></a>
### _poll

```ml
extern function _poll(items as bytes, count as u64, timeout as i32) from "libc.so.1" symbol "poll" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `bytes` | — |  |
| `count` | `u64` | — |  |
| `timeout` | `i32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L17)

<a id="function-function-app-minux-port-function-port-text-src-app-minux-ml-151291416"></a>
### _port

```ml
function _port(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L119)

<a id="function-function-app-minux-pump-function-pump-sess-size-src-app-minux-ml-1121800002"></a>
### _pump

```ml
function _pump(sess, size)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sess` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L41)

<a id="extern_function-extern-function-app-minux-read-extern-function-read-fd-as-i32-data-as-bytes-count-as-u64-from-libc-so-1-symbol-read-returns-i64-src-app-minux-ml-1713040544"></a>
### _read

```ml
extern function _read(fd as i32, data as bytes, count as u64) from "libc.so.1" symbol "read" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — |  |
| `data` | `bytes` | — |  |
| `count` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L18)

<a id="function-function-app-minux-run-function-run-args-port-src-app-minux-ml-1675047441"></a>
### _run

```ml
function _run(args, port)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — |  |
| `port` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L102)

<a id="function-function-app-minux-shell-function-shell-t-src-app-minux-ml-856164969"></a>
### _shell

```ml
function _shell(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L73)

<a id="function-function-app-minux-usage-function-usage-src-app-minux-ml-1430647335"></a>
### _usage

```ml
function _usage()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L130)

<a id="extern_function-extern-function-app-minux-write-extern-function-write-fd-as-i32-data-as-ptr-count-as-u64-from-libc-so-1-symbol-write-returns-i64-src-app-minux-ml-1949705764"></a>
### _write

```ml
extern function _write(fd as i32, data as ptr, count as u64) from "libc.so.1" symbol "write" returns i64
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — |  |
| `data` | `ptr` | — |  |
| `count` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L19)

<a id="function-function-app-minux-run-function-run-args-src-app-minux-ml-859618852"></a>
### run

```ml
function run(args)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/minux.ml#L138)
