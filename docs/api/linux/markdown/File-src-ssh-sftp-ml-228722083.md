# `src/ssh/sftp.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.sftp`](Package-ssh-sftp-1563219248.md)

Reachable from entry: **yes**

## Imports

- `ssh/session.ml` as `session` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency
- `storage/publishfile.ml` as `publishfile` → [src/storage/publishfile.ml](File-src-storage-publishfile-ml-982633008.md)

## Declarations

<a id="function-function-ssh-sftp-attributes-function-attributes-reader-src-ssh-sftp-ml-1030157004"></a>
### _attributes

```ml
function _attributes(reader)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L237)

<a id="function-function-ssh-sftp-batch-function-batch-client-kind-bodies-transfer-src-ssh-sftp-ml-1047910639"></a>
### _batch

```ml
function _batch(client, kind, bodies, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `bodies` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L180)

<a id="function-function-ssh-sftp-checkcancel-function-checkcancel-transfer-src-ssh-sftp-ml-382689708"></a>
### _checkCancel

```ml
function _checkCancel(transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L111)

<a id="function-function-ssh-sftp-checkedupload-function-checkedupload-client-local-temporary-handle-transfer-original-permissions-src-ssh-sftp-ml-1554827286"></a>
### _checkedUpload

```ml
function _checkedUpload(client, local, temporary, handle, transfer, original, permissions)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `temporary` | `dynamic` | — |  |
| `handle` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |
| `original` | `dynamic` | — |  |
| `permissions` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L498)

<a id="function-function-ssh-sftp-closehandle-function-closehandle-client-handle-src-ssh-sftp-ml-1424893610"></a>
### _closeHandle

```ml
function _closeHandle(client, handle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `handle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L233)

<a id="function-function-ssh-sftp-collect-function-collect-client-first-count-src-ssh-sftp-ml-1006252911"></a>
### _collect

```ml
function _collect(client, first, count)
```

IDs are contiguous modulo 2^32 on this dedicated channel. Receive all replies before interpreting status or acting on cancel so CLOSE, cleanup and the next operation cannot consume a stale response.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L168)

<a id="function-function-ssh-sftp-downloadbytes-function-downloadbytes-client-handle-local-transfer-total-src-ssh-sftp-ml-596195184"></a>
### _downloadBytes

```ml
function _downloadBytes(client, handle, local, transfer, total)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `handle` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |
| `total` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L368)

<a id="function-function-ssh-sftp-downloadopened-function-downloadopened-client-remote-temporary-transfer-total-permissions-src-ssh-sftp-ml-1637888002"></a>
### _downloadOpened

```ml
function _downloadOpened(client, remote, temporary, transfer, total, permissions)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `temporary` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |
| `total` | `dynamic` | — |  |
| `permissions` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L413)

<a id="function-function-ssh-sftp-error-function-error-message-src-ssh-sftp-ml-362049668"></a>
### _error

```ml
function _error(message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L82)

<a id="function-function-ssh-sftp-handle-function-handle-reply-operation-src-ssh-sftp-ml-1109459052"></a>
### _handle

```ml
function _handle(reply, operation)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — |  |
| `operation` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L226)

<a id="function-function-ssh-sftp-increment-function-increment-transfer-count-total-src-ssh-sftp-ml-557480161"></a>
### _increment

```ml
function _increment(transfer, count, total)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |
| `total` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L103)

<a id="function-function-ssh-sftp-installdownload-function-installdownload-transfer-temporary-local-replace-permissions-src-ssh-sftp-ml-1473001330"></a>
### _installDownload

```ml
function _installDownload(transfer, temporary, local, replace, permissions)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — |  |
| `temporary` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `replace` | `dynamic` | — |  |
| `permissions` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L447)

<a id="function-function-ssh-sftp-issue-function-issue-client-kind-body-src-ssh-sftp-ml-6241678"></a>
### _issue

```ml
function _issue(client, kind, body)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `body` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L150)

<a id="function-function-ssh-sftp-name-function-name-reader-src-ssh-sftp-ml-1191169348"></a>
### _name

```ml
function _name(reader)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L278)

<a id="function-function-ssh-sftp-openfile-function-openfile-client-path-mode-permissions-384-src-ssh-sftp-ml-1826848026"></a>
### _openFile

```ml
function _openFile(client, path, mode, permissions = 384)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |
| `mode` | `dynamic` | — |  |
| `permissions` | `dynamic` | <code>384</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L346)

<a id="function-function-ssh-sftp-packet-function-packet-client-src-ssh-sftp-ml-627186"></a>
### _packet

```ml
function _packet(client)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L139)

<a id="function-function-ssh-sftp-readbody-function-readbody-handle-offset-count-src-ssh-sftp-ml-1651663391"></a>
### _readBody

```ml
function _readBody(handle, offset, count)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `offset` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L352)

<a id="function-function-ssh-sftp-readdata-function-readdata-reply-count-src-ssh-sftp-ml-1750665050"></a>
### _readData

```ml
function _readData(reply, count)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L356)

<a id="function-function-ssh-sftp-readdir-function-readdir-client-handle-transfer-src-ssh-sftp-ml-1825357223"></a>
### _readDir

```ml
function _readDir(client, handle, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `handle` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L314)

<a id="function-function-ssh-sftp-readexact-function-readexact-client-size-src-ssh-sftp-ml-665404527"></a>
### _readExact

```ml
function _readExact(client, size)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L118)

<a id="function-function-ssh-sftp-rename-function-rename-client-temporary-remote-original-transfer-src-ssh-sftp-ml-670520351"></a>
### _rename

```ml
function _rename(client, temporary, remote, original, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `temporary` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `original` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L484)

<a id="function-function-ssh-sftp-request-function-request-client-kind-body-src-ssh-sftp-ml-1630159238"></a>
### _request

```ml
function _request(client, kind, body)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `body` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L157)

<a id="function-function-ssh-sftp-requireok-function-requireok-reply-operation-src-ssh-sftp-ml-467826738"></a>
### _requireOk

```ml
function _requireOk(reply, operation)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — |  |
| `operation` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L220)

<a id="function-function-ssh-sftp-send-function-send-client-payload-src-ssh-sftp-ml-455779938"></a>
### _send

```ml
function _send(client, payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L145)

<a id="function-function-ssh-sftp-status-function-status-reply-src-ssh-sftp-ml-2092730483"></a>
### _status

```ml
function _status(reply)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L215)

<a id="function-function-ssh-sftp-uploadbytes-function-uploadbytes-client-local-handle-transfer-src-ssh-sftp-ml-1252081172"></a>
### _uploadBytes

```ml
function _uploadBytes(client, local, handle, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `handle` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L458)

<a id="function-function-ssh-sftp-uploadopened-function-uploadopened-client-local-temporary-remote-original-transfer-src-ssh-sftp-ml-1911247898"></a>
### _uploadOpened

```ml
function _uploadOpened(client, local, temporary, remote, original, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `temporary` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `original` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L509)

- [ssh.sftp.Attributes](Type-ssh-sftp-attributes-40074863.md) — struct
<a id="constant-constant-ssh-sftp-attrs-const-attrs-105-src-ssh-sftp-ml-343656506"></a>
### ATTRS

```ml
const ATTRS = 105
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L36)

<a id="function-function-ssh-sftp-cancel-function-cancel-transfer-src-ssh-sftp-ml-1718401556"></a>
### cancel

```ml
function cancel(transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L90)

<a id="function-function-ssh-sftp-childpath-function-childpath-directory-name-src-ssh-sftp-ml-474168879"></a>
### childPath

```ml
function childPath(directory, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L294)

<a id="constant-constant-ssh-sftp-chunk-const-chunk-32768-src-ssh-sftp-ml-600377290"></a>
### CHUNK

```ml
const CHUNK = 32768
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L42)

- [ssh.sftp.Client](Type-ssh-sftp-client-938277625.md) — struct
<a id="constant-constant-ssh-sftp-close-const-close-4-src-ssh-sftp-ml-1221150506"></a>
### CLOSE

```ml
const CLOSE = 4
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L23)

<a id="function-function-ssh-sftp-close-function-close-client-src-ssh-sftp-ml-1728441820"></a>
### close

```ml
function close(client)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L208)

<a id="constant-constant-ssh-sftp-create-new-const-create-new-2-8-32-src-ssh-sftp-ml-309051401"></a>
### CREATE_NEW

```ml
const CREATE_NEW = 2 | 8 | 32
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L41)

<a id="constant-constant-ssh-sftp-data-const-data-103-src-ssh-sftp-ml-1712236438"></a>
### DATA

```ml
const DATA = 103
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L34)

<a id="function-function-ssh-sftp-download-function-download-client-remote-local-replace-transfer-src-ssh-sftp-ml-748286792"></a>
### download

```ml
function download(client, remote, local, replace, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `replace` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L432)

- [ssh.sftp.Entry](Type-ssh-sftp-entry-1260296722.md) — struct
<a id="constant-constant-ssh-sftp-extended-const-extended-200-src-ssh-sftp-ml-907952088"></a>
### EXTENDED

```ml
const EXTENDED = 200
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L37)

<a id="constant-constant-ssh-sftp-fx-eof-const-fx-eof-1-src-ssh-sftp-ml-986405557"></a>
### FX_EOF

```ml
const FX_EOF = 1
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L38)

<a id="constant-constant-ssh-sftp-fx-no-such-file-const-fx-no-such-file-2-src-ssh-sftp-ml-1314015400"></a>
### FX_NO_SUCH_FILE

```ml
const FX_NO_SUCH_FILE = 2
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L39)

<a id="constant-constant-ssh-sftp-handle-const-handle-102-src-ssh-sftp-ml-1799645733"></a>
### HANDLE

```ml
const HANDLE = 102
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L33)

<a id="constant-constant-ssh-sftp-init-const-init-1-src-ssh-sftp-ml-1814801267"></a>
### INIT

```ml
const INIT = 1
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L20)

<a id="function-function-ssh-sftp-list-function-list-client-directory-transfer-src-ssh-sftp-ml-843012406"></a>
### list

```ml
function list(client, directory, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L337)

<a id="constant-constant-ssh-sftp-lstat-const-lstat-7-src-ssh-sftp-ml-1665341983"></a>
### LSTAT

```ml
const LSTAT = 7
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L26)

<a id="constant-constant-ssh-sftp-max-frame-const-max-frame-262144-src-ssh-sftp-ml-437660859"></a>
### MAX_FRAME

```ml
const MAX_FRAME = 262144
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L44)

<a id="constant-constant-ssh-sftp-max-list-const-max-list-5000-src-ssh-sftp-ml-1800235875"></a>
### MAX_LIST

```ml
const MAX_LIST = 5000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L45)

<a id="constant-constant-ssh-sftp-name-const-name-104-src-ssh-sftp-ml-954521877"></a>
### NAME

```ml
const NAME = 104
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L35)

<a id="function-function-ssh-sftp-newtransfer-function-newtransfer-src-ssh-sftp-ml-1839012527"></a>
### newTransfer

```ml
function newTransfer()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L86)

<a id="constant-constant-ssh-sftp-open-const-open-3-src-ssh-sftp-ml-1145644101"></a>
### OPEN

```ml
const OPEN = 3
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L22)

<a id="function-function-ssh-sftp-open-function-open-t-src-ssh-sftp-ml-1065972701"></a>
### open

```ml
function open(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L192)

<a id="constant-constant-ssh-sftp-opendir-const-opendir-11-src-ssh-sftp-ml-71729284"></a>
### OPENDIR

```ml
const OPENDIR = 11
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L27)

<a id="constant-constant-ssh-sftp-posix-rename-const-posix-rename-posix-rename-openssh-com-src-ssh-sftp-ml-935735283"></a>
### POSIX_RENAME

```ml
const POSIX_RENAME = "posix-rename@openssh.com"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L47)

<a id="function-function-ssh-sftp-prepareupload-function-prepareupload-client-remote-transfer-src-ssh-sftp-ml-60111307"></a>
### prepareUpload

```ml
function prepareUpload(client, remote, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L525)

<a id="function-function-ssh-sftp-progress-function-progress-transfer-src-ssh-sftp-ml-297930492"></a>
### progress

```ml
function progress(transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L97)

<a id="constant-constant-ssh-sftp-read-const-read-5-src-ssh-sftp-ml-266958663"></a>
### READ

```ml
const READ = 5
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L24)

<a id="constant-constant-ssh-sftp-read-only-const-read-only-1-src-ssh-sftp-ml-512261537"></a>
### READ_ONLY

```ml
const READ_ONLY = 1
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L40)

<a id="constant-constant-ssh-sftp-readdir-const-readdir-12-src-ssh-sftp-ml-740962201"></a>
### READDIR

```ml
const READDIR = 12
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L28)

<a id="constant-constant-ssh-sftp-realpath-const-realpath-16-src-ssh-sftp-ml-1029771205"></a>
### REALPATH

```ml
const REALPATH = 16
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L30)

<a id="function-function-ssh-sftp-realpath-function-realpath-client-path-src-ssh-sftp-ml-1423950657"></a>
### realPath

```ml
function realPath(client, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L285)

<a id="constant-constant-ssh-sftp-remove-const-remove-13-src-ssh-sftp-ml-1902486548"></a>
### REMOVE

```ml
const REMOVE = 13
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L29)

<a id="constant-constant-ssh-sftp-rename-const-rename-18-src-ssh-sftp-ml-1176753961"></a>
### RENAME

```ml
const RENAME = 18
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L31)

- [ssh.sftp.Reply](Type-ssh-sftp-reply-1827069382.md) — struct
<a id="function-function-ssh-sftp-stat-function-stat-client-path-src-ssh-sftp-ml-1113775801"></a>
### stat

```ml
function stat(client, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L303)

<a id="constant-constant-ssh-sftp-status-const-status-101-src-ssh-sftp-ml-1164878036"></a>
### STATUS

```ml
const STATUS = 101
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L32)

<a id="constant-constant-ssh-sftp-timeout-const-timeout-15000-src-ssh-sftp-ml-1570858660"></a>
### TIMEOUT

```ml
const TIMEOUT = 15000
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L46)

- [ssh.sftp.Transfer](Type-ssh-sftp-transfer-788798993.md) — struct
<a id="function-function-ssh-sftp-upload-function-upload-client-local-remote-replace-transfer-src-ssh-sftp-ml-228014768"></a>
### upload

```ml
function upload(client, local, remote, replace, transfer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `local` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `replace` | `dynamic` | — |  |
| `transfer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L532)

<a id="constant-constant-ssh-sftp-version-const-version-2-src-ssh-sftp-ml-985383204"></a>
### VERSION

```ml
const VERSION = 2
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L21)

<a id="constant-constant-ssh-sftp-window-const-window-8-src-ssh-sftp-ml-631734844"></a>
### WINDOW

```ml
const WINDOW = 8
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L43)

<a id="constant-constant-ssh-sftp-write-const-write-6-src-ssh-sftp-ml-1059061932"></a>
### WRITE

```ml
const WRITE = 6
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L25)
