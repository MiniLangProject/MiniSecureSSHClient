# `ui.form.Form`

[Home](README.md) · [Source file](File-src-ui-form-ml-1023373182.md)

<a id="struct-struct-ui-form-form-struct-form-src-ui-form-ml-21592488"></a>
## Form

```ml
struct Form
```

Shared state and controls for a MiniGui modal form.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L18)

## Members

<a id="field-field-ui-form-form-context-context-src-ui-form-ml-652068106"></a>
### context

```ml
context
```

Caller data available to action and idle callbacks.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L32)

<a id="field-field-ui-form-form-dialog-dialog-src-ui-form-ml-1277560762"></a>
### dialog

```ml
dialog
```

Custom dialog hosting the form controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L20)

<a id="field-field-ui-form-form-focus-focus-src-ui-form-ml-876601994"></a>
### focus

```ml
focus
```

First input control to receive focus when the form opens.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L26)

<a id="field-field-ui-form-form-handler-handler-src-ui-form-ml-1990386858"></a>
### handler

```ml
handler
```

Callback that interprets the selected action.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L24)

<a id="field-field-ui-form-form-onidle-onidle-src-ui-form-ml-1832991544"></a>
### onIdle

```ml
onIdle
```

Optional handler invoked while waiting for user input.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L36)

<a id="field-field-ui-form-form-owner-owner-src-ui-form-ml-2007414866"></a>
### owner

```ml
owner
```

Window that owns the modal dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L22)

<a id="field-field-ui-form-form-pressed-pressed-src-ui-form-ml-751385034"></a>
### pressed

```ml
pressed
```

Identifier of the queued button action.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L34)

<a id="field-field-ui-form-form-secrets-secrets-src-ui-form-ml-1861166798"></a>
### secrets

```ml
secrets
```

Password controls whose contents must be cleared on disposal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L28)

<a id="field-field-ui-form-form-sequence-sequence-src-ui-form-ml-724939464"></a>
### sequence

```ml
sequence
```

Counter for generating unique control identifiers within the form.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L30)
