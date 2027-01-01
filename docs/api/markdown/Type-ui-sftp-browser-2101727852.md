# `ui.sftp.Browser`

[Home](README.md) · [Source file](File-src-ui-sftp-ml-53176863.md)

<a id="struct-struct-ui-sftp-browser-struct-browser-src-ui-sftp-ml-139490108"></a>
## Browser

```ml
struct Browser
```

Modal file browser and the connection dedicated to its operations.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L46)

## Members

<a id="field-field-ui-sftp-browser-active-active-src-ui-sftp-ml-1256027730"></a>
### active

```ml
active
```

Current background operation, or void when idle.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L66)

<a id="field-field-ui-sftp-browser-app-app-src-ui-sftp-ml-1749139350"></a>
### app

```ml
app
```

MiniGui application hosting the browser.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L48)

<a id="field-field-ui-sftp-browser-cancelled-cancelled-src-ui-sftp-ml-1237452330"></a>
### cancelled

```ml
cancelled
```

Whether the user cancelled the initial connection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L74)

<a id="field-field-ui-sftp-browser-client-client-src-ui-sftp-ml-158133072"></a>
### client

```ml
client
```

Active SFTP client after connection setup succeeds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L52)

<a id="field-field-ui-sftp-browser-commands-commands-src-ui-sftp-ml-60420170"></a>
### commands

```ml
commands
```

Browser controls enabled after the connection is ready.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L72)

<a id="field-field-ui-sftp-browser-connectioncontext-connectioncontext-src-ui-sftp-ml-17562674"></a>
### connectionContext

```ml
connectionContext
```

Session information passed to the connector.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L70)

<a id="field-field-ui-sftp-browser-connector-connector-src-ui-sftp-ml-356341342"></a>
### connector

```ml
connector
```

One-shot callback that establishes the dedicated SFTP connection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L68)

<a id="field-field-ui-sftp-browser-directory-directory-src-ui-sftp-ml-376729346"></a>
### directory

```ml
directory
```

Remote path currently shown in the directory listing.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L54)

<a id="field-field-ui-sftp-browser-entries-entries-src-ui-sftp-ml-2099666510"></a>
### entries

```ml
entries
```

Remote entries corresponding to the visible list rows.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L64)

<a id="field-field-ui-sftp-browser-label-label-src-ui-sftp-ml-353260626"></a>
### label

```ml
label
```

Tab description used by the transfer statistics window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L78)

<a id="field-field-ui-sftp-browser-list-list-src-ui-sftp-ml-843904058"></a>
### list

```ml
list
```

List box displaying remote directory entries.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L56)

<a id="field-field-ui-sftp-browser-meter-meter-src-ui-sftp-ml-469403478"></a>
### meter

```ml
meter
```

Session counter receiving uploaded and downloaded byte deltas.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L76)

<a id="field-field-ui-sftp-browser-pathlabel-pathlabel-src-ui-sftp-ml-1896895606"></a>
### pathLabel

```ml
pathLabel
```

Control showing the canonical directory path.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L58)

<a id="field-field-ui-sftp-browser-pump-pump-src-ui-sftp-ml-267234386"></a>
### pump

```ml
pump
```

Callback keeping the main desktop responsive during file operations.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L80)

<a id="field-field-ui-sftp-browser-state-state-src-ui-sftp-ml-2084974174"></a>
### state

```ml
state
```

Modal form containing the file browser controls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L50)

<a id="field-field-ui-sftp-browser-status-status-src-ui-sftp-ml-455179362"></a>
### status

```ml
status
```

Last status text sent to the display.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L62)

<a id="field-field-ui-sftp-browser-statuslabel-statuslabel-src-ui-sftp-ml-1719904582"></a>
### statusLabel

```ml
statusLabel
```

Control displaying connection or transfer progress.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/sftp.ml#L60)
