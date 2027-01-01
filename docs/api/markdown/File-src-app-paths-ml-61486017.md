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
