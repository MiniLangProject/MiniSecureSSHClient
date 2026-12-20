# `src/app/probe.ml`

[Home](README.md) · [Files](Files.md)

Package: [`app.probe`](Package-app-probe-271158664.md)

Reachable from entry: **yes**

## Imports

- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-app-probe-frombanner-function-frombanner-serverversion-src-app-probe-ml-322120616"></a>
### fromBanner

```ml
function fromBanner(serverVersion)
```

Banner heuristic, e.g. "SSH-2.0-OpenSSH_9.6p1 Ubuntu-3ubuntu13".

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `serverVersion` | `dynamic` | — | The server version banner. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/probe.ml#L86)

<a id="function-function-app-probe-fromlogintext-function-fromlogintext-text-src-app-probe-ml-139738130"></a>
### fromLoginText

```ml
function fromLoginText(text)
```

Parses the first text a server prints after login. The MOTD of Ubuntu, Debian, Alpine and similar systems starts with "Welcome to <name> ..." and carries the exact release ("Ubuntu 24.04.5 LTS"). Only a name with a version digit is accepted, so a partially received line does not replace a better cached name; the SSH banner remains the fallback in the caller.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/probe.ml#L117)
