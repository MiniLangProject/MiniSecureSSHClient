# `ui.unlock.Unlock`

[Home](README.md) · [Source file](File-src-ui-unlock-ml-1263041860.md)

<a id="struct-struct-ui-unlock-unlock-struct-unlock-src-ui-unlock-ml-1707601772"></a>
## Unlock

```ml
struct Unlock
```

State of the unlock and create dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L169)

## Members

<a id="field-field-ui-unlock-unlock-cancel-cancel-src-ui-unlock-ml-1686945352"></a>
### cancel

```ml
cancel
```

Cancel button state returned by button.create.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L189)

<a id="field-field-ui-unlock-unlock-confirmed-confirmed-src-ui-unlock-ml-316162248"></a>
### confirmed

```ml
confirmed
```

True when the dialog was confirmed instead of cancelled.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L193)

<a id="field-field-ui-unlock-unlock-createmode-createmode-src-ui-unlock-ml-1525755842"></a>
### createMode

```ml
createMode
```

True for the create-vault dialog with a repeated password.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L181)

<a id="field-field-ui-unlock-unlock-done-done-src-ui-unlock-ml-1243841904"></a>
### done

```ml
done
```

Set once the modal pump loop should end.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L191)

<a id="field-field-ui-unlock-unlock-edit-edit-src-ui-unlock-ml-1319841800"></a>
### edit

```ml
edit
```

Handle of the master-password edit control.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L183)

<a id="field-field-ui-unlock-unlock-editbrush-editbrush-src-ui-unlock-ml-2107311324"></a>
### editBrush

```ml
editBrush
```

Dark background brush for the edit controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L199)

<a id="field-field-ui-unlock-unlock-errortext-errortext-src-ui-unlock-ml-446850464"></a>
### errorText

```ml
errorText
```

Error message drawn in red; empty while there is none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L177)

<a id="field-field-ui-unlock-unlock-fontedit-fontedit-src-ui-unlock-ml-1937476466"></a>
### fontEdit

```ml
fontEdit
```

Font handle for the password edit controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L207)

<a id="field-field-ui-unlock-unlock-fonterror-fonterror-src-ui-unlock-ml-485103080"></a>
### fontError

```ml
fontError
```

Font handle for the error message line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L209)

<a id="field-field-ui-unlock-unlock-fonthint-fonthint-src-ui-unlock-ml-548745760"></a>
### fontHint

```ml
fontHint
```

Font handle for the hint line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L203)

<a id="field-field-ui-unlock-unlock-fontlabel-fontlabel-src-ui-unlock-ml-1885933452"></a>
### fontLabel

```ml
fontLabel
```

Font handle for the repeat-field label.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L205)

<a id="field-field-ui-unlock-unlock-fonttitle-fonttitle-src-ui-unlock-ml-2007042624"></a>
### fontTitle

```ml
fontTitle
```

Font handle for the dialog heading.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L201)

<a id="field-field-ui-unlock-unlock-hint-hint-src-ui-unlock-ml-1596930054"></a>
### hint

```ml
hint
```

Secondary hint line shown under the heading.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L175)

<a id="field-field-ui-unlock-unlock-hwnd-hwnd-src-ui-unlock-ml-1118415074"></a>
### hwnd

```ml
hwnd
```

Handle of the modal dialog window, 0 after disposal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L171)

<a id="field-field-ui-unlock-unlock-ok-ok-src-ui-unlock-ml-102421500"></a>
### ok

```ml
ok
```

Primary button state returned by button.create.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L187)

<a id="field-field-ui-unlock-unlock-oktext-oktext-src-ui-unlock-ml-970711234"></a>
### okText

```ml
okText
```

Caption of the primary confirmation button.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L179)

<a id="field-field-ui-unlock-unlock-oldeditproc-oldeditproc-src-ui-unlock-ml-1036013028"></a>
### oldEditProc

```ml
oldEditProc
```

Original window procedure of the password edit control.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L195)

<a id="field-field-ui-unlock-unlock-oldrepeatproc-oldrepeatproc-src-ui-unlock-ml-493604736"></a>
### oldRepeatProc

```ml
oldRepeatProc
```

Original window procedure of the repeat edit control.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L197)

<a id="field-field-ui-unlock-unlock-repeatedit-repeatedit-src-ui-unlock-ml-1087748978"></a>
### repeatEdit

```ml
repeatEdit
```

Handle of the repeat field, 0 in unlock mode.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L185)

<a id="field-field-ui-unlock-unlock-title-title-src-ui-unlock-ml-1280918664"></a>
### title

```ml
title
```

Heading text drawn at the top of the panel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L173)
