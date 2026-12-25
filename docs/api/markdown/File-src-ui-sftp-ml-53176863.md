# `src/ui/sftp.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.sftp`](Package-ui-sftp-763259842.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ssh/sftp.ml` as `sftp` → [src/ssh/sftp.ml](File-src-ssh-sftp-ml-228722083.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `ui/form.ml` as `form` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)

## Declarations

<a id="function-function-ui-sftp-action-function-action-ui-id-src-ui-sftp-ml-240032670"></a>
### _action

```ml
function _action(ui, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ui` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L219)

<a id="function-function-ui-sftp-basename-function-basename-path-src-ui-sftp-ml-2075578642"></a>
### _baseName

```ml
function _baseName(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L152)

<a id="global-global-ui-sftp-browser-browser-src-ui-sftp-ml-1001659785"></a>
### _browser

```ml
_browser
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L44)

<a id="function-function-ui-sftp-confirmupload-function-confirmupload-browser-job-info-src-ui-sftp-ml-1791319984"></a>
### _confirmUpload

```ml
function _confirmUpload(browser, job, info)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |
| `job` | `dynamic` | — |  |
| `info` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L98)

<a id="function-function-ui-sftp-displayname-function-displayname-name-src-ui-sftp-ml-1773422560"></a>
### _displayName

```ml
function _displayName(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L78)

<a id="function-function-ui-sftp-download-function-download-browser-entry-remote-src-ui-sftp-ml-419909651"></a>
### _download

```ml
function _download(browser, entry, remote)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |
| `entry` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L167)

<a id="function-function-ui-sftp-idle-function-idle-ui-src-ui-sftp-ml-631725982"></a>
### _idle

```ml
function _idle(_ui)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ui` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L120)

<a id="function-function-ui-sftp-onaction-function-onaction-ui-id-src-ui-sftp-ml-847265341"></a>
### _onAction

```ml
function _onAction(_ui, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ui` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L184)

<a id="function-function-ui-sftp-showlist-function-showlist-browser-result-src-ui-sftp-ml-751822666"></a>
### _showList

```ml
function _showList(browser, result)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |
| `result` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L82)

<a id="function-function-ui-sftp-start-function-start-browser-kind-remote-local-replace-false-src-ui-sftp-ml-1665261539"></a>
### _start

```ml
function _start(browser, kind, remote, local = "", replace = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `remote` | `dynamic` | — |  |
| `local` | `dynamic` | `""` |  |
| `replace` | `dynamic` | `false` |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L65)

<a id="function-function-ui-sftp-status-function-status-browser-text-src-ui-sftp-ml-1390713722"></a>
### _status

```ml
function _status(browser, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L46)

<a id="function-function-ui-sftp-upload-function-upload-browser-src-ui-sftp-ml-356363867"></a>
### _upload

```ml
function _upload(browser)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L159)

<a id="function-function-ui-sftp-worker-function-worker-job-src-ui-sftp-ml-446323314"></a>
### _worker

```ml
function _worker(job)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L53)

- [ui.sftp.Browser](Type-ui-sftp-browser-2101727852.md) — struct
- [ui.sftp.Operation](Type-ui-sftp-operation-1982586813.md) — struct
<a id="function-function-ui-sftp-show-function-show-app-owner-client-label-src-ui-sftp-ml-1676774902"></a>
### show

```ml
function show(app, owner, client, label)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |
| `client` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L226)
