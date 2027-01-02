# `ui.app.Tab`

[Home](README.md) · [Source file](File-src-ui-app-ml-813605403.md)

<a id="struct-struct-ui-app-tab-struct-tab-src-ui-app-ml-382790434"></a>
## Tab

```ml
struct Tab
```

One tab: title, session, terminal control, log handle and pending input.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L109)

## Members

<a id="field-field-ui-app-tab-closed-closed-src-ui-app-ml-182173027"></a>
### closed

```ml
closed
```

True once the session ended or the user closed the tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L117)

<a id="field-field-ui-app-tab-connectedat-connectedat-src-ui-app-ml-1096396259"></a>
### connectedAt

```ml
connectedAt
```

Unix time in ms when the shell request succeeded; 0 before that.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L143)

<a id="field-field-ui-app-tab-connectionprofile-connectionprofile-src-ui-app-ml-183813379"></a>
### connectionProfile

```ml
connectionProfile
```

Snapshot of the profile used for the authenticated connection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L137)

<a id="field-field-ui-app-tab-diagnostic-diagnostic-src-ui-app-ml-35120549"></a>
### diagnostic

```ml
diagnostic
```

Technical close reason retained after the SSH handle is disposed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L129)

<a id="field-field-ui-app-tab-index-index-src-ui-app-ml-113212383"></a>
### index

```ml
index
```

One-based position of the tab in the tab strip and session list.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L119)

<a id="field-field-ui-app-tab-log-log-src-ui-app-ml-1046993667"></a>
### log

```ml
log
```

Encrypted audit event log and write failure state.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L131)

<a id="field-field-ui-app-tab-logfailed-logfailed-src-ui-app-ml-2140726223"></a>
### logFailed

```ml
logFailed
```

Whether a session log write has already failed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L133)

<a id="field-field-ui-app-tab-mcpchoice-mcpchoice-src-ui-app-ml-1642255215"></a>
### mcpChoice

```ml
mcpChoice
```

"inherit" or an explicit tab choice, independent of client approval.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L123)

<a id="field-field-ui-app-tab-mcpgeneration-mcpgeneration-src-ui-app-ml-236826779"></a>
### mcpGeneration

```ml
mcpGeneration
```

Approved client generation associated with the tab's AI grant.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L127)

<a id="field-field-ui-app-tab-mcpprompt-mcpprompt-src-ui-app-ml-1350353131"></a>
### mcpPrompt

```ml
mcpPrompt
```

Local connection policy, independent of the read and write settings.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L125)

<a id="field-field-ui-app-tab-meter-meter-src-ui-app-ml-788528927"></a>
### meter

```ml
meter
```

Latency and throughput counters shared with this tab's file transfers.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L167)

<a id="field-field-ui-app-tab-osdeadline-osdeadline-src-ui-app-ml-1746512891"></a>
### osDeadline

```ml
osDeadline
```

Deadline in unix ms to refine the OS badge from the MOTD; 0 disables it.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L165)

<a id="field-field-ui-app-tab-pendingcommand-pendingcommand-src-ui-app-ml-1076014611"></a>
### pendingCommand

```ml
pendingCommand
```

Characters of the line being typed, kept until Enter arrives.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L147)

<a id="field-field-ui-app-tab-profileid-profileid-src-ui-app-ml-647868703"></a>
### profileId

```ml
profileId
```

Database id of the profile this session was opened from.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L135)

<a id="field-field-ui-app-tab-sess-sess-src-ui-app-ml-1937689139"></a>
### sess

```ml
sess
```

Handle of the SSH application session; void after the session ends.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L113)

<a id="field-field-ui-app-tab-sessionid-sessionid-src-ui-app-ml-511431127"></a>
### sessionId

```ml
sessionId
```

Stable process-local tool ID, independent of the tab strip's positions.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L121)

<a id="field-field-ui-app-tab-sudoalloweduntil-sudoalloweduntil-src-ui-app-ml-658835685"></a>
### sudoAllowedUntil

```ml
sudoAllowedUntil
```

End in unix ms of the approval window for inserting sudo passwords.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L159)

<a id="field-field-ui-app-tab-sudoexpectat-sudoexpectat-src-ui-app-ml-142986785"></a>
### sudoExpectAt

```ml
sudoExpectAt
```

Deadline in unix ms for an armed sudo prompt; 0 when not armed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L149)

<a id="field-field-ui-app-tab-sudoexpectcommand-sudoexpectcommand-src-ui-app-ml-679403639"></a>
### sudoExpectCommand

```ml
sudoExpectCommand
```

sudo command whose password prompt is expected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L151)

<a id="field-field-ui-app-tab-sudoexpectorigin-sudoexpectorigin-src-ui-app-ml-330353627"></a>
### sudoExpectOrigin

```ml
sudoExpectOrigin
```

Who typed the sudo line: "user" or "ai".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L153)

<a id="field-field-ui-app-tab-sudoprivate-sudoprivate-src-ui-app-ml-1556857971"></a>
### sudoPrivate

```ml
sudoPrivate
```

Keeps console output private from MCP when sudo password assistance is enabled.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L141)

<a id="field-field-ui-app-tab-sudoprofile-sudoprofile-src-ui-app-ml-1113088547"></a>
### sudoProfile

```ml
sudoProfile
```

Revocable profile binding for sudo assistance.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L139)

<a id="field-field-ui-app-tab-sudoseenrow-sudoseenrow-src-ui-app-ml-1448305659"></a>
### sudoSeenRow

```ml
sudoSeenRow
```

Cursor row of the last handled sudo prompt; -1 when none was seen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L155)

<a id="field-field-ui-app-tab-sudoseentext-sudoseentext-src-ui-app-ml-127336741"></a>
### sudoSeenText

```ml
sudoSeenText
```

Prompt text of the last handled sudo prompt; "" when none was seen.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L157)

<a id="field-field-ui-app-tab-sudosendat-sudosendat-src-ui-app-ml-2026083351"></a>
### sudoSendAt

```ml
sudoSendAt
```

Time in unix ms when the queued sudo password may be typed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L161)

<a id="field-field-ui-app-tab-sudosendcommand-sudosendcommand-src-ui-app-ml-747330263"></a>
### sudoSendCommand

```ml
sudoSendCommand
```

sudo command the queued password belongs to.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L163)

<a id="field-field-ui-app-tab-summary-summary-src-ui-app-ml-1253438219"></a>
### summary

```ml
summary
```

"user@host:port" text shown in the status line while connected.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L145)

<a id="field-field-ui-app-tab-term-term-src-ui-app-ml-588883299"></a>
### term

```ml
term
```

Handle of the embedded terminal widget that renders the output.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L115)

<a id="field-field-ui-app-tab-title-title-src-ui-app-ml-1914560011"></a>
### title

```ml
title
```

Tab caption: the profile name, plus " (getrennt)" after a disconnect.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L111)

<a id="field-field-ui-app-tab-tunnel-tunnel-void-src-ui-app-ml-472090254"></a>
### tunnel

```ml
tunnel = void
```

Optional local TCP forward stopped when this session ends.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L171)

<a id="field-field-ui-app-tab-typingbytes-typingbytes-0-src-ui-app-ml-1050258336"></a>
### typingBytes

```ml
typingBytes = 0
```

Number of bytes queued so far during a simulated AI typing operation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L169)
