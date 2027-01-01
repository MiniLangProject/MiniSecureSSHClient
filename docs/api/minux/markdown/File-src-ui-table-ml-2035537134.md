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

Paint the compact system badge next to a profile.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `os` | `dynamic` | — | Remote operating system information used for the badge. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L323)

<a id="function-function-ui-table-badgecolor-function-badgecolor-osid-src-ui-table-ml-2083575660"></a>
### _badgeColor

```ml
function _badgeColor(osId)
```

Choose the badge color for a remote operating system identifier.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `osId` | `dynamic` | — | Operating system identifier obtained from the server. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L190)

<a id="function-function-ui-table-badgelabel-function-badgelabel-osid-src-ui-table-ml-829736974"></a>
### _badgeLabel

```ml
function _badgeLabel(osId)
```

Select the short text shown inside an operating system badge.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `osId` | `dynamic` | — | Operating system identifier obtained from the server. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L206)

<a id="function-function-ui-table-clampfirst-function-clampfirst-state-height-src-ui-table-ml-810843839"></a>
### _clampFirst

```ml
function _clampFirst(state, height)
```

Keep the first visible row inside the scrollable range.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L266)

<a id="function-function-ui-table-fill-function-fill-state-x-y-width-height-color-src-ui-table-ml-1198201053"></a>
### _fill

```ml
function _fill(state, x, y, width, height, color)
```

Paint a solid rectangle on the table surface.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `color` | `dynamic` | — | Fill color of the rectangle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L81)

<a id="function-function-ui-table-fitcolumns-function-fitcolumns-state-width-src-ui-table-ml-1883540880"></a>
### _fitColumns

```ml
function _fitColumns(state, width)
```

Allocate available width among the profile columns.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `width` | `dynamic` | — | Available width in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L103)

<a id="function-function-ui-table-hit-function-hit-state-x-y-src-ui-table-ml-1463881875"></a>
### _hit

```ml
function _hit(state, x, y)
```

Map a pointer position to the row beneath it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L537)

<a id="function-function-ui-table-maxfirst-function-maxfirst-state-height-src-ui-table-ml-1650572497"></a>
### _maxFirst

```ml
function _maxFirst(state, height)
```

Find the last valid scroll position for this table height.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L256)

<a id="function-function-ui-table-oslabel-function-oslabel-osname-osid-src-ui-table-ml-676157809"></a>
### _osLabel

```ml
function _osLabel(osName, osId)
```

Choose an operating system display name using the available identification.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `osName` | `dynamic` | — | Human-readable name reported by the remote system. |
| `osId` | `dynamic` | — | Operating system identifier obtained from the server. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L223)

<a id="function-function-ui-table-profileheader-function-profileheader-state-availwidth-src-ui-table-ml-615430361"></a>
### _profileHeader

```ml
function _profileHeader(state, availWidth)
```

Draw the profile headings and return the fitted column widths.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `availWidth` | `dynamic` | — | Width in pixels available for all columns. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L332)

<a id="function-function-ui-table-profilerow-function-profilerow-state-row-y-widths-namecolor-middlecolor-lastcolor-src-ui-table-ml-1914990203"></a>
### _profileRow

```ml
function _profileRow(state, row, y, widths, nameColor, middleColor, lastColor)
```

Draw one profile using the current column layout and row colors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `row` | `dynamic` | — | Profile record to display. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `widths` | `dynamic` | — | Column widths in display order. |
| `nameColor` | `dynamic` | — | Color for the profile name. |
| `middleColor` | `dynamic` | — | Color for the central detail columns. |
| `lastColor` | `dynamic` | — | Color for the rightmost column. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L359)

<a id="function-function-ui-table-rgb-function-rgb-r-g-b-src-ui-table-ml-1716404424"></a>
### _rgb

```ml
function _rgb(r, g, b)
```

Combine red, green and blue components for the table renderer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | Red intensity from 0 to 255. |
| `g` | `dynamic` | — | Green intensity from 0 to 255. |
| `b` | `dynamic` | — | Blue intensity from 0 to 255. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L70)

<a id="function-function-ui-table-scrollby-function-scrollby-state-lines-height-src-ui-table-ml-320973272"></a>
### _scrollBy

```ml
function _scrollBy(state, lines, height)
```

Scroll the table by a signed number of rows within its bounds.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `lines` | `dynamic` | — | Number of rows to move, negative to scroll upward. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L311)

<a id="function-function-ui-table-select-function-select-state-index-src-ui-table-ml-267792164"></a>
### _select

```ml
function _select(state, index)
```

Update the selected row and bring it into view.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `index` | `dynamic` | — | Zero-based row to select. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L295)

<a id="function-function-ui-table-text-function-text-state-x-y-width-height-text-color-size-weight-400-center-false-src-ui-table-ml-403002603"></a>
### _text

```ml
function _text(state, x, y, width, height, text, color, size, weight = 400, center = false)
```

Draw clipped table text with the requested font and alignment.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `text` | `dynamic` | — | Cell text to draw. |
| `color` | `dynamic` | — | Foreground color of the cell text. |
| `size` | `dynamic` | — | Text size in pixels. |
| `weight` | `dynamic` | <code>400</code> | Font weight for the drawn text. |
| `center` | `dynamic` | <code>false</code> | Whether to center the text horizontally. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L96)

<a id="function-function-ui-table-visiblerows-function-visiblerows-height-src-ui-table-ml-91834810"></a>
### _visibleRows

```ml
function _visibleRows(height)
```

Compute how many complete item rows fit beneath the header.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L247)

<a id="function-function-ui-table-create-function-create-window-x-y-width-height-src-ui-table-ml-42659131"></a>
### create

```ml
function create(window, x, y, width, height)
```

Initialize an empty table at the given surface coordinates.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `window` | `dynamic` | — | MiniGui presentation surface used for drawing. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L473)

<a id="constant-constant-ui-table-header-h-const-header-h-30-src-ui-table-ml-1703463173"></a>
### HEADER_H

```ml
const HEADER_H = 30
```

Height of the shared table heading in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L24)

<a id="function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492"></a>
### move

```ml
function move(state, x, y, width, height)
```

Resize or reposition the table and recompute its scroll bounds.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L512)

<a id="function-function-ui-table-onevent-function-onevent-state-event-src-ui-table-ml-819155676"></a>
### onEvent

```ml
function onEvent(state, event)
```

Handle table pointer, scrolling and keyboard navigation events.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `event` | `dynamic` | — | Pointer or keyboard event received from the surface. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L544)

<a id="constant-constant-ui-table-pad-col-const-pad-col-12-src-ui-table-ml-1157055219"></a>
### PAD_COL

```ml
const PAD_COL = 12
```

Horizontal padding between adjacent table columns.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L30)

<a id="constant-constant-ui-table-pad-left-const-pad-left-16-src-ui-table-ml-1735527235"></a>
### PAD_LEFT

```ml
const PAD_LEFT = 16
```

Inset between the left edge and the first table cell.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L28)

- [ui.table.ProfileTable](Type-ui-table-profiletable-974439386.md) — struct
<a id="function-function-ui-table-render-function-render-state-header-void-paintrow-void-emptykey-profiles-empty-src-ui-table-ml-23776739"></a>
### render

```ml
function render(state, header = void, paintRow = void, emptyKey = "profiles.empty")
```

Render a scrollable table with optional custom header and row painters.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `header` | `dynamic` | <code>void</code> | Optional callback drawing column titles and returning widths. |
| `paintRow` | `dynamic` | <code>void</code> | Optional callback drawing each visible row. |
| `emptyKey` | `dynamic` | <code>&#34;profiles&#46;empty&#34;</code> | Translation key for the empty table message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L395)

<a id="constant-constant-ui-table-row-h-const-row-h-34-src-ui-table-ml-1877714327"></a>
### ROW_H

```ml
const ROW_H = 34
```

Height allocated to each visible item in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L26)

<a id="constant-constant-ui-table-scrollbar-min-thumb-const-scrollbar-min-thumb-24-src-ui-table-ml-1980910050"></a>
### SCROLLBAR_MIN_THUMB

```ml
const SCROLLBAR_MIN_THUMB = 24
```

Smallest draggable table thumb height in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L22)

<a id="constant-constant-ui-table-scrollbar-w-const-scrollbar-w-10-src-ui-table-ml-1384029893"></a>
### SCROLLBAR_W

```ml
const SCROLLBAR_W = 10
```

Width reserved for the table scrollbar in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L20)

<a id="function-function-ui-table-scrollbargeometry-function-scrollbargeometry-rows-visible-first-trackheight-src-ui-table-ml-775219632"></a>
### scrollbarGeometry

```ml
function scrollbarGeometry(rows, visible, first, trackHeight)
```

Compute scrollbar visibility, thumb offset and thumb height for a row list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `rows` | `dynamic` | — | Total number of rows in the dataset. |
| `visible` | `dynamic` | — | Number of rows that fit in the viewport. |
| `first` | `dynamic` | — | Index of the first row in the viewport. |
| `trackHeight` | `dynamic` | — | Usable scrollbar track height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L278)

<a id="function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934"></a>
### selected

```ml
function selected(state)
```

Return the current table selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L494)

<a id="function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831"></a>
### setRows

```ml
function setRows(state, rows)
```

Replace the visible dataset and reconcile selection and scrolling.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `rows` | `dynamic` | — | New array of rows in display order. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L480)

<a id="function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692"></a>
### show

```ml
function show(state, visible)
```

Toggle table visibility and request a redraw.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |
| `visible` | `dynamic` | — | True to display the control and false to hide it. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L525)

<a id="function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342"></a>
### takeActivated

```ml
function takeActivated(state)
```

Read and clear the pending row activation flag.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Table state including its surface, rows and scroll offset. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L500)
