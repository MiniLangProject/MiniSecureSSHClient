# Package `ssh.agentio`

[Home](README.md) · [Packages](Packages.md)

## Files

- [src/ssh/agentio.ml](File-src-ssh-agentio-ml-1737395705.md)

## Symbols

- [`ssh.agentio._cancel`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-cancel-extern-function-cancel-handle-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-cancelioex-returns-bool-src-ssh-agentio-ml-1391701101) — extern_function
- [`ssh.agentio._closeHandle`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-closehandle-extern-function-closehandle-handle-as-ptr-from-kernel32-dll-symbol-closehandle-returns-bool-src-ssh-agentio-ml-1794231911) — extern_function
- [`ssh.agentio._createEvent`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-createevent-extern-function-createevent-security-as-ptr-manualreset-as-bool-signaled-as-bool-name-as-ptr-from-kernel32-dll-symbol-createeventw-returns-ptr-src-ssh-agentio-ml-1378704403) — extern_function
- [`ssh.agentio._error`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450) — function
- [`ssh.agentio._lastError`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-lasterror-extern-function-lasterror-from-kernel32-dll-symbol-getlasterror-returns-u32-src-ssh-agentio-ml-993765165) — extern_function
- [`ssh.agentio._pipeOpen`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-pipeopen-extern-function-pipeopen-path-as-wstr-access-as-u32-share-as-u32-security-as-ptr-mode-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-symbol-createfilew-returns-ptr-src-ssh-agentio-ml-552043136) — extern_function
- [`ssh.agentio._read`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-read-extern-function-read-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-readfile-returns-bool-src-ssh-agentio-ml-572262259) — extern_function
- [`ssh.agentio._result`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-result-extern-function-result-handle-as-ptr-overlapped-as-bytes-count-as-bytes-wait-as-bool-from-kernel32-dll-symbol-getoverlappedresult-returns-bool-src-ssh-agentio-ml-1710529798) — extern_function
- [`ssh.agentio._wait`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-wait-extern-function-wait-handle-as-ptr-milliseconds-as-u32-from-kernel32-dll-symbol-waitforsingleobject-returns-u32-src-ssh-agentio-ml-477909130) — extern_function
- [`ssh.agentio._waitPipe`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-waitpipe-extern-function-waitpipe-path-as-wstr-milliseconds-as-u32-from-kernel32-dll-symbol-waitnamedpipew-returns-bool-src-ssh-agentio-ml-166224581) — extern_function
- [`ssh.agentio._write`](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-write-extern-function-write-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-writefile-returns-bool-src-ssh-agentio-ml-2117119966) — extern_function
- [`ssh.agentio.close`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091) — function
- [`ssh.agentio.ERROR_IO_PENDING`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-error-io-pending-const-error-io-pending-997-src-ssh-agentio-ml-1881227345) — constant
- [`ssh.agentio.ERROR_PIPE_BUSY`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-error-pipe-busy-const-error-pipe-busy-231-src-ssh-agentio-ml-195237338) — constant
- [`ssh.agentio.IO_TIMEOUT`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-io-timeout-const-io-timeout-15000-src-ssh-agentio-ml-1854852032) — constant
- [`ssh.agentio.open`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881) — function
- [`ssh.agentio.OPENSSH_PIPE`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-openssh-pipe-const-openssh-pipe-pipe-prefix-openssh-ssh-agent-src-ssh-agentio-ml-1357375089) — constant
- [`ssh.agentio.PIPE_ACCESS`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-pipe-access-const-pipe-access-3221225472-src-ssh-agentio-ml-393508836) — constant
- [`ssh.agentio.PIPE_FLAGS`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-pipe-flags-const-pipe-flags-1074855936-src-ssh-agentio-ml-63055520) — constant
- [`ssh.agentio.PIPE_PREFIX`](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-pipe-prefix-const-pipe-prefix-pipe-src-ssh-agentio-ml-488124910) — constant
- [`ssh.agentio.transfer`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034) — function
