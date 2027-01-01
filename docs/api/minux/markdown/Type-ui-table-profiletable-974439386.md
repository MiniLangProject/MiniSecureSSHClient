# `ui.table.ProfileTable`

[Home](README.md) · [Source file](File-src-ui-table-ml-2035537134.md)

<a id="struct-struct-ui-table-profiletable-struct-profiletable-src-ui-table-ml-2131333274"></a>
## ProfileTable

```ml
struct ProfileTable
```

Selection, scrolling and rendering state for the desktop's row lists.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L33)

## Members

<a id="field-field-ui-table-profiletable-activated-activated-false-src-ui-table-ml-1508331383"></a>
### activated

```ml
activated = false
```

Pending request to open the selected row.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L61)

<a id="field-field-ui-table-profiletable-dirty-dirty-true-src-ui-table-ml-1395398962"></a>
### dirty

```ml
dirty = true
```

Whether the table needs to be repainted.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L57)

<a id="field-field-ui-table-profiletable-dragging-dragging-false-src-ui-table-ml-1038220949"></a>
### dragging

```ml
dragging = false
```

Whether the user is dragging the scrollbar thumb.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L53)

<a id="field-field-ui-table-profiletable-first-first-0-src-ui-table-ml-1503143864"></a>
### first

```ml
first = 0
```

Index of the first row visible below the header.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L49)

<a id="field-field-ui-table-profiletable-focused-focused-false-src-ui-table-ml-597122651"></a>
### focused

```ml
focused = false
```

Whether the table receives keyboard navigation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L59)

<a id="field-field-ui-table-profiletable-grab-grab-0-src-ui-table-ml-967789384"></a>
### grab

```ml
grab = 0
```

Pointer offset from the top of the grabbed thumb.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L55)

<a id="field-field-ui-table-profiletable-height-height-src-ui-table-ml-1822067201"></a>
### height

```ml
height
```

Available height including the column header.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L43)

<a id="field-field-ui-table-profiletable-hover-hover-1-src-ui-table-ml-1699353748"></a>
### hover

```ml
hover = -1
```

Row currently under the pointer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L51)

<a id="field-field-ui-table-profiletable-rows-rows-src-ui-table-ml-508830164"></a>
### rows

```ml
rows = []
```

Items in the current display order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L45)

<a id="field-field-ui-table-profiletable-selected-selected-1-src-ui-table-ml-1379037526"></a>
### selected

```ml
selected = -1
```

Selected row index or a sentinel when no row is selected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L47)

<a id="field-field-ui-table-profiletable-visible-visible-true-src-ui-table-ml-280231934"></a>
### visible

```ml
visible = true
```

Whether the table participates in painting and pointer input.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L63)

<a id="field-field-ui-table-profiletable-width-width-src-ui-table-ml-1792018139"></a>
### width

```ml
width
```

Available table width including the scrollbar.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L41)

<a id="field-field-ui-table-profiletable-window-window-src-ui-table-ml-1763038147"></a>
### window

```ml
window
```

Surface used to draw the table.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L35)

<a id="field-field-ui-table-profiletable-x-x-src-ui-table-ml-1835718439"></a>
### x

```ml
x
```

Left edge of the table in window pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L37)

<a id="field-field-ui-table-profiletable-y-y-src-ui-table-ml-1811188683"></a>
### y

```ml
y
```

Top edge of the table in window pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/table.ml#L39)
