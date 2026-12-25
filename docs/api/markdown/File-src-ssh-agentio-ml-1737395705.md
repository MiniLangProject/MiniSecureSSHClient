# `src/ssh/agentio.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.agentio`](Package-ssh-agentio-1562120382.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="extern_function-extern-function-ssh-agentio-cancel-extern-function-cancel-handle-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-cancelioex-returns-bool-src-ssh-agentio-ml-1391701101"></a>
### _cancel

```ml
extern function _cancel(handle as ptr, overlapped as bytes) from "kernel32.dll" symbol "CancelIoEx" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `overlapped` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L28)

<a id="extern_function-extern-function-ssh-agentio-closehandle-extern-function-closehandle-handle-as-ptr-from-kernel32-dll-symbol-closehandle-returns-bool-src-ssh-agentio-ml-1794231911"></a>
### _closeHandle

```ml
extern function _closeHandle(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L23)

<a id="extern_function-extern-function-ssh-agentio-createevent-extern-function-createevent-security-as-ptr-manualreset-as-bool-signaled-as-bool-name-as-ptr-from-kernel32-dll-symbol-createeventw-returns-ptr-src-ssh-agentio-ml-1378704403"></a>
### _createEvent

```ml
extern function _createEvent(security as ptr, manualReset as bool, signaled as bool, name as ptr) from "kernel32.dll" symbol "CreateEventW" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `security` | `ptr` | — |  |
| `manualReset` | `bool` | — |  |
| `signaled` | `bool` | — |  |
| `name` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L22)

<a id="function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450"></a>
### _error

```ml
function _error(message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L15)

<a id="extern_function-extern-function-ssh-agentio-lasterror-extern-function-lasterror-from-kernel32-dll-symbol-getlasterror-returns-u32-src-ssh-agentio-ml-993765165"></a>
### _lastError

```ml
extern function _lastError() from "kernel32.dll" symbol "GetLastError" returns u32
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L24)

<a id="extern_function-extern-function-ssh-agentio-pipeopen-extern-function-pipeopen-path-as-wstr-access-as-u32-share-as-u32-security-as-ptr-mode-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-symbol-createfilew-returns-ptr-src-ssh-agentio-ml-552043136"></a>
### _pipeOpen

```ml
extern function _pipeOpen(path as wstr, access as u32, share as u32, security as ptr, mode as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `access` | `u32` | — |  |
| `share` | `u32` | — |  |
| `security` | `ptr` | — |  |
| `mode` | `u32` | — |  |
| `flags` | `u32` | — |  |
| `template` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L20)

<a id="extern_function-extern-function-ssh-agentio-read-extern-function-read-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-readfile-returns-bool-src-ssh-agentio-ml-572262259"></a>
### _read

```ml
extern function _read(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "ReadFile" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `buffer` | `ptr` | — |  |
| `length` | `u32` | — |  |
| `count` | `ptr` | — |  |
| `overlapped` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L25)

<a id="extern_function-extern-function-ssh-agentio-result-extern-function-result-handle-as-ptr-overlapped-as-bytes-count-as-bytes-wait-as-bool-from-kernel32-dll-symbol-getoverlappedresult-returns-bool-src-ssh-agentio-ml-1710529798"></a>
### _result

```ml
extern function _result(handle as ptr, overlapped as bytes, count as bytes, wait as bool) from "kernel32.dll" symbol "GetOverlappedResult" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `overlapped` | `bytes` | — |  |
| `count` | `bytes` | — |  |
| `wait` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L29)

<a id="extern_function-extern-function-ssh-agentio-wait-extern-function-wait-handle-as-ptr-milliseconds-as-u32-from-kernel32-dll-symbol-waitforsingleobject-returns-u32-src-ssh-agentio-ml-477909130"></a>
### _wait

```ml
extern function _wait(handle as ptr, milliseconds as u32) from "kernel32.dll" symbol "WaitForSingleObject" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `milliseconds` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L27)

<a id="extern_function-extern-function-ssh-agentio-waitpipe-extern-function-waitpipe-path-as-wstr-milliseconds-as-u32-from-kernel32-dll-symbol-waitnamedpipew-returns-bool-src-ssh-agentio-ml-166224581"></a>
### _waitPipe

```ml
extern function _waitPipe(path as wstr, milliseconds as u32) from "kernel32.dll" symbol "WaitNamedPipeW" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `milliseconds` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L21)

<a id="extern_function-extern-function-ssh-agentio-write-extern-function-write-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-writefile-returns-bool-src-ssh-agentio-ml-2117119966"></a>
### _write

```ml
extern function _write(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "WriteFile" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `buffer` | `ptr` | — |  |
| `length` | `u32` | — |  |
| `count` | `ptr` | — |  |
| `overlapped` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L26)

<a id="function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091"></a>
### close

```ml
function close(handle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L84)

<a id="constant-constant-ssh-agentio-error-io-pending-const-error-io-pending-997-src-ssh-agentio-ml-1881227345"></a>
### ERROR_IO_PENDING

```ml
const ERROR_IO_PENDING = 997
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L37)

<a id="constant-constant-ssh-agentio-error-pipe-busy-const-error-pipe-busy-231-src-ssh-agentio-ml-195237338"></a>
### ERROR_PIPE_BUSY

```ml
const ERROR_PIPE_BUSY = 231
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L36)

<a id="constant-constant-ssh-agentio-io-timeout-const-io-timeout-15000-src-ssh-agentio-ml-1854852032"></a>
### IO_TIMEOUT

```ml
const IO_TIMEOUT = 15000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L13)

<a id="function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881"></a>
### open

```ml
function open()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L39)

<a id="constant-constant-ssh-agentio-openssh-pipe-const-openssh-pipe-pipe-prefix-openssh-ssh-agent-src-ssh-agentio-ml-1357375089"></a>
### OPENSSH_PIPE

```ml
const OPENSSH_PIPE = PIPE_PREFIX + "openssh-ssh-agent"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L32)

<a id="constant-constant-ssh-agentio-pipe-access-const-pipe-access-3221225472-src-ssh-agentio-ml-393508836"></a>
### PIPE_ACCESS

```ml
const PIPE_ACCESS = 3221225472
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L33)

<a id="constant-constant-ssh-agentio-pipe-flags-const-pipe-flags-1074855936-src-ssh-agentio-ml-63055520"></a>
### PIPE_FLAGS

```ml
const PIPE_FLAGS = 1074855936
```

FILE_FLAG_OVERLAPPED | SECURITY_SQOS_PRESENT | SECURITY_IDENTIFICATION.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L35)

<a id="constant-constant-ssh-agentio-pipe-prefix-const-pipe-prefix-pipe-src-ssh-agentio-ml-488124910"></a>
### PIPE_PREFIX

```ml
const PIPE_PREFIX = "\\\\.\\pipe\\"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L31)

<a id="function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034"></a>
### transfer

```ml
function transfer(handle, data, offset, length, writing)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |
| `offset` | `dynamic` | — |  |
| `length` | `dynamic` | — |  |
| `writing` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L51)
