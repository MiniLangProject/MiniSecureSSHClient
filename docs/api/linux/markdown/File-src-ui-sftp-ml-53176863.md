# `src/ui/sftp.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.sftp`](Package-ui-sftp-763259842.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ssh/metrics.ml` as `metrics` → [src/ssh/metrics.ml](File-src-ssh-metrics-ml-2110431289.md)
- `ssh/sftp.ml` as `sftp` → [src/ssh/sftp.ml](File-src-ssh-sftp-ml-228722083.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `ui/form.ml` as `form` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)
- `ui/stats.ml` as `stats` → [src/ui/stats.ml](File-src-ui-stats-ml-709487531.md)

## Declarations

<a id="function-function-ui-sftp-action-function-action-ui-id-src-ui-sftp-ml-240032670"></a>
### _action

```ml
function _action(ui, id)
```

Handle a browser command and surface any operation error in the status label.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ui` | `dynamic` | — | Modal form forwarding the browser action. |
| `id` | `dynamic` | — | Browser button action identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L372)

<a id="function-function-ui-sftp-basename-function-basename-path-src-ui-sftp-ml-2075578642"></a>
### _baseName

```ml
function _baseName(path)
```

Extract the filename component of a local or remote path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | File path whose final component is required. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L288)

<a id="global-global-ui-sftp-browser-browser-src-ui-sftp-ml-1001659785"></a>
### _browser

```ml
_browser
```

Browser currently receiving modal callbacks.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L84)

<a id="function-function-ui-sftp-confirmupload-function-confirmupload-browser-job-info-src-ui-sftp-ml-1791319984"></a>
### _confirmUpload

```ml
function _confirmUpload(browser, job, info)
```

Check the remote destination and ask before replacing a regular file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `job` | `dynamic` | — | File operation and its associated worker state. |
| `info` | `dynamic` | — | Current destination attributes, or void if the file is absent. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L161)

<a id="function-function-ui-sftp-connect-function-connect-browser-src-ui-sftp-ml-582996967"></a>
### _connect

```ml
function _connect(browser)
```

Invoke the deferred connector and prepare the initial directory request.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L200)

<a id="function-function-ui-sftp-displayname-function-displayname-name-src-ui-sftp-ml-1773422560"></a>
### _displayName

```ml
function _displayName(name)
```

Prepare a remote filename for the single-line directory listing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — | Raw remote directory entry name. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L134)

<a id="function-function-ui-sftp-download-function-download-browser-entry-remote-src-ui-sftp-ml-419909651"></a>
### _download

```ml
function _download(browser, entry, remote)
```

Choose a local destination and start downloading the remote entry.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `entry` | `dynamic` | — | Selected remote file metadata. |
| `remote` | `dynamic` | — | Full remote source path. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L309)

<a id="function-function-ui-sftp-idle-function-idle-ui-src-ui-sftp-ml-631725982"></a>
### _idle

```ml
function _idle(_ui)
```

Advance connection setup or poll the active job between UI events.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ui` | `dynamic` | — | Form supplied by the dialog callback. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L243)

<a id="function-function-ui-sftp-measuretransfer-function-measuretransfer-browser-job-src-ui-sftp-ml-1660954720"></a>
### _measureTransfer

```ml
function _measureTransfer(browser, job)
```

Record only the transfer bytes added since the previous poll.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `job` | `dynamic` | — | File operation and its associated worker state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L222)

<a id="function-function-ui-sftp-onaction-function-onaction-ui-id-src-ui-sftp-ml-847265341"></a>
### _onAction

```ml
function _onAction(_ui, id)
```

Dispatch file navigation, transfer, statistics and cancellation commands.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ui` | `dynamic` | — | Form supplied by the dialog callback. |
| `id` | `dynamic` | — | Browser button action identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L329)

<a id="function-function-ui-sftp-showlist-function-showlist-browser-result-src-ui-sftp-ml-751822666"></a>
### _showList

```ml
function _showList(browser, result)
```

Replace the listing and path label with a completed directory result.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `result` | `dynamic` | — | Directory listing returned by the worker. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L141)

<a id="function-function-ui-sftp-start-function-start-browser-kind-remote-local-replace-false-progress-void-src-ui-sftp-ml-924729925"></a>
### _start

```ml
function _start(browser, kind, remote, local = "", replace = false, progress = void)
```

Start a background file operation with optional shared progress state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `kind` | `dynamic` | — | Requested directory, upload or download operation. |
| `remote` | `dynamic` | — | Remote path for the requested operation. |
| `local` | `dynamic` | <code>&#34;&#34;</code> | Optional local source or destination path. |
| `replace` | `dynamic` | <code>false</code> | Whether the destination may be overwritten. |
| `progress` | `dynamic` | <code>void</code> | Optional progress object retained between operation phases. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L117)

<a id="function-function-ui-sftp-transferidle-function-transferidle-browser-src-ui-sftp-ml-1995299475"></a>
### _transferIdle

```ml
function _transferIdle(browser)
```

Update an active transfer while its statistics dialog is open.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L234)

<a id="function-function-ui-sftp-upload-function-upload-browser-src-ui-sftp-ml-356363867"></a>
### _upload

```ml
function _upload(browser)
```

Choose a local source and begin the upload destination check.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L297)

<a id="function-function-ui-sftp-worker-function-worker-job-src-ui-sftp-ml-446323314"></a>
### _worker

```ml
function _worker(job)
```

Run a directory or transfer request on the browser worker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — | File operation and its associated worker state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L98)

- [ui.sftp.Browser](Type-ui-sftp-browser-2101727852.md) — struct
<a id="function-function-ui-sftp-openingcancelled-function-openingcancelled-browser-src-ui-sftp-ml-1179768595"></a>
### openingCancelled

```ml
function openingCancelled(browser)
```

Setup is advanced by the UI thread, which can still service the modal window while an SSH worker waits. Both buttons can stop the separate connection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L186)

- [ui.sftp.Operation](Type-ui-sftp-operation-1982586813.md) — struct
<a id="function-function-ui-sftp-setstatus-function-setstatus-browser-text-src-ui-sftp-ml-166385560"></a>
### setStatus

```ml
function setStatus(browser, text)
```

Change the progress label only when the status text differs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `text` | `dynamic` | — | New connection status or transfer progress message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L89)

<a id="function-function-ui-sftp-show-function-show-app-owner-label-connect-context-meter-pump-src-ui-sftp-ml-1821652203"></a>
### show

```ml
function show(app, owner, label, connect, context, meter, pump)
```

Run the SFTP browser with a deferred connector and a shared session meter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `label` | `dynamic` | — | Description of the session displayed in transfer statistics. |
| `connect` | `dynamic` | — | Callback that establishes the SFTP channel. |
| `context` | `dynamic` | — | Tab data passed to the connection callback. |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `pump` | `dynamic` | — | Desktop event callback invoked during file operations. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L387)
