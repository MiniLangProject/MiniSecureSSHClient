# `ui.app.Tab`

[Home](README.md) · [Source file](File-src-ui-app-ml-813605403.md)

<a id="struct-struct-ui-app-tab-struct-tab-src-ui-app-ml-382790434"></a>
## Tab

```ml
struct Tab
```

One tab: title, session, terminal control, log handle and pending input.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L110)

## Members

<a id="field-field-ui-app-tab-closed-closed-src-ui-app-ml-182173027"></a>
### closed

```ml
closed
```

True once the session ended or the user closed the tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L118)

<a id="field-field-ui-app-tab-connectedat-connectedat-src-ui-app-ml-1096396259"></a>
### connectedAt

```ml
connectedAt
```

Unix time in ms when the shell request succeeded; 0 before that.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L134)

<a id="field-field-ui-app-tab-index-index-src-ui-app-ml-113212383"></a>
### index

```ml
index
```

One-based position of the tab in the tab strip and session list.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L120)

<a id="field-field-ui-app-tab-log-log-src-ui-app-ml-1046993667"></a>
### log

```ml
log
```

Handle of the encrypted session log; void when logging is off.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L122)

<a id="field-field-ui-app-tab-logpath-logpath-src-ui-app-ml-204516647"></a>
### logPath

```ml
logPath
```

Full path of the .mslog file that backs the session log.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L124)

<a id="field-field-ui-app-tab-osdeadline-osdeadline-src-ui-app-ml-1746512891"></a>
### osDeadline

```ml
osDeadline
```

Deadline in unix ms to refine the OS badge from the MOTD; 0 disables it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L156)

<a id="field-field-ui-app-tab-pendingat-pendingat-src-ui-app-ml-1474574603"></a>
### pendingAt

```ml
pendingAt
```

Earliest time in unix ms for the next automatic log flush.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L130)

<a id="field-field-ui-app-tab-pendingcommand-pendingcommand-src-ui-app-ml-1076014611"></a>
### pendingCommand

```ml
pendingCommand
```

Characters of the line being typed, kept until Enter arrives.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L138)

<a id="field-field-ui-app-tab-pendingin-pendingin-src-ui-app-ml-1807874715"></a>
### pendingIn

```ml
pendingIn
```

Typed input text still waiting to be written to the session log.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L126)

<a id="field-field-ui-app-tab-pendingout-pendingout-src-ui-app-ml-923810893"></a>
### pendingOut

```ml
pendingOut
```

Decoded remote output still waiting to be written to the session log.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L128)

<a id="field-field-ui-app-tab-profileid-profileid-src-ui-app-ml-647868703"></a>
### profileId

```ml
profileId
```

Database id of the profile this session was opened from.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L132)

<a id="field-field-ui-app-tab-sess-sess-src-ui-app-ml-1937689139"></a>
### sess

```ml
sess
```

Handle of the SSH application session; void after the session ends.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L114)

<a id="field-field-ui-app-tab-sudoalloweduntil-sudoalloweduntil-src-ui-app-ml-658835685"></a>
### sudoAllowedUntil

```ml
sudoAllowedUntil
```

End in unix ms of the approval window for inserting sudo passwords.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L150)

<a id="field-field-ui-app-tab-sudoexpectat-sudoexpectat-src-ui-app-ml-142986785"></a>
### sudoExpectAt

```ml
sudoExpectAt
```

Deadline in unix ms for an armed sudo prompt; 0 when not armed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L140)

<a id="field-field-ui-app-tab-sudoexpectcommand-sudoexpectcommand-src-ui-app-ml-679403639"></a>
### sudoExpectCommand

```ml
sudoExpectCommand
```

sudo command whose password prompt is expected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L142)

<a id="field-field-ui-app-tab-sudoexpectorigin-sudoexpectorigin-src-ui-app-ml-330353627"></a>
### sudoExpectOrigin

```ml
sudoExpectOrigin
```

Who typed the sudo line: "user" or "ai".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L144)

<a id="field-field-ui-app-tab-sudoseenrow-sudoseenrow-src-ui-app-ml-1448305659"></a>
### sudoSeenRow

```ml
sudoSeenRow
```

Cursor row of the last handled sudo prompt; -1 when none was seen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L146)

<a id="field-field-ui-app-tab-sudoseentext-sudoseentext-src-ui-app-ml-127336741"></a>
### sudoSeenText

```ml
sudoSeenText
```

Prompt text of the last handled sudo prompt; "" when none was seen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L148)

<a id="field-field-ui-app-tab-sudosendat-sudosendat-src-ui-app-ml-2026083351"></a>
### sudoSendAt

```ml
sudoSendAt
```

Time in unix ms when the queued sudo password may be typed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L152)

<a id="field-field-ui-app-tab-sudosendcommand-sudosendcommand-src-ui-app-ml-747330263"></a>
### sudoSendCommand

```ml
sudoSendCommand
```

sudo command the queued password belongs to.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L154)

<a id="field-field-ui-app-tab-summary-summary-src-ui-app-ml-1253438219"></a>
### summary

```ml
summary
```

"user@host:port" text shown in the status line while connected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L136)

<a id="field-field-ui-app-tab-term-term-src-ui-app-ml-588883299"></a>
### term

```ml
term
```

Handle of the embedded terminal widget that renders the output.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L116)

<a id="field-field-ui-app-tab-title-title-src-ui-app-ml-1914560011"></a>
### title

```ml
title
```

Tab caption: the profile name, plus " (getrennt)" after a disconnect.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L112)
