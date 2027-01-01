# `src/ui/chrome.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.chrome`](Package-ui-chrome-1857661553.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/surface.ml` as `surface` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/surface.ml2` — external dependency

## Declarations

<a id="function-function-ui-chrome-right-function-right-state-src-ui-chrome-ml-1924261378"></a>
### _right

```ml
function _right(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L112)

<a id="function-function-ui-chrome-tabbutton-function-tabbutton-window-x-width-caption-fill-color-pad-8-src-ui-chrome-ml-1305895171"></a>
### _tabButton

```ml
function _tabButton(window, x, width, caption, fill, color, pad = 8)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `window` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `caption` | `dynamic` | — |  |
| `fill` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |
| `pad` | `dynamic` | <code>8</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L125)

<a id="function-function-ui-chrome-tabwidth-function-tabwidth-state-index-src-ui-chrome-ml-1182218302"></a>
### _tabWidth

```ml
function _tabWidth(state, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L118)

<a id="constant-constant-ui-chrome-action-w-const-action-w-104-src-ui-chrome-ml-126160545"></a>
### ACTION_W

```ml
const ACTION_W = 104
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L21)

<a id="constant-constant-ui-chrome-arrow-w-const-arrow-w-30-src-ui-chrome-ml-292730497"></a>
### ARROW_W

```ml
const ARROW_W = 30
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L22)

- [ui.chrome.Chrome](Type-ui-chrome-chrome-566943275.md) — struct
<a id="function-function-ui-chrome-create-function-create-window-src-ui-chrome-ml-1695264465"></a>
### create

```ml
function create(window)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `window` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L44)

<a id="constant-constant-ui-chrome-header-h-const-header-h-84-src-ui-chrome-ml-1406462574"></a>
### HEADER_H

```ml
const HEADER_H = 84
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L17)

<a id="function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822"></a>
### headerHeight

```ml
function headerHeight(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L48)

<a id="function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020"></a>
### move

```ml
function move(state, x, y, width, height)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L56)

<a id="function-function-ui-chrome-onevent-function-onevent-state-event-src-ui-chrome-ml-1165034596"></a>
### onEvent

```ml
function onEvent(state, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L204)

<a id="function-function-ui-chrome-render-function-render-state-src-ui-chrome-ml-323149062"></a>
### render

```ml
function render(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L132)

<a id="function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556"></a>
### setAction

```ml
function setAction(state, visible)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `visible` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L87)

<a id="function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976"></a>
### setActive

```ml
function setActive(state, active)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `active` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L70)

<a id="function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875"></a>
### setStatus

```ml
function setStatus(state, kind, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L93)

<a id="function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585"></a>
### setTabs

```ml
function setTabs(state, titles, states, active)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `titles` | `dynamic` | — |  |
| `states` | `dynamic` | — |  |
| `active` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L63)

<a id="constant-constant-ui-chrome-status-h-const-status-h-26-src-ui-chrome-ml-474833980"></a>
### STATUS_H

```ml
const STATUS_H = 26
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L18)

<a id="function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034"></a>
### statusHeight

```ml
function statusHeight(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L52)

<a id="constant-constant-ui-chrome-tab-h-const-tab-h-30-src-ui-chrome-ml-899826897"></a>
### TAB_H

```ml
const TAB_H = 30
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L20)

<a id="constant-constant-ui-chrome-tab-y-const-tab-y-46-src-ui-chrome-ml-1312622570"></a>
### TAB_Y

```ml
const TAB_Y = 46
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L19)

<a id="function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084"></a>
### takeClick

```ml
function takeClick(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L100)

<a id="function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298"></a>
### takeMenu

```ml
function takeMenu(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L106)
