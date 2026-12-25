# `src/ui/app.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.app`](Package-ui-app-334587706.md)

Reachable from entry: **yes**

## Imports

- `app/channel.ml` as `appsession` → [src/app/channel.ml](File-src-app-channel-ml-397047760.md)
- `app/probe.ml` as `probe` → [src/app/probe.ml](File-src-app-probe-ml-909885535.md)
- `app/sudopolicy.ml` as `sudo` → [src/app/sudopolicy.ml](File-src-app-sudopolicy-ml-284352244.md)
- `app/update.ml` as `update` → [src/app/update.ml](File-src-app-update-ml-1118156502.md)
- `app/version.ml` as `version` → [src/app/version.ml](File-src-app-version-ml-1578317913.md)
- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `log/passwordchange.ml` as `passwordchange` → [src/log/passwordchange.ml](File-src-log-passwordchange-ml-855080747.md)
- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `mcp/http.ml` as `mcpHttp` → [src/mcp/http.ml](File-src-mcp-http-ml-1663551526.md)
- `mcp/protocol.ml` as `mcp` → [src/mcp/protocol.ml](File-src-mcp-protocol-ml-2110800522.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ssh/agent.ml` as `agent` → [src/ssh/agent.ml](File-src-ssh-agent-ml-307366409.md)
- `ssh/auth.ml` as `auth` → [src/ssh/auth.ml](File-src-ssh-auth-ml-540181426.md)
- `ssh/clientkey.ml` as `clientkey` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `ssh/keyexport.ml` as `keyexport` → [src/ssh/keyexport.ml](File-src-ssh-keyexport-ml-1348135629.md)
- `ssh/keyfile.ml` as `keyfile` → [src/ssh/keyfile.ml](File-src-ssh-keyfile-ml-1029528877.md)
- `ssh/keyimport.ml` as `keyimport` → [src/ssh/keyimport.ml](File-src-ssh-keyimport-ml-541329316.md)
- `ssh/session.ml` as `sshsess` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/sftp.ml` as `sftp` → [src/ssh/sftp.ml](File-src-ssh-sftp-ml-228722083.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
- `std/io/file.ml` as `file` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/io/file.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/json.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `str` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `storage/hostkeys.ml` as `hostkeys` → [src/storage/hostkeys.ml](File-src-storage-hostkeys-ml-2088291033.md)
- `storage/keys.ml` as `keystore` → [src/storage/keys.ml](File-src-storage-keys-ml-1654973639.md)
- `storage/profiles.ml` as `profiles` → [src/storage/profiles.ml](File-src-storage-profiles-ml-1275066173.md)
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)
- `ui/chrome.ml` as `chrome` → [src/ui/chrome.ml](File-src-ui-chrome-ml-243430954.md)
- `ui/form.ml` as `darkform` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)
- `ui/prompt.ml` as `prompt` → [src/ui/prompt.ml](File-src-ui-prompt-ml-211496722.md)
- `ui/sftp.ml` as `files` → [src/ui/sftp.ml](File-src-ui-sftp-ml-53176863.md)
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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L308)

<a id="function-function-ui-app-agentkeysworker-function-agentkeysworker-ignored-src-ui-app-ml-2141995896"></a>
### _agentKeysWorker

```ml
function _agentKeysWorker(_ignored)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ignored` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L880)

<a id="global-global-ui-app-aiconnection-aiconnection-src-ui-app-ml-91947089"></a>
### _aiConnection

```ml
_aiConnection
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L367)

<a id="global-global-ui-app-aideniedconnection-aideniedconnection-src-ui-app-ml-99151933"></a>
### _aiDeniedConnection

```ml
_aiDeniedConnection
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L368)

<a id="global-global-ui-app-aimode-aimode-src-ui-app-ml-1836627689"></a>
### _aiMode

```ml
_aiMode
```

AI permission mode: "ask-always", "allow-read" (default) or "allow-all". The mode is deliberately session-scoped so a restart starts conservative.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L363)

<a id="function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149"></a>
### _aiModeText

```ml
function _aiModeText()
```

--------------------------------------------------------------------------- MCP tool layer (direct loopback HTTP) --------------------------------------------------------------------------- The AI never talks to the vault directly. The loopback HTTP listener queues JSON-RPC requests; this dispatcher runs on the UI thread, so every AI action is visible in the tab and written to the session log. The tool catalogue in mcp.protocol is a fixed allowlist without secret getters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3070)

<a id="global-global-ui-app-aiserver-aiserver-src-ui-app-ml-1608011741"></a>
### _aiServer

```ml
_aiServer
```

Loopback MCP HTTP server, void while AI access is not started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L365)

<a id="global-global-ui-app-app-app-src-ui-app-ml-608757193"></a>
### _app

```ml
_app
```

UI state. The shell is single threaded; the SSH reader threads only touch the session queues in app.channel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L294)

<a id="function-function-ui-app-appendmcpmenu-function-appendmcpmenu-menu-tab-src-ui-app-ml-1138995141"></a>
### _appendMcpMenu

```ml
function _appendMcpMenu(menu, tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `menu` | `dynamic` | — |  |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2721)

<a id="function-function-ui-app-applyglobaltabaccess-function-applyglobaltabaccess-src-ui-app-ml-137229437"></a>
### _applyGlobalTabAccess

```ml
function _applyGlobalTabAccess()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2661)

<a id="function-function-ui-app-authenticate-function-authenticate-t-profile-remember-src-ui-app-ml-1501354341"></a>
### _authenticate

```ml
function _authenticate(t, profile, remember)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `profile` | `dynamic` | — |  |
| `remember` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2264)

<a id="global-global-ui-app-bai-bai-src-ui-app-ml-733068375"></a>
### _bAi

```ml
_bAi
```

Toolbar button that cycles the AI permission mode.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L328)

<a id="global-global-ui-app-bconnect-bconnect-src-ui-app-ml-1460173725"></a>
### _bConnect

```ml
_bConnect
```

Toolbar button that connects the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L318)

<a id="global-global-ui-app-bdelete-bdelete-src-ui-app-ml-658210949"></a>
### _bDelete

```ml
_bDelete
```

Toolbar button that deletes the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L324)

<a id="global-global-ui-app-bedit-bedit-src-ui-app-ml-1920315423"></a>
### _bEdit

```ml
_bEdit
```

Toolbar button that edits the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L322)

<a id="global-global-ui-app-bfiles-bfiles-src-ui-app-ml-1996925489"></a>
### _bFiles

```ml
_bFiles
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L331)

<a id="global-global-ui-app-bkeys-bkeys-src-ui-app-ml-1218951515"></a>
### _bKeys

```ml
_bKeys
```

Toolbar button that opens the key manager.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L326)

<a id="global-global-ui-app-bnew-bnew-src-ui-app-ml-623907525"></a>
### _bNew

```ml
_bNew
```

Toolbar button that opens the new-profile dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L320)

<a id="global-global-ui-app-bsettings-bsettings-src-ui-app-ml-446344657"></a>
### _bSettings

```ml
_bSettings
```

Toolbar button that switches to the settings page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L330)

<a id="global-global-ui-app-btabai-btabai-src-ui-app-ml-776170929"></a>
### _bTabAi

```ml
_bTabAi
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L332)

<a id="function-function-ui-app-changemasterpassword-function-changemasterpassword-form-src-ui-app-ml-544041245"></a>
### _changeMasterPassword

```ml
function _changeMasterPassword(form)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `form` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1609)

<a id="function-function-ui-app-changepasswordworker-function-changepasswordworker-request-src-ui-app-ml-893975544"></a>
### _changePasswordWorker

```ml
function _changePasswordWorker(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1601)

<a id="global-global-ui-app-chrome-chrome-src-ui-app-ml-1463881341"></a>
### _chrome

```ml
_chrome
```

Chrome control that paints the header, tabs and status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L298)

<a id="function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211"></a>
### _clientWidth

```ml
function _clientWidth()
```

--------------------------------------------------------------------------- Layout ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L582)

<a id="global-global-ui-app-clocktick-clocktick-src-ui-app-ml-1443974241"></a>
### _clockTick

```ml
_clockTick
```

Minute counter that triggers tab strip repaints.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L360)

<a id="function-function-ui-app-closelog-function-closelog-tab-src-ui-app-ml-50728152"></a>
### _closeLog

```ml
function _closeLog(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2131)

<a id="function-function-ui-app-connectionhost-function-connectionhost-t-profile-expected-src-ui-app-ml-2033975186"></a>
### _connectionHost

```ml
function _connectionHost(t, profile, expected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `profile` | `dynamic` | — |  |
| `expected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2319)

<a id="function-function-ui-app-connectionphase-function-connectionphase-request-src-ui-app-ml-327114312"></a>
### _connectionPhase

```ml
function _connectionPhase(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2250)

<a id="function-function-ui-app-connectionworker-function-connectionworker-request-src-ui-app-ml-1174978710"></a>
### _connectionWorker

```ml
function _connectionWorker(request)
```

Opens a session for a stored profile. Used by "Verbinden" and by the tab context menu ("Selbe Verbindung im neuen Tab"); both take the same path so a duplicate tab cannot bypass host-key verification or the credential handling.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2235)

<a id="function-function-ui-app-connectprofile-function-connectprofile-profile-src-ui-app-ml-1132021752"></a>
### _connectProfile

```ml
function _connectProfile(profile)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profile` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2345)

<a id="function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091"></a>
### _contentRect

```ml
function _contentRect()
```

Content area shared by the profile page and every terminal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L594)

<a id="function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185"></a>
### _databasePath

```ml
function _databasePath()
```

--------------------------------------------------------------------------- Shell ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3588)

<a id="global-global-ui-app-dbpath-dbpath-src-ui-app-ml-265397801"></a>
### _dbPath

```ml
_dbPath
```

Path of the vault database that was opened.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L302)

<a id="global-global-ui-app-exportform-exportform-src-ui-app-ml-1450325477"></a>
### _exportForm

```ml
_exportForm
```

Open export format dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L338)

<a id="global-global-ui-app-exportpassform-exportpassform-src-ui-app-ml-1515290849"></a>
### _exportPassForm

```ml
_exportPassForm
```

Open export passphrase dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L340)

<a id="function-function-ui-app-globaltabmode-function-globaltabmode-src-ui-app-ml-1712738867"></a>
### _globalTabMode

```ml
function _globalTabMode()
```

The global KI choice is the default permission of every current and future tab. A tab-specific choice can override it until the global mode changes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2654)

<a id="global-global-ui-app-hint-hint-src-ui-app-ml-652743121"></a>
### _hint

```ml
_hint
```

Hint label below the profile table.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L312)

<a id="global-global-ui-app-keyform-keyform-src-ui-app-ml-661231713"></a>
### _keyForm

```ml
_keyForm
```

Open key manager dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L336)

<a id="global-global-ui-app-lastheight-lastheight-src-ui-app-ml-1698356969"></a>
### _lastHeight

```ml
_lastHeight
```

Client height of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L316)

<a id="global-global-ui-app-lastwidth-lastwidth-src-ui-app-ml-2041739183"></a>
### _lastWidth

```ml
_lastWidth
```

Client width of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L314)

<a id="function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355"></a>
### _loadSettings

```ml
function _loadSettings()
```

Reads the stored preferences after unlock. Unknown or out-of-range values fall back to the conservative defaults, so a hand-edited database cannot disable a safety limit.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L411)

<a id="function-function-ui-app-logevent-function-logevent-tab-text-src-ui-app-ml-581167897"></a>
### _logEvent

```ml
function _logEvent(tab, text)
```

Store fixed event metadata. Terminal streams and tool arguments can contain secrets in arbitrary positions, so they never enter new log entries.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2120)

<a id="function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927"></a>
### _logsDirectory

```ml
function _logsDirectory()
```

--------------------------------------------------------------------------- Encrypted session log ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2097)

<a id="function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171"></a>
### _mcpPoll

```ml
function _mcpPoll()
```

Called from the UI pump: drains at most one queued AI request per pass so terminal input and repaints keep their share of the loop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3516)

<a id="function-function-ui-app-mcptabaccess-function-mcptabaccess-tab-writing-src-ui-app-ml-706456412"></a>
### _mcpTabAccess

```ml
function _mcpTabAccess(tab, writing)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `writing` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2644)

<a id="global-global-ui-app-nameform-nameform-src-ui-app-ml-2137260285"></a>
### _nameForm

```ml
_nameForm
```

Open name dialog for a new, imported or renamed key, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L342)

<a id="global-global-ui-app-nextsessionid-nextsessionid-src-ui-app-ml-976319139"></a>
### _nextSessionId

```ml
_nextSessionId
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L366)

<a id="function-function-ui-app-openauthenticated-function-openauthenticated-profile-expected-src-ui-app-ml-480457577"></a>
### _openAuthenticated

```ml
function _openAuthenticated(profile, expected = "")
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profile` | `dynamic` | — |  |
| `expected` | `dynamic` | `""` |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2330)

<a id="global-global-ui-app-passwordform-passwordform-src-ui-app-ml-1589373921"></a>
### _passwordForm

```ml
_passwordForm
```

Open master-password dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L346)

<a id="function-function-ui-app-picktabmcpaction-function-picktabmcpaction-ui-id-src-ui-app-ml-1985477023"></a>
### _pickTabMcpAction

```ml
function _pickTabMcpAction(_ui, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ui` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2697)

<a id="function-function-ui-app-pollupdate-function-pollupdate-src-ui-app-ml-2024407417"></a>
### _pollUpdate

```ml
function _pollUpdate()
```

Offer the official release page after the background metadata check.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3552)

<a id="function-function-ui-app-profileagentkeys-function-profileagentkeys-src-ui-app-ml-582809821"></a>
### _profileAgentKeys

```ml
function _profileAgentKeys()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L884)

<a id="global-global-ui-app-profileform-profileform-src-ui-app-ml-1051879809"></a>
### _profileForm

```ml
_profileForm
```

Open profile editor dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L334)

<a id="global-global-ui-app-profilelist-profilelist-src-ui-app-ml-1123672081"></a>
### _profileList

```ml
_profileList
```

Table control shown on the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L310)

<a id="global-global-ui-app-profiles-profiles-src-ui-app-ml-1901306873"></a>
### _profiles

```ml
_profiles
```

Profiles loaded from the vault, in display order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L304)

<a id="function-function-ui-app-recoverlogworker-function-recoverlogworker-request-src-ui-app-ml-2012788286"></a>
### _recoverLogWorker

```ml
function _recoverLogWorker(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1605)

<a id="function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799"></a>
### _refreshConnectedClock

```ml
function _refreshConnectedClock()
```

Keeps the duration of the active session ticking. It only touches the status line while the last message was an informational one, so errors and input warnings stay visible.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2079)

<a id="function-function-ui-app-revokesudo-function-revokesudo-profileid-src-ui-app-ml-1471384931"></a>
### _revokeSudo

```ml
function _revokeSudo(profileId)
```

Moves reader output into the visible terminal, forwards typing and keeps the remote terminal size in sync. --------------------------------------------------------------------------- sudo delegation (`assist`) --------------------------------------------------------------------------- The expectation is armed only by a locally typed line whose shell segment starts with `sudo`. A fake prompt printed by `echo` therefore cannot request the password. The password is sent straight to the PTY, never logged, never written into the terminal and masked out of AI console reads.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profileId` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2816)

<a id="function-function-ui-app-run-function-run-path-src-ui-app-ml-2024260914"></a>
### _run

```ml
function _run(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3663)

<a id="global-global-ui-app-sessions-sessions-src-ui-app-ml-489967909"></a>
### _sessions

```ml
_sessions
```

Open terminal tabs; index 0 is the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L306)

<a id="function-function-ui-app-settabmcp-function-settabmcp-tab-mode-src-ui-app-ml-217289307"></a>
### _setTabMcp

```ml
function _setTabMcp(tab, mode)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |
| `mode` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2672)

<a id="global-global-ui-app-settingsfontface-settingsfontface-src-ui-app-ml-673251241"></a>
### _settingsFontFace

```ml
_settingsFontFace
```

Stored terminal font face for new terminals.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L348)

<a id="global-global-ui-app-settingsfontsize-settingsfontsize-src-ui-app-ml-1614093921"></a>
### _settingsFontSize

```ml
_settingsFontSize
```

Stored terminal font size in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L350)

<a id="global-global-ui-app-settingsform-settingsform-src-ui-app-ml-1836216113"></a>
### _settingsForm

```ml
_settingsForm
```

Open settings dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L344)

<a id="global-global-ui-app-settingstimeoutseconds-settingstimeoutseconds-src-ui-app-ml-290635253"></a>
### _settingsTimeoutSeconds

```ml
_settingsTimeoutSeconds
```

Stored connect timeout for new sessions.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L352)

<a id="function-function-ui-app-showsftpfortab-function-showsftpfortab-tab-src-ui-app-ml-1030739776"></a>
### _showSftpForTab

```ml
function _showSftpForTab(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2606)

<a id="function-function-ui-app-showtabmcp-function-showtabmcp-tab-src-ui-app-ml-1313191144"></a>
### _showTabMcp

```ml
function _showTabMcp(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2701)

<a id="global-global-ui-app-statuskind-statuskind-src-ui-app-ml-371032841"></a>
### _statusKind

```ml
_statusKind
```

Severity of the text in the status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L358)

<a id="function-function-ui-app-sudoprofile-function-sudoprofile-tab-src-ui-app-ml-2084898470"></a>
### _sudoProfile

```ml
function _sudoProfile(tab)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2829)

<a id="function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851"></a>
### _tabStates

```ml
function _tabStates()
```

One lamp state per tab: the profile tab has none, a live session is green and an ended one is red.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1876)

<a id="function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499"></a>
### _tabTitles

```ml
function _tabTitles()
```

--------------------------------------------------------------------------- Tabs and pages ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1865)

<a id="global-global-ui-app-typingmode-typingmode-src-ui-app-ml-1278775773"></a>
### _typingMode

```ml
_typingMode
```

True when AI input is typed character by character so it can be watched.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L354)

<a id="global-global-ui-app-typingseed-typingseed-src-ui-app-ml-815305013"></a>
### _typingSeed

```ml
_typingSeed
```

Linear generator state for the pause between two typed characters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L356)

<a id="global-global-ui-app-updateprompted-updateprompted-src-ui-app-ml-1446136513"></a>
### _updatePrompted

```ml
_updatePrompted
```

True once the offer dialog for an available update was shown this run.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L370)

<a id="global-global-ui-app-vault-vault-src-ui-app-ml-373252335"></a>
### _vault

```ml
_vault
```

Unlocked vault handle, void while the vault is locked.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L300)

<a id="function-function-ui-app-waitworker-function-waitworker-worker-pumpterminals-src-ui-app-ml-10937524"></a>
### _waitWorker

```ml
function _waitWorker(worker, pumpTerminals)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `worker` | `dynamic` | — |  |
| `pumpTerminals` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1590)

<a id="global-global-ui-app-win-win-src-ui-app-ml-1280105147"></a>
### _win

```ml
_win
```

Handle of the main window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L296)

- [ui.app.Authenticated](Type-ui-app-authenticated-2058994079.md) — struct
<a id="constant-constant-ui-app-cmd-mcp-none-const-cmd-mcp-none-1006-src-ui-app-ml-632485065"></a>
### CMD_MCP_NONE

```ml
const CMD_MCP_NONE = 1006
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L122)

<a id="constant-constant-ui-app-cmd-mcp-read-const-cmd-mcp-read-1007-src-ui-app-ml-2063858794"></a>
### CMD_MCP_READ

```ml
const CMD_MCP_READ = 1007
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L123)

<a id="constant-constant-ui-app-cmd-mcp-write-const-cmd-mcp-write-1008-src-ui-app-ml-233110981"></a>
### CMD_MCP_WRITE

```ml
const CMD_MCP_WRITE = 1008
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L124)

<a id="constant-constant-ui-app-cmd-sftp-const-cmd-sftp-1005-src-ui-app-ml-228144000"></a>
### CMD_SFTP

```ml
const CMD_SFTP = 1005
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L121)

- [ui.app.ExportForm](Type-ui-app-exportform-2080020860.md) — struct
- [ui.app.ExportPassForm](Type-ui-app-exportpassform-1897975913.md) — struct
- [ui.app.KeyForm](Type-ui-app-keyform-1464091737.md) — struct
<a id="constant-constant-ui-app-mf-checked-const-mf-checked-8-src-ui-app-ml-1611884880"></a>
### MF_CHECKED

```ml
const MF_CHECKED = 8
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L103)

- [ui.app.NameForm](Type-ui-app-nameform-1964657981.md) — struct
- [ui.app.PasswordForm](Type-ui-app-passwordform-1392605423.md) — struct
- [ui.app.ProfileForm](Type-ui-app-profileform-209000371.md) — struct
<a id="function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537"></a>
### refreshKeys

```ml
function refreshKeys()
```

--------------------------------------------------------------------------- Key manager ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1046)

<a id="function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205"></a>
### refreshProfiles

```ml
function refreshProfiles()
```

--------------------------------------------------------------------------- Profiles ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L743)

<a id="function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670"></a>
### run

```ml
function run(args)
```

Starts the GUI, opens the vault and runs the message loop until the window closes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line arguments. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3643)

- [ui.app.SettingsForm](Type-ui-app-settingsform-1686874539.md) — struct
<a id="function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931"></a>
### syncClientSize

```ml
function syncClientSize()
```

MiniGui does not pump WM_SIZE into bound handlers on the Win32 backend, so the shell watches the client size itself and reflows on maximize, restore or a dragged window edge.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L664)

- [ui.app.Tab](Type-ui-app-tab-1379355963.md) — struct
