# `src/ui/logsettings.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.logsettings`](Package-ui-logsettings-1817159698.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `log/policy.ml` as `policy` → [src/log/policy.ml](File-src-log-policy-ml-678687714.md)
- `ui/form.ml` as `form` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)

## Declarations

<a id="function-function-ui-logsettings-action-function-action-ui-id-src-ui-logsettings-ml-116515240"></a>
### _action

```ml
function _action(ui, id)
```

Validate a settings action and persist the selected logging policy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ui` | `dynamic` | — | Form hosting the log settings controls. |
| `id` | `dynamic` | — | Identifier of the selected settings action. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logsettings.ml#L15)

<a id="global-global-ui-logsettings-dialog-dialog-src-ui-logsettings-ml-164493757"></a>
### _dialog

```ml
_dialog
```

Controls and selections of the current log settings dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logsettings.ml#L10)

<a id="function-function-ui-logsettings-show-function-show-app-owner-v-settings-src-ui-logsettings-ml-19814352"></a>
### show

```ml
function show(app, owner, v, settings)
```

Present the content, size limit and retention choices for session logs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `settings` | `dynamic` | — | In-memory logging policy to display and update. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logsettings.ml#L34)
