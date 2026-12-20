# `src/ui/terminal.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.terminal`](Package-ui-terminal-1837873507.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/memory.ml` as `mem` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/memory.ml` — external dependency
- `terminal/vt.ml` as `vt` → [src/terminal/vt.ml](File-src-terminal-vt-ml-1987677264.md)

## Declarations

<a id="global-global-ui-terminal-classnamebytes-classnamebytes-src-ui-terminal-ml-461009075"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the terminal class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L421)

<a id="global-global-ui-terminal-classregistered-classregistered-src-ui-terminal-ml-1862924217"></a>
### _classRegistered

```ml
_classRegistered
```

True once the terminal window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L419)

<a id="function-function-ui-terminal-modifiers-function-modifiers-src-ui-terminal-ml-633514721"></a>
### _modifiers

```ml
function _modifiers()
```

Reads the modifier state of the message being handled. GetKeyState cannot be used safely here because it returns a 16-bit value; GetKeyboardState fills a full 256-byte table with the high bit marking a pressed key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L566)

<a id="global-global-ui-terminal-procptr-procptr-src-ui-terminal-ml-339651825"></a>
### _procPtr

```ml
_procPtr
```

Address of the terminal window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L423)

<a id="global-global-ui-terminal-states-states-src-ui-terminal-ml-728562511"></a>
### _states

```ml
_states
```

One global list keeps the MiniLang state objects reachable while a child window holds only their tagged raw value.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L417)

<a id="function-function-ui-terminal-create-function-create-parent-x-y-width-height-src-ui-terminal-ml-1359302613"></a>
### create

```ml
function create(parent, x, y, width, height)
```

Creates the terminal control with a fresh 80x24 screen.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | Handle of the parent window. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1188)

<a id="function-function-ui-terminal-destroy-function-destroy-state-src-ui-terminal-ml-1662725354"></a>
### destroy

```ml
function destroy(state)
```

Destroys the terminal window and releases its GDI resources.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1384)

<a id="function-function-ui-terminal-focus-function-focus-state-src-ui-terminal-ml-895908398"></a>
### focus

```ml
function focus(state)
```

Brings the owning window to the front and focuses the terminal.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1351)

<a id="function-function-ui-terminal-move-function-move-state-x-y-width-height-src-ui-terminal-ml-836148684"></a>
### move

```ml
function move(state, x, y, width, height)
```

Moves and resizes the terminal.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1369)

<a id="function-function-ui-terminal-promptline-function-promptline-state-src-ui-terminal-ml-470787150"></a>
### promptLine

```ml
function promptLine(state)
```

Text of the row the cursor is on, trailing blanks trimmed. Sudo prompt detection uses this instead of raw byte tails, so escape sequences and partially written lines cannot confuse it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1245)

<a id="function-function-ui-terminal-screen-function-screen-state-src-ui-terminal-ml-1195927586"></a>
### screen

```ml
function screen(state)
```

Returns the control screen model.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1236)

<a id="function-function-ui-terminal-setfont-function-setfont-state-face-size-src-ui-terminal-ml-1398801636"></a>
### setFont

```ml
function setFont(state, face, size)
```

Changes the terminal font and reflows the grid. The PTY resize is picked up by the normal sizeDirty path, so a running shell learns the new geometry.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `face` | `dynamic` | — | Font face name. |
| `size` | `dynamic` | — | Font size in points. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1211)

<a id="function-function-ui-terminal-show-function-show-state-visible-src-ui-terminal-ml-1215819272"></a>
### show

```ml
function show(state, visible)
```

Shows or hides the terminal.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `visible` | `dynamic` | — | True to show, false to hide. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1408)

<a id="function-function-ui-terminal-takeinput-function-takeinput-state-src-ui-terminal-ml-1663774536"></a>
### takeInput

```ml
function takeInput(state)
```

Returns everything the user typed since the last call and clears the queue.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1327)

<a id="function-function-ui-terminal-takesizedirty-function-takesizedirty-state-src-ui-terminal-ml-884722542"></a>
### takeSizeDirty

```ml
function takeSizeDirty(state)
```

Reports and clears a pending size change.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1342)

- [ui.terminal.Term](Type-ui-terminal-term-544533581.md) — struct
<a id="function-function-ui-terminal-visibletext-function-visibletext-state-maxlines-src-ui-terminal-ml-98390853"></a>
### visibleText

```ml
function visibleText(state, maxLines)
```

Plain text of the last `maxLines` lines (scrollback first, then the live screen), trailing blanks trimmed and lines separated by LF. The MCP `console.read` tool uses this; it never exposes the input queue or anything outside the visible console text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `maxLines` | `dynamic` | — | Maximum number of lines. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1260)

<a id="function-function-ui-terminal-write-function-write-state-data-src-ui-terminal-ml-300611560"></a>
### write

```ml
function write(state, data)
```

Feeds channel output into the terminal and schedules a repaint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `data` | `dynamic` | — | The byte payload. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/terminal.ml#L1317)
