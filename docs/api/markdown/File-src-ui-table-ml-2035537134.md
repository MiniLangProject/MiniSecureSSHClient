# `src/ui/table.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.table`](Package-ui-table-1482377377.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/memory.ml` as `mem` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/memory.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="global-global-ui-table-classnamebytes-classnamebytes-src-ui-table-ml-1851451115"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the table class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L212)

<a id="global-global-ui-table-classregistered-classregistered-src-ui-table-ml-1478322409"></a>
### _classRegistered

```ml
_classRegistered
```

True once the table window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L210)

<a id="global-global-ui-table-procptr-procptr-src-ui-table-ml-2119714545"></a>
### _procPtr

```ml
_procPtr
```

Address of the table window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L214)

<a id="global-global-ui-table-states-states-src-ui-table-ml-696278847"></a>
### _states

```ml
_states
```

State of every live table, in creation order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L208)

<a id="function-function-ui-table-create-function-create-parent-x-y-width-height-src-ui-table-ml-806072379"></a>
### create

```ml
function create(parent, x, y, width, height)
```

Creates the custom-painted profile table.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | Handle of the parent window. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L860)

<a id="function-function-ui-table-destroy-function-destroy-state-src-ui-table-ml-481008750"></a>
### destroy

```ml
function destroy(state)
```

Destroys the table window and its GDI resources.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L956)

<a id="function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492"></a>
### move

```ml
function move(state, x, y, width, height)
```

Moves and resizes the table.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L924)

<a id="function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934"></a>
### selected

```ml
function selected(state)
```

Returns the selected row index or -1.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L898)

<a id="function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831"></a>
### setRows

```ml
function setRows(state, rows)
```

Replaces all rows. `rows` is an array of [name, user@host, lastConnected].

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `rows` | `dynamic` | — | Number of rows. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L881)

<a id="function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692"></a>
### show

```ml
function show(state, visible)
```

Shows or hides the table.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `visible` | `dynamic` | — | True to show, false to hide. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L937)

- [ui.table.Table](Type-ui-table-table-2131154359.md) — struct
<a id="function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342"></a>
### takeActivated

```ml
function takeActivated(state)
```

Reports and clears a pending double-click or Enter activation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L911)
