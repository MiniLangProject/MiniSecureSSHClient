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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |
| `weight` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L383)

<a id="function-function-ui-logs-entrytext-function-entrytext-entry-src-ui-logs-ml-290945463"></a>
### _entryText

```ml
function _entryText(entry)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `entry` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L285)

<a id="function-function-ui-logs-field-function-field-app-parent-id-multiline-src-ui-logs-ml-1698989690"></a>
### _field

```ml
function _field(app, parent, id, multiline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `parent` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `multiline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L33)

<a id="function-function-ui-logs-filter-function-filter-view-src-ui-logs-ml-145310780"></a>
### _filter

```ml
function _filter(view)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L151)

<a id="function-function-ui-logs-header-function-header-list-width-src-ui-logs-ml-1087080419"></a>
### _header

```ml
function _header(list, width)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L388)

<a id="function-function-ui-logs-load-function-load-view-v-profiles-src-ui-logs-ml-1464877838"></a>
### _load

```ml
function _load(view, v, profiles)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `v` | `dynamic` | — |  |
| `profiles` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L211)

<a id="function-function-ui-logs-pollindex-function-pollindex-view-src-ui-logs-ml-800158698"></a>
### _pollIndex

```ml
function _pollIndex(view)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L229)

<a id="function-function-ui-logs-read-function-read-view-v-src-ui-logs-ml-1033527996"></a>
### _read

```ml
function _read(view, v)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `v` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L299)

<a id="function-function-ui-logs-row-function-row-list-row-y-widths-primary-secondary-muted-src-ui-logs-ml-724504898"></a>
### _row

```ml
function _row(list, row, y, widths, primary, secondary, muted)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `widths` | `dynamic` | — |  |
| `primary` | `dynamic` | — |  |
| `secondary` | `dynamic` | — |  |
| `muted` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L403)

<a id="function-function-ui-logs-scanrows-function-scanrows-request-src-ui-logs-ml-525812816"></a>
### _scanRows

```ml
function _scanRows(request)
```

Only immutable display data crosses to the UI. No controls or SQLite statements are used on this worker. Hide cancels and joins before lock.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L178)

<a id="function-function-ui-logs-visibility-function-visibility-view-src-ui-logs-ml-1702018380"></a>
### _visibility

```ml
function _visibility(view)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L66)

- [ui.logs.Browser](Type-ui-logs-browser-1548025234.md) — struct
<a id="function-function-ui-logs-create-function-create-app-parent-window-src-ui-logs-ml-1363019440"></a>
### create

```ml
function create(app, parent, window)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `parent` | `dynamic` | — |  |
| `window` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L50)

<a id="function-function-ui-logs-hide-function-hide-view-src-ui-logs-ml-968686566"></a>
### hide

```ml
function hide(view)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L82)

<a id="function-function-ui-logs-layout-function-layout-view-rect-src-ui-logs-ml-832844888"></a>
### layout

```ml
function layout(view, rect)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `rect` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L111)

<a id="function-function-ui-logs-onevent-function-onevent-view-event-src-ui-logs-ml-1797837522"></a>
### onEvent

```ml
function onEvent(view, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L378)

<a id="function-function-ui-logs-open-function-open-view-v-directory-profiles-rect-src-ui-logs-ml-821694239"></a>
### open

```ml
function open(view, v, directory, profiles, rect)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `v` | `dynamic` | — |  |
| `directory` | `dynamic` | — |  |
| `profiles` | `dynamic` | — |  |
| `rect` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L267)

<a id="function-function-ui-logs-render-function-render-view-src-ui-logs-ml-625240754"></a>
### render

```ml
function render(view)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L413)

- [ui.logs.Row](Type-ui-logs-row-376236402.md) — struct
<a id="function-function-ui-logs-tick-function-tick-view-v-profiles-rect-settings-src-ui-logs-ml-1500596975"></a>
### tick

```ml
function tick(view, v, profiles, rect, settings)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `v` | `dynamic` | — |  |
| `profiles` | `dynamic` | — |  |
| `rect` | `dynamic` | — |  |
| `settings` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L322)
