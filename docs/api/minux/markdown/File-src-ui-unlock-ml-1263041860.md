# `src/ui/unlock.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.unlock`](Package-ui-unlock-286264551.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `gui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ui/form.ml` as `form` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)

## Declarations

<a id="function-function-ui-unlock-confirm-function-confirm-state-id-src-ui-unlock-ml-1843763847"></a>
### _confirm

```ml
function _confirm(state, id)
```

Capture both input values before the form clears its secret controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Vault unlock or creation form. |
| `id` | `dynamic` | — | Identifier of the submitted action. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L97)

<a id="function-function-ui-unlock-padlock-function-padlock-app-state-src-ui-unlock-ml-2022286637"></a>
### _padlock

```ml
function _padlock(app, state)
```

Create the padlock illustration between the unlock title and password prompt.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `state` | `dynamic` | — | Vault unlock or creation form. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L49)

<a id="function-function-ui-unlock-rounded-function-rounded-canvas-y-width-height-insets-color-src-ui-unlock-ml-1157788736"></a>
### _rounded

```ml
function _rounded(canvas, y, width, height, insets, color)
```

Rounded shapes on the shared, rectangle-only canvas. Each inset is one row of the curve, mirrored around the centre of the 64 px canvas.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `canvas` | `dynamic` | — | MiniGui canvas for the lock illustration. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `insets` | `dynamic` | — | Per-row margins forming the curved edges. |
| `color` | `dynamic` | — | Fill color of the rounded shape. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L35)

<a id="function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603"></a>
### ask

```ml
function ask(app, owner, createMode, title, hint, errorText, okText)
```

Collect the master password and optional confirmation in a modal dialog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `createMode` | `dynamic` | — | Whether to request a second password for confirmation. |
| `title` | `dynamic` | — | Localized dialog title. |
| `hint` | `dynamic` | — | Instructions displayed above the password field. |
| `errorText` | `dynamic` | — | Validation feedback from the previous submission. |
| `okText` | `dynamic` | — | Caption of the primary form action. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L70)

- [ui.unlock.Credentials](Type-ui-unlock-credentials-1971095475.md) — struct
