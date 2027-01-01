# `ui.chrome.Chrome`

[Home](README.md) · [Source file](File-src-ui-chrome-ml-243430954.md)

<a id="struct-struct-ui-chrome-chrome-struct-chrome-src-ui-chrome-ml-216934096"></a>
## Chrome

```ml
struct Chrome
```

Drawing and hit-test state of the main tab strip and status bar.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L31)

## Members

<a id="field-field-ui-chrome-chrome-action-action-false-src-ui-chrome-ml-1914867394"></a>
### action

```ml
action = false
```

Whether the session action is visible.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L55)

<a id="field-field-ui-chrome-chrome-actionhover-actionhover-false-src-ui-chrome-ml-1494915882"></a>
### actionHover

```ml
actionHover = false
```

Whether the pointer is over the session action.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L53)

<a id="field-field-ui-chrome-chrome-active-active-0-src-ui-chrome-ml-1274471207"></a>
### active

```ml
active = 0
```

Index of the selected tab, with Profiles at zero.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L43)

<a id="field-field-ui-chrome-chrome-boxes-boxes-src-ui-chrome-ml-548719799"></a>
### boxes

```ml
boxes = []
```

Hit rectangles built while painting the visible tabs.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L47)

<a id="field-field-ui-chrome-chrome-click-click-1-src-ui-chrome-ml-1284844953"></a>
### click

```ml
click = -1
```

Pending click result, cleared after delivery to the application.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L59)

<a id="field-field-ui-chrome-chrome-dirty-dirty-true-src-ui-chrome-ml-688518959"></a>
### dirty

```ml
dirty = true
```

Whether the header and status bar need repainting.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L57)

<a id="field-field-ui-chrome-chrome-first-first-0-src-ui-chrome-ml-766241779"></a>
### first

```ml
first = 0
```

Leftmost tab shown when the tab strip overflows.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L45)

<a id="field-field-ui-chrome-chrome-height-height-0-src-ui-chrome-ml-17921373"></a>
### height

```ml
height = 0
```

Current height of the drawing area in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L41)

<a id="field-field-ui-chrome-chrome-hover-hover-1-src-ui-chrome-ml-1794236845"></a>
### hover

```ml
hover = -1
```

Index of the tab under the pointer, or minus one.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L51)

<a id="field-field-ui-chrome-chrome-kind-kind-idle-src-ui-chrome-ml-2133619989"></a>
### kind

```ml
kind = "idle"
```

Visual role of the status message.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L63)

<a id="field-field-ui-chrome-chrome-menu-menu-1-src-ui-chrome-ml-595367895"></a>
### menu

```ml
menu = -1
```

Tab awaiting a context menu, or minus one when idle.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L61)

<a id="field-field-ui-chrome-chrome-more-more-false-src-ui-chrome-ml-1554591312"></a>
### more

```ml
more = false
```

Whether more tabs remain beyond the visible strip.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L49)

<a id="field-field-ui-chrome-chrome-states-states-src-ui-chrome-ml-976666402"></a>
### states

```ml
states
```

Per-tab connection states used for status indicators.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L37)

<a id="field-field-ui-chrome-chrome-tabs-tabs-src-ui-chrome-ml-358988502"></a>
### tabs

```ml
tabs
```

Localized tab titles in display order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L35)

<a id="field-field-ui-chrome-chrome-text-text-src-ui-chrome-ml-107445329"></a>
### text

```ml
text = ""
```

Localized message shown in the bottom status area.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L65)

<a id="field-field-ui-chrome-chrome-width-width-0-src-ui-chrome-ml-1497406583"></a>
### width

```ml
width = 0
```

Current width of the drawing area in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L39)

<a id="field-field-ui-chrome-chrome-window-window-src-ui-chrome-ml-1321684630"></a>
### window

```ml
window
```

Presentation surface receiving the header and status drawings.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L33)
