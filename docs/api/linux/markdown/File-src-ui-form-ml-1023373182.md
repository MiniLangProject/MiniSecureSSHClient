# `src/ui/form.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.form`](Package-ui-form-2105132021.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `gui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)

## Declarations

<a id="function-function-ui-form-dispose-function-dispose-state-src-ui-form-ml-134733094"></a>
### _dispose

```ml
function _dispose(state)
```

Clear sensitive controls and release the custom dialog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L279)

<a id="function-function-ui-form-fieldstyle-function-fieldstyle-control-fontsize-src-ui-form-ml-1703477834"></a>
### _fieldStyle

```ml
function _fieldStyle(control, fontSize)
```

Apply the input palette and font size to a field.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — | Input control on the current form. |
| `fontSize` | `dynamic` | — | Text size used for this field. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L143)

<a id="function-function-ui-form-focusfield-function-focusfield-state-control-src-ui-form-ml-1019609517"></a>
### _focusField

```ml
function _focusField(state, control)
```

Remember the first eligible field for initial keyboard focus.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `control` | `dynamic` | — | Input control on the current form. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L135)

<a id="function-function-ui-form-idle-function-idle-state-src-ui-form-ml-1774813228"></a>
### _idle

```ml
function _idle(state)
```

Dispatch queued actions and run the form's optional idle handler.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L242)

<a id="function-function-ui-form-nextid-function-nextid-state-src-ui-form-ml-1333339052"></a>
### _nextId

```ml
function _nextId(state)
```

Reserve the next form-local control identifier.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L49)

<a id="function-function-ui-form-onaction-function-onaction-action-event-src-ui-form-ml-1374519097"></a>
### _onAction

```ml
function _onAction(action, event)
```

Queue the selected button identifier on its owning form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `action` | `dynamic` | — | Form and identifier bound to the clicked button. |
| `event` | `dynamic` | — | MiniGui button activation notification. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L235)

<a id="function-function-ui-form-ondismiss-function-ondismiss-ui-event-src-ui-form-ml-1427920177"></a>
### _onDismiss

```ml
function _onDismiss(ui, event)
```

Pass the dismissal action through as the dialog result.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ui` | `dynamic` | — | Form supplied to the dismissal handler. |
| `event` | `dynamic` | — | Dismissal identifier to return. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L304)

<a id="function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467"></a>
### addButton

```ml
function addButton(state, x, y, width, height, caption, kind, id)
```

Create a styled form button bound to an application action.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `caption` | `dynamic` | — | Localized button text. |
| `kind` | `dynamic` | — | Visual role for the button. |
| `id` | `dynamic` | — | Action identifier sent to the form handler. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L269)

<a id="function-function-ui-form-alert-function-alert-app-owner-title-message-src-ui-form-ml-169573906"></a>
### alert

```ml
function alert(app, owner, title, message)
```

message box with a single OK button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `message` | `dynamic` | — | The human-readable message. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L351)

<a id="function-function-ui-form-ask-function-ask-app-owner-state-handler-onidle-void-src-ui-form-ml-383021528"></a>
### ask

```ml
function ask(app, owner, state, handler, onIdle = void)
```

Run the form modally with the supplied callbacks and return its outcome.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `handler` | `dynamic` | — | Callback receiving the form and the pressed action identifier. |
| `onIdle` | `dynamic` | <code>void</code> | Optional callback invoked while no action is pending. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L293)

<a id="function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808"></a>
### combo

```ml
function combo(state, x, y, width, items, selected)
```

Add a drop-down with an initial item selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `items` | `dynamic` | — | Item captions in display order. |
| `selected` | `dynamic` | — | Initial or restored selection index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L186)

<a id="function-function-ui-form-comboindex-function-comboindex-control-src-ui-form-ml-907706382"></a>
### comboIndex

```ml
function comboIndex(control)
```

Read the selected item index from a drop-down.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — | Drop-down whose selection is queried. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L222)

<a id="function-function-ui-form-confirm-function-confirm-app-owner-title-message-oktext-kind-src-ui-form-ml-1830800885"></a>
### confirm

```ml
function confirm(app, owner, title, message, okText, kind)
```

Small confirmation: returns true for the primary button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `message` | `dynamic` | — | The human-readable message. |
| `okText` | `dynamic` | — | Caption of the confirmation button. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L315)

<a id="function-function-ui-form-confirmdetail-function-confirmdetail-app-owner-title-message-detail-oktext-kind-src-ui-form-ml-1069475070"></a>
### confirmDetail

```ml
function confirmDetail(app, owner, title, message, detail, okText, kind)
```

confirmation with a read-only detail block. Used where the exact text matters (an AI action about to be typed), so the user sees it verbatim before pressing the primary button; Enter confirms, Esc cancels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `message` | `dynamic` | — | The human-readable message. |
| `detail` | `dynamic` | — | The detail text. |
| `okText` | `dynamic` | — | Caption of the confirmation button. |
| `kind` | `dynamic` | — | The control, status or event kind. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L335)

<a id="function-function-ui-form-create-function-create-owner-title-subtitle-width-height-showheading-true-src-ui-form-ml-91332883"></a>
### create

```ml
function create(owner, title, subtitle, width, height, showHeading = true)
```

Create a styled modal form with an optional heading and subtitle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `title` | `dynamic` | — | Localized dialog title. |
| `subtitle` | `dynamic` | — | Supporting text below the title. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `showHeading` | `dynamic` | <code>true</code> | Whether to draw the standard title and subtitle. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L61)

<a id="function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-fontsize-14-src-ui-form-ml-526709273"></a>
### edit

```ml
function edit(state, x, y, width, height, value, kind, fontSize = 14)
```

Add an editable field and register sensitive inputs for cleanup.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `value` | `dynamic` | — | Initial text for the editable field. |
| `kind` | `dynamic` | — | Input role, including password masking for secret text. |
| `fontSize` | `dynamic` | <code>14</code> | Text size used for this field. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L160)

- [ui.form.Form](Type-ui-form-form-510741643.md) — struct
- [ui.form.FormAction](Type-ui-form-formaction-2099548265.md) — struct
<a id="function-function-ui-form-label-function-label-state-value-x-y-width-height-kind-src-ui-form-ml-1773638205"></a>
### label

```ml
function label(state, value, x, y, width, height, kind)
```

Add a text label using the requested visual role.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `value` | `dynamic` | — | Text displayed by the label. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `kind` | `dynamic` | — | Visual role for the label. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L88)

<a id="function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023"></a>
### listbox

```ml
function listbox(state, x, y, width, height, items, selected)
```

Create a list box with the supplied rows and selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `y` | `dynamic` | — | Vertical position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |
| `items` | `dynamic` | — | Item captions in display order. |
| `selected` | `dynamic` | — | Initial or restored selection index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L199)

<a id="function-function-ui-form-listindex-function-listindex-control-src-ui-form-ml-1811236462"></a>
### listIndex

```ml
function listIndex(control)
```

Read the selected row index from a list box.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — | List box whose selection is queried. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L216)

<a id="function-function-ui-form-setlabel-function-setlabel-state-control-value-src-ui-form-ml-218176208"></a>
### setLabel

```ml
function setLabel(state, control, value)
```

Replace the text of an existing form label.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `control` | `dynamic` | — | Label control to update. |
| `value` | `dynamic` | — | Text displayed by the label. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L116)

<a id="function-function-ui-form-setlabelkind-function-setlabelkind-state-control-kind-src-ui-form-ml-1449922941"></a>
### setLabelKind

```ml
function setLabelKind(state, control, kind)
```

Change a label's color role without changing its text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `control` | `dynamic` | — | Label control to update. |
| `kind` | `dynamic` | — | Visual role for the label. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L124)

<a id="function-function-ui-form-setlist-function-setlist-state-control-items-selected-src-ui-form-ml-929646944"></a>
### setList

```ml
function setList(state, control, items, selected)
```

Refresh list box items and restore the requested selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |
| `control` | `dynamic` | — | List box receiving the refreshed items. |
| `items` | `dynamic` | — | Item captions in display order. |
| `selected` | `dynamic` | — | Initial or restored selection index. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L209)

<a id="function-function-ui-form-showtext-function-showtext-app-owner-title-subtitle-content-src-ui-form-ml-62323536"></a>
### showText

```ml
function showText(app, owner, title, subtitle, content)
```

read-only text viewer (used for the public key).

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `subtitle` | `dynamic` | — | The dialog subtitle. |
| `content` | `dynamic` | — | The text to show. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L366)

<a id="function-function-ui-form-text-function-text-control-src-ui-form-ml-467740386"></a>
### text

```ml
function text(control)
```

Retrieve the current text of an input control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — | Input control to read. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L228)

<a id="function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714"></a>
### window

```ml
function window(state)
```

Return the MiniGui window hosting the form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal form and its registered controls. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L76)
