# `ui.terminal.Term`

[Home](README.md) · [Source file](File-src-ui-terminal-ml-503677160.md)

<a id="struct-struct-ui-terminal-term-struct-term-src-ui-terminal-ml-851947920"></a>
## Term

```ml
struct Term
```

Terminal viewport, keyboard queue and selection state of a session tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L49)

## Members

<a id="field-field-ui-terminal-term-cellh-cellh-src-ui-terminal-ml-406989918"></a>
### cellH

```ml
cellH
```

Vertical pitch of a terminal row in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L65)

<a id="field-field-ui-terminal-term-cellw-cellw-src-ui-terminal-ml-911046330"></a>
### cellW

```ml
cellW
```

Measured advance of one monospaced character in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L63)

<a id="field-field-ui-terminal-term-cols-cols-src-ui-terminal-ml-2037524436"></a>
### cols

```ml
cols
```

Number of character columns that fit the current viewport.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L69)

<a id="field-field-ui-terminal-term-dirty-dirty-true-src-ui-terminal-ml-996724943"></a>
### dirty

```ml
dirty = true
```

Whether the terminal surface needs repainting.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L79)

<a id="field-field-ui-terminal-term-dragging-dragging-false-src-ui-terminal-ml-1170782136"></a>
### dragging

```ml
dragging = false
```

Whether pointer motion currently extends a text selection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L93)

<a id="field-field-ui-terminal-term-face-face-monospace-src-ui-terminal-ml-490848654"></a>
### face

```ml
face = "monospace"
```

Selected terminal typeface.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L101)

<a id="field-field-ui-terminal-term-fontheight-fontheight-16-src-ui-terminal-ml-2042985182"></a>
### fontHeight

```ml
fontHeight = 16
```

Configured font height before display scaling.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L99)

<a id="field-field-ui-terminal-term-glyphsize-glyphsize-src-ui-terminal-ml-1151668910"></a>
### glyphSize

```ml
glyphSize
```

DPI-adjusted font size used to paint terminal glyphs.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L67)

<a id="field-field-ui-terminal-term-height-height-src-ui-terminal-ml-388516600"></a>
### height

```ml
height
```

Pixel height available for displaying terminal rows.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L61)

<a id="field-field-ui-terminal-term-input-input-src-ui-terminal-ml-348998435"></a>
### input

```ml
input = []
```

Queued byte sequences awaiting delivery to the SSH channel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L73)

<a id="field-field-ui-terminal-term-rows-rows-src-ui-terminal-ml-1447857416"></a>
### rows

```ml
rows
```

Number of full lines that fit the current viewport.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L71)

<a id="field-field-ui-terminal-term-sbdragging-sbdragging-false-src-ui-terminal-ml-1703196046"></a>
### sbDragging

```ml
sbDragging = false
```

Whether the pointer is dragging the scrollback thumb.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L95)

<a id="field-field-ui-terminal-term-sbgrab-sbgrab-0-src-ui-terminal-ml-1004326633"></a>
### sbGrab

```ml
sbGrab = 0
```

Offset of the pointer within the grabbed scrollback thumb.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L97)

<a id="field-field-ui-terminal-term-scrolloffset-scrolloffset-0-src-ui-terminal-ml-2074862543"></a>
### scrollOffset

```ml
scrollOffset = 0
```

Lines scrolled back from the live display, zero at the bottom.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L75)

<a id="field-field-ui-terminal-term-selactive-selactive-false-src-ui-terminal-ml-2008541934"></a>
### selActive

```ml
selActive = false
```

Whether a text range is selected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L83)

<a id="field-field-ui-terminal-term-selanchorcol-selanchorcol-0-src-ui-terminal-ml-214466173"></a>
### selAnchorCol

```ml
selAnchorCol = 0
```

Character column where the current selection began.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L87)

<a id="field-field-ui-terminal-term-selanchorline-selanchorline-0-src-ui-terminal-ml-1739835339"></a>
### selAnchorLine

```ml
selAnchorLine = 0
```

Absolute line where the current selection began.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L85)

<a id="field-field-ui-terminal-term-selcol-selcol-0-src-ui-terminal-ml-297509835"></a>
### selCol

```ml
selCol = 0
```

Character column at the moving end of the selection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L91)

<a id="field-field-ui-terminal-term-selline-selline-0-src-ui-terminal-ml-1637336027"></a>
### selLine

```ml
selLine = 0
```

Absolute line at the moving end of the selection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L89)

<a id="field-field-ui-terminal-term-sizedirty-sizedirty-true-src-ui-terminal-ml-1794144559"></a>
### sizeDirty

```ml
sizeDirty = true
```

Whether the remote terminal size needs to be updated.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L77)

<a id="field-field-ui-terminal-term-visible-visible-false-src-ui-terminal-ml-798226446"></a>
### visible

```ml
visible = false
```

Whether this terminal can receive input and be painted.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L81)

<a id="field-field-ui-terminal-term-vt-vt-src-ui-terminal-ml-1954985314"></a>
### vt

```ml
vt
```

Virtual terminal model containing the screen, cursor and scrollback.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L53)

<a id="field-field-ui-terminal-term-width-width-src-ui-terminal-ml-1789053254"></a>
### width

```ml
width
```

Width of the terminal area including its scrollbar.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L59)

<a id="field-field-ui-terminal-term-window-window-src-ui-terminal-ml-1789786634"></a>
### window

```ml
window
```

MiniGui drawing surface shared with the host window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L51)

<a id="field-field-ui-terminal-term-x-x-src-ui-terminal-ml-1796079546"></a>
### x

```ml
x
```

Horizontal origin of the terminal area in surface pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L55)

<a id="field-field-ui-terminal-term-y-y-src-ui-terminal-ml-652109630"></a>
### y

```ml
y
```

Vertical origin of the terminal area in surface pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L57)
