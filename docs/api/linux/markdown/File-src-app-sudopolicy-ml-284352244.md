# `src/app/sudopolicy.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.sudopolicy`](Package-app-sudopolicy-311422725.md)

Reachable from entry: **yes**

## Imports

- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-app-sudopolicy-allowed-function-allowed-allowlist-command-src-app-sudopolicy-ml-1484201619"></a>
### allowed

```ml
function allowed(allowlist, command)
```

An empty allowlist allows every sudo command. Entries are command names or paths, separated by commas; `*` allows everything and `shell` covers `sudo -i`/`sudo -s`.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `allowlist` | `dynamic` | — | Comma-separated command allowlist. |
| `command` | `dynamic` | — | The command to check. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L216)

<a id="function-function-app-sudopolicy-countdown-function-countdown-now-until-src-app-sudopolicy-ml-1765158991"></a>
### countdown

```ml
function countdown(now, until)
```

Remaining time of an approval window as "m:ss".

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `now` | `dynamic` | — | Current time in milliseconds. |
| `until` | `dynamic` | — | Deadline in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L250)

<a id="function-function-app-sudopolicy-ispromptline-function-ispromptline-text-src-app-sudopolicy-ml-1174683120"></a>
### isPromptLine

```ml
function isPromptLine(text)
```

Recognises the lines sudo/pam print before reading the password. Callers only test this after a locally typed sudo command armed the expectation, so a server-printed lookalike does not trigger an injection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L180)

<a id="function-function-app-sudopolicy-mask-function-mask-text-secret-src-app-sudopolicy-ml-1789650852"></a>
### mask

```ml
function mask(text, secret)
```

Replaces a secret in text that is about to leave the application (console read for the AI). The password itself is never returned or logged.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | The text to display or inspect. |
| `secret` | `dynamic` | — | The secret bytes or text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L235)

<a id="function-function-app-sudopolicy-modefromindex-function-modefromindex-index-src-app-sudopolicy-ml-1446445981"></a>
### modeFromIndex

```ml
function modeFromIndex(index)
```

Profile modes, in the order the profile dialog shows them.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L21)

<a id="function-function-app-sudopolicy-modeindex-function-modeindex-mode-src-app-sudopolicy-ml-964280070"></a>
### modeIndex

```ml
function modeIndex(mode)
```

Returns the combo-box index for a stored sudo mode.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mode` | `dynamic` | — | The sudo mode. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L29)

<a id="function-function-app-sudopolicy-passwordpromptpending-function-passwordpromptpending-expectat-cursorline-src-app-sudopolicy-ml-249495201"></a>
### passwordPromptPending

```ml
function passwordPromptPending(expectAt, cursorLine)
```

True while a password prompt is waiting for input: a typed sudo line armed the expectation and the cursor sits on a prompt row. The session log uses this to keep a manually typed sudo password out of the transcript. The expectation is cleared by the next typed line, so this cannot hide input indefinitely.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `expectAt` | `dynamic` | — | Time the prompt was expected, or 0. |
| `cursorLine` | `dynamic` | — | Text of the cursor line. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L199)

<a id="function-function-app-sudopolicy-sudotarget-function-sudotarget-line-src-app-sudopolicy-ml-1846653763"></a>
### sudoTarget

```ml
function sudoTarget(line)
```

The sudo target of a typed line, e.g. `apt-get` for `sudo -n apt-get update`. Returns "" when no shell segment invokes sudo.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | The input line or prompt text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L160)

<a id="function-function-app-sudopolicy-windowindex-function-windowindex-seconds-src-app-sudopolicy-ml-586622072"></a>
### windowIndex

```ml
function windowIndex(seconds)
```

Returns the combo-box index for a stored approval window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `seconds` | `dynamic` | — | Window length in seconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L54)

<a id="function-function-app-sudopolicy-windowseconds-function-windowseconds-index-src-app-sudopolicy-ml-1648876033"></a>
### windowSeconds

```ml
function windowSeconds(index)
```

Confirmation window options. 0 means "ask for every invocation"; a positive value allows later sudo prompts in the same session for that many seconds.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/sudopolicy.ml#L45)
