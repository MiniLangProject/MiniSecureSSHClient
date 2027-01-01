# `terminal.vt.Screen`

[Home](README.md) · [Source file](File-src-terminal-vt-ml-1987677264.md)

<a id="struct-struct-terminal-vt-screen-struct-screen-src-terminal-vt-ml-1480014824"></a>
## Screen

```ml
struct Screen
```

Terminal screen model: grid, cursor, pen, scrollback, alternate screen and parser state.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L66)

## Members

<a id="field-field-terminal-vt-screen-altactive-altactive-src-terminal-vt-ml-803621888"></a>
### altActive

```ml
altActive
```

True while the alternate screen buffer is in use.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L122)

<a id="field-field-terminal-vt-screen-autowrap-autowrap-src-terminal-vt-ml-1042830754"></a>
### autoWrap

```ml
autoWrap
```

Automatic line wrap set by DEC private mode 7.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L134)

<a id="field-field-terminal-vt-screen-cells-cells-src-terminal-vt-ml-1783291468"></a>
### cells

```ml
cells
```

Row-major list of exactly cols * rows Cell values.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L72)

<a id="field-field-terminal-vt-screen-charset-charset-src-terminal-vt-ml-1272658664"></a>
### charset

```ml
charset
```

Active character set: 0 for ASCII, 1 for the VT100 graphics set.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L136)

<a id="field-field-terminal-vt-screen-cols-cols-src-terminal-vt-ml-1012850746"></a>
### cols

```ml
cols
```

Width of the grid in character columns.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L68)

<a id="field-field-terminal-vt-screen-csiparams-csiparams-src-terminal-vt-ml-90609624"></a>
### csiParams

```ml
csiParams
```

Numeric parameters gathered for the running CSI sequence.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L102)

<a id="field-field-terminal-vt-screen-csiprivate-csiprivate-src-terminal-vt-ml-628114932"></a>
### csiPrivate

```ml
csiPrivate
```

True when the running CSI sequence was introduced by a question mark.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L106)

<a id="field-field-terminal-vt-screen-csivalue-csivalue-src-terminal-vt-ml-1962988340"></a>
### csiValue

```ml
csiValue
```

Digits of the CSI parameter currently being accumulated.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L104)

<a id="field-field-terminal-vt-screen-cursorcol-cursorcol-src-terminal-vt-ml-351193856"></a>
### cursorCol

```ml
cursorCol
```

Zero-based column index of the cursor.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L76)

<a id="field-field-terminal-vt-screen-cursorrow-cursorrow-src-terminal-vt-ml-877307252"></a>
### cursorRow

```ml
cursorRow
```

Zero-based row index of the cursor.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L74)

<a id="field-field-terminal-vt-screen-cursorvisible-cursorvisible-src-terminal-vt-ml-1938502444"></a>
### cursorVisible

```ml
cursorVisible
```

Cursor visibility set by DEC private mode 25.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L132)

<a id="field-field-terminal-vt-screen-dirty-dirty-src-terminal-vt-ml-1187552704"></a>
### dirty

```ml
dirty
```

Set when the grid changed since the renderer last cleared the flag.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L140)

<a id="field-field-terminal-vt-screen-escbyte-escbyte-src-terminal-vt-ml-1614694456"></a>
### escByte

```ml
escByte
```

Escape byte kept while waiting for the charset designator byte.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L138)

<a id="field-field-terminal-vt-screen-historysize-historysize-src-terminal-vt-ml-729184980"></a>
### historySize

```ml
historySize
```

Number of scrollback rows currently available.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L118)

<a id="field-field-terminal-vt-screen-historystart-historystart-src-terminal-vt-ml-2121904724"></a>
### historyStart

```ml
historyStart
```

Ring index of the oldest retained scrollback row.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L116)

<a id="field-field-terminal-vt-screen-maincells-maincells-src-terminal-vt-ml-1306640084"></a>
### mainCells

```ml
mainCells
```

Main-buffer cells saved while the alternate screen is active.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L124)

<a id="field-field-terminal-vt-screen-maincol-maincol-src-terminal-vt-ml-818182992"></a>
### mainCol

```ml
mainCol
```

Main-buffer cursor column restored when the alternate screen is left.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L128)

<a id="field-field-terminal-vt-screen-mainrow-mainrow-src-terminal-vt-ml-2128306752"></a>
### mainRow

```ml
mainRow
```

Main-buffer cursor row restored when the alternate screen is left.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L126)

<a id="field-field-terminal-vt-screen-mainwrap-mainwrap-src-terminal-vt-ml-1090773534"></a>
### mainWrap

```ml
mainWrap
```

Pending line wrap saved when switching away from the main screen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L130)

<a id="field-field-terminal-vt-screen-penbg-penbg-src-terminal-vt-ml-1231857408"></a>
### penBg

```ml
penBg
```

Background palette index applied to newly written cells.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L80)

<a id="field-field-terminal-vt-screen-penfg-penfg-src-terminal-vt-ml-1947072352"></a>
### penFg

```ml
penFg
```

Foreground palette index applied to newly written cells.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L78)

<a id="field-field-terminal-vt-screen-penflags-penflags-src-terminal-vt-ml-46691424"></a>
### penFlags

```ml
penFlags
```

Attribute flag mask applied to newly written cells.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L82)

<a id="field-field-terminal-vt-screen-rows-rows-src-terminal-vt-ml-727921838"></a>
### rows

```ml
rows
```

Height of the grid in character rows.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L70)

<a id="field-field-terminal-vt-screen-rowsscrolled-rowsscrolled-src-terminal-vt-ml-1901684798"></a>
### rowsScrolled

```ml
rowsScrolled
```

Total rows pushed since creation, including rows evicted from the ring.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L120)

<a id="field-field-terminal-vt-screen-savedbg-savedbg-src-terminal-vt-ml-602894100"></a>
### savedBg

```ml
savedBg
```

Background index saved by CSI s.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L90)

<a id="field-field-terminal-vt-screen-savedcol-savedcol-src-terminal-vt-ml-1218356370"></a>
### savedCol

```ml
savedCol
```

Cursor column saved by ESC 7 or CSI s.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L86)

<a id="field-field-terminal-vt-screen-savedfg-savedfg-src-terminal-vt-ml-1021780924"></a>
### savedFg

```ml
savedFg
```

Foreground index saved by CSI s.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L88)

<a id="field-field-terminal-vt-screen-savedflags-savedflags-src-terminal-vt-ml-568272068"></a>
### savedFlags

```ml
savedFlags
```

Attribute flags saved by CSI s.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L92)

<a id="field-field-terminal-vt-screen-savedrow-savedrow-src-terminal-vt-ml-1617656502"></a>
### savedRow

```ml
savedRow
```

Cursor row saved by ESC 7 or CSI s.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L84)

<a id="field-field-terminal-vt-screen-scrollback-scrollback-src-terminal-vt-ml-1664451116"></a>
### scrollback

```ml
scrollback
```

Ring of rows pushed off the top. Each entry is a list of Cells.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L114)

<a id="field-field-terminal-vt-screen-scrollbottom-scrollbottom-src-terminal-vt-ml-386977140"></a>
### scrollBottom

```ml
scrollBottom
```

Zero-based last row of the scrolling region.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L96)

<a id="field-field-terminal-vt-screen-scrolltop-scrolltop-src-terminal-vt-ml-1560630168"></a>
### scrollTop

```ml
scrollTop
```

Zero-based first row of the scrolling region.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L94)

<a id="field-field-terminal-vt-screen-state-state-src-terminal-vt-ml-1468359928"></a>
### state

```ml
state
```

Current escape-sequence parser state, one of the ST_* constants.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L100)

<a id="field-field-terminal-vt-screen-utf8code-utf8code-src-terminal-vt-ml-799676844"></a>
### utf8Code

```ml
utf8Code
```

Code point assembled so far from the current UTF-8 sequence.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L112)

<a id="field-field-terminal-vt-screen-utf8need-utf8need-src-terminal-vt-ml-1515025686"></a>
### utf8Need

```ml
utf8Need
```

Number of UTF-8 continuation bytes still expected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L108)

<a id="field-field-terminal-vt-screen-utf8value-utf8value-src-terminal-vt-ml-2014265180"></a>
### utf8Value

```ml
utf8Value
```

Unused scratch slot; UTF-8 state is kept in utf8Code instead.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L110)

<a id="field-field-terminal-vt-screen-wrappending-wrappending-src-terminal-vt-ml-452308968"></a>
### wrapPending

```ml
wrapPending
```

Set when the next printable character must wrap to a new line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L98)
