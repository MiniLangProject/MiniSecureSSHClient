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
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `id` | `dynamic` | — | Session identifier used to derive the log key. |
| `path` | `dynamic` | — | Path to the encrypted session log. |
| `cutoff` | `dynamic` | — | Oldest retained session timestamp in epoch milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L88)

<a id="function-function-log-policy-ages-function-ages-src-log-policy-ml-691744169"></a>
### ages

```ml
function ages()
```

Return the available retention periods in days.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L27)

<a id="function-function-log-policy-expire-function-expire-v-directory-days-now-src-log-policy-ml-321541797"></a>
### expire

```ml
function expire(v, directory, days, now)
```

Run after recovery at unlock, before this client can start a session. Ignore unreadable, incomplete, unrecognized and still staged files.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `directory` | `dynamic` | — | Directory containing the session log files. |
| `days` | `dynamic` | — | Retention period in days, zero to keep all logs. |
| `now` | `dynamic` | — | Current UTC time in milliseconds since the Unix epoch. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L107)

<a id="function-function-log-policy-index-function-index-values-number-src-log-policy-ml-570187716"></a>
### index

```ml
function index(values, number)
```

Find the selected option index or return the default index zero.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `values` | `dynamic` | — | Supported choices in menu order. |
| `number` | `dynamic` | — | Stored value to locate in the option list. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L34)

<a id="function-function-log-policy-limits-function-limits-src-log-policy-ml-460405621"></a>
### limits

```ml
function limits()
```

Return the supported per-session size caps in bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L22)

<a id="function-function-log-policy-load-function-load-v-src-log-policy-ml-2073214513"></a>
### load

```ml
function load(v)
```

Load logging preferences and fall back to metadata-only logging for invalid settings.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L43)

<a id="function-function-log-policy-record-function-record-settings-log-kind-text-src-log-policy-ml-660108867"></a>
### record

```ml
function record(settings, log, kind, text)
```

Apply the console content policy and append the event within the size cap.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `settings` | `dynamic` | — | Active content and size policy. |
| `log` | `dynamic` | — | Open encrypted session log. |
| `kind` | `dynamic` | — | Event name used to identify console operations. |
| `text` | `dynamic` | — | Entry payload before applying the content policy. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L75)

<a id="function-function-log-policy-save-function-save-v-current-full-maxbytes-days-src-log-policy-ml-713961081"></a>
### save

```ml
function save(v, current, full, maxBytes, days)
```

Persist the logging policy and update the live settings object.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `current` | `dynamic` | — | In-memory policy to update after saving. |
| `full` | `dynamic` | — | True to retain AI console contents, false for metadata only. |
| `maxBytes` | `dynamic` | — | Limit in bytes per session, zero for no cap. |
| `days` | `dynamic` | — | Retention period in days, zero to keep all logs. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/policy.ml#L60)

- [log.policy.Settings](Type-log-policy-settings-805180406.md) — struct
