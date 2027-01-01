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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L73)

<a id="function-function-ui-unlock-padlock-function-padlock-app-state-src-ui-unlock-ml-2022286637"></a>
### _padlock

```ml
function _padlock(app, state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L36)

<a id="function-function-ui-unlock-rounded-function-rounded-canvas-y-width-height-insets-color-src-ui-unlock-ml-1157788736"></a>
### _rounded

```ml
function _rounded(canvas, y, width, height, insets, color)
```

Rounded shapes on the shared, rectangle-only canvas. Each inset is one row of the curve, mirrored around the centre of the 64 px canvas.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `canvas` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `insets` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L25)

<a id="function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603"></a>
### ask

```ml
function ask(app, owner, createMode, title, hint, errorText, okText)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |
| `createMode` | `dynamic` | — |  |
| `title` | `dynamic` | — |  |
| `hint` | `dynamic` | — |  |
| `errorText` | `dynamic` | — |  |
| `okText` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L49)

- [ui.unlock.Credentials](Type-ui-unlock-credentials-1971095475.md) — struct
