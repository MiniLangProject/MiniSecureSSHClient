# `ui.app.ProfileForm`

[Home](README.md) · [Source file](File-src-ui-app-ml-813605403.md)

<a id="struct-struct-ui-app-profileform-struct-profileform-src-ui-app-ml-2119526370"></a>
## ProfileForm

```ml
struct ProfileForm
```

Controls of the profile editor dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L160)

## Members

<a id="field-field-ui-app-profileform-allowlistedit-allowlistedit-src-ui-app-ml-1243629483"></a>
### allowlistEdit

```ml
allowlistEdit
```

Text field with the comma-separated sudo commands allowed for the AI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L184)

<a id="field-field-ui-app-profileform-authbox-authbox-src-ui-app-ml-464327087"></a>
### authBox

```ml
authBox
```

Combo box choosing "Passwort" (0) or "SSH-Schlüssel" (1).


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L174)

<a id="field-field-ui-app-profileform-errorindex-errorindex-src-ui-app-ml-1116964287"></a>
### errorIndex

```ml
errorIndex
```

Label index used for the inline error message.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L186)

<a id="field-field-ui-app-profileform-form-form-src-ui-app-ml-2139848655"></a>
### form

```ml
form
```

Handle of the dark form dialog that owns the controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L162)

<a id="field-field-ui-app-profileform-hostedit-hostedit-src-ui-app-ml-133179763"></a>
### hostEdit

```ml
hostEdit
```

Text field for the server host name or address.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L166)

<a id="field-field-ui-app-profileform-keybox-keybox-src-ui-app-ml-804608351"></a>
### keyBox

```ml
keyBox
```

Combo box listing "(kein Schlüssel)" and the stored keys.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L176)

<a id="field-field-ui-app-profileform-keyids-keyids-src-ui-app-ml-847048901"></a>
### keyIds

```ml
keyIds
```

Stored key ids, aligned with the entries of keyBox; 0 means none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L178)

<a id="field-field-ui-app-profileform-nameedit-nameedit-src-ui-app-ml-1280501613"></a>
### nameEdit

```ml
nameEdit
```

Text field for the profile name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L164)

<a id="field-field-ui-app-profileform-portedit-portedit-src-ui-app-ml-2129699237"></a>
### portEdit

```ml
portEdit
```

Text field for the TCP port, parsed when the form is submitted.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L168)

<a id="field-field-ui-app-profileform-profileid-profileid-src-ui-app-ml-1749186571"></a>
### profileId

```ml
profileId
```

Id of the edited profile, or -1 while creating a new one.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L188)

<a id="field-field-ui-app-profileform-secretedit-secretedit-src-ui-app-ml-1000657663"></a>
### secretEdit

```ml
secretEdit
```

Masked field for the optional password fallback; empty keeps it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L172)

<a id="field-field-ui-app-profileform-sudomodebox-sudomodebox-src-ui-app-ml-356314247"></a>
### sudoModeBox

```ml
sudoModeBox
```

Combo box choosing the sudo delegation mode.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L180)

<a id="field-field-ui-app-profileform-sudowindowbox-sudowindowbox-src-ui-app-ml-1443466815"></a>
### sudoWindowBox

```ml
sudoWindowBox
```

Combo box choosing how long a sudo approval is reused.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L182)

<a id="field-field-ui-app-profileform-useredit-useredit-src-ui-app-ml-977949361"></a>
### userEdit

```ml
userEdit
```

Text field for the login user name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L170)
