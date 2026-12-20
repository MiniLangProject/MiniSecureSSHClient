# `ui.button.Btn`

[Home](README.md) · [Source file](File-src-ui-button-ml-376236744.md)

<a id="struct-struct-ui-button-btn-struct-btn-src-ui-button-ml-824300966"></a>
## Btn

```ml
struct Btn
```

State of one owner-drawn button.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L117)

## Members

<a id="field-field-ui-button-btn-clicked-clicked-src-ui-button-ml-2086243998"></a>
### clicked

```ml
clicked
```

One-shot click flag set on release, cleared by takeClick.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L131)

<a id="field-field-ui-button-btn-enabled-enabled-src-ui-button-ml-1771692318"></a>
### enabled

```ml
enabled
```

True while the button accepts clicks and tracks the mouse.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L125)

<a id="field-field-ui-button-btn-font-font-src-ui-button-ml-1164461460"></a>
### font

```ml
font
```

GDI font handle used for the caption; 0 once released.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L133)

<a id="field-field-ui-button-btn-hover-hover-src-ui-button-ml-1628047462"></a>
### hover

```ml
hover
```

True while the mouse pointer is inside the client area.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L127)

<a id="field-field-ui-button-btn-hwnd-hwnd-src-ui-button-ml-1768991900"></a>
### hwnd

```ml
hwnd
```

Handle of the button child window; 0 before creation or after destroy.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L119)

<a id="field-field-ui-button-btn-kind-kind-src-ui-button-ml-1200441794"></a>
### kind

```ml
kind
```

Visual style name: "primary", "danger" or "normal".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L123)

<a id="field-field-ui-button-btn-pressed-pressed-src-ui-button-ml-1350497222"></a>
### pressed

```ml
pressed
```

True while the left mouse button is held on the button.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L129)

<a id="field-field-ui-button-btn-text-text-src-ui-button-ml-1430188664"></a>
### text

```ml
text
```

Caption text drawn centered inside the button.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/button.ml#L121)
