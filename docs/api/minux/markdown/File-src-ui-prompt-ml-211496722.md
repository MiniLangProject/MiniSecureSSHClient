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

Collect the prompt value for the selected action.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Prompt form containing the answer context. |
| `id` | `dynamic` | — | Identifier of the selected prompt action. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L27)

- [ui.prompt.Answer](Type-ui-prompt-answer-449904579.md) — struct
<a id="function-function-ui-prompt-ask-function-ask-app-owner-title-message-password-true-src-ui-prompt-ml-2104598426"></a>
### ask

```ml
function ask(app, owner, title, message, password = true)
```

Open a single-field prompt with optional password masking.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `title` | `dynamic` | — | Localized dialog title. |
| `message` | `dynamic` | — | Prompt displayed above the entry field. |
| `password` | `dynamic` | <code>true</code> | Whether the text field must mask its input. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L39)
