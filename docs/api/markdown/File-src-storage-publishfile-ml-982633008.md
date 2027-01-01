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

Convert a Windows security descriptor string into native storage.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `wstr` | — | Windows security descriptor in string form. |
| `revision` | `u32` | — | Security descriptor revision number. |
| `output` | `bytes` | — | Address receiving the allocated native descriptor. |
| `size` | `ptr` | — | Optional output for the descriptor size in bytes. |


**Returns:** True when Windows allocated the security descriptor.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L110)

<a id="extern_function-extern-function-storage-publishfile-localfree-extern-function-localfree-data-as-ptr-from-kernel32-dll-symbol-localfree-returns-ptr-src-storage-publishfile-ml-1546436064"></a>
### _localFree

```ml
extern function _localFree(data as ptr) from "kernel32.dll" symbol "LocalFree" returns ptr
```

Free storage returned by the Windows security descriptor converter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `ptr` | — | Native allocation returned by the Windows API. |


**Returns:** Zero on success or the original handle on failure.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L114)

<a id="extern_function-extern-function-storage-publishfile-replacefile-extern-function-replacefile-destination-as-wstr-staged-as-wstr-backup-as-ptr-flags-as-u32-exclude-as-ptr-reserved-as-ptr-from-kernel32-dll-symbol-replacefilew-returns-bool-src-storage-publishfile-ml-493441651"></a>
### _replaceFile

```ml
extern function _replaceFile(destination as wstr, staged as wstr, backup as ptr, flags as u32, exclude as ptr, reserved as ptr) from "kernel32.dll" symbol "ReplaceFileW" returns bool
```

Replace a Windows file with a staged copy using ReplaceFileW.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `destination` | `wstr` | — | Final pathname for the published file. |
| `staged` | `wstr` | — | Completed temporary file ready for publication. |
| `backup` | `ptr` | — | Optional backup path for the replaced Windows file. |
| `flags` | `u32` | — | Windows replacement flags. |
| `exclude` | `ptr` | — | Reserved exclusion argument passed as null. |
| `reserved` | `ptr` | — | Reserved argument passed as zero. |


**Returns:** True when the replacement completed.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L123)

<a id="function-function-storage-publishfile-write-function-write-handle-contents-src-storage-publishfile-ml-1660076659"></a>
### _write

```ml
function _write(handle, contents)
```

Write the complete content buffer to the staging handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Open local file handle for writing. |
| `contents` | `dynamic` | — | Bytes to store in the private file. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L192)

<a id="function-function-storage-publishfile-createprivate-function-createprivate-path-permissions-384-src-storage-publishfile-ml-1630418512"></a>
### createPrivate

```ml
function createPrivate(path, permissions = 384)
```

Create a new private file without opening an existing destination for writing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path for a new private staging file. |
| `permissions` | `dynamic` | <code>384</code> | Requested owner permission bits on Unix targets. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L167)

<a id="function-function-storage-publishfile-install-function-install-staged-destination-replace-src-storage-publishfile-ml-2118446211"></a>
### install

```ml
function install(staged, destination, replace)
```

Install a staged file from the same directory as the target. A no-replace commit must refuse files that appear after the caller inspected the path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `staged` | `dynamic` | — | Completed temporary file ready for publication. |
| `destination` | `dynamic` | — | Final pathname for the published file. |
| `replace` | `dynamic` | — | Whether an existing destination may be replaced. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L131)

<a id="function-function-storage-publishfile-saveprivate-function-saveprivate-destination-contents-replace-src-storage-publishfile-ml-513639105"></a>
### savePrivate

```ml
function savePrivate(destination, contents, replace)
```

Stage private data beside the target so publication can use one rename.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `destination` | `dynamic` | — | Final pathname for the published file. |
| `contents` | `dynamic` | — | Bytes to store in the private file. |
| `replace` | `dynamic` | — | Whether an existing destination may be replaced. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L201)
