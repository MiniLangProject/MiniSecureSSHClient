# `src/storage/publishfile.ml`

[Home](README.md) · [Files](Files.md)

Package: [`storage.publishfile`](Package-storage-publishfile-1845225629.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/path.ml` as `paths` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/path.ml` — external dependency

## Declarations

<a id="extern_function-extern-function-storage-publishfile-descriptor-extern-function-descriptor-value-as-wstr-revision-as-u32-output-as-bytes-size-as-ptr-from-advapi32-dll-symbol-convertstringsecuritydescriptortosecuritydescriptorw-returns-bool-src-storage-publishfile-ml-117176772"></a>
### _descriptor

```ml
extern function _descriptor(value as wstr, revision as u32, output as bytes, size as ptr) from "advapi32.dll" symbol "ConvertStringSecurityDescriptorToSecurityDescriptorW" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `wstr` | — |  |
| `revision` | `u32` | — |  |
| `output` | `bytes` | — |  |
| `size` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L62)

<a id="extern_function-extern-function-storage-publishfile-localfree-extern-function-localfree-data-as-ptr-from-kernel32-dll-symbol-localfree-returns-ptr-src-storage-publishfile-ml-1546436064"></a>
### _localFree

```ml
extern function _localFree(data as ptr) from "kernel32.dll" symbol "LocalFree" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L63)

<a id="extern_function-extern-function-storage-publishfile-replacefile-extern-function-replacefile-destination-as-wstr-staged-as-wstr-backup-as-ptr-flags-as-u32-exclude-as-ptr-reserved-as-ptr-from-kernel32-dll-symbol-replacefilew-returns-bool-src-storage-publishfile-ml-493441651"></a>
### _replaceFile

```ml
extern function _replaceFile(destination as wstr, staged as wstr, backup as ptr, flags as u32, exclude as ptr, reserved as ptr) from "kernel32.dll" symbol "ReplaceFileW" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `destination` | `wstr` | — |  |
| `staged` | `wstr` | — |  |
| `backup` | `ptr` | — |  |
| `flags` | `u32` | — |  |
| `exclude` | `ptr` | — |  |
| `reserved` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L64)

<a id="function-function-storage-publishfile-write-function-write-handle-contents-src-storage-publishfile-ml-1660076659"></a>
### _write

```ml
function _write(handle, contents)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `contents` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L124)

<a id="function-function-storage-publishfile-createprivate-function-createprivate-path-permissions-384-src-storage-publishfile-ml-1630418512"></a>
### createPrivate

```ml
function createPrivate(path, permissions = 384)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `permissions` | `dynamic` | <code>384</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L102)

<a id="function-function-storage-publishfile-install-function-install-staged-destination-replace-src-storage-publishfile-ml-2118446211"></a>
### install

```ml
function install(staged, destination, replace)
```

Install a staged file from the same directory as the target. A no-replace commit must refuse files that appear after the caller inspected the path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `staged` | `dynamic` | — |  |
| `destination` | `dynamic` | — |  |
| `replace` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L69)

<a id="function-function-storage-publishfile-saveprivate-function-saveprivate-destination-contents-replace-src-storage-publishfile-ml-513639105"></a>
### savePrivate

```ml
function savePrivate(destination, contents, replace)
```

Stage private data beside the target so publication can use one rename.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `destination` | `dynamic` | — |  |
| `contents` | `dynamic` | — |  |
| `replace` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L130)
