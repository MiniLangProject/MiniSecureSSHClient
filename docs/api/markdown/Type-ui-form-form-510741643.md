# `ui.form.Form`

[Home](README.md) · [Source file](File-src-ui-form-ml-1023373182.md)

<a id="struct-struct-ui-form-form-struct-form-src-ui-form-ml-21592488"></a>
## Form

```ml
struct Form
```

Modal form state: window, labels, fields, buttons, handler and result.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L300)

## Members

<a id="field-field-ui-form-form-buttons-buttons-src-ui-form-ml-1452679830"></a>
### buttons

```ml
buttons
```

Painted buttons together with their action ids.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L316)

<a id="field-field-ui-form-form-done-done-src-ui-form-ml-213764426"></a>
### done

```ml
done
```

Flag that ends the modal message loop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L322)

<a id="field-field-ui-form-form-editbrush-editbrush-src-ui-form-ml-1610595406"></a>
### editBrush

```ml
editBrush
```

Dark background brush for EDIT and STATIC children.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L326)

<a id="field-field-ui-form-form-fields-fields-src-ui-form-ml-1609378672"></a>
### fields

```ml
fields
```

Native input controls registered as tab stops.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L314)

<a id="field-field-ui-form-form-fontbody-fontbody-src-ui-form-ml-1327577068"></a>
### fontBody

```ml
fontBody
```

GDI font of the 14 px body text and fields.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L336)

<a id="field-field-ui-form-form-fonterror-fonterror-src-ui-form-ml-1816391170"></a>
### fontError

```ml
fontError
```

GDI font of the 13 px red error text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L340)

<a id="field-field-ui-form-form-fonthead-fonthead-src-ui-form-ml-461386532"></a>
### fontHead

```ml
fontHead
```

GDI font of the 13 px bold section headings.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L334)

<a id="field-field-ui-form-form-fontnote-fontnote-src-ui-form-ml-880988596"></a>
### fontNote

```ml
fontNote
```

GDI font of the 12 px grey note text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L338)

<a id="field-field-ui-form-form-fontsubtitle-fontsubtitle-src-ui-form-ml-332797640"></a>
### fontSubtitle

```ml
fontSubtitle
```

GDI font of the 13 px subtitle line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L332)

<a id="field-field-ui-form-form-fonttitle-fonttitle-src-ui-form-ml-1473919578"></a>
### fontTitle

```ml
fontTitle
```

GDI font of the 20 px headline.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L330)

<a id="field-field-ui-form-form-handler-handler-src-ui-form-ml-1990386858"></a>
### handler

```ml
handler
```

Callback invoked with (form, id) on submit or click.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L318)

<a id="field-field-ui-form-form-height-height-src-ui-form-ml-818168708"></a>
### height

```ml
height
```

Form height in pixels, at least 400.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L310)

<a id="field-field-ui-form-form-hwnd-hwnd-src-ui-form-ml-1550770712"></a>
### hwnd

```ml
hwnd
```

Handle of the borderless popup form window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L302)

<a id="field-field-ui-form-form-labels-labels-src-ui-form-ml-567667768"></a>
### labels

```ml
labels
```

Painted labels in insertion order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L312)

<a id="field-field-ui-form-form-listbrush-listbrush-src-ui-form-ml-1146168578"></a>
### listBrush

```ml
listBrush
```

Dark background brush for LISTBOX children and combo lists.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L328)

<a id="field-field-ui-form-form-pressed-pressed-src-ui-form-ml-751385034"></a>
### pressed

```ml
pressed
```

Keyboard action queued by the hooks: ok or cancel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L320)

<a id="field-field-ui-form-form-result-result-src-ui-form-ml-696061908"></a>
### result

```ml
result
```

Result string that ask returns once the form closes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L324)

<a id="field-field-ui-form-form-subtitle-subtitle-src-ui-form-ml-1739016466"></a>
### subtitle

```ml
subtitle
```

Optional subtitle under the title, empty to hide it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L306)

<a id="field-field-ui-form-form-title-title-src-ui-form-ml-1028903938"></a>
### title

```ml
title
```

Title painted in the form header.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L304)

<a id="field-field-ui-form-form-width-width-src-ui-form-ml-1179077438"></a>
### width

```ml
width
```

Form width in pixels, at least 600.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/form.ml#L308)
