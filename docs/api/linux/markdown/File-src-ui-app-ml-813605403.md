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
- `ssh/forward.ml` as `forward` → [src/ssh/forward.ml](File-src-ssh-forward-ml-592262061.md)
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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L333)

<a id="function-function-ui-app-agentkeysworker-function-agentkeysworker-ignored-src-ui-app-ml-2141995896"></a>
### _agentKeysWorker

```ml
function _agentKeysWorker(_ignored)
```

Read public identities from the local SSH agent on a background thread.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `_ignored` | `dynamic` | — | Unused argument required by the worker entry point. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L915)

<a id="function-function-ui-app-aichoice-function-aichoice-state-id-key-x-width-y-114-src-ui-app-ml-1095323338"></a>
### _aiChoice

```ml
function _aiChoice(state, id, key, x, width, y = 114)
```

Add a choice and retain its control for in-place selection changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Form containing the permission buttons. |
| `id` | `dynamic` | — | Action identifier unique across both rows. |
| `key` | `dynamic` | — | Translation key for the button label. |
| `x` | `dynamic` | — | Horizontal position in parent pixels. |
| `width` | `dynamic` | — | Available width in pixels. |
| `y` | `dynamic` | <code>114</code> | Vertical position in parent pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3136)

<a id="global-global-ui-app-aiconnection-aiconnection-src-ui-app-ml-91947089"></a>
### _aiConnection

```ml
_aiConnection
```

Generation of the currently approved local AI client.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L411)

<a id="global-global-ui-app-aideniedconnection-aideniedconnection-src-ui-app-ml-99151933"></a>
### _aiDeniedConnection

```ml
_aiDeniedConnection
```

Previously rejected generation for which approval should not be requested again.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L413)

<a id="function-function-ui-app-aiform-function-aiform-tab-title-height-src-ui-app-ml-1929928377"></a>
### _aiForm

```ml
function _aiForm(tab, title, height)
```

Create a persistent view of the current AI choices.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab to edit or void for the global settings. |
| `title` | `dynamic` | — | Translation key for the dialog title. |
| `height` | `dynamic` | — | Height of the dialog in pixels. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3121)

<a id="global-global-ui-app-aiglobalgrant-aiglobalgrant-src-ui-app-ml-113872569"></a>
### _aiGlobalGrant

```ml
_aiGlobalGrant
```

Current generation authorized for global tools and inherited connections.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L405)

<a id="global-global-ui-app-aimode-aimode-src-ui-app-ml-1836627689"></a>
### _aiMode

```ml
_aiMode
```

Default for tabs without an explicit choice. Each launch starts with AI off.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L401)

<a id="function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149"></a>
### _aiModeText

```ml
function _aiModeText()
```

--------------------------------------------------------------------------- MCP tool layer (direct loopback HTTP) --------------------------------------------------------------------------- The AI never talks to the vault directly. The loopback HTTP listener queues JSON-RPC requests; this dispatcher runs on the UI thread, so every AI action is visible in the tab and written to the session log. The tool catalogue in mcp.protocol is a fixed allowlist without secret getters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3626)

<a id="global-global-ui-app-aiprompt-aiprompt-src-ui-app-ml-953519497"></a>
### _aiPrompt

```ml
_aiPrompt
```

Ask before connecting unless the operator opts in for this run.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L403)

<a id="global-global-ui-app-aiserver-aiserver-src-ui-app-ml-1608011741"></a>
### _aiServer

```ml
_aiServer
```

Loopback MCP HTTP server, void while AI access is not started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L407)

<a id="function-function-ui-app-aisessionopen-function-aisessionopen-call-deadline-src-ui-app-ml-858755127"></a>
### _aiSessionOpen

```ml
function _aiSessionOpen(call, deadline)
```

Handle an AI request to open a saved session before the request expires.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `call` | `dynamic` | — | Parsed MCP session request. |
| `deadline` | `dynamic` | — | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3846)

<a id="global-global-ui-app-app-app-src-ui-app-ml-608757193"></a>
### _app

```ml
_app
```

UI state. The shell is single threaded; the SSH reader threads only touch the session queues in app.channel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L315)

<a id="function-function-ui-app-authenticate-function-authenticate-t-profile-remember-browser-deadline-src-ui-app-ml-1530393225"></a>
### _authenticate

```ml
function _authenticate(t, profile, remember, browser, deadline)
```

Authenticate the profile while honoring cancellation and the connection deadline.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `profile` | `dynamic` | — | Saved server profile selected for the connection. |
| `remember` | `dynamic` | — | Whether this login may save a successfully used password in the vault. |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `deadline` | `dynamic` | — | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2497)

<a id="global-global-ui-app-bai-bai-src-ui-app-ml-733068375"></a>
### _bAi

```ml
_bAi
```

Toolbar button that cycles the AI permission mode.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L353)

<a id="global-global-ui-app-bconnect-bconnect-src-ui-app-ml-1460173725"></a>
### _bConnect

```ml
_bConnect
```

Toolbar button that connects the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L343)

<a id="global-global-ui-app-bdelete-bdelete-src-ui-app-ml-658210949"></a>
### _bDelete

```ml
_bDelete
```

Toolbar button that deletes the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L349)

<a id="global-global-ui-app-bedit-bedit-src-ui-app-ml-1920315423"></a>
### _bEdit

```ml
_bEdit
```

Toolbar button that edits the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L347)

<a id="global-global-ui-app-bfiles-bfiles-src-ui-app-ml-1996925489"></a>
### _bFiles

```ml
_bFiles
```

Active session button for remote file transfers.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L363)

<a id="global-global-ui-app-bforward-bforward-src-ui-app-ml-1501458705"></a>
### _bForward

```ml
_bForward
```

Local forwarding action for the currently connected tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L367)

<a id="global-global-ui-app-bkeys-bkeys-src-ui-app-ml-1218951515"></a>
### _bKeys

```ml
_bKeys
```

Toolbar button that opens the key manager.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L351)

<a id="global-global-ui-app-blogs-blogs-src-ui-app-ml-1313717889"></a>
### _bLogs

```ml
_bLogs
```

Profiles toolbar button that opens the session log browser.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L357)

<a id="global-global-ui-app-bnew-bnew-src-ui-app-ml-623907525"></a>
### _bNew

```ml
_bNew
```

Toolbar button that opens the new-profile dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L345)

<a id="global-global-ui-app-bsettings-bsettings-src-ui-app-ml-446344657"></a>
### _bSettings

```ml
_bSettings
```

Toolbar button that switches to the settings page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L355)

<a id="global-global-ui-app-bstats-bstats-src-ui-app-ml-354412129"></a>
### _bStats

```ml
_bStats
```

Active session button for the statistics window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L365)

<a id="global-global-ui-app-btabai-btabai-src-ui-app-ml-776170929"></a>
### _bTabAi

```ml
_bTabAi
```

Session toolbar button displaying the effective AI permission.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L371)

<a id="global-global-ui-app-cancelledsftpdial-cancelledsftpdial-src-ui-app-ml-84184047"></a>
### _cancelledSftpDial

```ml
_cancelledSftpDial
```

A canceled SFTP connection worker awaiting cleanup.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L417)

<a id="function-function-ui-app-cangrantclient-function-cangrantclient-tab-src-ui-app-ml-902884642"></a>
### _canGrantClient

```ml
function _canGrantClient(tab)
```

Check whether the operator can grant this client access to the tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab displayed by the access dialog. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3144)

<a id="function-function-ui-app-changemasterpassword-function-changemasterpassword-form-src-ui-app-ml-544041245"></a>
### _changeMasterPassword

```ml
function _changeMasterPassword(form)
```

Collect the password change inputs and track the background vault update.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `form` | `dynamic` | — | Password change form containing the submitted fields. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1764)

<a id="function-function-ui-app-changepasswordworker-function-changepasswordworker-request-src-ui-app-ml-893975544"></a>
### _changePasswordWorker

```ml
function _changePasswordWorker(request)
```

Rotate the master password and protected records outside the UI thread.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | Vault, log directory, current password and replacement password. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1731)

<a id="global-global-ui-app-chrome-chrome-src-ui-app-ml-1463881341"></a>
### _chrome

```ml
_chrome
```

Chrome control that paints the header, tabs and status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L323)

<a id="function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211"></a>
### _clientWidth

```ml
function _clientWidth()
```

--------------------------------------------------------------------------- Layout ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L629)

<a id="global-global-ui-app-clocktick-clocktick-src-ui-app-ml-1443974241"></a>
### _clockTick

```ml
_clockTick
```

Minute counter that triggers tab strip repaints.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L399)

<a id="function-function-ui-app-closelog-function-closelog-tab-src-ui-app-ml-50728152"></a>
### _closeLog

```ml
function _closeLog(tab)
```

Finish and release the session's encrypted log.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2333)

<a id="function-function-ui-app-confirmconnection-function-confirmconnection-scope-src-ui-app-ml-1527437511"></a>
### _confirmConnection

```ml
function _confirmConnection(scope)
```

Ask once for the indicated connection scope, including the logging policy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `scope` | `dynamic` | — | Local client label or description of the requested scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4075)

<a id="function-function-ui-app-confirmconnectionscope-function-confirmconnectionscope-call-deadline-src-ui-app-ml-2134253309"></a>
### _confirmConnectionScope

```ml
function _confirmConnectionScope(call, deadline)
```

A mixed-policy client can initialize for an automatic tab without gaining access to a protected tab or global tools. Do not prompt just to list the already authorized tabs. Check the target before asking for a wider grant.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `call` | `dynamic` | — | Parsed MCP tool request. |
| `deadline` | `dynamic` | — | Monotonic deadline including any time in the prompt. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4088)

<a id="function-function-ui-app-confirmhostkey-function-confirmhostkey-app-transporthandle-host-port-deadline-src-ui-app-ml-71657810"></a>
### _confirmHostKey

```ml
function _confirmHostKey(app, transportHandle, host, port, deadline)
```

Ask the user to confirm the presented host key within the connection deadline.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application owning the controls and dialogs. |
| `transportHandle` | `dynamic` | — | SSH connection presenting the server's host key. |
| `host` | `dynamic` | — | SSH server hostname or IP address. |
| `port` | `dynamic` | — | TCP port of the SSH service. |
| `deadline` | `dynamic` | — | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2367)

<a id="function-function-ui-app-connectionchoices-function-connectionchoices-state-tab-top-src-ui-app-ml-483246490"></a>
### _connectionChoices

```ml
function _connectionChoices(state, tab, top)
```

Add the connection policy row below the existing access controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Form containing the access choices. |
| `tab` | `dynamic` | — | A live tab, or void for the global settings. |
| `top` | `dynamic` | — | Vertical position of the section heading. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3215)

<a id="function-function-ui-app-connectionhost-function-connectionhost-t-profile-expected-deadline-src-ui-app-ml-286819846"></a>
### _connectionHost

```ml
function _connectionHost(t, profile, expected, deadline)
```

Check the negotiated host identity against the profile and any expected fingerprint.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `profile` | `dynamic` | — | Saved server profile selected for the connection. |
| `expected` | `dynamic` | — | Required host key fingerprint, empty for normal profile verification. |
| `deadline` | `dynamic` | — | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2563)

<a id="function-function-ui-app-connectionphase-function-connectionphase-request-browser-void-deadline-0-src-ui-app-ml-403265720"></a>
### _connectionPhase

```ml
function _connectionPhase(request, browser = void, deadline = 0)
```

Run one connection phase while monitoring its deadline and browser cancellation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | Connection phase name followed by its transport or login arguments. |
| `browser` | `dynamic` | <code>void</code> | File browser coordinating the connection or transfer. |
| `deadline` | `dynamic` | <code>0</code> | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2472)

<a id="function-function-ui-app-connectionworker-function-connectionworker-request-src-ui-app-ml-1174978710"></a>
### _connectionWorker

```ml
function _connectionWorker(request)
```

Opens a session for a stored profile. Used by "Verbinden" and by the tab context menu ("Selbe Verbindung im neuen Tab"); both take the same path so a duplicate tab cannot bypass host-key verification or the credential handling.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | Connection phase name followed by its transport or login arguments. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2452)

<a id="function-function-ui-app-connectprofile-function-connectprofile-profile-deadline-0-src-ui-app-ml-68640865"></a>
### _connectProfile

```ml
function _connectProfile(profile, deadline = 0)
```

Connect a saved profile and add its terminal session to the desktop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profile` | `dynamic` | — | Saved server profile selected for the connection. |
| `deadline` | `dynamic` | <code>0</code> | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2602)

<a id="function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091"></a>
### _contentRect

```ml
function _contentRect()
```

Content area shared by the profile page and every terminal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L641)

<a id="function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185"></a>
### _databasePath

```ml
function _databasePath()
```

--------------------------------------------------------------------------- Shell ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4317)

<a id="global-global-ui-app-dbpath-dbpath-src-ui-app-ml-265397801"></a>
### _dbPath

```ml
_dbPath
```

Path of the vault database that was opened.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L327)

<a id="function-function-ui-app-ensureaiserver-function-ensureaiserver-src-ui-app-ml-1169655555"></a>
### _ensureAiServer

```ml
function _ensureAiServer()
```

Start the local MCP listener on demand or reuse the running server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3062)

<a id="global-global-ui-app-exportform-exportform-src-ui-app-ml-1450325477"></a>
### _exportForm

```ml
_exportForm
```

Open export format dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L377)

<a id="global-global-ui-app-exportpassform-exportpassform-src-ui-app-ml-1515290849"></a>
### _exportPassForm

```ml
_exportPassForm
```

Open export passphrase dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L379)

<a id="global-global-ui-app-forwardform-forwardform-src-ui-app-ml-399502129"></a>
### _forwardForm

```ml
_forwardForm
```

Active forwarding dialog, cleared when the dialog is dismissed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L369)

<a id="global-global-ui-app-hint-hint-src-ui-app-ml-652743121"></a>
### _hint

```ml
_hint
```

Hint label below the profile table.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L337)

<a id="global-global-ui-app-keyform-keyform-src-ui-app-ml-661231713"></a>
### _keyForm

```ml
_keyForm
```

Open key manager dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L375)

<a id="global-global-ui-app-lastheight-lastheight-src-ui-app-ml-1698356969"></a>
### _lastHeight

```ml
_lastHeight
```

Client height of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L341)

<a id="global-global-ui-app-lastwidth-lastwidth-src-ui-app-ml-2041739183"></a>
### _lastWidth

```ml
_lastWidth
```

Client width of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L339)

<a id="function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355"></a>
### _loadSettings

```ml
function _loadSettings()
```

Reads the stored preferences after unlock. Unknown or out-of-range values fall back to the conservative defaults, so a hand-edited database cannot disable a safety limit.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L457)

<a id="function-function-ui-app-logentry-function-logentry-tab-kind-text-src-ui-app-ml-413072083"></a>
### _logEntry

```ml
function _logEntry(tab, kind, text)
```

Only the two authorized MCP console handlers supply a content entry. Never record raw SSH input, server streams or injected credentials here.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |
| `kind` | `dynamic` | — | Event category used by the session logging policy. |
| `text` | `dynamic` | — | Text to record in the session log. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2301)

<a id="function-function-ui-app-logevent-function-logevent-tab-text-src-ui-app-ml-581167897"></a>
### _logEvent

```ml
function _logEvent(tab, text)
```

Record a session lifecycle event using the tab's current log policy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |
| `text` | `dynamic` | — | Text to record in the session log. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2317)

<a id="function-function-ui-app-loginterruptedtyping-function-loginterruptedtyping-tab-src-ui-app-ml-1623028458"></a>
### _logInterruptedTyping

```ml
function _logInterruptedTyping(tab)
```

Log how many bytes reached the queue before simulated typing was interrupted.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2323)

<a id="function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927"></a>
### _logsDirectory

```ml
function _logsDirectory()
```

--------------------------------------------------------------------------- Encrypted session log ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2256)

<a id="global-global-ui-app-logsettings-logsettings-src-ui-app-ml-1043266865"></a>
### _logSettings

```ml
_logSettings
```

Current console recording, size and retention preferences.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L361)

<a id="global-global-ui-app-logview-logview-src-ui-app-ml-1662744889"></a>
### _logView

```ml
_logView
```

Embedded session log browser, created on demand.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L359)

<a id="function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171"></a>
### _mcpPoll

```ml
function _mcpPoll()
```

Called from the UI pump: drains at most one queued AI request per pass so terminal input and repaints keep their share of the loop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4170)

<a id="function-function-ui-app-mcptabaccess-function-mcptabaccess-tab-writing-src-ui-app-ml-706456412"></a>
### _mcpTabAccess

```ml
function _mcpTabAccess(tab, writing)
```

Check the effective tab permission and whether its client generation is active.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |
| `writing` | `dynamic` | — | True for a console write and false for a read. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3034)

<a id="global-global-ui-app-nameform-nameform-src-ui-app-ml-2137260285"></a>
### _nameForm

```ml
_nameForm
```

Open name dialog for a new, imported or renamed key, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L381)

<a id="global-global-ui-app-nextsessionid-nextsessionid-src-ui-app-ml-976319139"></a>
### _nextSessionId

```ml
_nextSessionId
```

Next session identifier allocated independently of the visible tab index.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L409)

<a id="function-function-ui-app-openauthenticated-function-openauthenticated-profile-expected-browser-void-deadline-0-src-ui-app-ml-514189725"></a>
### _openAuthenticated

```ml
function _openAuthenticated(profile, expected = "", browser = void, deadline = 0)
```

Establish and authenticate a transport for an interactive tab or SFTP browser.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profile` | `dynamic` | — | Saved server profile selected for the connection. |
| `expected` | `dynamic` | <code>&#34;&#34;</code> | Required host key fingerprint, empty for normal profile verification. |
| `browser` | `dynamic` | <code>void</code> | File browser coordinating the connection or transfer. |
| `deadline` | `dynamic` | <code>0</code> | Absolute monotonic request deadline, or zero without a deadline. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2580)

<a id="function-function-ui-app-openlogs-function-openlogs-src-ui-app-ml-1398659091"></a>
### _openLogs

```ml
function _openLogs()
```

Open the encrypted log browser within the main client area.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2263)

<a id="function-function-ui-app-opensftpforbrowser-function-opensftpforbrowser-browser-tab-src-ui-app-ml-295063116"></a>
### _openSftpForBrowser

```ml
function _openSftpForBrowser(browser, tab)
```

Create a separate SFTP connection for the browser bound to the selected tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `browser` | `dynamic` | — | File browser coordinating the connection or transfer. |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2982)

<a id="global-global-ui-app-passwordform-passwordform-src-ui-app-ml-1589373921"></a>
### _passwordForm

```ml
_passwordForm
```

Open master-password dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L385)

<a id="function-function-ui-app-pickaiaction-function-pickaiaction-state-id-src-ui-app-ml-1358726895"></a>
### _pickAiAction

```ml
function _pickAiAction(state, id)
```

Apply the action without ending the modal loop. Close and Escape are handled by the shared dialog code.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Open global or per-tab AI form. |
| `id` | `dynamic` | — | Identifier of the selected button. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3188)

<a id="function-function-ui-app-pollupdate-function-pollupdate-src-ui-app-ml-2024407417"></a>
### _pollUpdate

```ml
function _pollUpdate()
```

Offer the official release page after the background metadata check.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4216)

<a id="function-function-ui-app-profileagentkeys-function-profileagentkeys-src-ui-app-ml-582809821"></a>
### _profileAgentKeys

```ml
function _profileAgentKeys()
```

Load the agent identities offered by the profile editor.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L920)

<a id="global-global-ui-app-profileform-profileform-src-ui-app-ml-1051879809"></a>
### _profileForm

```ml
_profileForm
```

Open profile editor dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L373)

<a id="global-global-ui-app-profilelist-profilelist-src-ui-app-ml-1123672081"></a>
### _profileList

```ml
_profileList
```

Table control shown on the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L335)

<a id="global-global-ui-app-profiles-profiles-src-ui-app-ml-1901306873"></a>
### _profiles

```ml
_profiles
```

Profiles loaded from the vault, in display order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L329)

<a id="function-function-ui-app-pumpdesktop-function-pumpdesktop-src-ui-app-ml-949482675"></a>
### _pumpDesktop

```ml
function _pumpDesktop()
```

Dispatch desktop events and redraw changed tabs, log views and terminal content.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4238)

<a id="function-function-ui-app-reapsftpdial-function-reapsftpdial-src-ui-app-ml-627764035"></a>
### _reapSftpDial

```ml
function _reapSftpDial()
```

Finish cleanup of a cancelled SFTP connection attempt once its worker stops.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1717)

<a id="function-function-ui-app-recoverlogs-function-recoverlogs-directory-days-0-src-ui-app-ml-2071857018"></a>
### _recoverLogs

```ml
function _recoverLogs(directory, days = 0)
```

Complete pending log recovery and apply the configured retention period.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — | Directory containing pending and completed session logs. |
| `days` | `dynamic` | <code>0</code> | Retention period in days, zero to keep all logs. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1750)

<a id="function-function-ui-app-recoverlogworker-function-recoverlogworker-request-src-ui-app-ml-2012788286"></a>
### _recoverLogWorker

```ml
function _recoverLogWorker(request)
```

Resume interrupted log replacements on a background worker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — | Vault, log directory, retention period and recovery progress. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1737)

<a id="function-function-ui-app-refreshaiform-function-refreshaiform-state-src-ui-app-ml-2113328660"></a>
### _refreshAiForm

```ml
function _refreshAiForm(state)
```

Read back the applied settings, including listener failures and resets.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Open global or per-tab AI form. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3152)

<a id="function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799"></a>
### _refreshConnectedClock

```ml
function _refreshConnectedClock()
```

Keeps the duration of the active session ticking. It only touches the status line while the last message was an informational one, so errors and input warnings stay visible.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2238)

<a id="function-function-ui-app-refreshtabaicaption-function-refreshtabaicaption-src-ui-app-ml-1853146711"></a>
### _refreshTabAiCaption

```ml
function _refreshTabAiCaption()
```

Refresh the AI access button for the active terminal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3057)

<a id="function-function-ui-app-revokesudo-function-revokesudo-profileid-src-ui-app-ml-1471384931"></a>
### _revokeSudo

```ml
function _revokeSudo(profileId)
```

Clear pending sudo assistance and remembered approvals in every tab for a profile.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `profileId` | `dynamic` | — | Identifier of the profile whose cached approval must be cleared. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3366)

<a id="function-function-ui-app-run-function-run-path-src-ui-app-ml-2024260914"></a>
### _run

```ml
function _run(path)
```

Run the MiniGui desktop against the selected vault and release resources on exit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the local vault database. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4399)

<a id="global-global-ui-app-sessions-sessions-src-ui-app-ml-489967909"></a>
### _sessions

```ml
_sessions
```

Open terminal tabs; index 0 is the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L331)

<a id="function-function-ui-app-setaimode-function-setaimode-choice-src-ui-app-ml-49508970"></a>
### _setAiMode

```ml
function _setAiMode(choice)
```

Apply the global permission or reset all grants and prompt choices.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `choice` | `dynamic` | — | Global access mode or the revoke action. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3666)

<a id="function-function-ui-app-setconnectionprompt-function-setconnectionprompt-tab-choice-src-ui-app-ml-1518322115"></a>
### _setConnectionPrompt

```ml
function _setConnectionPrompt(tab, choice)
```

Update only the connection policy. Changing access alone never authorizes a waiting client. Changing back to Ask withdraws automatic grants.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | A live tab, or void for the global settings. |
| `choice` | `dynamic` | — | Selected connection policy, ask, auto or inherit. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3239)

<a id="function-function-ui-app-settabmcp-function-settabmcp-tab-choice-src-ui-app-ml-1913324087"></a>
### _setTabMcp

```ml
function _setTabMcp(tab, choice)
```

Apply a per-session permission choice and refresh the listener and tab indicator.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |
| `choice` | `dynamic` | — | Explicit AI permission or the option to inherit the global default. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3103)

<a id="global-global-ui-app-settingsfontface-settingsfontface-src-ui-app-ml-673251241"></a>
### _settingsFontFace

```ml
_settingsFontFace
```

Stored terminal font face for new terminals.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L387)

<a id="global-global-ui-app-settingsfontsize-settingsfontsize-src-ui-app-ml-1614093921"></a>
### _settingsFontSize

```ml
_settingsFontSize
```

Stored terminal font size in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L389)

<a id="global-global-ui-app-settingsform-settingsform-src-ui-app-ml-1836216113"></a>
### _settingsForm

```ml
_settingsForm
```

Open settings dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L383)

<a id="global-global-ui-app-settingstimeoutseconds-settingstimeoutseconds-src-ui-app-ml-290635253"></a>
### _settingsTimeoutSeconds

```ml
_settingsTimeoutSeconds
```

Stored connect timeout for new sessions.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L391)

<a id="global-global-ui-app-shellopen-shellopen-src-ui-app-ml-1107760443"></a>
### _shellOpen

```ml
_shellOpen
```

Whether the desktop can still process events and accept completed operations.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L321)

<a id="function-function-ui-app-showsftpfortab-function-showsftpfortab-tab-src-ui-app-ml-1030739776"></a>
### _showSftpForTab

```ml
function _showSftpForTab(tab)
```

Open the file browser and keep terminal and statistics updates running.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3013)

<a id="function-function-ui-app-showstatistics-function-showstatistics-tab-src-ui-app-ml-1342251660"></a>
### _showStatistics

```ml
function _showStatistics(tab)
```

Display the metrics collected by the selected session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3025)

<a id="function-function-ui-app-showtabmcp-function-showtabmcp-tab-src-ui-app-ml-1313191144"></a>
### _showTabMcp

```ml
function _showTabMcp(tab)
```

Show the AI access choices for one terminal tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3269)

<a id="function-function-ui-app-showtabmenu-function-showtabmenu-tabindex-accessonly-false-src-ui-app-ml-310561260"></a>
### _showTabMenu

```ml
function _showTabMenu(tabIndex, accessOnly = false)
```

Present actions for a valid session tab or just its access controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tabIndex` | `dynamic` | — | Session tab number with the Profiles tab at zero. |
| `accessOnly` | `dynamic` | <code>false</code> | True to open the permission controls directly. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3291)

<a id="global-global-ui-app-statuskind-statuskind-src-ui-app-ml-371032841"></a>
### _statusKind

```ml
_statusKind
```

Severity of the text in the status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L397)

<a id="function-function-ui-app-stopunusedaiserver-function-stopunusedaiserver-src-ui-app-ml-1898674467"></a>
### _stopUnusedAiServer

```ml
function _stopUnusedAiServer()
```

Also called from the main pump after a disconnect or a closed tab. Never tear down the server inside a running console.write or session.close.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3076)

<a id="function-function-ui-app-sudoprofile-function-sudoprofile-tab-src-ui-app-ml-2084898470"></a>
### _sudoProfile

```ml
function _sudoProfile(tab)
```

Resolve the profile still eligible for sudo assistance on this live tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3381)

<a id="global-global-ui-app-surface-surface-src-ui-app-ml-1285525089"></a>
### _surface

```ml
_surface
```

MiniGui drawing surface for the main desktop window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L319)

<a id="function-function-ui-app-tabaicaption-function-tabaicaption-tab-src-ui-app-ml-1772728710"></a>
### _tabAiCaption

```ml
function _tabAiCaption(tab)
```

Build the localized caption for the effective AI access level.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3052)

<a id="function-function-ui-app-tabmode-function-tabmode-tab-src-ui-app-ml-1332345842"></a>
### _tabMode

```ml
function _tabMode(tab)
```

Resolve the tab's explicit AI choice against the global default.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tab` | `dynamic` | — | Terminal tab whose session and permissions are in scope. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L3044)

<a id="function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851"></a>
### _tabStates

```ml
function _tabStates()
```

One lamp state per tab: the profile tab has none, a live session is green and an ended one is red.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2025)

<a id="function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499"></a>
### _tabTitles

```ml
function _tabTitles()
```

--------------------------------------------------------------------------- Tabs and pages ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2014)

<a id="global-global-ui-app-typingmode-typingmode-src-ui-app-ml-1278775773"></a>
### _typingMode

```ml
_typingMode
```

True when AI input is typed character by character so it can be watched.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L393)

<a id="global-global-ui-app-typingseed-typingseed-src-ui-app-ml-815305013"></a>
### _typingSeed

```ml
_typingSeed
```

Linear generator state for the pause between two typed characters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L395)

<a id="global-global-ui-app-updateprompted-updateprompted-src-ui-app-ml-1446136513"></a>
### _updatePrompted

```ml
_updatePrompted
```

True once the offer dialog for an available update was shown this run.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L415)

<a id="global-global-ui-app-vault-vault-src-ui-app-ml-373252335"></a>
### _vault

```ml
_vault
```

Unlocked vault handle, void while the vault is locked.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L325)

<a id="function-function-ui-app-waitworker-function-waitworker-worker-pumpterminals-browser-void-request-void-progress-void-src-ui-app-ml-950315123"></a>
### _waitWorker

```ml
function _waitWorker(worker, pumpTerminals, browser = void, request = void, progress = void)
```

Wait for a worker while processing desktop events, cancellation and progress updates.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `worker` | `dynamic` | — | Background thread whose result is awaited. |
| `pumpTerminals` | `dynamic` | — | Whether to service terminal output during the wait. |
| `browser` | `dynamic` | <code>void</code> | Optional SFTP browser whose cancellation requests should be monitored. |
| `request` | `dynamic` | <code>void</code> | Optional setup request carrying cancellation information. |
| `progress` | `dynamic` | <code>void</code> | Optional log recovery counters to display. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1678)

<a id="global-global-ui-app-win-win-src-ui-app-ml-1280105147"></a>
### _win

```ml
_win
```

Handle of the main window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L317)

- [ui.app.AiAccessForm](Type-ui-app-aiaccessform-1400869834.md) — struct
- [ui.app.Authenticated](Type-ui-app-authenticated-2058994079.md) — struct
<a id="constant-constant-ui-app-cmd-mcp-inherit-const-cmd-mcp-inherit-1009-src-ui-app-ml-1701739510"></a>
### CMD_MCP_INHERIT

```ml
const CMD_MCP_INHERIT = 1009
```

Tab command restoring the global AI permission default.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L106)

<a id="constant-constant-ui-app-cmd-mcp-none-const-cmd-mcp-none-1006-src-ui-app-ml-632485065"></a>
### CMD_MCP_NONE

```ml
const CMD_MCP_NONE = 1006
```

Tab command denying AI access on this session.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L100)

<a id="constant-constant-ui-app-cmd-mcp-read-const-cmd-mcp-read-1007-src-ui-app-ml-2063858794"></a>
### CMD_MCP_READ

```ml
const CMD_MCP_READ = 1007
```

Tab command granting read-only console access.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L102)

<a id="constant-constant-ui-app-cmd-mcp-write-const-cmd-mcp-write-1008-src-ui-app-ml-233110981"></a>
### CMD_MCP_WRITE

```ml
const CMD_MCP_WRITE = 1008
```

Tab command granting console reads and writes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L104)

<a id="constant-constant-ui-app-cmd-sftp-const-cmd-sftp-1005-src-ui-app-ml-228144000"></a>
### CMD_SFTP

```ml
const CMD_SFTP = 1005
```

Tab command that opens the SFTP browser.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L98)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1082)

<a id="function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205"></a>
### refreshProfiles

```ml
function refreshProfiles()
```

--------------------------------------------------------------------------- Profiles ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L810)

<a id="function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670"></a>
### run

```ml
function run(args)
```

Starts the GUI, opens the vault and runs the message loop until the window closes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line arguments. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L4376)

- [ui.app.SettingsForm](Type-ui-app-settingsform-1686874539.md) — struct
<a id="function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931"></a>
### syncClientSize

```ml
function syncClientSize()
```

Keep the hosted controls and terminal viewport aligned to the surface.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L733)

- [ui.app.Tab](Type-ui-app-tab-1379355963.md) — struct
<a id="constant-constant-ui-app-tab-ai-button-w-const-tab-ai-button-w-240-src-ui-app-ml-4626290"></a>
### TAB_AI_BUTTON_W

```ml
const TAB_AI_BUTTON_W = 240
```

Width reserved for the tab's localized AI permission label.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L74)
