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

Calculate the right edge available to tabs after reserving the session action.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L169)

<a id="function-function-ui-chrome-tabbutton-function-tabbutton-window-x-width-caption-fill-color-pad-8-src-ui-chrome-ml-1305895171"></a>
### _tabButton

```ml
function _tabButton(window, x, width, caption, fill, color, pad = 8)
```

Draw a tab strip button with a padded caption.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `window` | `dynamic` | — | MiniGui presentation surface used for drawing. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `caption` | `dynamic` | — | Localized button text. |
| `fill` | `dynamic` | — | Background color of the tab button. |
| `color` | `dynamic` | — | Foreground color used for the caption. |
| `pad` | `dynamic` | <code>8</code> | Horizontal padding inside the button in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L193)

<a id="function-function-ui-chrome-tabwidth-function-tabwidth-state-index-src-ui-chrome-ml-1182218302"></a>
### _tabWidth

```ml
function _tabWidth(state, index)
```

Determine how much horizontal space a tab needs for its title and indicator.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `index` | `dynamic` | — | Tab index whose width is being measured. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L178)

<a id="constant-constant-ui-chrome-action-w-const-action-w-104-src-ui-chrome-ml-126160545"></a>
### ACTION_W

```ml
const ACTION_W = 104
```

Horizontal space occupied by the session action button.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L26)

<a id="constant-constant-ui-chrome-arrow-w-const-arrow-w-30-src-ui-chrome-ml-292730497"></a>
### ARROW_W

```ml
const ARROW_W = 30
```

Width of the tab strip's overflow navigation buttons.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L28)

- [ui.chrome.Chrome](Type-ui-chrome-chrome-566943275.md) — struct
<a id="function-function-ui-chrome-create-function-create-window-src-ui-chrome-ml-1695264465"></a>
### create

```ml
function create(window)
```

Initialize the chrome with the Profiles tab selected.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `window` | `dynamic` | — | MiniGui presentation surface used for drawing. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L70)

<a id="constant-constant-ui-chrome-header-h-const-header-h-84-src-ui-chrome-ml-1406462574"></a>
### HEADER_H

```ml
const HEADER_H = 84
```

Height in pixels reserved above the active content for title and tabs.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L18)

<a id="function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822"></a>
### headerHeight

```ml
function headerHeight(state)
```

Return the vertical space reserved for the header in pixels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L76)

<a id="function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020"></a>
### move

```ml
function move(state, x, y, width, height)
```

Record the available drawing size and request a repaint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L92)

<a id="function-function-ui-chrome-onevent-function-onevent-state-event-src-ui-chrome-ml-1165034596"></a>
### onEvent

```ml
function onEvent(state, event)
```

Translate pointer input into hover changes, tab selection and menu requests.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `event` | `dynamic` | — | Pointer event delivered to the main surface. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L277)

<a id="function-function-ui-chrome-render-function-render-state-src-ui-chrome-ml-323149062"></a>
### render

```ml
function render(state)
```

Paint the header, visible tabs and status bar and refresh their hit rectangles.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L202)

<a id="function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556"></a>
### setAction

```ml
function setAction(state, visible)
```

Toggle the session action in the header.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `visible` | `dynamic` | — | True to display the control and false to hide it. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L134)

<a id="function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976"></a>
### setActive

```ml
function setActive(state, active)
```

Select an existing tab and adjust the first visible tab if necessary.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `active` | `dynamic` | — | Zero-based index of the selected tab. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L114)

<a id="function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875"></a>
### setStatus

```ml
function setStatus(state, kind, text)
```

Update the status message and its visual role.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `kind` | `dynamic` | — | Status category controlling the visual indicator. |
| `text` | `dynamic` | — | Localized status message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L144)

<a id="function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585"></a>
### setTabs

```ml
function setTabs(state, titles, states, active)
```

Replace tab titles and indicators and reconcile the visible selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |
| `titles` | `dynamic` | — | Tab captions in display order. |
| `states` | `dynamic` | — | Connection indicator for each tab. |
| `active` | `dynamic` | — | Zero-based index of the selected tab. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L104)

<a id="constant-constant-ui-chrome-status-h-const-status-h-26-src-ui-chrome-ml-474833980"></a>
### STATUS_H

```ml
const STATUS_H = 26
```

Height in pixels reserved below the content for status feedback.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L20)

<a id="function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034"></a>
### statusHeight

```ml
function statusHeight(state)
```

Return the vertical space reserved for status feedback in pixels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L82)

<a id="constant-constant-ui-chrome-tab-h-const-tab-h-30-src-ui-chrome-ml-899826897"></a>
### TAB_H

```ml
const TAB_H = 30
```

Height of a tab's clickable rectangle in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L24)

<a id="constant-constant-ui-chrome-tab-y-const-tab-y-46-src-ui-chrome-ml-1312622570"></a>
### TAB_Y

```ml
const TAB_Y = 46
```

Top position of the tab row in the main window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L22)

<a id="function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084"></a>
### takeClick

```ml
function takeClick(state)
```

Consume the tab index, minus two for the session action or minus one for no click.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L153)

<a id="function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298"></a>
### takeMenu

```ml
function takeMenu(state)
```

Consume the pending context menu index or return minus one.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Tab strip and status bar state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L161)
