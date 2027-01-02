# `ui.app.NameForm`

[Home](README.md) · [Source file](File-src-ui-app-ml-813605403.md)

<a id="struct-struct-ui-app-nameform-struct-nameform-src-ui-app-ml-1997254098"></a>
## NameForm

```ml
struct NameForm
```

Controls of the name dialog shared by "new key", "import" and "rename".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L250)

## Members

<a id="field-field-ui-app-nameform-algorithm-algorithm-void-src-ui-app-ml-1285448780"></a>
### algorithm

```ml
algorithm = void
```

Optional algorithm picker shown for new login keys.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L258)

<a id="field-field-ui-app-nameform-ed-ed-false-src-ui-app-ml-665789495"></a>
### ed

```ml
ed = false
```

Selected algorithm captured before the dialog destroys its controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L260)

<a id="field-field-ui-app-nameform-edit-edit-src-ui-app-ml-760726185"></a>
### edit

```ml
edit
```

Edit field carrying the proposed or current label.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L254)

<a id="field-field-ui-app-nameform-form-form-src-ui-app-ml-835766321"></a>
### form

```ml
form
```

Handle of the dialog that owns the controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L252)

<a id="field-field-ui-app-nameform-statusindex-statusindex-src-ui-app-ml-1870178977"></a>
### statusIndex

```ml
statusIndex
```

Label index used for the validation error.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L256)
