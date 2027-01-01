# `src/terminal/vt.ml`

[Home](README.md) · [Files](Files.md)

Package: [`terminal.vt`](Package-terminal-vt-1385772687.md)

Reachable from entry: **yes**

## Imports

- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-terminal-vt-clearglyph-function-clearglyph-s-row-col-src-terminal-vt-ml-35076256"></a>
### _clearGlyph

```ml
function _clearGlyph(s, row, col)
```

Clear both cells of an overwritten wide glyph.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `s` | `dynamic` | — | Terminal emulator state to update. |
| `row` | `dynamic` | — | Row containing the glyph to clear. |
| `col` | `dynamic` | — | Column occupied by either half of the glyph. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L358)

<a id="function-function-terminal-vt-putchar-function-putchar-s-cp-src-terminal-vt-ml-1330200597"></a>
### _putChar

```ml
function _putChar(s, cp)
```

Write a Unicode code point at the cursor with the active rendition and wrapping rules.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `s` | `dynamic` | — | Terminal emulator state to update. |
| `cp` | `dynamic` | — | Unicode code point to place at the cursor. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L370)

<a id="function-function-terminal-vt-resizecells-function-resizecells-cells-oldcols-oldrows-cols-rows-src-terminal-vt-ml-385545886"></a>
### _resizeCells

```ml
function _resizeCells(cells, oldCols, oldRows, cols, rows)
```

Resize a terminal cell grid, preserving the overlapping rectangle and filling blanks.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cells` | `dynamic` | — | Existing row-major terminal grid. |
| `oldCols` | `dynamic` | — | Width of the old grid in cells. |
| `oldRows` | `dynamic` | — | Height of the old grid in cells. |
| `cols` | `dynamic` | — | New terminal grid width. |
| `rows` | `dynamic` | — | New terminal grid height. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L922)

<a id="function-function-terminal-vt-blankcell-function-blankcell-src-terminal-vt-ml-168442705"></a>
### blankCell

```ml
function blankCell()
```

Returns a blank cell with default attributes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L994)

- [terminal.vt.Cell](Type-terminal-vt-cell-2072211855.md) — struct
<a id="constant-constant-terminal-vt-default-bg-const-default-bg-257-src-terminal-vt-ml-2024357568"></a>
### DEFAULT_BG

```ml
const DEFAULT_BG = 257
```

Palette index that selects the default background colour.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L21)

<a id="constant-constant-terminal-vt-default-fg-const-default-fg-256-src-terminal-vt-ml-1531274197"></a>
### DEFAULT_FG

```ml
const DEFAULT_FG = 256
```

Palette index that selects the default foreground colour.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L19)

<a id="constant-constant-terminal-vt-f-bold-const-f-bold-1-src-terminal-vt-ml-1327087673"></a>
### F_BOLD

```ml
const F_BOLD = 1
```

Cell attribute bit for bold text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L30)

<a id="constant-constant-terminal-vt-f-dim-const-f-dim-8-src-terminal-vt-ml-602454730"></a>
### F_DIM

```ml
const F_DIM = 8
```

Cell attribute bit for dimmed text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L36)

<a id="constant-constant-terminal-vt-f-reverse-const-f-reverse-4-src-terminal-vt-ml-102896654"></a>
### F_REVERSE

```ml
const F_REVERSE = 4
```

Cell attribute bit for reverse video.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L34)

<a id="constant-constant-terminal-vt-f-underline-const-f-underline-2-src-terminal-vt-ml-1818930468"></a>
### F_UNDERLINE

```ml
const F_UNDERLINE = 2
```

Cell attribute bit for underlined text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L32)

<a id="function-function-terminal-vt-feed-function-feed-s-data-src-terminal-vt-ml-1184844878"></a>
### feed

```ml
function feed(s, data)
```

Feeds raw bytes from the SSH channel into the screen.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `s` | `dynamic` | — | The screen model. |
| `data` | `dynamic` | — | The byte payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L844)

<a id="function-function-terminal-vt-glyphtext-function-glyphtext-cp-src-terminal-vt-ml-1627126980"></a>
### glyphText

```ml
function glyphText(cp)
```

UTF-8 text of one cell, used by the GDI renderer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cp` | `dynamic` | — | Unicode code point. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L1000)

<a id="function-function-terminal-vt-historycell-function-historycell-s-index-col-src-terminal-vt-ml-1711641928"></a>
### historyCell

```ml
function historyCell(s, index, col)
```

Returns one cell from the scrollback history.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `s` | `dynamic` | — | The screen model. |
| `index` | `dynamic` | — | Zero-based index. |
| `col` | `dynamic` | — | The column index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L986)

<a id="function-function-terminal-vt-inputbytes-function-inputbytes-code-src-terminal-vt-ml-1717691800"></a>
### inputBytes

```ml
function inputBytes(code)
```

UTF-8 bytes for one UTF-16 code unit as delivered by WM_CHAR/WM_SYSCHAR.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `code` | `dynamic` | — | Numeric result or error code. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L1006)

<a id="function-function-terminal-vt-line-function-line-s-row-src-terminal-vt-ml-647164602"></a>
### line

```ml
function line(s, row)
```

Returns the text of one visible row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `s` | `dynamic` | — | The screen model. |
| `row` | `dynamic` | — | The row index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L312)

<a id="constant-constant-terminal-vt-max-csi-params-const-max-csi-params-32-src-terminal-vt-ml-1677288955"></a>
### MAX_CSI_PARAMS

```ml
const MAX_CSI_PARAMS = 32
```

Maximum parameter count accepted for a terminal control sequence.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L25)

<a id="function-function-terminal-vt-new-function-new-cols-80-rows-24-src-terminal-vt-ml-936376469"></a>
### new

```ml
function new(cols = 80, rows = 24)
```

Creates a blank screen with the given grid size.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cols` | `dynamic` | <code>80</code> | Number of columns. |
| `rows` | `dynamic` | <code>24</code> | Number of rows. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L146)

<a id="function-function-terminal-vt-resize-function-resize-s-cols-rows-src-terminal-vt-ml-295950320"></a>
### resize

```ml
function resize(s, cols, rows)
```

Resizes the grid, keeping the top-left content that still fits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `s` | `dynamic` | — | The screen model. |
| `cols` | `dynamic` | — | Number of columns. |
| `rows` | `dynamic` | — | Number of rows. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L942)

- [terminal.vt.Screen](Type-terminal-vt-screen-1206161679.md) — struct
<a id="constant-constant-terminal-vt-st-text-const-st-text-0-src-terminal-vt-ml-2054581106"></a>
### ST_TEXT

```ml
const ST_TEXT = 0
```

Parser states.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L53)

<a id="constant-constant-terminal-vt-wide-tail-const-wide-tail-0-src-terminal-vt-ml-1509761674"></a>
### WIDE_TAIL

```ml
const WIDE_TAIL = 0
```

Occupied by the preceding double-width glyph.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/terminal/vt.ml#L27)
