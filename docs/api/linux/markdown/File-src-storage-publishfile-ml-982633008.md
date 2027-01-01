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

<a id="extern_function-extern-function-storage-publishfile-fchmod-extern-function-fchmod-fd-as-i32-mode-as-u32-from-libc-so-6-symbol-fchmod-returns-i32-src-storage-publishfile-ml-1594116439"></a>
### _fchmod

```ml
extern function _fchmod(fd as i32, mode as u32) from "libc.so.6" symbol "fchmod" returns i32
```

Set Linux file permissions through an already open descriptor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `i32` | — | Open file or directory descriptor. |
| `mode` | `u32` | — | File permission bits to apply. |


**Returns:** Zero on success or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L29)

<a id="extern_function-extern-function-storage-publishfile-linkfile-extern-function-linkfile-source-as-cstr-destination-as-cstr-from-libc-so-6-symbol-link-returns-i32-src-storage-publishfile-ml-464871884"></a>
### _linkFile

```ml
extern function _linkFile(source as cstr, destination as cstr) from "libc.so.6" symbol "link" returns i32
```

Publish a Linux file under an additional name without replacing an existing path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `source` | `cstr` | — | Existing staging path. |
| `destination` | `cstr` | — | Final pathname for the published file. |


**Returns:** Zero on success or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L24)

<a id="function-function-storage-publishfile-ownermode-function-ownermode-fd-directory-restrictaccess-src-storage-publishfile-ml-363422358"></a>
### _ownerMode

```ml
function _ownerMode(fd, directory, restrictAccess)
```

Never follow a symlink or change ownership. Only narrow modes of application-owned data.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fd` | `dynamic` | — | Open file or directory descriptor. |
| `directory` | `dynamic` | — | True to require a directory, false to require a regular file. |
| `restrictAccess` | `dynamic` | — | Whether to reduce permissions after checking ownership. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L72)

<a id="extern_function-extern-function-storage-publishfile-renameat2-extern-function-renameat2-sourcedir-as-i32-source-as-cstr-destinationdir-as-i32-destination-as-cstr-flags-as-u32-from-libc-so-6-symbol-renameat2-returns-i32-src-storage-publishfile-ml-359950105"></a>
### _renameAt2

```ml
extern function _renameAt2(sourceDir as i32, source as cstr, destinationDir as i32, destination as cstr, flags as u32) from "libc.so.6" symbol "renameat2" returns i32
```

Rename a staged Linux file relative to directory descriptors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sourceDir` | `i32` | — | Directory descriptor for resolving the source path. |
| `source` | `cstr` | — | Existing staging path. |
| `destinationDir` | `i32` | — | Directory descriptor for resolving the destination path. |
| `destination` | `cstr` | — | Final pathname for the published file. |
| `flags` | `u32` | — | Linux rename flags controlling replacement. |


**Returns:** Zero on success or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L19)

<a id="extern_function-extern-function-storage-publishfile-userid-extern-function-userid-from-libc-so-6-symbol-geteuid-returns-u32-src-storage-publishfile-ml-710053096"></a>
### _userId

```ml
extern function _userId() from "libc.so.6" symbol "geteuid" returns u32
```

Read the Linux user ID for file ownership checks.


**Returns:** The numeric user ID.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L32)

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

<a id="constant-constant-storage-publishfile-at-fdcwd-const-at-fdcwd-100-src-storage-publishfile-ml-1488904522"></a>
### AT_FDCWD

```ml
const AT_FDCWD = -100
```

Directory descriptor sentinel for paths relative to the working directory.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L34)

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

<a id="constant-constant-storage-publishfile-nofollow-nonblock-const-nofollow-nonblock-131072-2048-src-storage-publishfile-ml-1071995410"></a>
### NOFOLLOW_NONBLOCK

```ml
const NOFOLLOW_NONBLOCK = 131072 | 2048
```

Open flags for nonblocking inspection without following the final symlink.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L66)

<a id="function-function-storage-publishfile-ownermode-function-ownermode-path-directory-restrictaccess-src-storage-publishfile-ml-521899941"></a>
### ownerMode

```ml
function ownerMode(path, directory, restrictAccess)
```

Check ownership and file type before reading or restricting permission bits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Local filesystem entry to inspect. |
| `directory` | `dynamic` | — | True to require a directory, false to require a regular file. |
| `restrictAccess` | `dynamic` | — | Whether to reduce permissions after checking ownership. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L96)

<a id="constant-constant-storage-publishfile-rename-noreplace-const-rename-noreplace-1-src-storage-publishfile-ml-601680059"></a>
### RENAME_NOREPLACE

```ml
const RENAME_NOREPLACE = 1
```

Rename flag that requires the destination to be absent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L36)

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

<a id="constant-constant-storage-publishfile-stat-links-const-stat-links-16-src-storage-publishfile-ml-780914769"></a>
### STAT_LINKS

```ml
const STAT_LINKS = 16
```

Byte offset of the link count in the Linux x64 stat buffer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L42)

<a id="constant-constant-storage-publishfile-stat-mode-const-stat-mode-24-src-storage-publishfile-ml-1445592396"></a>
### STAT_MODE

```ml
const STAT_MODE = 24
```

Byte offset of the mode field in the Linux x64 stat buffer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L38)

<a id="constant-constant-storage-publishfile-stat-uid-const-stat-uid-28-src-storage-publishfile-ml-872049308"></a>
### STAT_UID

```ml
const STAT_UID = 28
```

Byte offset of the owner ID in the Linux x64 stat buffer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/publishfile.ml#L40)
