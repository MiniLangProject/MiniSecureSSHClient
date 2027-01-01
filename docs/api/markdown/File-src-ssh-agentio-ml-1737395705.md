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

Request cancellation of the specified pending pipe operation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | Pipe on which the operation was started. |
| `overlapped` | `bytes` | — | Native state for this asynchronous I/O operation. |


**Returns:** True if Windows accepted the cancellation request.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L77)

<a id="extern_function-extern-function-ssh-agentio-closehandle-extern-function-closehandle-handle-as-ptr-from-kernel32-dll-symbol-closehandle-returns-bool-src-ssh-agentio-ml-1794231911"></a>
### _closeHandle

```ml
extern function _closeHandle(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool
```

Release a Windows event or pipe handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | Native event or pipe handle to release. |


**Returns:** True when the handle was closed.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L48)

<a id="extern_function-extern-function-ssh-agentio-createevent-extern-function-createevent-security-as-ptr-manualreset-as-bool-signaled-as-bool-name-as-ptr-from-kernel32-dll-symbol-createeventw-returns-ptr-src-ssh-agentio-ml-1378704403"></a>
### _createEvent

```ml
extern function _createEvent(security as ptr, manualReset as bool, signaled as bool, name as ptr) from "kernel32.dll" symbol "CreateEventW" returns ptr
```

Create the completion event for an overlapped pipe transfer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `security` | `ptr` | — | Optional security attributes for the native handle. |
| `manualReset` | `bool` | — | Whether the caller must explicitly reset the event. |
| `signaled` | `bool` | — | Initial event state. |
| `name` | `ptr` | — | Optional event name. |


**Returns:** An event handle or zero on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L44)

<a id="function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450"></a>
### _error

```ml
function _error(message)
```

Report an error from the platform's agent transport.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic describing the failure. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L18)

<a id="extern_function-extern-function-ssh-agentio-lasterror-extern-function-lasterror-from-kernel32-dll-symbol-getlasterror-returns-u32-src-ssh-agentio-ml-993765165"></a>
### _lastError

```ml
extern function _lastError() from "kernel32.dll" symbol "GetLastError" returns u32
```

Read the calling thread's last Windows error.


**Returns:** The numeric Win32 error code.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L51)

<a id="extern_function-extern-function-ssh-agentio-pipeopen-extern-function-pipeopen-path-as-wstr-access-as-u32-share-as-u32-security-as-ptr-mode-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-symbol-createfilew-returns-ptr-src-ssh-agentio-ml-552043136"></a>
### _pipeOpen

```ml
extern function _pipeOpen(path as wstr, access as u32, share as u32, security as ptr, mode as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
```

Open a local named pipe for overlapped agent I/O.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — | Local Windows agent pipe name. |
| `access` | `u32` | — | Desired access mask for the pipe. |
| `share` | `u32` | — | Sharing flags passed to CreateFileW. |
| `security` | `ptr` | — | Optional security attributes for the native handle. |
| `mode` | `u32` | — | Creation disposition for opening the existing pipe. |
| `flags` | `u32` | — | File attributes and overlapped operation flags. |
| `template` | `ptr` | — | Optional template handle. |


**Returns:** A pipe handle or the invalid handle value on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L32)

<a id="extern_function-extern-function-ssh-agentio-read-extern-function-read-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-readfile-returns-bool-src-ssh-agentio-ml-572262259"></a>
### _read

```ml
extern function _read(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "ReadFile" returns bool
```

Start an overlapped read from the agent pipe.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | Open Windows agent pipe. |
| `buffer` | `ptr` | — | Destination for bytes read from the agent. |
| `length` | `u32` | — | Number of bytes requested for this operation. |
| `count` | `ptr` | — | Storage receiving the number of bytes transferred. |
| `overlapped` | `bytes` | — | Native state for this asynchronous I/O operation. |


**Returns:** True for immediate completion, otherwise inspect the last error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L59)

<a id="extern_function-extern-function-ssh-agentio-result-extern-function-result-handle-as-ptr-overlapped-as-bytes-count-as-bytes-wait-as-bool-from-kernel32-dll-symbol-getoverlappedresult-returns-bool-src-ssh-agentio-ml-1710529798"></a>
### _result

```ml
extern function _result(handle as ptr, overlapped as bytes, count as bytes, wait as bool) from "kernel32.dll" symbol "GetOverlappedResult" returns bool
```

Retrieve the result of an overlapped agent operation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | Pipe on which the operation was started. |
| `overlapped` | `bytes` | — | Native state for this asynchronous I/O operation. |
| `count` | `bytes` | — | Storage receiving the number of bytes transferred. |
| `wait` | `bool` | — | Whether to wait for completion before returning. |


**Returns:** True when the transfer completed successfully.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L84)

<a id="extern_function-extern-function-ssh-agentio-wait-extern-function-wait-handle-as-ptr-milliseconds-as-u32-from-kernel32-dll-symbol-waitforsingleobject-returns-u32-src-ssh-agentio-ml-477909130"></a>
### _wait

```ml
extern function _wait(handle as ptr, milliseconds as u32) from "kernel32.dll" symbol "WaitForSingleObject" returns u32
```

Wait for the completion event of an agent transfer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | Completion event to wait on. |
| `milliseconds` | `u32` | — | Maximum wait for the pending transfer. |


**Returns:** The Windows wait status, including timeout or failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L72)

<a id="extern_function-extern-function-ssh-agentio-waitpipe-extern-function-waitpipe-path-as-wstr-milliseconds-as-u32-from-kernel32-dll-symbol-waitnamedpipew-returns-bool-src-ssh-agentio-ml-166224581"></a>
### _waitPipe

```ml
extern function _waitPipe(path as wstr, milliseconds as u32) from "kernel32.dll" symbol "WaitNamedPipeW" returns bool
```

Wait for a busy Windows agent pipe to become available.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — | Local Windows agent pipe name. |
| `milliseconds` | `u32` | — | Maximum time to wait for an available pipe instance. |


**Returns:** True when a pipe instance can be opened.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L37)

<a id="extern_function-extern-function-ssh-agentio-write-extern-function-write-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-writefile-returns-bool-src-ssh-agentio-ml-2117119966"></a>
### _write

```ml
extern function _write(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "WriteFile" returns bool
```

Start an overlapped write to the agent pipe.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — | Open Windows agent pipe. |
| `buffer` | `ptr` | — | Source of bytes to send to the agent. |
| `length` | `u32` | — | Number of bytes requested for this operation. |
| `count` | `ptr` | — | Storage receiving the number of bytes transferred. |
| `overlapped` | `bytes` | — | Native state for this asynchronous I/O operation. |


**Returns:** True for immediate completion, otherwise inspect the last error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L67)

<a id="function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091"></a>
### close

```ml
function close(handle)
```

Release the open Windows agent pipe.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Windows agent pipe handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L153)

<a id="constant-constant-ssh-agentio-error-io-pending-const-error-io-pending-997-src-ssh-agentio-ml-1881227345"></a>
### ERROR_IO_PENDING

```ml
const ERROR_IO_PENDING = 997
```

Windows status indicating that overlapped I/O is still pending.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L97)

<a id="constant-constant-ssh-agentio-error-pipe-busy-const-error-pipe-busy-231-src-ssh-agentio-ml-195237338"></a>
### ERROR_PIPE_BUSY

```ml
const ERROR_PIPE_BUSY = 231
```

Windows error indicating that every pipe instance is busy.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L95)

<a id="constant-constant-ssh-agentio-io-timeout-const-io-timeout-15000-src-ssh-agentio-ml-1854852032"></a>
### IO_TIMEOUT

```ml
const IO_TIMEOUT = 15000
```

Maximum wait for a local agent I/O operation in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L14)

<a id="function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881"></a>
### open

```ml
function open()
```

Open the configured local Windows pipe, retrying a busy instance once.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L100)

<a id="constant-constant-ssh-agentio-openssh-pipe-const-openssh-pipe-pipe-prefix-openssh-ssh-agent-src-ssh-agentio-ml-1357375089"></a>
### OPENSSH_PIPE

```ml
const OPENSSH_PIPE = PIPE_PREFIX + "openssh-ssh-agent"
```

Default OpenSSH agent endpoint when SSH_AUTH_SOCK is unset.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L89)

<a id="constant-constant-ssh-agentio-pipe-access-const-pipe-access-3221225472-src-ssh-agentio-ml-393508836"></a>
### PIPE_ACCESS

```ml
const PIPE_ACCESS = 3221225472
```

Combined read and write access mask for the named pipe.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L91)

<a id="constant-constant-ssh-agentio-pipe-flags-const-pipe-flags-1074855936-src-ssh-agentio-ml-63055520"></a>
### PIPE_FLAGS

```ml
const PIPE_FLAGS = 1074855936
```

FILE_FLAG_OVERLAPPED | SECURITY_SQOS_PRESENT | SECURITY_IDENTIFICATION.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L93)

<a id="constant-constant-ssh-agentio-pipe-prefix-const-pipe-prefix-pipe-src-ssh-agentio-ml-488124910"></a>
### PIPE_PREFIX

```ml
const PIPE_PREFIX = "\\\\.\\pipe\\"
```

Local Windows named pipe namespace accepted for the agent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L87)

<a id="function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034"></a>
### transfer

```ml
function transfer(handle, data, offset, length, writing)
```

Transfer a byte range through the Windows agent pipe with a bounded wait.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Windows agent pipe handle. |
| `data` | `dynamic` | — | Agent message buffer containing the selected byte range. |
| `offset` | `dynamic` | — | Zero-based offset of the first byte to transfer. |
| `length` | `dynamic` | — | Length of the requested byte range. |
| `writing` | `dynamic` | — | True to send bytes, false to receive them. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agentio.ml#L118)
