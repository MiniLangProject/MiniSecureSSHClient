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

Decode optional SFTP attributes and skip unneeded extension values.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — | Wire reader positioned at the start of the SFTP record. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L342)

<a id="function-function-ssh-sftp-batch-function-batch-client-kind-bodies-transfer-src-ssh-sftp-ml-1047910639"></a>
### _batch

```ml
function _batch(client, kind, bodies, transfer)
```

Issue a bounded group of requests and collect the replies in request order.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `kind` | `dynamic` | — | SFTP operation code for the request. |
| `bodies` | `dynamic` | — | Ordered list of encoded argument blocks, one per request. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L268)

<a id="function-function-ssh-sftp-checkcancel-function-checkcancel-transfer-src-ssh-sftp-ml-382689708"></a>
### _checkCancel

```ml
function _checkCancel(transfer)
```

Report a cancellation error when the user has requested a stop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L175)

<a id="function-function-ssh-sftp-checkedupload-function-checkedupload-client-local-temporary-handle-transfer-original-permissions-src-ssh-sftp-ml-1554827286"></a>
### _checkedUpload

```ml
function _checkedUpload(client, local, temporary, handle, transfer, original, permissions)
```

Write the upload and check its staging file before publication.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `local` | `dynamic` | — | Open local file supplying the upload bytes. |
| `temporary` | `dynamic` | — | Unique path of the remote staging file. |
| `handle` | `dynamic` | — | Remote staging file handle opened for writing. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |
| `original` | `dynamic` | — | Destination attributes observed before upload, or void for a new file. |
| `permissions` | `dynamic` | — | Allowed mode bits for the remote staging file. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L678)

<a id="function-function-ssh-sftp-closehandle-function-closehandle-client-handle-src-ssh-sftp-ml-1424893610"></a>
### _closeHandle

```ml
function _closeHandle(client, handle)
```

Release a remote file or directory handle and check the response.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `handle` | `dynamic` | — | Remote file or directory handle to close. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L336)

<a id="function-function-ssh-sftp-collect-function-collect-client-first-count-src-ssh-sftp-ml-1006252911"></a>
### _collect

```ml
function _collect(client, first, count)
```

IDs are contiguous modulo 2^32 on this dedicated channel. Receive all replies before interpreting status or acting on cancel so CLOSE, cleanup and the next operation cannot consume a stale response.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `first` | `dynamic` | — | Identifier assigned to the first outstanding request. |
| `count` | `dynamic` | — | Number of outstanding replies to collect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L251)

<a id="function-function-ssh-sftp-downloadbytes-function-downloadbytes-client-handle-local-transfer-total-src-ssh-sftp-ml-596195184"></a>
### _downloadBytes

```ml
function _downloadBytes(client, handle, local, transfer, total)
```

Stream a remote file to local storage and account for short reads.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `handle` | `dynamic` | — | Remote file handle opened for reading. |
| `local` | `dynamic` | — | Open local staging file to receive downloaded bytes. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |
| `total` | `dynamic` | — | Expected file length in bytes, or void if unknown. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L510)

<a id="function-function-ssh-sftp-downloadopened-function-downloadopened-client-remote-temporary-transfer-total-permissions-src-ssh-sftp-ml-1637888002"></a>
### _downloadOpened

```ml
function _downloadOpened(client, remote, temporary, transfer, total, permissions)
```

Download into an exclusively created local staging file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `remote` | `dynamic` | — | Remote source path. |
| `temporary` | `dynamic` | — | Local staging path used until the download succeeds. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |
| `total` | `dynamic` | — | Expected file length in bytes, or void if unknown. |
| `permissions` | `dynamic` | — | Local file mode selected for the completed download. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L562)

<a id="function-function-ssh-sftp-error-function-error-message-src-ssh-sftp-ml-362049668"></a>
### _error

```ml
function _error(message)
```

Build an error identifying the SFTP subsystem.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic describing the failure. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L135)

<a id="function-function-ssh-sftp-handle-function-handle-reply-operation-src-ssh-sftp-ml-1109459052"></a>
### _handle

```ml
function _handle(reply, operation)
```

Extract an opaque handle or report why the open request failed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — | SFTP response to validate and decode. |
| `operation` | `dynamic` | — | Operation name to include in a failure message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L326)

<a id="function-function-ssh-sftp-increment-function-increment-transfer-count-total-src-ssh-sftp-ml-557480161"></a>
### _increment

```ml
function _increment(transfer, count, total)
```

Advance progress by a byte count and refresh the expected size.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |
| `count` | `dynamic` | — | Bytes completed since the previous progress update. |
| `total` | `dynamic` | — | Expected file length in bytes, or void if unknown. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L165)

<a id="function-function-ssh-sftp-installdownload-function-installdownload-transfer-temporary-local-replace-permissions-src-ssh-sftp-ml-1473001330"></a>
### _installDownload

```ml
function _installDownload(transfer, temporary, local, replace, permissions)
```

Recheck cancellation and local permissions before installing a completed download.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |
| `temporary` | `dynamic` | — | Local staging path used until the download succeeds. |
| `local` | `dynamic` | — | Final local destination path. |
| `replace` | `dynamic` | — | Whether replacing the local destination has been approved. |
| `permissions` | `dynamic` | — | Local file mode selected for the completed download. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L608)

<a id="function-function-ssh-sftp-issue-function-issue-client-kind-body-src-ssh-sftp-ml-6241678"></a>
### _issue

```ml
function _issue(client, kind, body)
```

Assign a request ID and send a single operation without waiting for its reply.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `kind` | `dynamic` | — | SFTP operation code for the request. |
| `body` | `dynamic` | — | Encoded operation arguments after the request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L226)

<a id="function-function-ssh-sftp-name-function-name-reader-src-ssh-sftp-ml-1191169348"></a>
### _name

```ml
function _name(reader)
```

Read one directory entry, ignoring the server-specific long display name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — | Wire reader positioned at the start of the SFTP record. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L385)

<a id="function-function-ssh-sftp-openfile-function-openfile-client-path-mode-permissions-384-src-ssh-sftp-ml-1826848026"></a>
### _openFile

```ml
function _openFile(client, path, mode, permissions = 384)
```

Request a remote file handle with explicit creation and permission flags.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `path` | `dynamic` | — | Remote file to open or create. |
| `mode` | `dynamic` | — | SFTP access and creation flags. |
| `permissions` | `dynamic` | <code>384</code> | Permission bits requested for a new remote file. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L475)

<a id="function-function-ssh-sftp-packet-function-packet-client-src-ssh-sftp-ml-627186"></a>
### _packet

```ml
function _packet(client)
```

Read and bound the length-prefixed payload of one SFTP packet.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L208)

<a id="function-function-ssh-sftp-readbody-function-readbody-handle-offset-count-src-ssh-sftp-ml-1651663391"></a>
### _readBody

```ml
function _readBody(handle, offset, count)
```

Encode a file handle, starting offset and requested length for READ.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Remote file handle opened for reading. |
| `offset` | `dynamic` | — | Starting byte offset within the file. |
| `count` | `dynamic` | — | Requested number of bytes for this read. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L485)

<a id="function-function-ssh-sftp-readdata-function-readdata-reply-count-src-ssh-sftp-ml-1750665050"></a>
### _readData

```ml
function _readData(reply, count)
```

Validate the size and type of a file read response before returning its bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — | SFTP response to validate and decode. |
| `count` | `dynamic` | — | Requested number of bytes for this read. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L492)

<a id="function-function-ssh-sftp-readdir-function-readdir-client-handle-transfer-src-ssh-sftp-ml-1825357223"></a>
### _readDir

```ml
function _readDir(client, handle, transfer)
```

Read successive directory batches within the listing limit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `handle` | `dynamic` | — | Open remote directory handle. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L434)

<a id="function-function-ssh-sftp-readexact-function-readexact-client-size-src-ssh-sftp-ml-665404527"></a>
### _readExact

```ml
function _readExact(client, size)
```

Return exactly the requested bytes while retaining any excess channel data.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `size` | `dynamic` | — | Exact byte count required by the packet decoder. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L185)

<a id="function-function-ssh-sftp-rename-function-rename-client-temporary-remote-original-transfer-src-ssh-sftp-ml-670520351"></a>
### _rename

```ml
function _rename(client, temporary, remote, original, transfer)
```

Recheck the destination and choose the negotiated rename operation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `temporary` | `dynamic` | — | Unique path of the remote staging file. |
| `remote` | `dynamic` | — | Final remote destination path. |
| `original` | `dynamic` | — | Destination attributes observed before upload, or void for a new file. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L656)

<a id="function-function-ssh-sftp-request-function-request-client-kind-body-src-ssh-sftp-ml-1630159238"></a>
### _request

```ml
function _request(client, kind, body)
```

Send one request and collect its corresponding response.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `kind` | `dynamic` | — | SFTP operation code for the request. |
| `body` | `dynamic` | — | Encoded operation arguments after the request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L237)

<a id="function-function-ssh-sftp-requireok-function-requireok-reply-operation-src-ssh-sftp-ml-467826738"></a>
### _requireOk

```ml
function _requireOk(reply, operation)
```

Require a success status and include the failed operation in any error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — | SFTP response to validate and decode. |
| `operation` | `dynamic` | — | Operation name to include in a failure message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L317)

<a id="function-function-ssh-sftp-send-function-send-client-payload-src-ssh-sftp-ml-455779938"></a>
### _send

```ml
function _send(client, payload)
```

Write a framed SFTP payload to the subsystem channel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `payload` | `dynamic` | — | Unframed SFTP packet bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L217)

<a id="function-function-ssh-sftp-status-function-status-reply-src-ssh-sftp-ml-2092730483"></a>
### _status

```ml
function _status(reply)
```

Extract a numeric result from a status response.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reply` | `dynamic` | — | SFTP response to validate and decode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L309)

<a id="function-function-ssh-sftp-uploadbytes-function-uploadbytes-client-local-handle-transfer-src-ssh-sftp-ml-1252081172"></a>
### _uploadBytes

```ml
function _uploadBytes(client, local, handle, transfer)
```

Send local data in write batches and count acknowledged upload bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `local` | `dynamic` | — | Open local file supplying the upload bytes. |
| `handle` | `dynamic` | — | Remote staging file handle opened for writing. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L624)

<a id="function-function-ssh-sftp-uploadopened-function-uploadopened-client-local-temporary-remote-original-transfer-src-ssh-sftp-ml-1911247898"></a>
### _uploadOpened

```ml
function _uploadOpened(client, local, temporary, remote, original, transfer)
```

Create a remote staging file and publish it only after a successful transfer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `local` | `dynamic` | — | Open local file supplying the upload bytes. |
| `temporary` | `dynamic` | — | Unique path of the remote staging file. |
| `remote` | `dynamic` | — | Final remote destination path. |
| `original` | `dynamic` | — | Destination attributes observed before upload, or void for a new file. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L696)

- [ssh.sftp.Attributes](Type-ssh-sftp-attributes-40074863.md) — struct
<a id="constant-constant-ssh-sftp-attrs-const-attrs-105-src-ssh-sftp-ml-343656506"></a>
### ATTRS

```ml
const ATTRS = 105
```

Reply containing file attributes for a metadata request.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L53)

<a id="function-function-ssh-sftp-cancel-function-cancel-transfer-src-ssh-sftp-ml-1718401556"></a>
### cancel

```ml
function cancel(transfer)
```

Flag a transfer for cancellation at its next checkpoint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L146)

<a id="function-function-ssh-sftp-childpath-function-childpath-directory-name-src-ssh-sftp-ml-474168879"></a>
### childPath

```ml
function childPath(directory, name)
```

Join a remote directory and a single child name using SFTP separators.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — | Remote directory path. |
| `name` | `dynamic` | — | Single child filename. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L407)

<a id="constant-constant-ssh-sftp-chunk-const-chunk-32768-src-ssh-sftp-ml-600377290"></a>
### CHUNK

```ml
const CHUNK = 32768
```

Maximum data bytes requested or sent in one transfer block.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L65)

- [ssh.sftp.Client](Type-ssh-sftp-client-938277625.md) — struct
<a id="constant-constant-ssh-sftp-close-const-close-4-src-ssh-sftp-ml-1221150506"></a>
### CLOSE

```ml
const CLOSE = 4
```

Request to release an open file or directory handle.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L27)

<a id="function-function-ssh-sftp-close-function-close-client-src-ssh-sftp-ml-1728441820"></a>
### close

```ml
function close(client)
```

Close the SSH session channel used for file operations.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L300)

<a id="constant-constant-ssh-sftp-create-new-const-create-new-2-8-32-src-ssh-sftp-ml-309051401"></a>
### CREATE_NEW

```ml
const CREATE_NEW = 2 | 8 | 32
```

Combined write, create and exclusive flags for a new staging file.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L63)

<a id="constant-constant-ssh-sftp-data-const-data-103-src-ssh-sftp-ml-1712236438"></a>
### DATA

```ml
const DATA = 103
```

Reply containing bytes from a remote read.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L49)

<a id="function-function-ssh-sftp-download-function-download-client-remote-local-replace-transfer-src-ssh-sftp-ml-748286792"></a>
### download

```ml
function download(client, remote, local, replace, transfer)
```

Stage the remote file locally before publishing it at the requested destination.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `remote` | `dynamic` | — | Remote source path. |
| `local` | `dynamic` | — | Final local destination path. |
| `replace` | `dynamic` | — | Whether replacing the local destination has been approved. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L587)

- [ssh.sftp.Entry](Type-ssh-sftp-entry-1260296722.md) — struct
<a id="constant-constant-ssh-sftp-extended-const-extended-200-src-ssh-sftp-ml-907952088"></a>
### EXTENDED

```ml
const EXTENDED = 200
```

Packet type for a named SFTP extension request.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L55)

<a id="constant-constant-ssh-sftp-fx-eof-const-fx-eof-1-src-ssh-sftp-ml-986405557"></a>
### FX_EOF

```ml
const FX_EOF = 1
```

Status marking the end of a read or directory enumeration.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L57)

<a id="constant-constant-ssh-sftp-fx-no-such-file-const-fx-no-such-file-2-src-ssh-sftp-ml-1314015400"></a>
### FX_NO_SUCH_FILE

```ml
const FX_NO_SUCH_FILE = 2
```

Status indicating that the requested path does not exist.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L59)

<a id="constant-constant-ssh-sftp-handle-const-handle-102-src-ssh-sftp-ml-1799645733"></a>
### HANDLE

```ml
const HANDLE = 102
```

Reply carrying an opaque file or directory handle.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L47)

<a id="constant-constant-ssh-sftp-init-const-init-1-src-ssh-sftp-ml-1814801267"></a>
### INIT

```ml
const INIT = 1
```

Client packet that begins SFTP version negotiation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L21)

<a id="function-function-ssh-sftp-list-function-list-client-directory-transfer-src-ssh-sftp-ml-843012406"></a>
### list

```ml
function list(client, directory, transfer)
```

Enumerate a remote directory and release its handle afterwards.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `directory` | `dynamic` | — | Remote directory path. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L461)

<a id="constant-constant-ssh-sftp-lstat-const-lstat-7-src-ssh-sftp-ml-1665341983"></a>
### LSTAT

```ml
const LSTAT = 7
```

Request for attributes of the named path without following its last symlink.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L33)

<a id="constant-constant-ssh-sftp-max-frame-const-max-frame-262144-src-ssh-sftp-ml-437660859"></a>
### MAX_FRAME

```ml
const MAX_FRAME = 262144
```

Upper bound in bytes for an incoming SFTP packet.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L69)

<a id="constant-constant-ssh-sftp-max-list-const-max-list-5000-src-ssh-sftp-ml-1800235875"></a>
### MAX_LIST

```ml
const MAX_LIST = 5000
```

Maximum number of entries retained for a remote directory.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L71)

<a id="constant-constant-ssh-sftp-name-const-name-104-src-ssh-sftp-ml-954521877"></a>
### NAME

```ml
const NAME = 104
```

Reply containing one or more names and their attributes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L51)

<a id="function-function-ssh-sftp-newtransfer-function-newtransfer-src-ssh-sftp-ml-1839012527"></a>
### newTransfer

```ml
function newTransfer()
```

Allocate a fresh transfer with its own synchronization lock.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L140)

<a id="constant-constant-ssh-sftp-open-const-open-3-src-ssh-sftp-ml-1145644101"></a>
### OPEN

```ml
const OPEN = 3
```

Request to open a remote file with explicit access flags.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L25)

<a id="function-function-ssh-sftp-open-function-open-t-src-ssh-sftp-ml-1065972701"></a>
### open

```ml
function open(t)
```

Start the SFTP subsystem and negotiate the protocol and extension list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L282)

<a id="constant-constant-ssh-sftp-opendir-const-opendir-11-src-ssh-sftp-ml-71729284"></a>
### OPENDIR

```ml
const OPENDIR = 11
```

Request to open a directory for enumeration.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L35)

<a id="constant-constant-ssh-sftp-posix-rename-const-posix-rename-posix-rename-openssh-com-src-ssh-sftp-ml-935735283"></a>
### POSIX_RENAME

```ml
const POSIX_RENAME = "posix-rename@openssh.com"
```

OpenSSH extension name used for replacement by rename.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L75)

<a id="function-function-ssh-sftp-prepareupload-function-prepareupload-client-remote-transfer-src-ssh-sftp-ml-60111307"></a>
### prepareUpload

```ml
function prepareUpload(client, remote, transfer)
```

Inspect the upload destination between cancellation checks.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `remote` | `dynamic` | — | Final remote destination path. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L716)

<a id="function-function-ssh-sftp-progress-function-progress-transfer-src-ssh-sftp-ml-297930492"></a>
### progress

```ml
function progress(transfer)
```

Snapshot the transferred and total byte counts under the transfer lock.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L155)

<a id="constant-constant-ssh-sftp-read-const-read-5-src-ssh-sftp-ml-266958663"></a>
### READ

```ml
const READ = 5
```

Request to read a byte range at a remote file offset.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L29)

<a id="constant-constant-ssh-sftp-read-only-const-read-only-1-src-ssh-sftp-ml-512261537"></a>
### READ_ONLY

```ml
const READ_ONLY = 1
```

File access flag used when opening a download source.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L61)

<a id="constant-constant-ssh-sftp-readdir-const-readdir-12-src-ssh-sftp-ml-740962201"></a>
### READDIR

```ml
const READDIR = 12
```

Request for the next group of remote directory entries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L37)

<a id="constant-constant-ssh-sftp-realpath-const-realpath-16-src-ssh-sftp-ml-1029771205"></a>
### REALPATH

```ml
const REALPATH = 16
```

Request to resolve a path to its canonical remote spelling.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L41)

<a id="function-function-ssh-sftp-realpath-function-realpath-client-path-src-ssh-sftp-ml-1423950657"></a>
### realPath

```ml
function realPath(client, path)
```

Resolve a path through the remote server's REALPATH operation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `path` | `dynamic` | — | Remote path to canonicalize. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L395)

<a id="constant-constant-ssh-sftp-remove-const-remove-13-src-ssh-sftp-ml-1902486548"></a>
### REMOVE

```ml
const REMOVE = 13
```

Request to unlink a remote file, including an abandoned upload.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L39)

<a id="constant-constant-ssh-sftp-rename-const-rename-18-src-ssh-sftp-ml-1176753961"></a>
### RENAME

```ml
const RENAME = 18
```

Standard SFTP rename request used for new destinations.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L43)

- [ssh.sftp.Reply](Type-ssh-sftp-reply-1827069382.md) — struct
<a id="function-function-ssh-sftp-stat-function-stat-client-path-src-ssh-sftp-ml-1113775801"></a>
### stat

```ml
function stat(client, path)
```

Inspect a remote path without following the last symlink, returning void if missing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `path` | `dynamic` | — | Remote path whose attributes should be inspected. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L419)

<a id="constant-constant-ssh-sftp-status-const-status-101-src-ssh-sftp-ml-1164878036"></a>
### STATUS

```ml
const STATUS = 101
```

Reply carrying a result code and optional error text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L45)

<a id="constant-constant-ssh-sftp-timeout-const-timeout-15000-src-ssh-sftp-ml-1570858660"></a>
### TIMEOUT

```ml
const TIMEOUT = 15000
```

Transport deadline for SFTP operations in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L73)

- [ssh.sftp.Transfer](Type-ssh-sftp-transfer-788798993.md) — struct
<a id="function-function-ssh-sftp-upload-function-upload-client-local-remote-replace-transfer-src-ssh-sftp-ml-228014768"></a>
### upload

```ml
function upload(client, local, remote, replace, transfer)
```

Validate the replacement policy and upload through a temporary remote file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — | SFTP client owning the channel and request sequence. |
| `local` | `dynamic` | — | Path of the local source file. |
| `remote` | `dynamic` | — | Final remote destination path. |
| `replace` | `dynamic` | — | Whether the caller approved replacing an existing remote file. |
| `transfer` | `dynamic` | — | Shared transfer counters and cancellation state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L729)

<a id="constant-constant-ssh-sftp-version-const-version-2-src-ssh-sftp-ml-985383204"></a>
### VERSION

```ml
const VERSION = 2
```

Server packet carrying the protocol version and supported extensions.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L23)

<a id="constant-constant-ssh-sftp-window-const-window-8-src-ssh-sftp-ml-631734844"></a>
### WINDOW

```ml
const WINDOW = 8
```

Maximum number of requests in a transfer batch.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L67)

<a id="constant-constant-ssh-sftp-write-const-write-6-src-ssh-sftp-ml-1059061932"></a>
### WRITE

```ml
const WRITE = 6
```

Request to write a block at a remote file offset.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/sftp.ml#L31)
