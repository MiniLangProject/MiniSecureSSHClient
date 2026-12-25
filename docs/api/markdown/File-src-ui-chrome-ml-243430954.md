# `src/ui/chrome.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.chrome`](Package-ui-chrome-1857661553.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="global-global-ui-chrome-classnamebytes-classnamebytes-src-ui-chrome-ml-1389317291"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the chrome class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L279)

<a id="global-global-ui-chrome-classregistered-classregistered-src-ui-chrome-ml-1924350805"></a>
### _classRegistered

```ml
_classRegistered
```

True once the chrome window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L277)

<a id="global-global-ui-chrome-procptr-procptr-src-ui-chrome-ml-1127920517"></a>
### _procPtr

```ml
_procPtr
```

Address of the chrome window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L281)

<a id="global-global-ui-chrome-states-states-src-ui-chrome-ml-845952943"></a>
### _states

```ml
_states
```

State of every live chrome, in creation order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L275)

- [ui.chrome.Chrome](Type-ui-chrome-chrome-566943275.md) — struct
<a id="function-function-ui-chrome-create-function-create-parent-x-y-width-height-src-ui-chrome-ml-110318329"></a>
### create

```ml
function create(parent, x, y, width, height)
```

Creates the chrome window that paints header, tab strip and status line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | Handle of the parent window. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L609)

<a id="function-function-ui-chrome-destroy-function-destroy-state-src-ui-chrome-ml-1857039682"></a>
### destroy

```ml
function destroy(state)
```

Destroys the chrome window and its GDI resources.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L755)

<a id="function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822"></a>
### headerHeight

```ml
function headerHeight(state)
```

Returns the height of the header and tab strip.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L708)

<a id="function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020"></a>
### move

```ml
function move(state, x, y, width, height)
```

Moves and resizes the chrome and keeps it at the bottom of the z-order.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L724)

<a id="function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556"></a>
### setAction

```ml
function setAction(state, visible)
```

Shows or hides the disconnect action in the tab row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `visible` | `dynamic` | — | True to show, false to hide. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L662)

<a id="function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976"></a>
### setActive

```ml
function setActive(state, active)
```

Selects the active tab and repaints the tab strip.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `active` | `dynamic` | — | Index of the active tab. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L650)

<a id="function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875"></a>
### setStatus

```ml
function setStatus(state, kind, text)
```

Updates the status text and colour and mirrors it into the window title.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `kind` | `dynamic` | — | The control, status or event kind. |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L675)

<a id="function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585"></a>
### setTabs

```ml
function setTabs(state, titles, states, active)
```

Replaces the tab titles, their lamp states and the active tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `titles` | `dynamic` | — | The tab titles. |
| `states` | `dynamic` | — | Per-tab lamp states. |
| `active` | `dynamic` | — | Index of the active tab. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L633)

<a id="function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034"></a>
### statusHeight

```ml
function statusHeight(state)
```

Returns the height of the status line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L714)

<a id="function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084"></a>
### takeClick

```ml
function takeClick(state)
```

Returns the pending click: >= 0 is a tab index, -2 is the disconnect action, -1 means nothing happened. The value is consumed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L689)

<a id="function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298"></a>
### takeMenu

```ml
function takeMenu(state)
```

Returns the pending menu request: >= 0 is a tab index, -1 means nothing happened. The value is consumed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L699)
