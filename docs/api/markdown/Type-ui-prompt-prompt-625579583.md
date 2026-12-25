# `ui.prompt.Prompt`

[Home](README.md) · [Source file](File-src-ui-prompt-ml-211496722.md)

<a id="struct-struct-ui-prompt-prompt-struct-prompt-src-ui-prompt-ml-735678188"></a>
## Prompt

```ml
struct Prompt
```

State of the single-value prompt dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L166)

## Members

<a id="field-field-ui-prompt-prompt-cancel-cancel-src-ui-prompt-ml-2075129546"></a>
### cancel

```ml
cancel
```

Cancel button returned by button.create, void after dispose.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L178)

<a id="field-field-ui-prompt-prompt-confirmed-confirmed-src-ui-prompt-ml-513059306"></a>
### confirmed

```ml
confirmed
```

True when OK was pressed instead of cancel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L182)

<a id="field-field-ui-prompt-prompt-done-done-src-ui-prompt-ml-1544508242"></a>
### done

```ml
done
```

Set once the prompt loop should stop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L180)

<a id="field-field-ui-prompt-prompt-edit-edit-src-ui-prompt-ml-1612978362"></a>
### edit

```ml
edit
```

Handle of the single-line EDIT control.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L174)

<a id="field-field-ui-prompt-prompt-editbrush-editbrush-src-ui-prompt-ml-1730569766"></a>
### editBrush

```ml
editBrush
```

Brush that paints the dark EDIT background.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L186)

<a id="field-field-ui-prompt-prompt-fontedit-fontedit-src-ui-prompt-ml-215527500"></a>
### fontEdit

```ml
fontEdit
```

Font handle used inside the EDIT control.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L192)

<a id="field-field-ui-prompt-prompt-fontlabel-fontlabel-src-ui-prompt-ml-309430662"></a>
### fontLabel

```ml
fontLabel
```

Font handle for the prompt label.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L190)

<a id="field-field-ui-prompt-prompt-fonttitle-fonttitle-src-ui-prompt-ml-928934306"></a>
### fontTitle

```ml
fontTitle
```

Font handle for the heading text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L188)

<a id="field-field-ui-prompt-prompt-hwnd-hwnd-src-ui-prompt-ml-2880748"></a>
### hwnd

```ml
hwnd
```

Native handle of the prompt window, cleared by dispose.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L168)

<a id="field-field-ui-prompt-prompt-ok-ok-src-ui-prompt-ml-1984878934"></a>
### ok

```ml
ok
```

Primary OK button state returned by button.create.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L176)

<a id="field-field-ui-prompt-prompt-oldeditproc-oldeditproc-src-ui-prompt-ml-252468702"></a>
### oldEditProc

```ml
oldEditProc
```

Original window procedure of the EDIT control.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L184)

<a id="field-field-ui-prompt-prompt-prompt-prompt-src-ui-prompt-ml-1346396086"></a>
### prompt

```ml
prompt
```

Label describing the requested value.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L172)

<a id="field-field-ui-prompt-prompt-title-title-src-ui-prompt-ml-1885385914"></a>
### title

```ml
title
```

Heading text of the prompt window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L170)
