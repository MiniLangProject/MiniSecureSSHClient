# `src/app/paths.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.paths`](Package-app-paths-352730202.md)

Reachable from entry: **yes**

## Imports

- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/path.ml` as `path` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/path.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `storage/publishfile.ml` as `publishfile` → [src/storage/publishfile.ml](File-src-storage-publishfile-ml-982633008.md)

## Declarations

<a id="extern_function-extern-function-app-paths-desktophome-extern-function-desktophome-from-libminigui-minux-so-symbol-mgs-user-home-returns-cstr-src-app-paths-ml-436124659"></a>
### _desktopHome

```ml
extern function _desktopHome() from "libminigui_minux.so" symbol "mgs_user_home" returns cstr
```

MinUX desktop launches supply display settings but may omit HOME.


**Returns:** Home directory reported by the MinUX desktop.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L14)

<a id="extern_function-extern-function-app-paths-mkdir-extern-function-mkdir-path-as-cstr-mode-as-u32-from-libc-so-1-symbol-mkdir-returns-i32-src-app-paths-ml-654573695"></a>
### _mkdir

```ml
extern function _mkdir(path as cstr, mode as u32) from "libc.so.1" symbol "mkdir" returns i32
```

Create a MinUX directory with the requested permission bits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `cstr` | — | Directory path to create. |
| `mode` | `u32` | — | Requested directory permissions before applying the process mask. |


**Returns:** Zero on success or a negative error.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L20)

<a id="extern_function-extern-function-app-paths-umask-extern-function-umask-mask-as-u32-from-libc-so-1-symbol-umask-returns-u32-src-app-paths-ml-66307603"></a>
### _umask

```ml
extern function _umask(mask as u32) from "libc.so.1" symbol "umask" returns u32
```

Set the process file creation mask on MinUX.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mask` | `u32` | — | Permission bits to clear on newly created filesystem entries. |


**Returns:** The previous permission mask.

[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L24)

<a id="function-function-app-paths-datadirectory-function-datadirectory-src-app-paths-ml-556705727"></a>
### dataDirectory

```ml
function dataDirectory()
```

This path is also used before the vault has been opened.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L79)

<a id="function-function-app-paths-ensuredirectory-function-ensuredirectory-directory-src-app-paths-ml-729665344"></a>
### ensureDirectory

```ml
function ensureDirectory(directory)
```

Create a missing directory and report any failure to make it available.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — | Directory to create along with missing parents. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L102)

<a id="function-function-app-paths-privatedefaults-function-privatedefaults-src-app-paths-ml-1319609675"></a>
### privateDefaults

```ml
function privateDefaults()
```

Set before any workers start, including SQLite journal and log creation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L38)

<a id="function-function-app-paths-privatedirectory-function-privatedirectory-directory-src-app-paths-ml-501003214"></a>
### privateDirectory

```ml
function privateDirectory(directory)
```

Ensure the application's private directory exists and apply owner access where supported.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — | Private application directory to prepare. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L47)

<a id="function-function-app-paths-protectexisting-function-protectexisting-path-src-app-paths-ml-952172334"></a>
### protectExisting

```ml
function protectExisting(path)
```

Apply owner-only file permissions to an existing path on supported systems.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Existing application file to protect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L57)

<a id="function-function-app-paths-protectlogs-function-protectlogs-directory-src-app-paths-ml-1435619502"></a>
### protectLogs

```ml
function protectLogs(directory)
```

Do not change arbitrary parent directories or follow links. The private directory itself protects entries that cannot be tightened individually.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — | Directory containing encrypted logs and pending replacements. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/paths.ml#L67)
