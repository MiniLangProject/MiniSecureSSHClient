# `src/ui/button.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.button`](Package-ui-button-278696927.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="global-global-ui-button-classnamebytes-classnamebytes-src-ui-button-ml-241546051"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the button class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L181)

<a id="global-global-ui-button-classregistered-classregistered-src-ui-button-ml-379856701"></a>
### _classRegistered

```ml
_classRegistered
```

True once the button window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L179)

<a id="global-global-ui-button-procptr-procptr-src-ui-button-ml-103465733"></a>
### _procPtr

```ml
_procPtr
```

Address of the shared button window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L183)

<a id="global-global-ui-button-states-states-src-ui-button-ml-1392107935"></a>
### _states

```ml
_states
```

State of every live button, in creation order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L177)

- [ui.button.Btn](Type-ui-button-btn-95741169.md) — struct
<a id="function-function-ui-button-create-function-create-parent-x-y-width-height-text-kind-src-ui-button-ml-546106880"></a>
### create

```ml
function create(parent, x, y, width, height, text, kind)
```

Creates a flat owner-drawn button as a child window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | Handle of the parent window. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |
| `text` | `dynamic` | — | The text to display or inspect. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L375)

<a id="function-function-ui-button-destroy-function-destroy-state-src-ui-button-ml-187187794"></a>
### destroy

```ml
function destroy(state)
```

Destroys the button window and releases its font.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L463)

<a id="function-function-ui-button-move-function-move-state-x-y-width-height-src-ui-button-ml-310145504"></a>
### move

```ml
function move(state, x, y, width, height)
```

Moves and resizes the button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L436)

<a id="function-function-ui-button-settext-function-settext-state-text-src-ui-button-ml-2038455907"></a>
### setText

```ml
function setText(state, text)
```

Replaces the button caption and repaints the button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L395)

<a id="function-function-ui-button-show-function-show-state-visible-src-ui-button-ml-20342220"></a>
### show

```ml
function show(state, visible)
```

Shows or hides the button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `visible` | `dynamic` | — | True to show, false to hide. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L445)

<a id="function-function-ui-button-takeclick-function-takeclick-state-src-ui-button-ml-1110834908"></a>
### takeClick

```ml
function takeClick(state)
```

Returns true once after the user clicked the button and clears the flag.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L423)
