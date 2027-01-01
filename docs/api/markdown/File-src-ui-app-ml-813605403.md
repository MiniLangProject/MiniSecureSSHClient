# `src/ui/app.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.app`](Package-ui-app-334587706.md)

Reachable from entry: **yes**

## Imports

- `app/channel.ml` as `appsession` → [src/app/channel.ml](File-src-app-channel-ml-397047760.md)
- `app/paths.ml` as `paths` → [src/app/paths.ml](File-src-app-paths-ml-61486017.md)
- `app/probe.ml` as `probe` → [src/app/probe.ml](File-src-app-probe-ml-909885535.md)
- `app/sudopolicy.ml` as `sudo` → [src/app/sudopolicy.ml](File-src-app-sudopolicy-ml-284352244.md)
- `app/update.ml` as `update` → [src/app/update.ml](File-src-app-update-ml-1118156502.md)
- `app/version.ml` as `version` → [src/app/version.ml](File-src-app-version-ml-1578317913.md)
- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `log/passwordchange.ml` as `passwordchange` → [src/log/passwordchange.ml](File-src-log-passwordchange-ml-855080747.md)
- `log/policy.ml` as `logpolicy` → [src/log/policy.ml](File-src-log-policy-ml-678687714.md)
- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `mcp/http.ml` as `mcpHttp` → [src/mcp/http.ml](File-src-mcp-http-ml-1663551526.md)
- `mcp/protocol.ml` as `mcp` → [src/mcp/protocol.ml](File-src-mcp-protocol-ml-2110800522.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `MiniGuiLib/presentation.ml` as `presentation` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/presentation.ml2` — external dependency
- `MiniGuiLib/surface.ml` as `surface` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/surface.ml2` — external dependency
- `MiniGuiLib/view_host.ml` as `hosts` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/view_host.ml2` — external dependency
- `ssh/agent.ml` as `agent` → [src/ssh/agent.ml](File-src-ssh-agent-ml-307366409.md)
- `ssh/auth.ml` as `auth` → [src/ssh/auth.ml](File-src-ssh-auth-ml-540181426.md)
- `ssh/clientkey.ml` as `clientkey` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `ssh/keyexport.ml` as `keyexport` → [src/ssh/keyexport.ml](File-src-ssh-keyexport-ml-1348135629.md)
- `ssh/keyfile.ml` as `keyfile` → [src/ssh/keyfile.ml](File-src-ssh-keyfile-ml-1029528877.md)
- `ssh/keyimport.ml` as `keyimport` → [src/ssh/keyimport.ml](File-src-ssh-keyimport-ml-541329316.md)
- `ssh/metrics.ml` as `metrics` → [src/ssh/metrics.ml](File-src-ssh-metrics-ml-2110431289.md)
- `ssh/session.ml` as `sshsess` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/sftp.ml` as `sftp` → [src/ssh/sftp.ml](File-src-ssh-sftp-ml-228722083.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `storage/hostkeys.ml` as `hostkeys` → [src/storage/hostkeys.ml](File-src-storage-hostkeys-ml-2088291033.md)
- `storage/keys.ml` as `keystore` → [src/storage/keys.ml](File-src-storage-keys-ml-1654973639.md)
- `storage/profiles.ml` as `profiles` → [src/storage/profiles.ml](File-src-storage-profiles-ml-1275066173.md)
- `storage/publishfile.ml` as `publishfile` → [src/storage/publishfile.ml](File-src-storage-publishfile-ml-982633008.md)
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)
- `ui/chrome.ml` as `chrome` → [src/ui/chrome.ml](File-src-ui-chrome-ml-243430954.md)
- `ui/form.ml` as `darkform` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)
- `ui/logs.ml` as `logs` → [src/ui/logs.ml](File-src-ui-logs-ml-272995869.md)
- `ui/prompt.ml` as `prompt` → [src/ui/prompt.ml](File-src-ui-prompt-ml-211496722.md)
- `ui/sftp.ml` as `files` → [src/ui/sftp.ml](File-src-ui-sftp-ml-53176863.md)
- `ui/stats.ml` as `stats` → [src/ui/stats.ml](File-src-ui-stats-ml-709487531.md)
- `ui/table.ml` as `table` → [src/ui/table.ml](File-src-ui-table-ml-2035537134.md)
- `ui/terminal.ml` as `terminal` → [src/ui/terminal.ml](File-src-ui-terminal-ml-503677160.md)
- `ui/unlock.ml` as `unlock` → [src/ui/unlock.ml](File-src-ui-unlock-ml-1263041860.md)
- `vault/vault.ml` as `vault` → [src/vault/vault.ml](File-src-vault-vault-ml-1920187336.md)

## Declarations

<a id="global-global-ui-app-active-active-src-ui-app-ml-1165437849"></a>
### _active

```ml
_active
```

Index of the active tab, -1 before the window is built.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L288)

<a id="function-function-ui-app-agentkeysworker-function-agentkeysworker-ignored-src-ui-app-ml-2141995896"></a>
### _agentKeysWorker

```ml
function _agentKeysWorker(_ignored)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ignored` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L843)

<a id="function-function-ui-app-aichoice-function-aichoice-state-current-choice-key-x-width-src-ui-app-ml-1962893647"></a>
### _aiChoice

```ml
function _aiChoice(state, current, choice, key, x, width)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `current` | `dynamic` | — |  |
| `choice` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2810)

<a id="global-global-ui-app-aiconnection-aiconnection-src-ui-app-ml-91947089"></a>
### _aiConnection

```ml
_aiConnection
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L350)

<a id="global-global-ui-app-aideniedconnection-aideniedconnection-src-ui-app-ml-99151933"></a>
### _aiDeniedConnection

```ml
_aiDeniedConnection
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L351)

<a id="global-global-ui-app-aimode-aimode-src-ui-app-ml-1836627689"></a>
### _aiMode

```ml
_aiMode
```

Default for tabs without an explicit choice. Each launch starts with AI off.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L346)

<a id="function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149"></a>
### _aiModeText

```ml
function _aiModeText()
```

--------------------------------------------------------------------------- MCP tool layer (direct loopback HTTP) --------------------------------------------------------------------------- The AI never talks to the vault directly. The loopback HTTP listener queues JSON-RPC requests; this dispatcher runs on the UI thread, so every AI action is visible in the tab and written to the session log. The tool catalogue in mcp.protocol is a fixed allowlist without secret getters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3167)

<a id="global-global-ui-app-aiserver-aiserver-src-ui-app-ml-1608011741"></a>
### _aiServer

```ml
_aiServer
```

Loopback MCP HTTP server, void while AI access is not started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L348)

<a id="function-function-ui-app-aisessionopen-function-aisessionopen-call-deadline-src-ui-app-ml-858755127"></a>
### _aiSessionOpen

```ml
function _aiSessionOpen(call, deadline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `call` | `dynamic` | — |  |
| `deadline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3372)

<a id="global-global-ui-app-app-app-src-ui-app-ml-608757193"></a>
### _app

```ml
_app
```

UI state. The shell is single threaded; the SSH reader threads only touch the session queues in app.channel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L272)

<a id="function-function-ui-app-authenticate-function-authenticate-t-profile-remember-browser-deadline-src-ui-app-ml-1530393225"></a>
### _authenticate

```ml
function _authenticate(t, profile, remember, browser, deadline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `profile` | `dynamic` | — |  |
| `remember` | `dynamic` | — |  |
| `browser` | `dynamic` | — |  |
| `deadline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2332)

<a id="global-global-ui-app-bai-bai-src-ui-app-ml-733068375"></a>
### _bAi

```ml
_bAi
```

Toolbar button that cycles the AI permission mode.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L308)

<a id="global-global-ui-app-bconnect-bconnect-src-ui-app-ml-1460173725"></a>
### _bConnect

```ml
_bConnect
```

Toolbar button that connects the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L298)

<a id="global-global-ui-app-bdelete-bdelete-src-ui-app-ml-658210949"></a>
### _bDelete

```ml
_bDelete
```

Toolbar button that deletes the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L304)

<a id="global-global-ui-app-bedit-bedit-src-ui-app-ml-1920315423"></a>
### _bEdit

```ml
_bEdit
```

Toolbar button that edits the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L302)

<a id="global-global-ui-app-bfiles-bfiles-src-ui-app-ml-1996925489"></a>
### _bFiles

```ml
_bFiles
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L314)

<a id="global-global-ui-app-bkeys-bkeys-src-ui-app-ml-1218951515"></a>
### _bKeys

```ml
_bKeys
```

Toolbar button that opens the key manager.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L306)

<a id="global-global-ui-app-blogs-blogs-src-ui-app-ml-1313717889"></a>
### _bLogs

```ml
_bLogs
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L311)

<a id="global-global-ui-app-bnew-bnew-src-ui-app-ml-623907525"></a>
### _bNew

```ml
_bNew
```

Toolbar button that opens the new-profile dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L300)

<a id="global-global-ui-app-bsettings-bsettings-src-ui-app-ml-446344657"></a>
### _bSettings

```ml
_bSettings
```

Toolbar button that switches to the settings page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L310)

<a id="global-global-ui-app-bstats-bstats-src-ui-app-ml-354412129"></a>
### _bStats

```ml
_bStats
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L315)

<a id="global-global-ui-app-btabai-btabai-src-ui-app-ml-776170929"></a>
### _bTabAi

```ml
_bTabAi
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L316)

<a id="global-global-ui-app-cancelledsftpdial-cancelledsftpdial-src-ui-app-ml-84184047"></a>
### _cancelledSftpDial

```ml
_cancelledSftpDial
```

A canceled SFTP connection worker awaiting cleanup.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L355)

<a id="function-function-ui-app-changemasterpassword-function-changemasterpassword-form-src-ui-app-ml-544041245"></a>
### _changeMasterPassword

```ml
function _changeMasterPassword(form)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `form` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1636)

<a id="function-function-ui-app-changepasswordworker-function-changepasswordworker-request-src-ui-app-ml-893975544"></a>
### _changePasswordWorker

```ml
function _changePasswordWorker(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1610)

<a id="global-global-ui-app-chrome-chrome-src-ui-app-ml-1463881341"></a>
### _chrome

```ml
_chrome
```

Chrome control that paints the header, tabs and status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L278)

<a id="function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211"></a>
### _clientWidth

```ml
function _clientWidth()
```

--------------------------------------------------------------------------- Layout ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L566)

<a id="global-global-ui-app-clocktick-clocktick-src-ui-app-ml-1443974241"></a>
### _clockTick

```ml
_clockTick
```

Minute counter that triggers tab strip repaints.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L344)

<a id="function-function-ui-app-closelog-function-closelog-tab-src-ui-app-ml-50728152"></a>
### _closeLog

```ml
function _closeLog(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2191)

<a id="function-function-ui-app-confirmhostkey-function-confirmhostkey-app-transporthandle-host-port-deadline-src-ui-app-ml-71657810"></a>
### _confirmHostKey

```ml
function _confirmHostKey(app, transportHandle, host, port, deadline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — |  |
| `transportHandle` | `dynamic` | — |  |
| `host` | `dynamic` | — |  |
| `port` | `dynamic` | — |  |
| `deadline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2218)

<a id="function-function-ui-app-connectionhost-function-connectionhost-t-profile-expected-deadline-src-ui-app-ml-286819846"></a>
### _connectionHost

```ml
function _connectionHost(t, profile, expected, deadline)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `profile` | `dynamic` | — |  |
| `expected` | `dynamic` | — |  |
| `deadline` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2391)

<a id="function-function-ui-app-connectionphase-function-connectionphase-request-browser-void-deadline-0-src-ui-app-ml-403265720"></a>
### _connectionPhase

```ml
function _connectionPhase(request, browser = void, deadline = 0)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |
| `browser` | `dynamic` | <code>void</code> |  |
| `deadline` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2316)

<a id="function-function-ui-app-connectionworker-function-connectionworker-request-src-ui-app-ml-1174978710"></a>
### _connectionWorker

```ml
function _connectionWorker(request)
```

Opens a session for a stored profile. Used by "Verbinden" and by the tab context menu ("Selbe Verbindung im neuen Tab"); both take the same path so a duplicate tab cannot bypass host-key verification or the credential handling.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2301)

<a id="function-function-ui-app-connectprofile-function-connectprofile-profile-deadline-0-src-ui-app-ml-68640865"></a>
### _connectProfile

```ml
function _connectProfile(profile, deadline = 0)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profile` | `dynamic` | — |  |
| `deadline` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2422)

<a id="function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091"></a>
### _contentRect

```ml
function _contentRect()
```

Content area shared by the profile page and every terminal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L578)

<a id="function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185"></a>
### _databasePath

```ml
function _databasePath()
```

--------------------------------------------------------------------------- Shell ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3789)

<a id="global-global-ui-app-dbpath-dbpath-src-ui-app-ml-265397801"></a>
### _dbPath

```ml
_dbPath
```

Path of the vault database that was opened.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L282)

<a id="function-function-ui-app-ensureaiserver-function-ensureaiserver-src-ui-app-ml-1169655555"></a>
### _ensureAiServer

```ml
function _ensureAiServer()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2754)

<a id="global-global-ui-app-exportform-exportform-src-ui-app-ml-1450325477"></a>
### _exportForm

```ml
_exportForm
```

Open export format dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L322)

<a id="global-global-ui-app-exportpassform-exportpassform-src-ui-app-ml-1515290849"></a>
### _exportPassForm

```ml
_exportPassForm
```

Open export passphrase dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L324)

<a id="global-global-ui-app-hint-hint-src-ui-app-ml-652743121"></a>
### _hint

```ml
_hint
```

Hint label below the profile table.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L292)

<a id="global-global-ui-app-keyform-keyform-src-ui-app-ml-661231713"></a>
### _keyForm

```ml
_keyForm
```

Open key manager dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L320)

<a id="global-global-ui-app-lastheight-lastheight-src-ui-app-ml-1698356969"></a>
### _lastHeight

```ml
_lastHeight
```

Client height of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L296)

<a id="global-global-ui-app-lastwidth-lastwidth-src-ui-app-ml-2041739183"></a>
### _lastWidth

```ml
_lastWidth
```

Client width of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L294)

<a id="function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355"></a>
### _loadSettings

```ml
function _loadSettings()
```

Reads the stored preferences after unlock. Unknown or out-of-range values fall back to the conservative defaults, so a hand-edited database cannot disable a safety limit.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L395)

<a id="function-function-ui-app-logentry-function-logentry-tab-kind-text-src-ui-app-ml-413072083"></a>
### _logEntry

```ml
function _logEntry(tab, kind, text)
```

Only the two authorized MCP console handlers supply a content entry. Never record raw SSH input, server streams or injected credentials here.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2166)

<a id="function-function-ui-app-logevent-function-logevent-tab-text-src-ui-app-ml-581167897"></a>
### _logEvent

```ml
function _logEvent(tab, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2179)

<a id="function-function-ui-app-loginterruptedtyping-function-loginterruptedtyping-tab-src-ui-app-ml-1623028458"></a>
### _logInterruptedTyping

```ml
function _logInterruptedTyping(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2183)

<a id="function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927"></a>
### _logsDirectory

```ml
function _logsDirectory()
```

--------------------------------------------------------------------------- Encrypted session log ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2125)

<a id="global-global-ui-app-logsettings-logsettings-src-ui-app-ml-1043266865"></a>
### _logSettings

```ml
_logSettings
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L313)

<a id="global-global-ui-app-logview-logview-src-ui-app-ml-1662744889"></a>
### _logView

```ml
_logView
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L312)

<a id="function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171"></a>
### _mcpPoll

```ml
function _mcpPoll()
```

Called from the UI pump: drains at most one queued AI request per pass so terminal input and repaints keep their share of the loop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3646)

<a id="function-function-ui-app-mcptabaccess-function-mcptabaccess-tab-writing-src-ui-app-ml-706456412"></a>
### _mcpTabAccess

```ml
function _mcpTabAccess(tab, writing)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `writing` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2732)

<a id="global-global-ui-app-nameform-nameform-src-ui-app-ml-2137260285"></a>
### _nameForm

```ml
_nameForm
```

Open name dialog for a new, imported or renamed key, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L326)

<a id="global-global-ui-app-nextsessionid-nextsessionid-src-ui-app-ml-976319139"></a>
### _nextSessionId

```ml
_nextSessionId
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L349)

<a id="function-function-ui-app-openauthenticated-function-openauthenticated-profile-expected-browser-void-deadline-0-src-ui-app-ml-514189725"></a>
### _openAuthenticated

```ml
function _openAuthenticated(profile, expected = "", browser = void, deadline = 0)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profile` | `dynamic` | — |  |
| `expected` | `dynamic` | <code>&#34;&#34;</code> |  |
| `browser` | `dynamic` | <code>void</code> |  |
| `deadline` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2403)

<a id="function-function-ui-app-openlogs-function-openlogs-src-ui-app-ml-1398659091"></a>
### _openLogs

```ml
function _openLogs()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2131)

<a id="function-function-ui-app-opensftpforbrowser-function-opensftpforbrowser-browser-tab-src-ui-app-ml-295063116"></a>
### _openSftpForBrowser

```ml
function _openSftpForBrowser(browser, tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — |  |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2687)

<a id="global-global-ui-app-passwordform-passwordform-src-ui-app-ml-1589373921"></a>
### _passwordForm

```ml
_passwordForm
```

Open master-password dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L330)

<a id="function-function-ui-app-pickaiaction-function-pickaiaction-ui-id-src-ui-app-ml-972574925"></a>
### _pickAiAction

```ml
function _pickAiAction(_ui, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ui` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2806)

<a id="function-function-ui-app-pollupdate-function-pollupdate-src-ui-app-ml-2024407417"></a>
### _pollUpdate

```ml
function _pollUpdate()
```

Offer the official release page after the background metadata check.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3689)

<a id="function-function-ui-app-profileagentkeys-function-profileagentkeys-src-ui-app-ml-582809821"></a>
### _profileAgentKeys

```ml
function _profileAgentKeys()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L847)

<a id="global-global-ui-app-profileform-profileform-src-ui-app-ml-1051879809"></a>
### _profileForm

```ml
_profileForm
```

Open profile editor dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L318)

<a id="global-global-ui-app-profilelist-profilelist-src-ui-app-ml-1123672081"></a>
### _profileList

```ml
_profileList
```

Table control shown on the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L290)

<a id="global-global-ui-app-profiles-profiles-src-ui-app-ml-1901306873"></a>
### _profiles

```ml
_profiles
```

Profiles loaded from the vault, in display order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L284)

<a id="function-function-ui-app-pumpdesktop-function-pumpdesktop-src-ui-app-ml-949482675"></a>
### _pumpDesktop

```ml
function _pumpDesktop()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3710)

<a id="function-function-ui-app-reapsftpdial-function-reapsftpdial-src-ui-app-ml-627764035"></a>
### _reapSftpDial

```ml
function _reapSftpDial()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1598)

<a id="function-function-ui-app-recoverlogs-function-recoverlogs-directory-days-0-src-ui-app-ml-2071857018"></a>
### _recoverLogs

```ml
function _recoverLogs(directory, days = 0)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — |  |
| `days` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1624)

<a id="function-function-ui-app-recoverlogworker-function-recoverlogworker-request-src-ui-app-ml-2012788286"></a>
### _recoverLogWorker

```ml
function _recoverLogWorker(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1614)

<a id="function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799"></a>
### _refreshConnectedClock

```ml
function _refreshConnectedClock()
```

Keeps the duration of the active session ticking. It only touches the status line while the last message was an informational one, so errors and input warnings stay visible.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2107)

<a id="function-function-ui-app-refreshtabaicaption-function-refreshtabaicaption-src-ui-app-ml-1853146711"></a>
### _refreshTabAiCaption

```ml
function _refreshTabAiCaption()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2750)

<a id="function-function-ui-app-revokesudo-function-revokesudo-profileid-src-ui-app-ml-1471384931"></a>
### _revokeSudo

```ml
function _revokeSudo(profileId)
```

Moves reader output into the visible terminal, forwards typing and keeps the remote terminal size in sync. --------------------------------------------------------------------------- sudo delegation (`assist`) --------------------------------------------------------------------------- The expectation is armed only by a locally typed line whose shell segment starts with `sudo`. A fake prompt printed by `echo` therefore cannot request the password. The password is sent straight to the PTY, never logged, never written into the terminal and masked out of AI console reads.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profileId` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2910)

<a id="function-function-ui-app-run-function-run-path-src-ui-app-ml-2024260914"></a>
### _run

```ml
function _run(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3867)

<a id="global-global-ui-app-sessions-sessions-src-ui-app-ml-489967909"></a>
### _sessions

```ml
_sessions
```

Open terminal tabs; index 0 is the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L286)

<a id="function-function-ui-app-settabmcp-function-settabmcp-tab-choice-src-ui-app-ml-1913324087"></a>
### _setTabMcp

```ml
function _setTabMcp(tab, choice)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `choice` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2790)

<a id="global-global-ui-app-settingsfontface-settingsfontface-src-ui-app-ml-673251241"></a>
### _settingsFontFace

```ml
_settingsFontFace
```

Stored terminal font face for new terminals.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L332)

<a id="global-global-ui-app-settingsfontsize-settingsfontsize-src-ui-app-ml-1614093921"></a>
### _settingsFontSize

```ml
_settingsFontSize
```

Stored terminal font size in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L334)

<a id="global-global-ui-app-settingsform-settingsform-src-ui-app-ml-1836216113"></a>
### _settingsForm

```ml
_settingsForm
```

Open settings dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L328)

<a id="global-global-ui-app-settingstimeoutseconds-settingstimeoutseconds-src-ui-app-ml-290635253"></a>
### _settingsTimeoutSeconds

```ml
_settingsTimeoutSeconds
```

Stored connect timeout for new sessions.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L336)

<a id="global-global-ui-app-shellopen-shellopen-src-ui-app-ml-1107760443"></a>
### _shellOpen

```ml
_shellOpen
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L276)

<a id="function-function-ui-app-showsftpfortab-function-showsftpfortab-tab-src-ui-app-ml-1030739776"></a>
### _showSftpForTab

```ml
function _showSftpForTab(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2716)

<a id="function-function-ui-app-showstatistics-function-showstatistics-tab-src-ui-app-ml-1342251660"></a>
### _showStatistics

```ml
function _showStatistics(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2726)

<a id="function-function-ui-app-showtabmcp-function-showtabmcp-tab-src-ui-app-ml-1313191144"></a>
### _showTabMcp

```ml
function _showTabMcp(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2816)

<a id="function-function-ui-app-showtabmenu-function-showtabmenu-tabindex-accessonly-false-src-ui-app-ml-310561260"></a>
### _showTabMenu

```ml
function _showTabMenu(tabIndex, accessOnly = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tabIndex` | `dynamic` | — |  |
| `accessOnly` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2837)

<a id="global-global-ui-app-statuskind-statuskind-src-ui-app-ml-371032841"></a>
### _statusKind

```ml
_statusKind
```

Severity of the text in the status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L342)

<a id="function-function-ui-app-stopunusedaiserver-function-stopunusedaiserver-src-ui-app-ml-1898674467"></a>
### _stopUnusedAiServer

```ml
function _stopUnusedAiServer()
```

Also called from the main pump after a disconnect or a closed tab. Never tear down the server inside a running console.write or session.close.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2768)

<a id="function-function-ui-app-sudoprofile-function-sudoprofile-tab-src-ui-app-ml-2084898470"></a>
### _sudoProfile

```ml
function _sudoProfile(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2923)

<a id="global-global-ui-app-surface-surface-src-ui-app-ml-1285525089"></a>
### _surface

```ml
_surface
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L275)

<a id="function-function-ui-app-tabaicaption-function-tabaicaption-tab-src-ui-app-ml-1772728710"></a>
### _tabAiCaption

```ml
function _tabAiCaption(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2746)

<a id="function-function-ui-app-tabmode-function-tabmode-tab-src-ui-app-ml-1332345842"></a>
### _tabMode

```ml
function _tabMode(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2740)

<a id="function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851"></a>
### _tabStates

```ml
function _tabStates()
```

One lamp state per tab: the profile tab has none, a live session is green and an ended one is red.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1897)

<a id="function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499"></a>
### _tabTitles

```ml
function _tabTitles()
```

--------------------------------------------------------------------------- Tabs and pages ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1886)

<a id="global-global-ui-app-typingmode-typingmode-src-ui-app-ml-1278775773"></a>
### _typingMode

```ml
_typingMode
```

True when AI input is typed character by character so it can be watched.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L338)

<a id="global-global-ui-app-typingseed-typingseed-src-ui-app-ml-815305013"></a>
### _typingSeed

```ml
_typingSeed
```

Linear generator state for the pause between two typed characters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L340)

<a id="global-global-ui-app-updateprompted-updateprompted-src-ui-app-ml-1446136513"></a>
### _updatePrompted

```ml
_updatePrompted
```

True once the offer dialog for an available update was shown this run.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L353)

<a id="global-global-ui-app-vault-vault-src-ui-app-ml-373252335"></a>
### _vault

```ml
_vault
```

Unlocked vault handle, void while the vault is locked.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L280)

<a id="function-function-ui-app-waitworker-function-waitworker-worker-pumpterminals-browser-void-request-void-progress-void-src-ui-app-ml-950315123"></a>
### _waitWorker

```ml
function _waitWorker(worker, pumpTerminals, browser = void, request = void, progress = void)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `worker` | `dynamic` | — |  |
| `pumpTerminals` | `dynamic` | — |  |
| `browser` | `dynamic` | <code>void</code> |  |
| `request` | `dynamic` | <code>void</code> |  |
| `progress` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1560)

<a id="global-global-ui-app-win-win-src-ui-app-ml-1280105147"></a>
### _win

```ml
_win
```

Handle of the main window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L274)

- [ui.app.Authenticated](Type-ui-app-authenticated-2058994079.md) — struct
<a id="constant-constant-ui-app-cmd-mcp-inherit-const-cmd-mcp-inherit-1009-src-ui-app-ml-1701739510"></a>
### CMD_MCP_INHERIT

```ml
const CMD_MCP_INHERIT = 1009
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L99)

<a id="constant-constant-ui-app-cmd-mcp-none-const-cmd-mcp-none-1006-src-ui-app-ml-632485065"></a>
### CMD_MCP_NONE

```ml
const CMD_MCP_NONE = 1006
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L96)

<a id="constant-constant-ui-app-cmd-mcp-read-const-cmd-mcp-read-1007-src-ui-app-ml-2063858794"></a>
### CMD_MCP_READ

```ml
const CMD_MCP_READ = 1007
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L97)

<a id="constant-constant-ui-app-cmd-mcp-write-const-cmd-mcp-write-1008-src-ui-app-ml-233110981"></a>
### CMD_MCP_WRITE

```ml
const CMD_MCP_WRITE = 1008
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L98)

<a id="constant-constant-ui-app-cmd-sftp-const-cmd-sftp-1005-src-ui-app-ml-228144000"></a>
### CMD_SFTP

```ml
const CMD_SFTP = 1005
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L95)

- [ui.app.ExportForm](Type-ui-app-exportform-2080020860.md) — struct
- [ui.app.ExportPassForm](Type-ui-app-exportpassform-1897975913.md) — struct
- [ui.app.KeyForm](Type-ui-app-keyform-1464091737.md) — struct
- [ui.app.NameForm](Type-ui-app-nameform-1964657981.md) — struct
- [ui.app.PasswordForm](Type-ui-app-passwordform-1392605423.md) — struct
- [ui.app.ProfileForm](Type-ui-app-profileform-209000371.md) — struct
<a id="function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537"></a>
### refreshKeys

```ml
function refreshKeys()
```

--------------------------------------------------------------------------- Key manager ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1009)

<a id="function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205"></a>
### refreshProfiles

```ml
function refreshProfiles()
```

--------------------------------------------------------------------------- Profiles ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L740)

<a id="function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670"></a>
### run

```ml
function run(args)
```

Starts the GUI, opens the vault and runs the message loop until the window closes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line arguments. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3846)

- [ui.app.SettingsForm](Type-ui-app-settingsform-1686874539.md) — struct
<a id="function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931"></a>
### syncClientSize

```ml
function syncClientSize()
```

Keep the hosted controls and terminal viewport aligned to the surface.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L663)

- [ui.app.Tab](Type-ui-app-tab-1379355963.md) — struct
<a id="constant-constant-ui-app-tab-ai-button-w-const-tab-ai-button-w-240-src-ui-app-ml-4626290"></a>
### TAB_AI_BUTTON_W

```ml
const TAB_AI_BUTTON_W = 240
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L72)
