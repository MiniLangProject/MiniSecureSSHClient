# `ui.table.Table`

[Home](README.md) · [Source file](File-src-ui-table-ml-2035537134.md)

<a id="struct-struct-ui-table-table-struct-table-src-ui-table-ml-1290103096"></a>
## Table

```ml
struct Table
```

Profile table state: rows, selection, scroll offset and GDI resources.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L171)

## Members

<a id="field-field-ui-table-table-activated-activated-src-ui-table-ml-877908902"></a>
### activated

```ml
activated
```

Flag that a double-click or Enter opened a row.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L183)

<a id="field-field-ui-table-table-dragging-dragging-src-ui-table-ml-2143218120"></a>
### dragging

```ml
dragging
```

Flag that the scrollbar thumb is being dragged.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L187)

<a id="field-field-ui-table-table-first-first-src-ui-table-ml-1318887958"></a>
### first

```ml
first
```

Index of the top-most visible row, the scroll offset.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L179)

<a id="field-field-ui-table-table-focused-focused-src-ui-table-ml-1698173818"></a>
### focused

```ml
focused
```

Flag that the table holds keyboard focus and draws the ring.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L185)

<a id="field-field-ui-table-table-fontbadge-fontbadge-src-ui-table-ml-588569194"></a>
### fontBadge

```ml
fontBadge
```

GDI font of the two-letter OS badge letters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L203)

<a id="field-field-ui-table-table-fonthead-fonthead-src-ui-table-ml-240862820"></a>
### fontHead

```ml
fontHead
```

GDI font of the 12 px bold column headers.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L201)

<a id="field-field-ui-table-table-fontrow-fontrow-src-ui-table-ml-1387645706"></a>
### fontRow

```ml
fontRow
```

GDI font of the 15 px data rows.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L199)

<a id="field-field-ui-table-table-grab-grab-src-ui-table-ml-328214990"></a>
### grab

```ml
grab
```

Pointer offset inside the thumb during a drag, in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L189)

<a id="field-field-ui-table-table-hover-hover-src-ui-table-ml-1627418622"></a>
### hover

```ml
hover
```

Row index under the pointer, -1 when none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L181)

<a id="field-field-ui-table-table-hwnd-hwnd-src-ui-table-ml-1407420304"></a>
### hwnd

```ml
hwnd
```

Handle of the owner-painted table window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L173)

<a id="field-field-ui-table-table-membmp-membmp-src-ui-table-ml-463811406"></a>
### memBmp

```ml
memBmp
```

Bitmap selected into the table's memory device context.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L193)

<a id="field-field-ui-table-table-memdc-memdc-src-ui-table-ml-65609426"></a>
### memDC

```ml
memDC
```

Memory device context used to double-buffer the paint.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L191)

<a id="field-field-ui-table-table-memh-memh-src-ui-table-ml-1282224900"></a>
### memH

```ml
memH
```

Pixel height the current buffer bitmap was sized for.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L197)

<a id="field-field-ui-table-table-memw-memw-src-ui-table-ml-484846054"></a>
### memW

```ml
memW
```

Pixel width the current buffer bitmap was sized for.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L195)

<a id="field-field-ui-table-table-rows-rows-src-ui-table-ml-1432933708"></a>
### rows

```ml
rows
```

Rows as [name, user@host:port, lastConnected, osId, osName, fingerprint].


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L175)

<a id="field-field-ui-table-table-selected-selected-src-ui-table-ml-756104676"></a>
### selected

```ml
selected
```

Index of the selected row, -1 when empty.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L177)
