# `ui.logs.Browser`

[Home](README.md) · [Source file](File-src-ui-logs-ml-272995869.md)

<a id="struct-struct-ui-logs-browser-struct-browser-src-ui-logs-ml-613778288"></a>
## Browser

```ml
struct Browser
```

Controls, background scan and page navigation state of the encrypted log viewer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L33)

## Members

<a id="field-field-ui-logs-browser-allrows-allrows-src-ui-logs-ml-1456429853"></a>
### allRows

```ml
allRows = []
```

Unfiltered list of log rows available to the browser.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L69)

<a id="field-field-ui-logs-browser-app-app-src-ui-logs-ml-168006786"></a>
### app

```ml
app
```

MiniGui application that owns the browser controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L53)

<a id="field-field-ui-logs-browser-back-back-src-ui-logs-ml-1060940884"></a>
### back

```ml
back
```

Button returning to the overview or leaving the log viewer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L37)

<a id="field-field-ui-logs-browser-content-content-src-ui-logs-ml-231753126"></a>
### content

```ml
content
```

Read-only area holding the displayed log page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L51)

<a id="field-field-ui-logs-browser-current-current-void-src-ui-logs-ml-1008498491"></a>
### current

```ml
current = void
```

Selected log in detail mode, or void in the overview.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L75)

<a id="field-field-ui-logs-browser-directory-directory-src-ui-logs-ml-2001930653"></a>
### directory

```ml
directory = ""
```

Directory containing encrypted session logs.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L67)

<a id="field-field-ui-logs-browser-dirty-dirty-false-src-ui-logs-ml-1096965770"></a>
### dirty

```ml
dirty = false
```

Whether the browser needs another paint pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L65)

<a id="field-field-ui-logs-browser-filter-filter-src-ui-logs-ml-777927309"></a>
### filter

```ml
filter = ""
```

Last search string applied to the row list.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L71)

<a id="field-field-ui-logs-browser-following-following-void-src-ui-logs-ml-2031823259"></a>
### following

```ml
following = void
```

Continuation cursor for the next page, if one exists.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L79)

<a id="field-field-ui-logs-browser-list-list-src-ui-logs-ml-270087734"></a>
### list

```ml
list
```

Table of files matching the current search.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L35)

<a id="field-field-ui-logs-browser-newest-newest-true-src-ui-logs-ml-726602269"></a>
### newest

```ml
newest = true
```

Whether the overview lists the most recent session first.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L73)

<a id="field-field-ui-logs-browser-nextbutton-nextbutton-src-ui-logs-ml-1023560612"></a>
### nextButton

```ml
nextButton
```

Button advancing to the next page of entries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L47)

<a id="field-field-ui-logs-browser-openbutton-openbutton-src-ui-logs-ml-1436920518"></a>
### openButton

```ml
openButton
```

Button opening the selected log file.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L43)

<a id="field-field-ui-logs-browser-pages-pages-src-ui-logs-ml-2123017709"></a>
### pages

```ml
pages = []
```

Navigation history of page cursors rather than decrypted log contents.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L77)

<a id="field-field-ui-logs-browser-parent-parent-src-ui-logs-ml-1691172258"></a>
### parent

```ml
parent
```

Host window for the embedded log viewer.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L55)

<a id="field-field-ui-logs-browser-previous-previous-src-ui-logs-ml-58447152"></a>
### previous

```ml
previous
```

Button returning to an earlier page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L45)

<a id="field-field-ui-logs-browser-refresh-refresh-src-ui-logs-ml-826889642"></a>
### refresh

```ml
refresh
```

Button requesting a fresh directory scan.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L39)

<a id="field-field-ui-logs-browser-scan-scan-void-src-ui-logs-ml-2016821973"></a>
### scan

```ml
scan = void
```

Shared state for the current directory scan.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L61)

<a id="field-field-ui-logs-browser-search-search-src-ui-logs-ml-549410910"></a>
### search

```ml
search
```

Input field containing the overview search query.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L49)

<a id="field-field-ui-logs-browser-settingsbutton-settingsbutton-src-ui-logs-ml-1679539480"></a>
### settingsButton

```ml
settingsButton
```

Button opening the logging and retention preferences.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L57)

<a id="field-field-ui-logs-browser-sortbutton-sortbutton-src-ui-logs-ml-970526538"></a>
### sortButton

```ml
sortButton
```

Control that switches the chronological sort direction.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L41)

<a id="field-field-ui-logs-browser-visible-visible-false-src-ui-logs-ml-2061547622"></a>
### visible

```ml
visible = false
```

Whether the browser currently occupies the desktop content area.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L63)

<a id="field-field-ui-logs-browser-warning-warning-src-ui-logs-ml-1019884129"></a>
### warning

```ml
warning = ""
```

Diagnostic to display when browsing or reading a log fails.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L81)

<a id="field-field-ui-logs-browser-worker-worker-void-src-ui-logs-ml-1553257667"></a>
### worker

```ml
worker = void
```

Thread preparing the overview away from the UI.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/logs.ml#L59)
