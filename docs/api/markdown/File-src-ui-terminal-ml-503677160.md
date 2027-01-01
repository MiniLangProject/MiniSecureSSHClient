# `src/ui/terminal.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.terminal`](Package-ui-terminal-1837873507.md)

Reachable from entry: **yes**

## Imports

- `MiniGuiLib/surface.ml` as `surface` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/surface.ml2` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string_builder.ml` as `sb` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string_builder.ml` — external dependency
- `terminal/vt.ml` as `vt` → [src/terminal/vt.ml](File-src-terminal-vt-ml-1987677264.md)

## Declarations

<a id="function-function-ui-terminal-abscell-function-abscell-screen-line-col-src-ui-terminal-ml-586995159"></a>
### _absCell

```ml
function _absCell(screen, line, col)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `screen` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |
| `col` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L223)

<a id="function-function-ui-terminal-appendinput-function-appendinput-state-data-src-ui-terminal-ml-1063259678"></a>
### _appendInput

```ml
function _appendInput(state, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L127)

<a id="function-function-ui-terminal-bgcolor-function-bgcolor-cell-src-ui-terminal-ml-1827127105"></a>
### _bgColor

```ml
function _bgColor(cell)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cell` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L122)

<a id="function-function-ui-terminal-cellclass-function-cellclass-cp-src-ui-terminal-ml-1866045334"></a>
### _cellClass

```ml
function _cellClass(cp)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cp` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L232)

<a id="function-function-ui-terminal-cellfor-function-cellfor-screen-back-row-col-src-ui-terminal-ml-2091940848"></a>
### _cellFor

```ml
function _cellFor(screen, back, row, col)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `screen` | `dynamic` | — |  |
| `back` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |
| `col` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L207)

<a id="function-function-ui-terminal-cellfrompoint-function-cellfrompoint-state-x-y-src-ui-terminal-ml-1462531897"></a>
### _cellFromPoint

```ml
function _cellFromPoint(state, x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L533)

<a id="function-function-ui-terminal-clamp-function-clamp-value-first-last-src-ui-terminal-ml-22172060"></a>
### _clamp

```ml
function _clamp(value, first, last)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |
| `last` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L452)

<a id="function-function-ui-terminal-colorref-function-colorref-r-g-bl-src-ui-terminal-ml-1432934990"></a>
### _colorRef

```ml
function _colorRef(r, g, bl)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — |  |
| `g` | `dynamic` | — |  |
| `bl` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L63)

<a id="function-function-ui-terminal-colors-function-colors-cell-src-ui-terminal-ml-1066404123"></a>
### _colors

```ml
function _colors(cell)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cell` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L672)

<a id="function-function-ui-terminal-copy-function-copy-state-src-ui-terminal-ml-591091470"></a>
### _copy

```ml
function _copy(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L540)

<a id="function-function-ui-terminal-fgcolor-function-fgcolor-cell-src-ui-terminal-ml-1784485905"></a>
### _fgColor

```ml
function _fgColor(cell)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cell` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L105)

<a id="function-function-ui-terminal-indexedcolor-function-indexedcolor-index-src-ui-terminal-ml-1558269861"></a>
### _indexedColor

```ml
function _indexedColor(index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L92)

<a id="function-function-ui-terminal-key-function-key-state-event-src-ui-terminal-ml-1318925998"></a>
### _key

```ml
function _key(state, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L569)

<a id="function-function-ui-terminal-layout-function-layout-state-src-ui-terminal-ml-244755856"></a>
### _layout

```ml
function _layout(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L458)

<a id="function-function-ui-terminal-level-function-level-n-src-ui-terminal-ml-989000345"></a>
### _level

```ml
function _level(n)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L86)

<a id="function-function-ui-terminal-lineat-function-lineat-state-row-src-ui-terminal-ml-1026625870"></a>
### _lineAt

```ml
function _lineAt(state, row)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L219)

<a id="function-function-ui-terminal-modifier-function-modifier-shift-ctrl-alt-src-ui-terminal-ml-1564610965"></a>
### _modifier

```ml
function _modifier(shift, ctrl, alt)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `shift` | `dynamic` | — |  |
| `ctrl` | `dynamic` | — |  |
| `alt` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L133)

<a id="function-function-ui-terminal-palette-function-palette-index-src-ui-terminal-ml-1405435303"></a>
### _palette

```ml
function _palette(index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L67)

<a id="function-function-ui-terminal-paste-function-paste-state-src-ui-terminal-ml-269319874"></a>
### _paste

```ml
function _paste(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L555)

<a id="function-function-ui-terminal-pastetext-function-pastetext-text-src-ui-terminal-ml-1754116982"></a>
### _pasteText

```ml
function _pasteText(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L327)

<a id="function-function-ui-terminal-queue-function-queue-state-data-src-ui-terminal-ml-1231525610"></a>
### _queue

```ml
function _queue(state, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L546)

<a id="function-function-ui-terminal-rowend-function-rowend-screen-line-src-ui-terminal-ml-1785897639"></a>
### _rowEnd

```ml
function _rowEnd(screen, line)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `screen` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L361)

<a id="function-function-ui-terminal-scroll-function-scroll-state-offset-src-ui-terminal-ml-1378339421"></a>
### _scroll

```ml
function _scroll(state, offset)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `offset` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L561)

<a id="function-function-ui-terminal-selbounds-function-selbounds-state-src-ui-terminal-ml-1862578702"></a>
### _selBounds

```ml
function _selBounds(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L256)

<a id="function-function-ui-terminal-selectioncolumns-function-selectioncolumns-state-line-src-ui-terminal-ml-1606988864"></a>
### _selectionColumns

```ml
function _selectionColumns(state, line)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L270)

<a id="function-function-ui-terminal-selectiontext-function-selectiontext-state-src-ui-terminal-ml-367669910"></a>
### _selectionText

```ml
function _selectionText(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L283)

<a id="function-function-ui-terminal-wordbounds-function-wordbounds-state-line-col-src-ui-terminal-ml-1217893078"></a>
### _wordBounds

```ml
function _wordBounds(state, line, col)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |
| `col` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L242)

<a id="function-function-ui-terminal-contains-function-contains-state-x-y-src-ui-terminal-ml-1481131365"></a>
### contains

```ml
function contains(state, x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L602)

<a id="function-function-ui-terminal-create-function-create-window-x-y-width-height-src-ui-terminal-ml-567257573"></a>
### create

```ml
function create(window, x, y, width, height)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `window` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L475)

<a id="function-function-ui-terminal-destroy-function-destroy-state-src-ui-terminal-ml-1662725354"></a>
### destroy

```ml
function destroy(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L525)

<a id="function-function-ui-terminal-focus-function-focus-state-src-ui-terminal-ml-895908398"></a>
### focus

```ml
function focus(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L508)

<a id="function-function-ui-terminal-keytext-function-keytext-key-shift-ctrl-alt-src-ui-terminal-ml-820890144"></a>
### keyText

```ml
function keyText(key, shift, ctrl, alt)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — |  |
| `shift` | `dynamic` | — |  |
| `ctrl` | `dynamic` | — |  |
| `alt` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L141)

<a id="function-function-ui-terminal-move-function-move-state-x-y-width-height-src-ui-terminal-ml-836148684"></a>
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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L498)

<a id="function-function-ui-terminal-onevent-function-onevent-state-event-src-ui-terminal-ml-546910724"></a>
### onEvent

```ml
function onEvent(state, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L606)

<a id="function-function-ui-terminal-promptline-function-promptline-state-src-ui-terminal-ml-470787150"></a>
### promptLine

```ml
function promptLine(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L352)

<a id="function-function-ui-terminal-render-function-render-state-src-ui-terminal-ml-1502955302"></a>
### render

```ml
function render(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L679)

<a id="function-function-ui-terminal-screen-function-screen-state-src-ui-terminal-ml-1195927586"></a>
### screen

```ml
function screen(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L347)

<a id="constant-constant-ui-terminal-scrollbar-min-thumb-const-scrollbar-min-thumb-24-src-ui-terminal-ml-1363760326"></a>
### SCROLLBAR_MIN_THUMB

```ml
const SCROLLBAR_MIN_THUMB = 24
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L32)

<a id="constant-constant-ui-terminal-scrollbar-w-const-scrollbar-w-10-src-ui-terminal-ml-151313439"></a>
### SCROLLBAR_W

```ml
const SCROLLBAR_W = 10
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L31)

<a id="function-function-ui-terminal-scrollbargeometry-function-scrollbargeometry-history-rows-offset-trackheight-src-ui-terminal-ml-1624299663"></a>
### scrollbarGeometry

```ml
function scrollbarGeometry(history, rows, offset, trackHeight)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `history` | `dynamic` | — |  |
| `rows` | `dynamic` | — |  |
| `offset` | `dynamic` | — |  |
| `trackHeight` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L193)

<a id="function-function-ui-terminal-setfont-function-setfont-state-face-size-src-ui-terminal-ml-1398801636"></a>
### setFont

```ml
function setFont(state, face, size)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `face` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L481)

<a id="function-function-ui-terminal-show-function-show-state-visible-src-ui-terminal-ml-1215819272"></a>
### show

```ml
function show(state, visible)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `visible` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L515)

<a id="function-function-ui-terminal-takeinput-function-takeinput-state-src-ui-terminal-ml-1663774536"></a>
### takeInput

```ml
function takeInput(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L431)

<a id="function-function-ui-terminal-takesizedirty-function-takesizedirty-state-src-ui-terminal-ml-884722542"></a>
### takeSizeDirty

```ml
function takeSizeDirty(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L444)

- [ui.terminal.Term](Type-ui-terminal-term-544533581.md) — struct
<a id="function-function-ui-terminal-updatedpi-function-updatedpi-state-src-ui-terminal-ml-484340686"></a>
### updateDpi

```ml
function updateDpi(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L491)

<a id="function-function-ui-terminal-visibletext-function-visibletext-state-maxlines-maxbytes-0-src-ui-terminal-ml-2017716455"></a>
### visibleText

```ml
function visibleText(state, maxLines, maxBytes = 0)
```

Select the last occupied rows. A void result means the UTF-8 byte budget was exhausted, never a successful truncated read.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `maxLines` | `dynamic` | — |  |
| `maxBytes` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L372)

<a id="constant-constant-ui-terminal-vk-delete-const-vk-delete-46-src-ui-terminal-ml-273919118"></a>
### VK_DELETE

```ml
const VK_DELETE = 46
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L29)

<a id="constant-constant-ui-terminal-vk-down-const-vk-down-40-src-ui-terminal-ml-1849422520"></a>
### VK_DOWN

```ml
const VK_DOWN = 40
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L21)

<a id="constant-constant-ui-terminal-vk-end-const-vk-end-35-src-ui-terminal-ml-1408418484"></a>
### VK_END

```ml
const VK_END = 35
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L25)

<a id="constant-constant-ui-terminal-vk-f1-const-vk-f1-112-src-ui-terminal-ml-1790298418"></a>
### VK_F1

```ml
const VK_F1 = 112
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L30)

<a id="constant-constant-ui-terminal-vk-home-const-vk-home-36-src-ui-terminal-ml-314344343"></a>
### VK_HOME

```ml
const VK_HOME = 36
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L24)

<a id="constant-constant-ui-terminal-vk-insert-const-vk-insert-45-src-ui-terminal-ml-1129120549"></a>
### VK_INSERT

```ml
const VK_INSERT = 45
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L28)

<a id="constant-constant-ui-terminal-vk-left-const-vk-left-37-src-ui-terminal-ml-491682130"></a>
### VK_LEFT

```ml
const VK_LEFT = 37
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L22)

<a id="constant-constant-ui-terminal-vk-next-const-vk-next-34-src-ui-terminal-ml-1133968229"></a>
### VK_NEXT

```ml
const VK_NEXT = 34
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L27)

<a id="constant-constant-ui-terminal-vk-prior-const-vk-prior-33-src-ui-terminal-ml-1101262744"></a>
### VK_PRIOR

```ml
const VK_PRIOR = 33
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L26)

<a id="constant-constant-ui-terminal-vk-right-const-vk-right-39-src-ui-terminal-ml-829175454"></a>
### VK_RIGHT

```ml
const VK_RIGHT = 39
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L23)

<a id="constant-constant-ui-terminal-vk-tab-const-vk-tab-9-src-ui-terminal-ml-639677543"></a>
### VK_TAB

```ml
const VK_TAB = 9
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L19)

<a id="constant-constant-ui-terminal-vk-up-const-vk-up-38-src-ui-terminal-ml-277015617"></a>
### VK_UP

```ml
const VK_UP = 38
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L20)

<a id="function-function-ui-terminal-write-function-write-state-data-src-ui-terminal-ml-300611560"></a>
### write

```ml
function write(state, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L404)
