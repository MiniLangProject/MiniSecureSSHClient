# `src/log/policy.ml`

[Home](README.md) · [Files](Files.md)

Package: [`log.policy`](Package-log-policy-344873127.md)

Reachable from entry: **yes**

## Imports

- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="function-function-log-policy-expired-function-expired-v-id-path-cutoff-src-log-policy-ml-649432444"></a>
### _expired

```ml
function _expired(v, id, path, cutoff)
```

Never expire by filename, modification time or just the first frame. Every frame must authenticate and the final one must close the session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |
| `cutoff` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L62)

<a id="function-function-log-policy-ages-function-ages-src-log-policy-ml-691744169"></a>
### ages

```ml
function ages()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L21)

<a id="function-function-log-policy-expire-function-expire-v-directory-days-now-src-log-policy-ml-321541797"></a>
### expire

```ml
function expire(v, directory, days, now)
```

Run after recovery at unlock, before this client can start a session. Ignore unreadable, incomplete, unrecognized and still staged files.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `days` | `dynamic` | — |  |
| `now` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L77)

<a id="function-function-log-policy-index-function-index-values-number-src-log-policy-ml-570187716"></a>
### index

```ml
function index(values, number)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `values` | `dynamic` | — |  |
| `number` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L25)

<a id="function-function-log-policy-limits-function-limits-src-log-policy-ml-460405621"></a>
### limits

```ml
function limits()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L17)

<a id="function-function-log-policy-load-function-load-v-src-log-policy-ml-2073214513"></a>
### load

```ml
function load(v)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L32)

<a id="function-function-log-policy-record-function-record-settings-log-kind-text-src-log-policy-ml-660108867"></a>
### record

```ml
function record(settings, log, kind, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `settings` | `dynamic` | — |  |
| `log` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L53)

<a id="function-function-log-policy-save-function-save-v-current-full-maxbytes-days-src-log-policy-ml-713961081"></a>
### save

```ml
function save(v, current, full, maxBytes, days)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `current` | `dynamic` | — |  |
| `full` | `dynamic` | — |  |
| `maxBytes` | `dynamic` | — |  |
| `days` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L43)

- [log.policy.Settings](Type-log-policy-settings-805180406.md) — struct
