# `src/ui/form.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.form`](Package-ui-form-2105132021.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)

## Declarations

<a id="global-global-ui-form-classnamebytes-classnamebytes-src-ui-form-ml-350506123"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the form class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L347)

<a id="global-global-ui-form-classregistered-classregistered-src-ui-form-ml-1571142485"></a>
### _classRegistered

```ml
_classRegistered
```

True once the form window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L345)

<a id="global-global-ui-form-fieldprocptr-fieldprocptr-src-ui-form-ml-1091664863"></a>
### _fieldProcPtr

```ml
_fieldProcPtr
```

Address of the shared field window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L351)

<a id="global-global-ui-form-procptr-procptr-src-ui-form-ml-1614752245"></a>
### _procPtr

```ml
_procPtr
```

Address of the form window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L349)

<a id="function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467"></a>
### addButton

```ml
function addButton(state, x, y, width, height, caption, kind, id)
```

Adds a painted button with an action id and returns its state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |
| `caption` | `dynamic` | — | Button caption. |
| `kind` | `dynamic` | — | The control, status or event kind. |
| `id` | `dynamic` | — | The record or request identifier. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1020)

<a id="function-function-ui-form-alert-function-alert-app-owner-title-message-src-ui-form-ml-169573906"></a>
### alert

```ml
function alert(app, owner, title, message)
```

Dark message box with a single OK button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `message` | `dynamic` | — | The human-readable message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1192)

<a id="function-function-ui-form-ask-function-ask-app-owner-state-handler-onidle-void-src-ui-form-ml-383021528"></a>
### ask

```ml
function ask(app, owner, state, handler, onIdle = void)
```

Shows the form modally. `handler(form, id)` runs when Enter is pressed or a button is clicked. It returns "" to keep the form open (for validation errors) or a result string that closes it. Cancel/Esc close with "cancel".

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `state` | `dynamic` | — | The control state. |
| `handler` | `dynamic` | — | Form event handler. |
| `onIdle` | `dynamic` | `void` |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1093)

<a id="function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808"></a>
### combo

```ml
function combo(state, x, y, width, items, selected)
```

Adds an owner-drawn drop-down combo box.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `items` | `dynamic` | — | The list or combo items. |
| `selected` | `dynamic` | — | The initially selected index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L928)

<a id="function-function-ui-form-comboindex-function-comboindex-handle-src-ui-form-ml-899114251"></a>
### comboIndex

```ml
function comboIndex(handle)
```

Returns the selected combo index or -1.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | The native window or pipe handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L995)

<a id="function-function-ui-form-confirm-function-confirm-app-owner-title-message-oktext-kind-src-ui-form-ml-1830800885"></a>
### confirm

```ml
function confirm(app, owner, title, message, okText, kind)
```

Small dark confirmation: returns true for the primary button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `message` | `dynamic` | — | The human-readable message. |
| `okText` | `dynamic` | — | Caption of the confirmation button. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1156)

<a id="function-function-ui-form-confirmdetail-function-confirmdetail-app-owner-title-message-detail-oktext-kind-src-ui-form-ml-1069475070"></a>
### confirmDetail

```ml
function confirmDetail(app, owner, title, message, detail, okText, kind)
```

Dark confirmation with a read-only detail block. Used where the exact text matters (an AI action about to be typed), so the user sees it verbatim before pressing the primary button; Enter confirms, Esc cancels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `message` | `dynamic` | — | The human-readable message. |
| `detail` | `dynamic` | — | The detail text. |
| `okText` | `dynamic` | — | Caption of the confirmation button. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1176)

<a id="function-function-ui-form-create-function-create-owner-title-subtitle-width-height-src-ui-form-ml-1168535733"></a>
### create

```ml
function create(owner, title, subtitle, width, height)
```

Creates a dark modal form window centred over its owner.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `subtitle` | `dynamic` | — | The dialog subtitle. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L800)

<a id="function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-src-ui-form-ml-186407047"></a>
### edit

```ml
function edit(state, x, y, width, height, value, kind)
```

Field kind: "text", "password" or "multiline" (read-only text area).

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |
| `value` | `dynamic` | — | The value to store or encode. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L902)

- [ui.form.Form](Type-ui-form-form-510741643.md) — struct
- [ui.form.FormButton](Type-ui-form-formbutton-1832660563.md) — struct
- [ui.form.FormField](Type-ui-form-formfield-983801909.md) — struct
- [ui.form.FormLabel](Type-ui-form-formlabel-857065539.md) — struct
<a id="function-function-ui-form-label-function-label-state-text-x-y-width-height-kind-src-ui-form-ml-452382967"></a>
### label

```ml
function label(state, text, x, y, width, height, kind)
```

Adds a painted label and returns its index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `text` | `dynamic` | — | The text to display or inspect. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L842)

<a id="function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023"></a>
### listbox

```ml
function listbox(state, x, y, width, height, items, selected)
```

Adds a list box and registers it as a form field.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `x` | `dynamic` | — | Horizontal position in pixels. |
| `y` | `dynamic` | — | Vertical position in pixels. |
| `width` | `dynamic` | — | Width in pixels. |
| `height` | `dynamic` | — | Height in pixels. |
| `items` | `dynamic` | — | The list or combo items. |
| `selected` | `dynamic` | — | The initially selected index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L956)

<a id="function-function-ui-form-listindex-function-listindex-handle-src-ui-form-ml-656711787"></a>
### listIndex

```ml
function listIndex(handle)
```

Returns the selected list index or -1.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | The native window or pipe handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L988)

<a id="function-function-ui-form-setlabel-function-setlabel-state-index-text-src-ui-form-ml-225592161"></a>
### setLabel

```ml
function setLabel(state, index, text)
```

Replaces the text of one label.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `index` | `dynamic` | — | Zero-based index. |
| `text` | `dynamic` | — | The text to display or inspect. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L853)

<a id="function-function-ui-form-setlabelkind-function-setlabelkind-state-index-kind-src-ui-form-ml-567347912"></a>
### setLabelKind

```ml
function setLabelKind(state, index, kind)
```

Changes the visual kind of one label.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `index` | `dynamic` | — | Zero-based index. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L867)

<a id="function-function-ui-form-setlist-function-setlist-state-handle-items-selected-src-ui-form-ml-771553921"></a>
### setList

```ml
function setList(state, handle, items, selected)
```

Replaces the items of a list box.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |
| `handle` | `dynamic` | — | The native window or pipe handle. |
| `items` | `dynamic` | — | The list or combo items. |
| `selected` | `dynamic` | — | The initially selected index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L973)

<a id="function-function-ui-form-showtext-function-showtext-app-owner-title-subtitle-content-src-ui-form-ml-62323536"></a>
### showText

```ml
function showText(app, owner, title, subtitle, content)
```

Dark read-only text viewer (used for the public key).

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `subtitle` | `dynamic` | — | The dialog subtitle. |
| `content` | `dynamic` | — | The text to show. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1207)

<a id="function-function-ui-form-text-function-text-handle-src-ui-form-ml-1378906175"></a>
### text

```ml
function text(handle)
```

Returns the current text of an edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | The native window or pipe handle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L1002)

<a id="function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714"></a>
### window

```ml
function window(state)
```

Returns the form window handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | The control state. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L829)
