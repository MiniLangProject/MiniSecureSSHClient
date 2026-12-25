# `terminal.vt.Cell`

[Home](README.md) · [Source file](File-src-terminal-vt-ml-1987677264.md)

<a id="struct-struct-terminal-vt-cell-struct-cell-src-terminal-vt-ml-1365917324"></a>
## Cell

```ml
struct Cell
```

One screen cell: code point, foreground, background and attribute flags.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L40)

## Members

<a id="field-field-terminal-vt-cell-bg-bg-src-terminal-vt-ml-894958718"></a>
### bg

```ml
bg
```

Background palette index, or DEFAULT_BG for the default colour.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L46)

<a id="field-field-terminal-vt-cell-cp-cp-src-terminal-vt-ml-647804254"></a>
### cp

```ml
cp
```

Unicode code point shown in this cell.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L42)

<a id="field-field-terminal-vt-cell-fg-fg-src-terminal-vt-ml-1540627086"></a>
### fg

```ml
fg
```

Foreground palette index, or DEFAULT_FG for the default colour.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L44)

<a id="field-field-terminal-vt-cell-flags-flags-src-terminal-vt-ml-1770959256"></a>
### flags

```ml
flags
```

Bit mask of the F_BOLD, F_UNDERLINE and related attribute bits.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L48)
