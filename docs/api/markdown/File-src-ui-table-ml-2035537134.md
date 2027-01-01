# `src/ui/table.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.table`](Package-ui-table-1482377377.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/surface.ml` as `surface` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/surface.ml2` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ui-table-badge-function-badge-state-x-y-os-src-ui-table-ml-538726445"></a>
### _badge

```ml
function _badge(state, x, y, os)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `os` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L244)

<a id="function-function-ui-table-badgecolor-function-badgecolor-osid-src-ui-table-ml-2083575660"></a>
### _badgeColor

```ml
function _badgeColor(osId)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `osId` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L141)

<a id="function-function-ui-table-badgelabel-function-badgelabel-osid-src-ui-table-ml-829736974"></a>
### _badgeLabel

```ml
function _badgeLabel(osId)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `osId` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L155)

<a id="function-function-ui-table-clampfirst-function-clampfirst-state-height-src-ui-table-ml-810843839"></a>
### _clampFirst

```ml
function _clampFirst(state, height)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L204)

<a id="function-function-ui-table-fill-function-fill-state-x-y-width-height-color-src-ui-table-ml-1198201053"></a>
### _fill

```ml
function _fill(state, x, y, width, height, color)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L48)

<a id="function-function-ui-table-fitcolumns-function-fitcolumns-state-width-src-ui-table-ml-1883540880"></a>
### _fitColumns

```ml
function _fitColumns(state, width)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L56)

<a id="function-function-ui-table-hit-function-hit-state-x-y-src-ui-table-ml-1463881875"></a>
### _hit

```ml
function _hit(state, x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L416)

<a id="function-function-ui-table-maxfirst-function-maxfirst-state-height-src-ui-table-ml-1650572497"></a>
### _maxFirst

```ml
function _maxFirst(state, height)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L197)

<a id="function-function-ui-table-oslabel-function-oslabel-osname-osid-src-ui-table-ml-676157809"></a>
### _osLabel

```ml
function _osLabel(osName, osId)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `osName` | `dynamic` | — |  |
| `osId` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L169)

<a id="function-function-ui-table-profileheader-function-profileheader-state-availwidth-src-ui-table-ml-615430361"></a>
### _profileHeader

```ml
function _profileHeader(state, availWidth)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `availWidth` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L250)

<a id="function-function-ui-table-profilerow-function-profilerow-state-row-y-widths-namecolor-middlecolor-lastcolor-src-ui-table-ml-1914990203"></a>
### _profileRow

```ml
function _profileRow(state, row, y, widths, nameColor, middleColor, lastColor)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `widths` | `dynamic` | — |  |
| `nameColor` | `dynamic` | — |  |
| `middleColor` | `dynamic` | — |  |
| `lastColor` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L269)

<a id="function-function-ui-table-rgb-function-rgb-r-g-b-src-ui-table-ml-1716404424"></a>
### _rgb

```ml
function _rgb(r, g, b)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — |  |
| `g` | `dynamic` | — |  |
| `b` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L44)

<a id="function-function-ui-table-scrollby-function-scrollby-state-lines-height-src-ui-table-ml-320973272"></a>
### _scrollBy

```ml
function _scrollBy(state, lines, height)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `lines` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L237)

<a id="function-function-ui-table-select-function-select-state-index-src-ui-table-ml-267792164"></a>
### _select

```ml
function _select(state, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L225)

<a id="function-function-ui-table-text-function-text-state-x-y-width-height-text-color-size-weight-400-center-false-src-ui-table-ml-403002603"></a>
### _text

```ml
function _text(state, x, y, width, height, text, color, size, weight = 400, center = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |
| `weight` | `dynamic` | <code>400</code> |  |
| `center` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L52)

<a id="function-function-ui-table-visiblerows-function-visiblerows-height-src-ui-table-ml-91834810"></a>
### _visibleRows

```ml
function _visibleRows(height)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `height` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L191)

<a id="function-function-ui-table-create-function-create-window-x-y-width-height-src-ui-table-ml-42659131"></a>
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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L372)

<a id="constant-constant-ui-table-header-h-const-header-h-30-src-ui-table-ml-1703463173"></a>
### HEADER_H

```ml
const HEADER_H = 30
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L21)

<a id="function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492"></a>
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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L398)

<a id="function-function-ui-table-onevent-function-onevent-state-event-src-ui-table-ml-819155676"></a>
### onEvent

```ml
function onEvent(state, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L420)

<a id="constant-constant-ui-table-pad-col-const-pad-col-12-src-ui-table-ml-1157055219"></a>
### PAD_COL

```ml
const PAD_COL = 12
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L24)

<a id="constant-constant-ui-table-pad-left-const-pad-left-16-src-ui-table-ml-1735527235"></a>
### PAD_LEFT

```ml
const PAD_LEFT = 16
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L23)

- [ui.table.ProfileTable](Type-ui-table-profiletable-974439386.md) — struct
<a id="function-function-ui-table-render-function-render-state-header-void-paintrow-void-emptykey-profiles-empty-src-ui-table-ml-23776739"></a>
### render

```ml
function render(state, header = void, paintRow = void, emptyKey = "profiles.empty")
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `header` | `dynamic` | <code>void</code> |  |
| `paintRow` | `dynamic` | <code>void</code> |  |
| `emptyKey` | `dynamic` | <code>&#34;profiles&#46;empty&#34;</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L300)

<a id="constant-constant-ui-table-row-h-const-row-h-34-src-ui-table-ml-1877714327"></a>
### ROW_H

```ml
const ROW_H = 34
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L22)

<a id="constant-constant-ui-table-scrollbar-min-thumb-const-scrollbar-min-thumb-24-src-ui-table-ml-1980910050"></a>
### SCROLLBAR_MIN_THUMB

```ml
const SCROLLBAR_MIN_THUMB = 24
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L20)

<a id="constant-constant-ui-table-scrollbar-w-const-scrollbar-w-10-src-ui-table-ml-1384029893"></a>
### SCROLLBAR_W

```ml
const SCROLLBAR_W = 10
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L19)

<a id="function-function-ui-table-scrollbargeometry-function-scrollbargeometry-rows-visible-first-trackheight-src-ui-table-ml-775219632"></a>
### scrollbarGeometry

```ml
function scrollbarGeometry(rows, visible, first, trackHeight)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `rows` | `dynamic` | — |  |
| `visible` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |
| `trackHeight` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L211)

<a id="function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934"></a>
### selected

```ml
function selected(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L388)

<a id="function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831"></a>
### setRows

```ml
function setRows(state, rows)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `rows` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L376)

<a id="function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692"></a>
### show

```ml
function show(state, visible)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `visible` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L408)

<a id="function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342"></a>
### takeActivated

```ml
function takeActivated(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L392)
