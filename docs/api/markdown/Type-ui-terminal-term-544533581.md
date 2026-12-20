# `ui.terminal.Term`

[Home](README.md) · [Source file](File-src-ui-terminal-ml-503677160.md)

<a id="struct-struct-ui-terminal-term-struct-term-src-ui-terminal-ml-851947920"></a>
## Term

```ml
struct Term
```

Terminal control state: window, screen model, font metrics, input and scroll state.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L220)

## Members

<a id="field-field-ui-terminal-term-cellh-cellh-src-ui-terminal-ml-406989918"></a>
### cellH

```ml
cellH
```

Character cell height in pixels plus two pixels of leading.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L230)

<a id="field-field-ui-terminal-term-cellw-cellw-src-ui-terminal-ml-911046330"></a>
### cellW

```ml
cellW
```

Character cell width in pixels derived from the "M" glyph.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L228)

<a id="field-field-ui-terminal-term-cols-cols-src-ui-terminal-ml-2037524436"></a>
### cols

```ml
cols
```

Number of visible columns in the current grid.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L232)

<a id="field-field-ui-terminal-term-dragging-dragging-src-ui-terminal-ml-16923668"></a>
### dragging

```ml
dragging
```

True while a left-button drag extends the selection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L266)

<a id="field-field-ui-terminal-term-face-face-src-ui-terminal-ml-1284874184"></a>
### face

```ml
face
```

Font face name, "Consolas" unless changed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L274)

<a id="field-field-ui-terminal-term-focused-focused-src-ui-terminal-ml-2057855558"></a>
### focused

```ml
focused
```

True while the control owns the keyboard focus.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L244)

<a id="field-field-ui-terminal-term-font-font-src-ui-terminal-ml-2050893108"></a>
### font

```ml
font
```

GDI font handle, or 0 when no font has been created yet.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L226)

<a id="field-field-ui-terminal-term-fontheight-fontheight-src-ui-terminal-ml-1989561606"></a>
### fontHeight

```ml
fontHeight
```

Font size in points, clamped to 8 through 32.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L272)

<a id="field-field-ui-terminal-term-hwnd-hwnd-src-ui-terminal-ml-1149245500"></a>
### hwnd

```ml
hwnd
```

Native handle of the terminal window; 0 when destroyed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L222)

<a id="field-field-ui-terminal-term-input-input-src-ui-terminal-ml-308799542"></a>
### input

```ml
input
```

Queue of input byte chunks waiting for the PTY.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L236)

<a id="field-field-ui-terminal-term-membmp-membmp-src-ui-terminal-ml-472556330"></a>
### memBmp

```ml
memBmp
```

Bitmap currently selected into the memory DC.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L250)

<a id="field-field-ui-terminal-term-memdc-memdc-src-ui-terminal-ml-1760389318"></a>
### memDC

```ml
memDC
```

Off-screen memory DC used for flicker-free painting.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L248)

<a id="field-field-ui-terminal-term-memh-memh-src-ui-terminal-ml-1774094632"></a>
### memH

```ml
memH
```

Height in pixels the memory bitmap was created for.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L254)

<a id="field-field-ui-terminal-term-memw-memw-src-ui-terminal-ml-1712542594"></a>
### memW

```ml
memW
```

Width in pixels the memory bitmap was created for.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L252)

<a id="field-field-ui-terminal-term-rows-rows-src-ui-terminal-ml-1447857416"></a>
### rows

```ml
rows
```

Number of visible rows in the current grid.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L234)

<a id="field-field-ui-terminal-term-sbdragging-sbdragging-src-ui-terminal-ml-1714917066"></a>
### sbDragging

```ml
sbDragging
```

True while the scrollbar thumb is being dragged.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L268)

<a id="field-field-ui-terminal-term-sbgrab-sbgrab-src-ui-terminal-ml-1504784560"></a>
### sbGrab

```ml
sbGrab
```

Pixel offset of the grab point inside the scrollbar thumb.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L270)

<a id="field-field-ui-terminal-term-scrolloffset-scrolloffset-src-ui-terminal-ml-1015383238"></a>
### scrollOffset

```ml
scrollOffset
```

Scrollback lines scrolled up from the live screen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L240)

<a id="field-field-ui-terminal-term-selactive-selactive-src-ui-terminal-ml-379426986"></a>
### selActive

```ml
selActive
```

True once a drag covers more than the anchor cell.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L256)

<a id="field-field-ui-terminal-term-selanchorcol-selanchorcol-src-ui-terminal-ml-1722591884"></a>
### selAnchorCol

```ml
selAnchorCol
```

Column index where the selection started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L260)

<a id="field-field-ui-terminal-term-selanchorline-selanchorline-src-ui-terminal-ml-956530618"></a>
### selAnchorLine

```ml
selAnchorLine
```

Absolute line index where the selection started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L258)

<a id="field-field-ui-terminal-term-selcol-selcol-src-ui-terminal-ml-1040554938"></a>
### selCol

```ml
selCol
```

Column index of the moving selection end.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L264)

<a id="field-field-ui-terminal-term-selline-selline-src-ui-terminal-ml-1663512074"></a>
### selLine

```ml
selLine
```

Absolute line index of the moving selection end.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L262)

<a id="field-field-ui-terminal-term-sizedirty-sizedirty-src-ui-terminal-ml-505784958"></a>
### sizeDirty

```ml
sizeDirty
```

Flag set when a grid resize still has to be reported.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L242)

<a id="field-field-ui-terminal-term-skipchar-skipchar-src-ui-terminal-ml-1181635168"></a>
### skipChar

```ml
skipChar
```

One-shot flag that swallows the WM_CHAR after Shift+Tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L246)

<a id="field-field-ui-terminal-term-title-title-src-ui-terminal-ml-2030951978"></a>
### title

```ml
title
```

Title text assigned through setTitle by the owner.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L238)

<a id="field-field-ui-terminal-term-vt-vt-src-ui-terminal-ml-1954985314"></a>
### vt

```ml
vt
```

VT/xterm screen model holding cells, scrollback and cursor.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L224)
