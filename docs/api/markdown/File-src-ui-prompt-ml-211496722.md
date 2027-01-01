# `src/ui/prompt.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.prompt`](Package-ui-prompt-1308742373.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `ui/form.ml` as `form` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)

## Declarations

<a id="function-function-ui-prompt-confirm-function-confirm-state-id-src-ui-prompt-ml-893892183"></a>
### _confirm

```ml
function _confirm(state, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L21)

- [ui.prompt.Answer](Type-ui-prompt-answer-449904579.md) — struct
<a id="function-function-ui-prompt-ask-function-ask-app-owner-title-message-password-true-src-ui-prompt-ml-2104598426"></a>
### ask

```ml
function ask(app, owner, title, message, password = true)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |
| `title` | `dynamic` | — |  |
| `message` | `dynamic` | — |  |
| `password` | `dynamic` | <code>true</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L27)
