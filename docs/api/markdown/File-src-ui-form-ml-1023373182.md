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

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L182)

<a id="function-function-ui-form-fieldstyle-function-fieldstyle-control-fontsize-src-ui-form-ml-1703477834"></a>
### _fieldStyle

```ml
function _fieldStyle(control, fontSize)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — |  |
| `fontSize` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L97)

<a id="function-function-ui-form-focusfield-function-focusfield-state-control-src-ui-form-ml-1019609517"></a>
### _focusField

```ml
function _focusField(state, control)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `control` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L92)

<a id="function-function-ui-form-idle-function-idle-state-src-ui-form-ml-1774813228"></a>
### _idle

```ml
function _idle(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L156)

<a id="function-function-ui-form-nextid-function-nextid-state-src-ui-form-ml-1333339052"></a>
### _nextId

```ml
function _nextId(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L34)

<a id="function-function-ui-form-onaction-function-onaction-action-event-src-ui-form-ml-1374519097"></a>
### _onAction

```ml
function _onAction(action, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `action` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L151)

<a id="function-function-ui-form-ondismiss-function-ondismiss-ui-event-src-ui-form-ml-1427920177"></a>
### _onDismiss

```ml
function _onDismiss(ui, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ui` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L198)

<a id="function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467"></a>
### addButton

```ml
function addButton(state, x, y, width, height, caption, kind, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `caption` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L174)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L245)

<a id="function-function-ui-form-ask-function-ask-app-owner-state-handler-onidle-void-src-ui-form-ml-383021528"></a>
### ask

```ml
function ask(app, owner, state, handler, onIdle = void)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |
| `handler` | `dynamic` | — |  |
| `onIdle` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L190)

<a id="function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808"></a>
### combo

```ml
function combo(state, x, y, width, items, selected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `items` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L124)

<a id="function-function-ui-form-comboindex-function-comboindex-control-src-ui-form-ml-907706382"></a>
### comboIndex

```ml
function comboIndex(control)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L143)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L209)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L229)

<a id="function-function-ui-form-create-function-create-owner-title-subtitle-width-height-showheading-true-src-ui-form-ml-91332883"></a>
### create

```ml
function create(owner, title, subtitle, width, height, showHeading = true)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — |  |
| `title` | `dynamic` | — |  |
| `subtitle` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `showHeading` | `dynamic` | <code>true</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L39)

<a id="function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-fontsize-14-src-ui-form-ml-526709273"></a>
### edit

```ml
function edit(state, x, y, width, height, value, kind, fontSize = 14)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `fontSize` | `dynamic` | <code>14</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L105)

- [ui.form.Form](Type-ui-form-form-510741643.md) — struct
- [ui.form.FormAction](Type-ui-form-formaction-2099548265.md) — struct
<a id="function-function-ui-form-label-function-label-state-value-x-y-width-height-kind-src-ui-form-ml-1773638205"></a>
### label

```ml
function label(state, value, x, y, width, height, kind)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L56)

<a id="function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023"></a>
### listbox

```ml
function listbox(state, x, y, width, height, items, selected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |
| `height` | `dynamic` | — |  |
| `items` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L129)

<a id="function-function-ui-form-listindex-function-listindex-control-src-ui-form-ml-1811236462"></a>
### listIndex

```ml
function listIndex(control)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L139)

<a id="function-function-ui-form-setlabel-function-setlabel-state-control-value-src-ui-form-ml-218176208"></a>
### setLabel

```ml
function setLabel(state, control, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `control` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L80)

<a id="function-function-ui-form-setlabelkind-function-setlabelkind-state-control-kind-src-ui-form-ml-1449922941"></a>
### setLabelKind

```ml
function setLabelKind(state, control, kind)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `control` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L84)

<a id="function-function-ui-form-setlist-function-setlist-state-control-items-selected-src-ui-form-ml-929646944"></a>
### setList

```ml
function setList(state, control, items, selected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `control` | `dynamic` | — |  |
| `items` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L134)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L260)

<a id="function-function-ui-form-text-function-text-control-src-ui-form-ml-467740386"></a>
### text

```ml
function text(control)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L147)

<a id="function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714"></a>
### window

```ml
function window(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L52)
