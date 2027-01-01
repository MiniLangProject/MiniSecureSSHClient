# `src/ui/button.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.button`](Package-ui-button-278696927.md)

Reachable from entry: **yes**

## Imports

- `MiniGuiLib/minigui.ml` as `gui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency

## Declarations

<a id="function-function-ui-button-onclick-function-onclick-state-event-src-ui-button-ml-294001862"></a>
### _onClick

```ml
function _onClick(state, event)
```

Mark a button click for handling on the next desktop iteration.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Toolbar button and its pending click flag. |
| `event` | `dynamic` | — | Click notification from MiniGui. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L26)

- [ui.button.ActionButton](Type-ui-button-actionbutton-161875557.md) — struct
<a id="function-function-ui-button-applypalette-function-applypalette-control-kind-src-ui-button-ml-506746928"></a>
### applyPalette

```ml
function applyPalette(control, kind)
```

Apply the application's button colors for the requested visual role.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — | Button control to style. |
| `kind` | `dynamic` | — | Visual role determining the button palette. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L34)

<a id="function-function-ui-button-create-function-create-app-parent-id-x-y-width-height-text-kind-src-ui-button-ml-1594735032"></a>
### create

```ml
function create(app, parent, id, x, y, width, height, text, kind)
```

Create a styled button and wire its click callback to the pending flag.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `parent` | `dynamic` | — | Host window for the native MiniGui controls. |
| `id` | `dynamic` | — | Identifier unique among the parent window's controls. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `text` | `dynamic` | — | Localized button caption. |
| `kind` | `dynamic` | — | Visual role determining the button palette. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L55)

<a id="function-function-ui-button-move-function-move-state-x-y-width-height-src-ui-button-ml-310145504"></a>
### move

```ml
function move(state, x, y, width, height)
```

Set the button bounds in parent coordinates.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Toolbar button and its pending click flag. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L86)

<a id="function-function-ui-button-settext-function-settext-state-text-src-ui-button-ml-2038455907"></a>
### setText

```ml
function setText(state, text)
```

Update the caption of a hosted action button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Toolbar button and its pending click flag. |
| `text` | `dynamic` | — | Localized button caption. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L68)

<a id="function-function-ui-button-show-function-show-state-visible-src-ui-button-ml-20342220"></a>
### show

```ml
function show(state, visible)
```

Show or hide a toolbar action without recreating its control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Toolbar button and its pending click flag. |
| `visible` | `dynamic` | — | True to display the control and false to hide it. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L93)

<a id="function-function-ui-button-takeclick-function-takeclick-state-src-ui-button-ml-1110834908"></a>
### takeClick

```ml
function takeClick(state)
```

Return the pending click flag and clear it for the next poll.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Toolbar button and its pending click flag. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L74)
