# `ui.chrome.Chrome`

[Home](README.md) · [Source file](File-src-ui-chrome-ml-243430954.md)

<a id="struct-struct-ui-chrome-chrome-struct-chrome-src-ui-chrome-ml-216934096"></a>
## Chrome

```ml
struct Chrome
```

Chrome state: tabs, widths, active tab, action button, status line and GDI resources.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L164)

## Members

<a id="field-field-ui-chrome-chrome-actionhover-actionhover-src-ui-chrome-ml-206189302"></a>
### actionHover

```ml
actionHover
```

Flag that the pointer rests on the disconnect action.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L184)

<a id="field-field-ui-chrome-chrome-actionvisible-actionvisible-src-ui-chrome-ml-1291284590"></a>
### actionVisible

```ml
actionVisible
```

Flag that shows the disconnect action in the tab row.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L180)

<a id="field-field-ui-chrome-chrome-active-active-src-ui-chrome-ml-1361821386"></a>
### active

```ml
active
```

Index of the active tab, 0 for the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L178)

<a id="field-field-ui-chrome-chrome-fontstatus-fontstatus-src-ui-chrome-ml-607196220"></a>
### fontStatus

```ml
fontStatus
```

GDI font of the status bar line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L198)

<a id="field-field-ui-chrome-chrome-fonttab-fonttab-src-ui-chrome-ml-962747070"></a>
### fontTab

```ml
fontTab
```

GDI font of the tab captions and their measurement.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L196)

<a id="field-field-ui-chrome-chrome-fonttitle-fonttitle-src-ui-chrome-ml-219127366"></a>
### fontTitle

```ml
fontTitle
```

GDI font of the application title.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L194)

<a id="field-field-ui-chrome-chrome-height-height-src-ui-chrome-ml-586799120"></a>
### height

```ml
height
```

Chrome client height in pixels, refreshed on WM_SIZE.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L170)

<a id="field-field-ui-chrome-chrome-hover-hover-src-ui-chrome-ml-44677622"></a>
### hover

```ml
hover
```

Tab index under the pointer, -1 when none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L182)

<a id="field-field-ui-chrome-chrome-hwnd-hwnd-src-ui-chrome-ml-2122135092"></a>
### hwnd

```ml
hwnd
```

Handle of the chrome child window that paints the shell.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L166)

<a id="field-field-ui-chrome-chrome-membmp-membmp-src-ui-chrome-ml-1200846118"></a>
### memBmp

```ml
memBmp
```

Memory bitmap selected into memDC.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L202)

<a id="field-field-ui-chrome-chrome-memdc-memdc-src-ui-chrome-ml-1113494706"></a>
### memDC

```ml
memDC
```

Memory device context of the double buffer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L200)

<a id="field-field-ui-chrome-chrome-memh-memh-src-ui-chrome-ml-1991198976"></a>
### memH

```ml
memH
```

Height in pixels the buffer was created for.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L206)

<a id="field-field-ui-chrome-chrome-memw-memw-src-ui-chrome-ml-1465076030"></a>
### memW

```ml
memW
```

Width in pixels the buffer was created for.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L204)

<a id="field-field-ui-chrome-chrome-menupending-menupending-src-ui-chrome-ml-1679747718"></a>
### menuPending

```ml
menuPending
```

Consumed right-click tab index, -1 when none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L188)

<a id="field-field-ui-chrome-chrome-pending-pending-src-ui-chrome-ml-295656974"></a>
### pending

```ml
pending
```

Consumed tab click index, -2 for the disconnect action.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L186)

<a id="field-field-ui-chrome-chrome-states-states-src-ui-chrome-ml-976666402"></a>
### states

```ml
states
```

Per-tab lamp state: none, connected or closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L176)

<a id="field-field-ui-chrome-chrome-statuskind-statuskind-src-ui-chrome-ml-1263231190"></a>
### statusKind

```ml
statusKind
```

Status severity: idle, busy, ok or error.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L190)

<a id="field-field-ui-chrome-chrome-statustext-statustext-src-ui-chrome-ml-226696188"></a>
### statusText

```ml
statusText
```

Text painted in the status bar and mirrored as window title.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L192)

<a id="field-field-ui-chrome-chrome-tabs-tabs-src-ui-chrome-ml-358988502"></a>
### tabs

```ml
tabs
```

Tab titles; index 0 is the fixed profile tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L172)

<a id="field-field-ui-chrome-chrome-width-width-src-ui-chrome-ml-851676634"></a>
### width

```ml
width
```

Chrome client width in pixels, refreshed on WM_SIZE.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L168)

<a id="field-field-ui-chrome-chrome-widths-widths-src-ui-chrome-ml-1037452748"></a>
### widths

```ml
widths
```

Measured pixel width of every tab, same order as tabs.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/chrome.ml#L174)
