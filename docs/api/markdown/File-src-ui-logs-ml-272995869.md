# `src/ui/logs.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.logs`](Package-ui-logs-1317301156.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `log/catalog.ml` as `catalog` → [src/log/catalog.ml](File-src-log-catalog-ml-1455983475.md)
- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `MiniGuiLib/minigui.ml` as `gui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `MiniGuiLib/surface.ml` as `surface` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/surface.ml2` — external dependency
- `std/array.ml` as `arr` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/array.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)
- `ui/logsettings.ml` as `logsettings` → [src/ui/logsettings.ml](File-src-ui-logsettings-ml-1496193627.md)
- `ui/stats.ml` as `stats` → [src/ui/stats.ml](File-src-ui-stats-ml-709487531.md)
- `ui/table.ml` as `table` → [src/ui/table.ml](File-src-ui-table-ml-2035537134.md)

## Declarations

<a id="function-function-ui-logs-cell-function-cell-list-x-y-width-height-text-color-size-weight-src-ui-logs-ml-1138396696"></a>
### _cell

```ml
function _cell(list, x, y, width, height, text, color, size, weight)
```

Draw one log table cell using the supplied font and color.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `dynamic` | — | Table used to draw the log overview. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `text` | `dynamic` | — | Display value of the log field. |
| `color` | `dynamic` | — | Foreground color of the cell text. |
| `size` | `dynamic` | — | Font size in pixels. |
| `weight` | `dynamic` | — | Font weight for the drawn text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L489)

<a id="function-function-ui-logs-entrytext-function-entrytext-entry-src-ui-logs-ml-290945463"></a>
### _entryText

```ml
function _entryText(entry)
```

Format one decoded log entry for the multiline display.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `entry` | `dynamic` | — | Decoded event with timestamp, category and text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L369)

<a id="function-function-ui-logs-field-function-field-app-parent-id-multiline-src-ui-logs-ml-1698989690"></a>
### _field

```ml
function _field(app, parent, id, multiline)
```

Create a single-line search field or a multiline log display.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `parent` | `dynamic` | — | Host window for the native MiniGui controls. |
| `id` | `dynamic` | — | Control identifier for the search or content field. |
| `multiline` | `dynamic` | — | True for the log page display and false for the search box. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L89)

<a id="function-function-ui-logs-filter-function-filter-view-src-ui-logs-ml-145310780"></a>
### _filter

```ml
function _filter(view)
```

Apply the search query and chronological sort to the overview rows.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L220)

<a id="function-function-ui-logs-header-function-header-list-width-src-ui-logs-ml-1087080419"></a>
### _header

```ml
function _header(list, width)
```

Draw the log overview headings and return the column layout.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `dynamic` | — | Table used to draw the log overview. |
| `width` | `dynamic` | — | Available width in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L497)

<a id="function-function-ui-logs-load-function-load-view-v-profiles-src-ui-logs-ml-1464877838"></a>
### _load

```ml
function _load(view, v, profiles)
```

Start an asynchronous index refresh using the current profile list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `profiles` | `dynamic` | — | Saved profiles available for matching log identities. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L285)

<a id="function-function-ui-logs-pollindex-function-pollindex-view-src-ui-logs-ml-800158698"></a>
### _pollIndex

```ml
function _pollIndex(view)
```

Collect a completed directory scan without blocking the desktop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L305)

<a id="function-function-ui-logs-read-function-read-view-v-src-ui-logs-ml-1033527996"></a>
### _read

```ml
function _read(view, v)
```

Load the page at the current cursor and update the continuation state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L386)

<a id="function-function-ui-logs-row-function-row-list-row-y-widths-primary-secondary-muted-src-ui-logs-ml-724504898"></a>
### _row

```ml
function _row(list, row, y, widths, primary, secondary, muted)
```

Paint one session's metadata into the overview columns.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `dynamic` | — | Table used to draw the log overview. |
| `row` | `dynamic` | — | Session log row to draw. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `widths` | `dynamic` | — | Column widths in display order. |
| `primary` | `dynamic` | — | Main text color for the row. |
| `secondary` | `dynamic` | — | Color for secondary log metadata. |
| `muted` | `dynamic` | — | Color for less prominent values. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L520)

<a id="function-function-ui-logs-scanrows-function-scanrows-request-src-ui-logs-ml-525812816"></a>
### _scanRows

```ml
function _scanRows(request)
```

Only immutable display data crosses to the UI. No controls or SQLite statements are used on this worker. Hide cancels and joins before lock.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | Vault, scan state, directory, profiles, date format flag and fallback profile label. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L248)

<a id="function-function-ui-logs-visibility-function-visibility-view-src-ui-logs-ml-1702018380"></a>
### _visibility

```ml
function _visibility(view)
```

Switch controls between the overview and the selected log's detail view.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L128)

- [ui.logs.Browser](Type-ui-logs-browser-1548025234.md) — struct
<a id="function-function-ui-logs-create-function-create-app-parent-window-src-ui-logs-ml-1363019440"></a>
### create

```ml
function create(app, parent, window)
```

Build the embedded log table, navigation actions and text controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `parent` | `dynamic` | — | Host window for the native MiniGui controls. |
| `window` | `dynamic` | — | MiniGui presentation surface used for drawing. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L110)

<a id="function-function-ui-logs-hide-function-hide-view-src-ui-logs-ml-968686566"></a>
### hide

```ml
function hide(view)
```

Hide log controls and release the current viewing state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L146)

<a id="function-function-ui-logs-layout-function-layout-view-rect-src-ui-logs-ml-832844888"></a>
### layout

```ml
function layout(view, rect)
```

Fit the browser controls into the desktop content rectangle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |
| `rect` | `dynamic` | — | Content rectangle available below the toolbar. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L178)

<a id="function-function-ui-logs-onevent-function-onevent-view-event-src-ui-logs-ml-1797837522"></a>
### onEvent

```ml
function onEvent(view, event)
```

Forward desktop input to the visible log table.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |
| `event` | `dynamic` | — | Desktop input event for the visible table. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L474)

<a id="function-function-ui-logs-open-function-open-view-v-directory-profiles-rect-src-ui-logs-ml-821694239"></a>
### open

```ml
function open(view, v, directory, profiles, rect)
```

Display the session log overview and request its initial index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `directory` | `dynamic` | — | Path containing encrypted session logs. |
| `profiles` | `dynamic` | — | Saved profiles available for matching log identities. |
| `rect` | `dynamic` | — | Content rectangle available below the toolbar. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L349)

<a id="function-function-ui-logs-render-function-render-view-src-ui-logs-ml-625240754"></a>
### render

```ml
function render(view)
```

Paint the visible log overview using the shared table renderer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L532)

- [ui.logs.Row](Type-ui-logs-row-376236402.md) — struct
<a id="function-function-ui-logs-tick-function-tick-view-v-profiles-rect-settings-src-ui-logs-ml-1500596975"></a>
### tick

```ml
function tick(view, v, profiles, rect, settings)
```

Handle log browser actions and report when the user requests the Profiles view.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Log browser with its current selection and controls. |
| `v` | `dynamic` | — | Unlocked vault providing the database and session key material. |
| `profiles` | `dynamic` | — | Saved profiles available for matching log identities. |
| `rect` | `dynamic` | — | Content rectangle available below the toolbar. |
| `settings` | `dynamic` | — | Current session logging preferences. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L415)
