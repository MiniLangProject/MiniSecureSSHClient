# `src/ui/app.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.app`](Package-ui-app-334587706.md)

Reachable from entry: **yes**

## Imports

- `app/channel.ml` as `appsession` → [src/app/channel.ml](File-src-app-channel-ml-397047760.md)
- `app/probe.ml` as `probe` → [src/app/probe.ml](File-src-app-probe-ml-909885535.md)
- `app/sudopolicy.ml` as `sudo` → [src/app/sudopolicy.ml](File-src-app-sudopolicy-ml-284352244.md)
- `log/sessionlog.ml` as `sessionlog` → [src/log/sessionlog.ml](File-src-log-sessionlog-ml-149548410.md)
- `mcp/pipe.ml` as `mcpPipe` → [src/mcp/pipe.ml](File-src-mcp-pipe-ml-981777458.md)
- `mcp/protocol.ml` as `mcp` → [src/mcp/protocol.ml](File-src-mcp-protocol-ml-2110800522.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ssh/auth.ml` as `auth` → [src/ssh/auth.ml](File-src-ssh-auth-ml-540181426.md)
- `ssh/clientkey.ml` as `clientkey` → [src/ssh/clientkey.ml](File-src-ssh-clientkey-ml-881228504.md)
- `ssh/session.ml` as `sshsess` → [src/ssh/session.ml](File-src-ssh-session-ml-550306554.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/fs.ml` — external dependency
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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L253)

<a id="global-global-ui-app-aimode-aimode-src-ui-app-ml-1836627689"></a>
### _aiMode

```ml
_aiMode
```

AI permission mode: "ask-always", "allow-read" (default) or "allow-all". The mode is deliberately session-scoped so a restart starts conservative.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L300)

<a id="function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149"></a>
### _aiModeText

```ml
function _aiModeText()
```

--------------------------------------------------------------------------- MCP tool layer (AI bridge) --------------------------------------------------------------------------- The AI never talks to the vault directly. A thin stdio bridge process relays JSON-RPC over the local named pipe; this dispatcher runs on the UI thread, so every AI action is visible in the tab and written to the session log. The tool catalogue in mcp.protocol is a fixed allowlist without secret getters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2452)

<a id="global-global-ui-app-aiserver-aiserver-src-ui-app-ml-1608011741"></a>
### _aiServer

```ml
_aiServer
```

MCP pipe server, void while AI access is not started.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L302)

<a id="global-global-ui-app-app-app-src-ui-app-ml-608757193"></a>
### _app

```ml
_app
```

UI state. The shell is single threaded; the SSH reader threads only touch the session queues in app.channel.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L239)

<a id="global-global-ui-app-bai-bai-src-ui-app-ml-733068375"></a>
### _bAi

```ml
_bAi
```

Toolbar button that cycles the AI permission mode.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L273)

<a id="global-global-ui-app-bconnect-bconnect-src-ui-app-ml-1460173725"></a>
### _bConnect

```ml
_bConnect
```

Toolbar button that connects the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L263)

<a id="global-global-ui-app-bdelete-bdelete-src-ui-app-ml-658210949"></a>
### _bDelete

```ml
_bDelete
```

Toolbar button that deletes the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L269)

<a id="global-global-ui-app-bedit-bedit-src-ui-app-ml-1920315423"></a>
### _bEdit

```ml
_bEdit
```

Toolbar button that edits the selected profile.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L267)

<a id="global-global-ui-app-bkeys-bkeys-src-ui-app-ml-1218951515"></a>
### _bKeys

```ml
_bKeys
```

Toolbar button that opens the key manager.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L271)

<a id="global-global-ui-app-bnew-bnew-src-ui-app-ml-623907525"></a>
### _bNew

```ml
_bNew
```

Toolbar button that opens the new-profile dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L265)

<a id="global-global-ui-app-bsettings-bsettings-src-ui-app-ml-446344657"></a>
### _bSettings

```ml
_bSettings
```

Toolbar button that switches to the settings page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L275)

<a id="global-global-ui-app-chrome-chrome-src-ui-app-ml-1463881341"></a>
### _chrome

```ml
_chrome
```

Chrome control that paints the header, tabs and status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L243)

<a id="function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211"></a>
### _clientWidth

```ml
function _clientWidth()
```

--------------------------------------------------------------------------- Layout ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L497)

<a id="global-global-ui-app-clocktick-clocktick-src-ui-app-ml-1443974241"></a>
### _clockTick

```ml
_clockTick
```

Minute counter that triggers tab strip repaints.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L297)

<a id="function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091"></a>
### _contentRect

```ml
function _contentRect()
```

Content area shared by the profile page and every terminal.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L509)

<a id="function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185"></a>
### _databasePath

```ml
function _databasePath()
```

--------------------------------------------------------------------------- Shell ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2909)

<a id="global-global-ui-app-dbpath-dbpath-src-ui-app-ml-265397801"></a>
### _dbPath

```ml
_dbPath
```

Path of the vault database that was opened.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L247)

<a id="global-global-ui-app-hint-hint-src-ui-app-ml-652743121"></a>
### _hint

```ml
_hint
```

Hint label below the profile table.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L257)

<a id="global-global-ui-app-keyform-keyform-src-ui-app-ml-661231713"></a>
### _keyForm

```ml
_keyForm
```

Open key manager dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L279)

<a id="global-global-ui-app-lastheight-lastheight-src-ui-app-ml-1698356969"></a>
### _lastHeight

```ml
_lastHeight
```

Client height of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L261)

<a id="global-global-ui-app-lastwidth-lastwidth-src-ui-app-ml-2041739183"></a>
### _lastWidth

```ml
_lastWidth
```

Client width of the last layout pass.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L259)

<a id="function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355"></a>
### _loadSettings

```ml
function _loadSettings()
```

Reads the stored preferences after unlock. Unknown or out-of-range values fall back to the conservative defaults, so a hand-edited database cannot disable a safety limit.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L342)

<a id="function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927"></a>
### _logsDirectory

```ml
function _logsDirectory()
```

--------------------------------------------------------------------------- Encrypted session log ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1589)

<a id="function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171"></a>
### _mcpPoll

```ml
function _mcpPoll()
```

Called from the UI pump: drains at most one queued AI request per pass so terminal input and repaints keep their share of the loop.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2878)

<a id="global-global-ui-app-passwordform-passwordform-src-ui-app-ml-1589373921"></a>
### _passwordForm

```ml
_passwordForm
```

Open master-password dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L283)

<a id="global-global-ui-app-profileform-profileform-src-ui-app-ml-1051879809"></a>
### _profileForm

```ml
_profileForm
```

Open profile editor dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L277)

<a id="global-global-ui-app-profilelist-profilelist-src-ui-app-ml-1123672081"></a>
### _profileList

```ml
_profileList
```

Table control shown on the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L255)

<a id="global-global-ui-app-profiles-profiles-src-ui-app-ml-1901306873"></a>
### _profiles

```ml
_profiles
```

Profiles loaded from the vault, in display order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L249)

<a id="function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799"></a>
### _refreshConnectedClock

```ml
function _refreshConnectedClock()
```

Keeps the duration of the active session ticking. It only touches the status line while the last message was an informational one, so errors and input warnings stay visible.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1571)

<a id="global-global-ui-app-sessions-sessions-src-ui-app-ml-489967909"></a>
### _sessions

```ml
_sessions
```

Open terminal tabs; index 0 is the profile page.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L251)

<a id="global-global-ui-app-settingsfontface-settingsfontface-src-ui-app-ml-673251241"></a>
### _settingsFontFace

```ml
_settingsFontFace
```

Stored terminal font face for new terminals.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L285)

<a id="global-global-ui-app-settingsfontsize-settingsfontsize-src-ui-app-ml-1614093921"></a>
### _settingsFontSize

```ml
_settingsFontSize
```

Stored terminal font size in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L287)

<a id="global-global-ui-app-settingsform-settingsform-src-ui-app-ml-1836216113"></a>
### _settingsForm

```ml
_settingsForm
```

Open settings dialog, void when closed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L281)

<a id="global-global-ui-app-settingstimeoutseconds-settingstimeoutseconds-src-ui-app-ml-290635253"></a>
### _settingsTimeoutSeconds

```ml
_settingsTimeoutSeconds
```

Stored connect timeout for new sessions.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L289)

<a id="global-global-ui-app-statuskind-statuskind-src-ui-app-ml-371032841"></a>
### _statusKind

```ml
_statusKind
```

Severity of the text in the status line.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L295)

<a id="function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851"></a>
### _tabStates

```ml
function _tabStates()
```

One lamp state per tab: the profile tab has none, a live session is green and an ended one is red.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1423)

<a id="function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499"></a>
### _tabTitles

```ml
function _tabTitles()
```

--------------------------------------------------------------------------- Tabs and pages ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L1412)

<a id="global-global-ui-app-typingmode-typingmode-src-ui-app-ml-1278775773"></a>
### _typingMode

```ml
_typingMode
```

True when AI input is typed character by character so it can be watched.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L291)

<a id="global-global-ui-app-typingseed-typingseed-src-ui-app-ml-815305013"></a>
### _typingSeed

```ml
_typingSeed
```

Linear generator state for the pause between two typed characters.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L293)

<a id="global-global-ui-app-vault-vault-src-ui-app-ml-373252335"></a>
### _vault

```ml
_vault
```

Unlocked vault handle, void while the vault is locked.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L245)

<a id="global-global-ui-app-win-win-src-ui-app-ml-1280105147"></a>
### _win

```ml
_win
```

Handle of the main window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L241)

- [ui.app.KeyForm](Type-ui-app-keyform-1464091737.md) — struct
- [ui.app.PasswordForm](Type-ui-app-passwordform-1392605423.md) — struct
- [ui.app.ProfileForm](Type-ui-app-profileform-209000371.md) — struct
<a id="function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537"></a>
### refreshKeys

```ml
function refreshKeys()
```

--------------------------------------------------------------------------- Key manager ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L920)

<a id="function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205"></a>
### refreshProfiles

```ml
function refreshProfiles()
```

--------------------------------------------------------------------------- Profiles ---------------------------------------------------------------------------


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L653)

<a id="function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670"></a>
### run

```ml
function run(args)
```

Starts the GUI, opens the vault and runs the message loop until the window closes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line arguments. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L2960)

- [ui.app.SettingsForm](Type-ui-app-settingsform-1686874539.md) — struct
<a id="function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931"></a>
### syncClientSize

```ml
function syncClientSize()
```

MiniGui does not pump WM_SIZE into bound handlers on the Win32 backend, so the shell watches the client size itself and reflows on maximize, restore or a dragged window edge.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/app.ml#L574)

- [ui.app.Tab](Type-ui-app-tab-1379355963.md) — struct
