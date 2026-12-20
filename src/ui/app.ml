/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// MiniSecureSSHClient desktop shell: unlock, profile management, session tabs
// and the native terminal. All network progress is pumped on the GUI thread
// from a background reader, so typing and output stay in one visible place.
package ui.app

import MiniGuiLib.minigui as MiniGui
import std.bytes as b
import std.crypto as crypto
import std.ds.hashmap as hm
import std.fs as fs
import std.json as json
import std.process as proc
import std.string as str
import std.time as time
import vault.vault as vault
import storage.profiles as profiles
import storage.hostkeys as hostkeys
import storage.keys as keystore
import ssh.transport as transport
import ssh.auth as auth
import ssh.session as sshsess
import ssh.clientkey as clientkey
import app.channel as appsession
import app.probe as probe
import app.sudopolicy as sudo
import app.update as update
import app.version as version
import log.sessionlog as sessionlog
import mcp.pipe as mcpPipe
import mcp.protocol as mcp
import ui.terminal as terminal
import ui.table as table
import ui.chrome as chrome
import ui.button as button
import ui.prompt as prompt
import ui.unlock as unlock
import ui.form as darkform

// @internal
const EM_SETPASSWORDCHAR = 0x00CC
// @internal
const MARGIN = 18
// @internal
const TOOLBAR_H = 36
// @internal
const TOOLBAR_GAP = 8
// @internal
const HINT_H = 22
// @internal
const TAB_PROFILE = 0
// Shortest pause in milliseconds between two characters of AI input.
// @internal
const TYPING_MIN_MS = 25
// Longest pause in milliseconds between two characters of AI input.
// @internal
const TYPING_MAX_MS = 85
// Extra pause in milliseconds after a carriage return or line feed.
// @internal
const TYPING_ENTER_MS = 220

// @internal
extern function SendMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
// @internal
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool
// @internal
extern function CreatePopupMenu() from "user32.dll" returns ptr
// @internal
extern function AppendMenuW(menu as ptr, flags as u32, id as u32, text as wstr) from "user32.dll" returns bool
// @internal
extern function DestroyMenu(menu as ptr) from "user32.dll" returns bool
// @internal
extern function TrackPopupMenu(menu as ptr, flags as u32, x as int, y as int, reserved as int, owner as ptr, rect as ptr) from "user32.dll" returns int
// @internal
extern function GetCursorPos(point as bytes) from "user32.dll" returns bool
// @internal
extern function SetForegroundWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function PostMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns bool

// @internal
const MF_STRING = 0
// @internal
const MF_SEPARATOR = 0x800
// @internal
const TPM_RIGHTBUTTON = 2
// @internal
const TPM_RETURNCMD = 0x100
// @internal
const WM_NULL = 0
// Closing the shell window ends the pump loop and the cleanup path.
// @internal
const WM_CLOSE = 0x0010
// @internal
const CMD_DUPLICATE = 1001
// @internal
const CMD_DISCONNECT = 1002
// @internal
const CMD_CLOSE_TAB = 1003
// @internal
const CMD_RECONNECT = 1004

// One tab: title, session, terminal control, log handle and pending input.
struct Tab
  // Tab caption: the profile name, plus " (getrennt)" after a disconnect.
  title,
  // Handle of the SSH application session; void after the session ends.
  sess,
  // Handle of the embedded terminal widget that renders the output.
  term,
  // True once the session ended or the user closed the tab.
  closed,
  // One-based position of the tab in the tab strip and session list.
  index,
  // Handle of the encrypted session log; void when logging is off.
  log,
  // Full path of the .mslog file that backs the session log.
  logPath,
  // Typed input text still waiting to be written to the session log.
  pendingIn,
  // Decoded remote output still waiting to be written to the session log.
  pendingOut,
  // Earliest time in unix ms for the next automatic log flush.
  pendingAt,
  // Database id of the profile this session was opened from.
  profileId,
  // Unix time in ms when the shell request succeeded; 0 before that.
  connectedAt,
  // "user@host:port" text shown in the status line while connected.
  summary,
  // Characters of the line being typed, kept until Enter arrives.
  pendingCommand,
  // Deadline in unix ms for an armed sudo prompt; 0 when not armed.
  sudoExpectAt,
  // sudo command whose password prompt is expected.
  sudoExpectCommand,
  // Who typed the sudo line: "user" or "ai".
  sudoExpectOrigin,
  // Cursor row of the last handled sudo prompt; -1 when none was seen.
  sudoSeenRow,
  // Prompt text of the last handled sudo prompt; "" when none was seen.
  sudoSeenText,
  // End in unix ms of the approval window for inserting sudo passwords.
  sudoAllowedUntil,
  // Time in unix ms when the queued sudo password may be typed.
  sudoSendAt,
  // sudo command the queued password belongs to.
  sudoSendCommand,
  // Deadline in unix ms to refine the OS badge from the MOTD; 0 disables it.
  osDeadline
end struct

// Controls of the profile editor dialog.
struct ProfileForm
  // Handle of the dark form dialog that owns the controls.
  form,
  // Text field for the profile name.
  nameEdit,
  // Text field for the server host name or address.
  hostEdit,
  // Text field for the TCP port, parsed when the form is submitted.
  portEdit,
  // Text field for the login user name.
  userEdit,
  // Masked field for the optional password fallback; empty keeps it.
  secretEdit,
  // Combo box choosing "Passwort" (0) or "SSH-Schlüssel" (1).
  authBox,
  // Combo box listing "(kein Schlüssel)" and the stored keys.
  keyBox,
  // Stored key ids, aligned with the entries of keyBox; 0 means none.
  keyIds,
  // Combo box choosing the sudo delegation mode.
  sudoModeBox,
  // Combo box choosing how long a sudo approval is reused.
  sudoWindowBox,
  // Text field with the comma-separated sudo commands allowed for the AI.
  allowlistEdit,
  // Label index used for the inline error message.
  errorIndex,
  // Id of the edited profile, or -1 while creating a new one.
  profileId
end struct

// Controls of the key manager dialog.
struct KeyForm
  // Handle of the key manager dialog that owns the controls.
  form,
  // List box showing the stored keys as label plus key type.
  list,
  // Key records currently listed, index-aligned with the list box rows.
  items,
  // Label index used for status and error text.
  statusIndex
end struct

// Controls of the settings dialog, including the host-key list.
struct SettingsForm
  // Handle of the settings dialog that owns the controls.
  form,
  // Combo box choosing the terminal font face.
  faceBox,
  // Combo box choosing the terminal font size in points.
  sizeBox,
  // Combo box choosing the SSH connect timeout in seconds.
  timeoutBox,
  // Combo box switching the typing mode for AI input (Off/On).
  typingBox,
  // List box of known host keys with key type and fingerprint.
  hostList,
  // Host-key records shown in hostList, in the same index order.
  hostKeys,
  // Label index used for the settings error text.
  errorIndex
end struct

// Controls of the master-password change dialog.
struct PasswordForm
  // Handle of the master-password dialog that owns the controls.
  form,
  // Masked field for the current master password.
  currentEdit,
  // Masked field for the new master password.
  newEdit,
  // Masked field repeating the new master password.
  repeatEdit,
  // Label index used for the password error text.
  errorIndex
end struct

// UI state. The shell is single threaded; the SSH reader threads only touch
// the session queues in app.channel.
_app = void
// Handle of the main window.
_win = void
// Chrome control that paints the header, tabs and status line.
_chrome = void
// Unlocked vault handle, void while the vault is locked.
_vault = void
// Path of the vault database that was opened.
_dbPath = ""
// Profiles loaded from the vault, in display order.
_profiles = []
// Open terminal tabs; index 0 is the profile page.
_sessions = []
// Index of the active tab, -1 before the window is built.
_active = -1
// Table control shown on the profile page.
_profileList = void
// Hint label below the profile table.
_hint = void
// Client width of the last layout pass.
_lastWidth = 0
// Client height of the last layout pass.
_lastHeight = 0
// Toolbar button that connects the selected profile.
_bConnect = void
// Toolbar button that opens the new-profile dialog.
_bNew = void
// Toolbar button that edits the selected profile.
_bEdit = void
// Toolbar button that deletes the selected profile.
_bDelete = void
// Toolbar button that opens the key manager.
_bKeys = void
// Toolbar button that cycles the AI permission mode.
_bAi = void
// Toolbar button that switches to the settings page.
_bSettings = void
// Open profile editor dialog, void when closed.
_profileForm = void
// Open key manager dialog, void when closed.
_keyForm = void
// Open settings dialog, void when closed.
_settingsForm = void
// Open master-password dialog, void when closed.
_passwordForm = void
// Stored terminal font face for new terminals.
_settingsFontFace = "Consolas"
// Stored terminal font size in pixels.
_settingsFontSize = 16
// Stored connect timeout for new sessions.
_settingsTimeoutSeconds = 15
// True when AI input is typed character by character so it can be watched.
_typingMode = false
// Linear generator state for the pause between two typed characters.
_typingSeed = 1
// Severity of the text in the status line.
_statusKind = "idle"
// Minute counter that triggers tab strip repaints.
_clockTick = 0
// AI permission mode: "ask-always", "allow-read" (default) or "allow-all".
// The mode is deliberately session-scoped so a restart starts conservative.
_aiMode = "allow-read"
// MCP pipe server, void while AI access is not started.
_aiServer = void
// True once the offer dialog for an available update was shown this run.
_updatePrompted = false
// True once the download finished and the install question was shown.
_updateInstallPrompted = false

// @internal
function _error(code, message)
  return error(code, message)
end function

// @internal
function _setStatus(text, kind = "idle")
  global _chrome
  global _statusKind
  _statusKind = kind
  if _chrome is void then return 0 end if
  chrome.setStatus(_chrome, kind, text)
  return 0
end function

// ---------------------------------------------------------------------------
// Preferences
// ---------------------------------------------------------------------------

// @internal
function _settingText(key, fallback)
  global _vault
  text = try(vault.getSetting(_vault, key, fallback))
  if typeof(text) != "string" or text == "" then return fallback end if
  return text
end function

// @internal
function _settingInt(key, fallback, low, high)
  text = _settingText(key, "" + fallback)
  value = toNumber(text)
  if typeof(value) != "int" or value < low or value > high then return fallback end if
  return value
end function

// Reads the stored preferences after unlock. Unknown or out-of-range values fall
// back to the conservative defaults, so a hand-edited database cannot disable a
// safety limit.
function _loadSettings()
  global _settingsFontFace
  global _settingsFontSize
  global _settingsTimeoutSeconds
  global _typingMode
  face = _settingText("ui.terminal.font", "Consolas")
  if face != "Consolas" and face != "Courier New" then face = "Consolas" end if
  _settingsFontFace = face
  _settingsFontSize = _settingInt("ui.terminal.size", 16, 11, 22)
  _settingsTimeoutSeconds = _settingInt("ssh.connect.timeout", 15, 5, 120)
  _typingMode = _settingText("ui.typing.mode", "off") == "on"
  return 0
end function

// @internal
function _applyTerminalFonts()
  global _sessions
  global _settingsFontFace
  global _settingsFontSize
  for each tab in _sessions
    if typeof(tab.term) == "struct" then
      terminal.setFont(tab.term, _settingsFontFace, _settingsFontSize)
    end if
  end for
  return 0
end function

// @internal
function _fontFaces()
  return ["Consolas", "Courier New"]
end function

// @internal
function _fontSizes()
  return [11, 12, 13, 14, 15, 16, 18, 20, 22]
end function

// @internal
function _timeoutValues()
  return [10, 15, 20, 30, 45, 60, 120]
end function

// @internal
function _indexOfText(values, value)
  i = 0
  while i < len(values)
    if values[i] == value then return i end if
    i = i + 1
  end while
  return 0
end function

// @internal
function _indexOfInt(values, value)
  i = 0
  while i < len(values)
    if values[i] == value then return i end if
    i = i + 1
  end while
  return 0
end function

// @internal
function _sizeLabels()
  sizes = _fontSizes()
  labels = []
  for each size in sizes
    labels = labels + ["" + size + " px"]
  end for
  return labels
end function

// @internal
function _timeoutLabels()
  values = _timeoutValues()
  labels = []
  for each value in values
    labels = labels + ["" + value + " Sekunden"]
  end for
  return labels
end function

// @internal
function _typingLabels()
  return ["Aus", "An"]
end function

// @internal
function parsePort(text)
  raw = bytes(str.trim(text))
  if len(raw) == 0 then return -1 end if
  value = 0
  for each ch in raw
    if ch < 48 or ch > 57 then return -1 end if
    value = value * 10 + (ch - 48)
  end for
  if value < 1 or value > 65535 then return -1 end if
  return value
end function

// @internal
function _profileAtIndex(index)
  global _profiles
  if index < 0 or index >= len(_profiles) then return void end if
  return _profiles[index]
end function

// @internal
function _textOrEmpty(value)
  if typeof(value) == "string" then return value end if
  return ""
end function

// Unix milliseconds as local "TT.MM.JJJJ HH:MM". The stored value is UTC; the
// current local offset is applied so the column matches the user's clock.
// @internal
function _lastConnected(ms)
  if typeof(ms) != "int" or ms <= 0 then return "—" end if
  utcNow = time.datetime.nowUtc()
  localNow = time.datetime.nowLocal()
  offset = 0
  if typeof(utcNow) == "struct" and typeof(localNow) == "struct" then
    offset = time.datetime.toUnixMillis(localNow) - time.datetime.toUnixMillis(utcNow)
  end if
  stamp = time.datetime.fromUnixMillis(ms + offset)
  if typeof(stamp) != "struct" then return "—" end if
  date = stamp.date
  clock = stamp.time
  return _pad2(date.day) + "." + _pad2(date.month) + "." + date.year + " " + _pad2(clock.hour) + ":" + _pad2(clock.minute)
end function

// @internal
function _profileRows()
  global _profiles
  rows = []
  for each profile in _profiles
    osId = _textOrEmpty(profile.osId)
    osName = _textOrEmpty(profile.osName)
    fingerprint = _textOrEmpty(profile.hostFingerprint)
    rows = rows + [[profile.name, profile.username + "@" + profile.host + ":" + profile.port, _lastConnected(profile.lastConnectedAt), osId, osName, fingerprint]]
  end for
  return rows
end function

// @internal
function _selectedProfile()
  global _profileList
  if _profileList is void then return void end if
  return _profileAtIndex(table.selected(_profileList))
end function

// ---------------------------------------------------------------------------
// Layout
// ---------------------------------------------------------------------------

function _clientWidth()
  global _win
  return MiniGui.Window.getClientWidth(_win)
end function

// @internal
function _clientHeight()
  global _win
  return MiniGui.Window.getClientHeight(_win)
end function

// Content area shared by the profile page and every terminal.
function _contentRect()
  global _chrome
  left = MARGIN
  top = chrome.headerHeight(_chrome) + 14
  width = _clientWidth() - 2 * MARGIN
  height = _clientHeight() - chrome.statusHeight(_chrome) - 12 - top
  if width < 80 then width = 80 end if
  if height < 80 then height = 80 end if
  return [left, top, width, height]
end function

// @internal
function layoutShell()
  global _chrome
  global _profileList
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bSettings
  global _sessions
  if _chrome is void then return 0 end if
  cw = _clientWidth()
  chh = _clientHeight()
  chrome.move(_chrome, 0, 0, cw, chh)

  rect = _contentRect()
  left = rect[0]
  top = rect[1]
  width = rect[2]
  right = left + width

  button.move(_bConnect, left, top, 132, TOOLBAR_H)
  button.move(_bNew, left + 140, top, 142, TOOLBAR_H)
  button.move(_bEdit, left + 290, top, 128, TOOLBAR_H)
  button.move(_bDelete, left + 426, top, 116, TOOLBAR_H)
  button.move(_bKeys, right - 164, top, 164, TOOLBAR_H)
  button.move(_bAi, right - 324, top, 152, TOOLBAR_H)
  button.move(_bSettings, right - 484, top, 152, TOOLBAR_H)

  listTop = top + TOOLBAR_H + 14
  listHeight = rect[3] - TOOLBAR_H - 14 - HINT_H - 8
  if listHeight < 60 then listHeight = 60 end if
  table.move(_profileList, left, listTop, width, listHeight)
  MiniGui.Control.setBounds(_hint, left, listTop + listHeight + 8, width, HINT_H)

  for each tab in _sessions
    if typeof(tab.term) == "struct" then
      terminal.move(tab.term, left, top, width, rect[3])
    end if
  end for
  return 0
end function

// @internal
function onWindowResized(ui, event)
  layoutShell()
  return 0
end function

// MiniGui does not pump WM_SIZE into bound handlers on the Win32 backend, so the
// shell watches the client size itself and reflows on maximize, restore or a
// dragged window edge.
function syncClientSize()
  global _lastWidth
  global _lastHeight
  width = _clientWidth()
  height = _clientHeight()
  if width == _lastWidth and height == _lastHeight then return 0 end if
  _lastWidth = width
  _lastHeight = height
  layoutShell()
  return 0
end function

// ---------------------------------------------------------------------------
// Unlock
// ---------------------------------------------------------------------------

// Dark unlock flow. The shell is already painted when this runs, so the user
// sees the application and the modal window instead of a bare system dialog.
// Returns true once the vault is open.
// @internal
function _showUnlock(app)
  global _vault
  global _win
  owner = 0
  if _win is not void then owner = _win.handle end if
  mode = "unlock"
  title = "MiniSecureSSHClient entsperren"
  hint = "Hauptpasswort eingeben"
  okText = "Entsperren"
  errorText = ""
  while true
    answer = try(unlock.ask(app, owner, mode == "create", title, hint, errorText, okText))
    if typeof(answer) == "error" then
      _setStatus("Entsperren fehlgeschlagen: " + answer.message, "error")
      return false
    end if
    if not answer[0] then return false end if
    first = answer[1]
    second = answer[2]
    if mode == "create" then
      if len(first) < 8 then
        errorText = "Das Hauptpasswort braucht mindestens 8 Zeichen."
        continue
      end if
      if first != second then
        errorText = "Die beiden Passwörter stimmen nicht überein."
        continue
      end if
      created = try(vault.create(_dbPath, first))
      if typeof(created) == "error" then
        errorText = created.message
        continue
      end if
      _vault = created
      return true
    end if
    opened = try(vault.unlock(_dbPath, first))
    if typeof(opened) == "error" then
      if opened.code == 4202 then
        mode = "create"
        title = "Neuen Tresor anlegen"
        hint = "Hauptpasswort festlegen (mindestens 8 Zeichen)"
        okText = "Anlegen"
        errorText = ""
        continue
      end if
      errorText = "Entsperren fehlgeschlagen: " + opened.message
      continue
    end if
    _vault = opened
    return true
  end while
  return false
end function

// ---------------------------------------------------------------------------
// Profiles
// ---------------------------------------------------------------------------

function refreshProfiles()
  global _profiles
  global _profileList
  if _profileList is void then return 0 end if
  if _vault is void then return 0 end if
  listed = try(profiles.list(_vault))
  if typeof(listed) == "error" then
    // A side-effect refresh must not raise into the window loop: report the
    // problem in the status bar and keep the shell alive.
    _setStatus("Profile konnten nicht geladen werden: " + listed.message, "error")
    return 0
  end if
  _profiles = listed
  table.setRows(_profileList, _profileRows())
  return 0
end function

// @internal
function onProfileSelected(ui, event)
  return 0
end function

// @internal
function _readProfileForm(form)
  name = str.trim(darkform.text(form.nameEdit))
  host = str.trim(darkform.text(form.hostEdit))
  port = parsePort(darkform.text(form.portEdit))
  user = str.trim(darkform.text(form.userEdit))
  secret = darkform.text(form.secretEdit)
  modeIndex = darkform.comboIndex(form.sudoModeBox)
  if modeIndex < 0 then modeIndex = 0 end if
  mode = sudo.modeFromIndex(modeIndex)
  windowIndex = darkform.comboIndex(form.sudoWindowBox)
  if windowIndex < 0 then windowIndex = 0 end if
  windowSeconds = sudo.windowSeconds(windowIndex)
  allowlist = str.trim(darkform.text(form.allowlistEdit))
  authIndex = darkform.comboIndex(form.authBox)
  if authIndex < 0 then authIndex = 0 end if
  authMethod = "password"
  if authIndex == 1 then authMethod = "publickey" end if
  keyIndex = darkform.comboIndex(form.keyBox)
  if keyIndex < 0 then keyIndex = 0 end if
  keyId = void
  if keyIndex > 0 and keyIndex < len(form.keyIds) then keyId = form.keyIds[keyIndex] end if
  if name == "" then return _error(4801, "Bitte einen Namen angeben.") end if
  if host == "" then return _error(4802, "Bitte einen Host angeben.") end if
  if port < 0 then return _error(4803, "Der Port muss zwischen 1 und 65535 liegen.") end if
  if user == "" then return _error(4804, "Bitte einen Benutzernamen angeben.") end if
  if authMethod == "publickey" and keyId is void then return _error(4805, "Bitte einen SSH-Schlüssel auswählen.") end if
  return [name, host, port, user, secret, mode, windowSeconds, allowlist, authMethod, keyId]
end function

// @internal
function _profileError(form, message)
  darkform.setLabel(form.form, form.errorIndex, message)
  return 0
end function

// Runs when the profile form is submitted (Enter or "Speichern"). Returning
// "ok" closes the form; "" keeps it open so the inline error stays visible.
// @internal
function _onProfileAction(ui, id)
  global _profileForm
  global _vault
  form = _profileForm
  if form is void then return "cancel" end if
  if id == "cancel" then return "cancel" end if
  values = try(_readProfileForm(form))
  if typeof(values) == "error" then
    _profileError(form, values.message)
    return ""
  end if
  name = values[0]
  host = values[1]
  port = values[2]
  user = values[3]
  secret = values[4]
  mode = values[5]
  windowSeconds = values[6]
  allowlist = values[7]
  authMethod = values[8]
  keyId = values[9]
  if form.profileId < 0 then
    created = try(profiles.create(_vault, name, host, port, user, authMethod))
    if typeof(created) == "error" then
      _profileError(form, created.message)
      return ""
    end if
    form.profileId = created
    bound = try(profiles.setAuth(_vault, created, authMethod, keyId))
    if typeof(bound) == "error" then
      _profileError(form, "Anmeldung konnte nicht gespeichert werden: " + bound.message)
      return ""
    end if
    policy = try(profiles.setSudoPolicy(_vault, created, mode, allowlist, windowSeconds))
    if typeof(policy) == "error" then
      _profileError(form, "sudo-Regel konnte nicht gespeichert werden: " + policy.message)
      return ""
    end if
  else
    existing = try(profiles.get(_vault, form.profileId))
    if existing is void then
      _profileError(form, "Das Profil existiert nicht mehr.")
      return ""
    end if
    existing.name = name
    existing.host = host
    existing.port = port
    existing.username = user
    existing.authMethod = authMethod
    existing.keyId = keyId
    existing.sudoMode = mode
    existing.sudoAllowlist = allowlist
    existing.sudoWindowSeconds = windowSeconds
    updated = try(profiles.update(_vault, existing))
    if typeof(updated) == "error" then
      _profileError(form, updated.message)
      return ""
    end if
  end if
  if len(secret) > 0 then
    stored = try(vault.setProfileSecret(_vault, form.profileId, "password", secret))
    if typeof(stored) == "error" then
      _profileError(form, "Passwort konnte nicht gespeichert werden: " + stored.message)
      return ""
    end if
  end if
  return "ok"
end function

// Dark profile form in the shell's palette (ui.form). The native edit and
// combo controls stay keyboard-native; the frame, labels and buttons are drawn
// by the application, so the popup matches the main window instead of looking
// like a light system dialog.
// @internal
function _showProfileDialog(app, profile)
  global _profileForm
  global _win
  profileName = ""
  profileHost = ""
  profilePort = "22"
  profileUser = ""
  sudoModeIndex = 0
  sudoWindowIndex = 0
  sudoAllowlistText = ""
  profileId = -1
  title = "Neues Profil"
  if profile != void then
    profileId = profile.id
    profileName = profile.name
    profileHost = profile.host
    profilePort = "" + profile.port
    profileUser = profile.username
    sudoModeIndex = sudo.modeIndex(profile.sudoMode)
    sudoWindowIndex = sudo.windowIndex(profile.sudoWindowSeconds)
    sudoAllowlistText = profile.sudoAllowlist
    title = "Profil bearbeiten"
  end if
  owner = _win.handle
  state = darkform.create(owner, title, "Zugangsdaten, Anmeldung und sudo-Regel für diesen Server", 600, 668)
  if typeof(state) == "error" then
    darkform.alert(app, owner, "Profil", state.message)
    return "cancel"
  end if
  keyRecords = try(keystore.list(_vault))
  if typeof(keyRecords) == "error" then keyRecords = [] end if
  keyLabels = ["(kein Schlüssel)"]
  keyIds = [0]
  keyIndex = 0
  for each record in keyRecords
    keyLabels = keyLabels + [record.label + "  (" + record.keyType + ")"]
    keyIds = keyIds + [record.id]
    if profile != void and typeof(profile.keyId) == "int" and record.id == profile.keyId then
      keyIndex = len(keyIds) - 1
    end if
  end for
  authIndex = 0
  if profile != void and profile.authMethod == "publickey" then authIndex = 1 end if
  darkform.label(state, "Name", 24, 80, 552, 20, "head")
  nameEdit = darkform.edit(state, 24, 102, 552, 32, profileName, "text")
  darkform.label(state, "Host", 24, 142, 340, 20, "head")
  hostEdit = darkform.edit(state, 24, 164, 340, 32, profileHost, "text")
  darkform.label(state, "Port", 376, 142, 200, 20, "head")
  portEdit = darkform.edit(state, 376, 164, 200, 32, profilePort, "text")
  darkform.label(state, "Benutzer", 24, 204, 552, 20, "head")
  userEdit = darkform.edit(state, 24, 226, 552, 32, profileUser, "text")
  darkform.label(state, "Anmeldung", 24, 266, 260, 20, "head")
  authBox = darkform.combo(state, 24, 288, 260, ["Passwort", "SSH-Schlüssel"], authIndex)
  darkform.label(state, "SSH-Schlüssel für die Anmeldung", 316, 266, 260, 20, "head")
  keyBox = darkform.combo(state, 316, 288, 260, keyLabels, keyIndex)
  darkform.label(state, "Passwort (optional als Rückfall; leer = unverändert; verschlüsselt gespeichert)", 24, 328, 552, 20, "head")
  secretEdit = darkform.edit(state, 24, 350, 552, 32, "", "password")
  darkform.label(state, "sudo-Delegation", 24, 390, 280, 20, "head")
  sudoModes = ["Keine (manuell)", "Passwort einfügen (assist)", "NOPASSWD (Serverregel)"]
  sudoModeBox = darkform.combo(state, 24, 412, 280, sudoModes, sudoModeIndex)
  darkform.label(state, "Bestätigung", 316, 390, 260, 20, "head")
  sudoWindows = ["Jedes Mal fragen", "5 Minuten erlauben", "15 Minuten erlauben", "60 Minuten erlauben"]
  sudoWindowBox = darkform.combo(state, 316, 412, 260, sudoWindows, sudoWindowIndex)
  darkform.label(state, "Erlaubte Befehle für die KI (optional, Komma-getrennt)", 24, 452, 552, 20, "head")
  allowlistEdit = darkform.edit(state, 24, 474, 552, 32, sudoAllowlistText, "text")
  darkform.label(state, "assist fügt das gespeicherte Passwort nach Bestätigung ein; es wird nie angezeigt oder protokolliert. nopasswd erwartet eine sudoers-Regel auf dem Server.", 24, 514, 552, 34, "note")
  darkform.label(state, "Der Schlüssel gilt bei 'SSH-Schlüssel'; das Passwort bleibt als Rückfall gespeichert.", 24, 552, 552, 20, "note")
  errorIndex = darkform.label(state, "", 24, 584, 552, 20, "error")
  darkform.addButton(state, 312, 616, 140, 34, "Speichern", "primary", "ok")
  darkform.addButton(state, 464, 616, 112, 34, "Abbrechen", "normal", "cancel")
  form = ProfileForm(state, nameEdit, hostEdit, portEdit, userEdit, secretEdit, authBox, keyBox, keyIds, sudoModeBox, sudoWindowBox, allowlistEdit, errorIndex, profileId)
  _profileForm = form
  result = darkform.ask(app, owner, state, _onProfileAction)
  _profileForm = void
  return result
end function

// @internal
function _profileResult(result)
  if result == "ok" then
    refreshProfiles()
    _setStatus("Profil gespeichert.")
  end if
  return 0
end function

// @internal
function onNewProfile(ui, event)
  global _app
  _profileResult(_showProfileDialog(_app, void))
  return 0
end function

// @internal
function onEditProfile(ui, event)
  global _app
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
  _profileResult(_showProfileDialog(_app, profile))
  return 0
end function

// @internal
function onDeleteProfile(ui, event)
  global _app
  global _vault
  global _win
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
  owner = _win.handle
  confirmed = darkform.confirm(_app, owner, "Profil löschen", "Profil „" + profile.name + "“ wirklich löschen?", "Löschen", "danger")
  if not confirmed then return 0 end if
  removed = try(profiles.remove(_vault, profile.id))
  if typeof(removed) == "error" then
    darkform.alert(_app, owner, "Löschen fehlgeschlagen", removed.message)
    return 0
  end if
  refreshProfiles()
  _setStatus("Profil gelöscht.")
  return 0
end function

// ---------------------------------------------------------------------------
// Key manager
// ---------------------------------------------------------------------------

function refreshKeys()
  global _keyForm
  global _vault
  if _keyForm is void then return 0 end if
  records = try(keystore.list(_vault))
  if typeof(records) == "error" then records = [] end if
  selected = darkform.listIndex(_keyForm.list)
  labels = []
  for each record in records
    labels = labels + [record.label + "  (" + record.keyType + ")"]
  end for
  _keyForm.items = records
  darkform.setList(_keyForm.form, _keyForm.list, labels, selected)
  return 0
end function

// @internal
function _keyStatus(form, text, kind)
  darkform.setLabel(form.form, form.statusIndex, text)
  darkform.setLabelKind(form.form, form.statusIndex, kind)
  return 0
end function

// Runs for every key-manager button. Only "Schließen" closes the window; the
// other actions refresh the list and keep the form open.
// @internal
function _onKeyAction(ui, id)
  global _app
  global _vault
  global _keyForm
  form = _keyForm
  if form is void then return "" end if
  if id == "close" then return "close" end if
  if id == "cancel" then return "cancel" end if
  owner = darkform.window(form.form)
  if id == "generate" then
    label = prompt.ask(_app, owner, "Neuer Schlüssel", "Bezeichnung für den Schlüssel", false)
    if label == "" then return "" end if
    pair = try(clientkey.generate(str.trim(label), ""))
    if typeof(pair) == "error" then
      _keyStatus(form, pair.message, "error")
      return ""
    end if
    created = try(keystore.create(_vault, pair))
    clientkey.close(pair)
    if typeof(created) == "error" then
      _keyStatus(form, created.message, "error")
      return ""
    end if
    refreshKeys()
    _keyStatus(form, "Schlüssel erzeugt. Öffentlicher Teil über „Öffentlicher Schlüssel“ ansehen.", "note")
    return ""
  end if
  if id == "public" then
    index = darkform.listIndex(form.list)
    if index < 0 or index >= len(form.items) then
      _keyStatus(form, "Bitte zuerst einen Schlüssel auswählen.", "error")
      return ""
    end if
    record = form.items[index]
    line = try(keystore.publicLine(record))
    if typeof(line) == "error" then
      _keyStatus(form, line.message, "error")
      return ""
    end if
    darkform.showText(_app, owner, "Öffentlicher Schlüssel " + record.label, "Der Text ist auswählbar; Strg+C kopiert ihn.", line)
    return ""
  end if
  if id == "remove" then
    index = darkform.listIndex(form.list)
    if index < 0 or index >= len(form.items) then
      _keyStatus(form, "Bitte zuerst einen Schlüssel auswählen.", "error")
      return ""
    end if
    record = form.items[index]
    confirmed = darkform.confirm(_app, owner, "Schlüssel löschen", "Schlüssel „" + record.label + "“ wirklich löschen?", "Löschen", "danger")
    if not confirmed then return "" end if
    used = try(keystore.inUse(_vault, record.id))
    if typeof(used) == "error" then
      _keyStatus(form, used.message, "error")
      return ""
    end if
    if used then
      _keyStatus(form, "Der Schlüssel ist einem Profil zugeordnet. Bitte dort zuerst die Anmeldung umstellen.", "error")
      return ""
    end if
    removed = try(keystore.remove(_vault, record.id))
    if typeof(removed) == "error" then
      _keyStatus(form, removed.message, "error")
      return ""
    end if
    refreshKeys()
    _keyStatus(form, "Schlüssel gelöscht.", "note")
    return ""
  end if
  return ""
end function

// @internal
function onKeys(ui, event)
  global _app
  global _keyForm
  global _win
  owner = _win.handle
  state = darkform.create(owner, "SSH-Schlüssel", "Private Schlüssel bleiben verschlüsselt; lesbar ist nur der öffentliche Teil.", 640, 462)
  if typeof(state) == "error" then
    darkform.alert(_app, owner, "SSH-Schlüssel", state.message)
    return 0
  end if
  list = darkform.listbox(state, 24, 80, 592, 280, [], -1)
  statusIndex = darkform.label(state, "", 24, 368, 592, 20, "note")
  darkform.addButton(state, 24, 400, 154, 34, "Neuer Schlüssel", "normal", "generate")
  darkform.addButton(state, 190, 400, 182, 34, "Öffentlicher Schlüssel", "normal", "public")
  darkform.addButton(state, 384, 400, 110, 34, "Löschen", "danger", "remove")
  darkform.addButton(state, 506, 400, 110, 34, "Schließen", "normal", "close")
  form = KeyForm(state, list, [], statusIndex)
  _keyForm = form
  refreshKeys()
  darkform.ask(_app, owner, state, _onKeyAction)
  _keyForm = void
  return 0
end function

// ---------------------------------------------------------------------------
// Settings and master-password change
// ---------------------------------------------------------------------------

// @internal
function _hostKeyLabels(records)
  labels = []
  for each record in records
    labels = labels + [record.hostKey + "  " + record.keyType + "  " + record.fingerprint]
  end for
  return labels
end function

// @internal
function refreshSettingsHosts()
  global _settingsForm
  global _vault
  form = _settingsForm
  if form is void then return 0 end if
  records = try(hostkeys.list(_vault))
  if typeof(records) == "error" then records = [] end if
  selected = darkform.listIndex(form.hostList)
  form.hostKeys = records
  darkform.setList(form.form, form.hostList, _hostKeyLabels(records), selected)
  return 0
end function

// @internal
function _settingsStatus(form, text, kind)
  darkform.setLabel(form.form, form.errorIndex, text)
  darkform.setLabelKind(form.form, form.errorIndex, kind)
  return 0
end function

// @internal
function _passwordStatus(form, text, kind)
  darkform.setLabel(form.form, form.errorIndex, text)
  darkform.setLabelKind(form.form, form.errorIndex, kind)
  return 0
end function

// Rewrites every .mslog file under the logs directory into a .rekey neighbour.
// Nothing is replaced yet; the caller swaps the files only after the database
// transaction succeeded. A failed stage leaves the originals untouched.
// @internal
function _stageLogRekey(plan)
  global _vault
  directory = _logsDirectory()
  if directory == "" then return [] end if
  names = try(fs.listDir(directory))
  if typeof(names) == "error" then return names end if
  entries = []
  for each name in names
    if str.endsWith(name, ".mslog") then
      path = directory + "\\" + name
      sessionId = str.substr(name, 0, len(name) - 6)
      tmp = path + ".rekey"
      staged = try(sessionlog.rekey(_vault, sessionId, path, tmp, plan.newKey, plan.newSalt))
      if typeof(staged) == "error" then
        _cleanupLogRekey(entries)
        return staged
      end if
      entries = entries + [[path, tmp]]
    end if
  end for
  return entries
end function

// @internal
function _swapLogs(entries)
  for each entry in entries
    path = entry[0]
    backup = path + ".old"
    moved = try(fs.moveFile(path, backup, true))
    if typeof(moved) == "error" then return moved end if
    placed = try(fs.moveFile(entry[1], path, true))
    if typeof(placed) == "error" then return placed end if
  end for
  return true
end function

// @internal
function _restoreLogs(entries)
  for each entry in entries
    backup = entry[0] + ".old"
    if fs.exists(backup) then try(fs.moveFile(backup, entry[0], true)) end if
  end for
  return 0
end function

// @internal
function _cleanupLogRekey(entries)
  for each entry in entries
    if fs.exists(entry[1]) then try(fs.delete(entry[1])) end if
    backup = entry[0] + ".old"
    if fs.exists(backup) then try(fs.delete(backup)) end if
  end for
  return 0
end function

// Runs the whole password change: stage the logs, re-encrypt the database in one
// transaction, swap the log files, commit. Any failure before the commit leaves
// the old password and all old data in place.
// @internal
function _changeMasterPassword(form)
  global _vault
  global _sessions
  current = darkform.text(form.currentEdit)
  fresh = darkform.text(form.newEdit)
  repeated = darkform.text(form.repeatEdit)
  if current == "" then
    _passwordStatus(form, "Bitte das bisherige Passwort eingeben.", "error")
    return ""
  end if
  if len(fresh) < 8 then
    _passwordStatus(form, "Das neue Passwort braucht mindestens 8 Zeichen.", "error")
    return ""
  end if
  if fresh != repeated then
    _passwordStatus(form, "Die neuen Passwörter stimmen nicht überein.", "error")
    return ""
  end if
  for each tab in _sessions
    if not tab.closed then
      _passwordStatus(form, "Bitte zuerst alle Sitzungen trennen. Ein Passwortwechsel schreibt die laufenden Protokolle neu.", "error")
      return ""
    end if
  end for
  plan = try(vault.planPasswordChange(_vault, current, fresh))
  if typeof(plan) == "error" then
    _passwordStatus(form, plan.message, "error")
    return ""
  end if
  entries = _stageLogRekey(plan)
  if typeof(entries) == "error" then
    _passwordStatus(form, "Protokolle konnten nicht neu verschlüsselt werden: " + entries.message, "error")
    return ""
  end if
  started = try(vault.rekeyStart(_vault))
  if typeof(started) == "error" then
    _cleanupLogRekey(entries)
    _passwordStatus(form, started.message, "error")
    return ""
  end if
  secrets = try(vault.rekeyProfileSecrets(_vault, plan))
  if typeof(secrets) == "error" then
    vault.rekeyAbort(_vault)
    _cleanupLogRekey(entries)
    _passwordStatus(form, "Profil-Geheimnisse: " + secrets.message, "error")
    return ""
  end if
  keys = try(keystore.rekey(_vault, plan))
  if typeof(keys) == "error" then
    vault.rekeyAbort(_vault)
    _cleanupLogRekey(entries)
    _passwordStatus(form, "SSH-Schlüssel: " + keys.message, "error")
    return ""
  end if
  meta = try(vault.rekeyMeta(_vault, plan))
  if typeof(meta) == "error" then
    vault.rekeyAbort(_vault)
    _cleanupLogRekey(entries)
    _passwordStatus(form, "Tresor-Metadaten: " + meta.message, "error")
    return ""
  end if
  swapped = _swapLogs(entries)
  if typeof(swapped) == "error" then
    _restoreLogs(entries)
    vault.rekeyAbort(_vault)
    _cleanupLogRekey(entries)
    _passwordStatus(form, "Protokolle konnten nicht ersetzt werden: " + swapped.message, "error")
    return ""
  end if
  committed = try(vault.rekeyCommit(_vault, plan))
  if typeof(committed) == "error" then
    _restoreLogs(entries)
    vault.rekeyAbort(_vault)
    _cleanupLogRekey(entries)
    _passwordStatus(form, "Passwortwechsel konnte nicht abgeschlossen werden: " + committed.message, "error")
    return ""
  end if
  _cleanupLogRekey(entries)
  return "ok"
end function

// @internal
function _onPasswordAction(ui, id)
  global _passwordForm
  form = _passwordForm
  if form is void then return "" end if
  if id == "cancel" then return "cancel" end if
  if id == "ok" then return _changeMasterPassword(form) end if
  return ""
end function

// @internal
function _showPasswordDialog(owner)
  global _app
  global _passwordForm
  state = darkform.create(owner, "Master-Passwort ändern", "Zur Bestätigung das bisherige Passwort eingeben.", 560, 420)
  if typeof(state) == "error" then
    darkform.alert(_app, owner, "Master-Passwort", state.message)
    return ""
  end if
  darkform.label(state, "Bisheriges Passwort", 24, 80, 512, 20, "head")
  currentEdit = darkform.edit(state, 24, 102, 512, 32, "", "password")
  darkform.label(state, "Neues Passwort (mindestens 8 Zeichen)", 24, 150, 512, 20, "head")
  newEdit = darkform.edit(state, 24, 172, 512, 32, "", "password")
  darkform.label(state, "Neues Passwort wiederholen", 24, 220, 512, 20, "head")
  repeatEdit = darkform.edit(state, 24, 242, 512, 32, "", "password")
  darkform.label(state, "Profil-Passwörter, private Schlüssel und Sitzungsprotokolle werden mit dem neuen Passwort neu verschlüsselt.", 24, 292, 512, 40, "note")
  errorIndex = darkform.label(state, "", 24, 344, 512, 20, "error")
  darkform.addButton(state, 254, 378, 170, 34, "Passwort ändern", "primary", "ok")
  darkform.addButton(state, 436, 378, 100, 34, "Abbrechen", "normal", "cancel")
  form = PasswordForm(state, currentEdit, newEdit, repeatEdit, errorIndex)
  _passwordForm = form
  result = darkform.ask(_app, owner, state, _onPasswordAction)
  _passwordForm = void
  return result
end function

// @internal
function _onSettingsAction(ui, id)
  global _app
  global _vault
  global _settingsForm
  global _settingsFontFace
  global _settingsFontSize
  global _settingsTimeoutSeconds
  global _typingMode
  form = _settingsForm
  if form is void then return "" end if
  owner = darkform.window(form.form)
  if id == "cancel" then return "cancel" end if
  if id == "password" then
    result = _showPasswordDialog(owner)
    if result == "ok" then
      _settingsStatus(form, "Master-Passwort geändert. Beim nächsten Start gilt das neue Passwort.", "note")
      _setStatus("Master-Passwort geändert.")
    end if
    return ""
  end if
  if id == "hostremove" then
    index = darkform.listIndex(form.hostList)
    if index < 0 or index >= len(form.hostKeys) then
      _settingsStatus(form, "Bitte zuerst einen Hostschlüssel auswählen.", "error")
      return ""
    end if
    record = form.hostKeys[index]
    confirmed = darkform.confirm(_app, owner, "Hostschlüssel entfernen", "Den gespeicherten Schlüssel für " + record.hostKey + " wirklich entfernen?", "Entfernen", "danger")
    if not confirmed then return "" end if
    cut = str.lastIndexOf(record.hostKey, ":")
    if cut <= 0 then
      _settingsStatus(form, "Hostname konnte nicht gelesen werden.", "error")
      return ""
    end if
    host = str.substr(record.hostKey, 0, cut)
    port = str.substr(record.hostKey, cut + 1, len(record.hostKey) - cut - 1)
    removed = try(hostkeys.remove(_vault, host, port))
    if typeof(removed) == "error" then
      _settingsStatus(form, removed.message, "error")
      return ""
    end if
    refreshSettingsHosts()
    _settingsStatus(form, "Hostschlüssel entfernt. Die nächste Verbindung fragt erneut.", "note")
    return ""
  end if
  if id == "ok" then
    faces = _fontFaces()
    sizes = _fontSizes()
    timeouts = _timeoutValues()
    faceIndex = darkform.comboIndex(form.faceBox)
    if faceIndex < 0 or faceIndex >= len(faces) then faceIndex = 0 end if
    sizeIndex = darkform.comboIndex(form.sizeBox)
    if sizeIndex < 0 or sizeIndex >= len(sizes) then sizeIndex = 0 end if
    timeoutIndex = darkform.comboIndex(form.timeoutBox)
    if timeoutIndex < 0 or timeoutIndex >= len(timeouts) then timeoutIndex = 0 end if
    typingIndex = darkform.comboIndex(form.typingBox)
    if typingIndex < 0 or typingIndex > 1 then typingIndex = 0 end if
    face = faces[faceIndex]
    size = sizes[sizeIndex]
    seconds = timeouts[timeoutIndex]
    typing = "off"
    if typingIndex == 1 then typing = "on" end if
    savedFace = try(vault.setSetting(_vault, "ui.terminal.font", face))
    if typeof(savedFace) == "error" then
      _settingsStatus(form, savedFace.message, "error")
      return ""
    end if
    savedSize = try(vault.setSetting(_vault, "ui.terminal.size", "" + size))
    if typeof(savedSize) == "error" then
      _settingsStatus(form, savedSize.message, "error")
      return ""
    end if
    savedTimeout = try(vault.setSetting(_vault, "ssh.connect.timeout", "" + seconds))
    if typeof(savedTimeout) == "error" then
      _settingsStatus(form, savedTimeout.message, "error")
      return ""
    end if
    savedTyping = try(vault.setSetting(_vault, "ui.typing.mode", typing))
    if typeof(savedTyping) == "error" then
      _settingsStatus(form, savedTyping.message, "error")
      return ""
    end if
    _settingsFontFace = face
    _settingsFontSize = size
    _settingsTimeoutSeconds = seconds
    _typingMode = typingIndex == 1
    _applyTerminalFonts()
    return "ok"
  end if
  return ""
end function

// @internal
function onSettings(ui, event)
  global _app
  global _win
  global _settingsForm
  global _settingsFontFace
  global _settingsFontSize
  global _settingsTimeoutSeconds
  global _typingMode
  owner = _win.handle
  faces = _fontFaces()
  sizes = _fontSizes()
  timeouts = _timeoutValues()
  typingIndex = 0
  if _typingMode then typingIndex = 1 end if
  state = darkform.create(owner, "Einstellungen", "Darstellung, Verbindung, KI-Eingabe, Hostschlüssel und Master-Passwort", 600, 752)
  if typeof(state) == "error" then
    darkform.alert(_app, owner, "Einstellungen", state.message)
    return 0
  end if
  darkform.label(state, "Darstellung", 24, 78, 552, 20, "head")
  darkform.label(state, "Schriftart", 24, 104, 260, 20, "head")
  faceBox = darkform.combo(state, 24, 126, 260, faces, _indexOfText(faces, _settingsFontFace))
  darkform.label(state, "Schriftgröße", 316, 104, 260, 20, "head")
  sizeBox = darkform.combo(state, 316, 126, 260, _sizeLabels(), _indexOfInt(sizes, _settingsFontSize))
  darkform.label(state, "Verbindung", 24, 174, 552, 20, "head")
  darkform.label(state, "Verbindungs-Timeout", 24, 200, 260, 20, "head")
  timeoutBox = darkform.combo(state, 24, 222, 260, _timeoutLabels(), _indexOfInt(timeouts, _settingsTimeoutSeconds))
  darkform.label(state, "Gilt für neue Verbindungen. Eine laufende Sitzung behält ihren Timeout.", 24, 258, 260, 48, "note")
  darkform.label(state, "Tippmodus", 316, 200, 260, 20, "head")
  typingBox = darkform.combo(state, 316, 222, 260, _typingLabels(), typingIndex)
  darkform.label(state, "Zeigt KI-Eingaben Zeichen für Zeichen mit kurzen Pausen, damit man sie verfolgen kann.", 316, 258, 260, 48, "note")
  darkform.label(state, "Bekannte Hostschlüssel", 24, 318, 552, 20, "head")
  darkform.label(state, "Beim ersten Verbinden bestätigt. Entfernen erzwingt eine erneute Bestätigung.", 24, 342, 552, 20, "note")
  hostList = darkform.listbox(state, 24, 366, 552, 120, [], -1)
  darkform.addButton(state, 24, 494, 220, 32, "Ausgewählten entfernen", "normal", "hostremove")
  darkform.label(state, "Master-Passwort", 24, 546, 552, 20, "head")
  darkform.label(state, "Ändert das Passwort für den gesamten Tresor. Profil-Passwörter, private Schlüssel und Sitzungsprotokolle werden neu verschlüsselt.", 24, 570, 552, 40, "note")
  darkform.addButton(state, 24, 612, 240, 34, "Master-Passwort ändern…", "normal", "password")
  errorIndex = darkform.label(state, "", 24, 656, 552, 20, "error")
  darkform.addButton(state, 312, 690, 140, 34, "Speichern", "primary", "ok")
  darkform.addButton(state, 464, 690, 112, 34, "Abbrechen", "normal", "cancel")
  form = SettingsForm(state, faceBox, sizeBox, timeoutBox, typingBox, hostList, [], errorIndex)
  _settingsForm = form
  refreshSettingsHosts()
  result = darkform.ask(_app, owner, state, _onSettingsAction)
  _settingsForm = void
  if result == "ok" then _setStatus("Einstellungen gespeichert.") end if
  return 0
end function

// ---------------------------------------------------------------------------
// Tabs and pages
// ---------------------------------------------------------------------------

function _tabTitles()
  global _sessions
  titles = ["Profile"]
  for each tab in _sessions
    titles = titles + [tab.title]
  end for
  return titles
end function

// One lamp state per tab: the profile tab has none, a live session is green and
// an ended one is red.
function _tabStates()
  global _sessions
  states = ["none"]
  for each tab in _sessions
    if tab.closed then
      states = states + ["closed"]
    else
      states = states + ["connected"]
    end if
  end for
  return states
end function

// @internal
function _activeTab()
  global _active
  global _sessions
  if _active < 0 or _active >= len(_sessions) then return void end if
  return _sessions[_active]
end function

// @internal
function _syncChrome()
  global _chrome
  global _active
  if _chrome is void then return 0 end if
  chrome.setTabs(_chrome, _tabTitles(), _tabStates(), _active + 1)
  tab = _activeTab()
  chrome.setAction(_chrome, tab != void and not tab.closed)
  return 0
end function

// @internal
function _showProfilePage(visible)
  global _profileList
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi
  global _bSettings
  table.show(_profileList, visible)
  MiniGui.Control.setVisible(_hint, visible)
  button.show(_bConnect, visible)
  button.show(_bNew, visible)
  button.show(_bEdit, visible)
  button.show(_bDelete, visible)
  button.show(_bKeys, visible)
  // The AI mode control stays out of the terminal area; it belongs to the
  // server overview where the user starts a connection.
  button.show(_bAi, visible)
  button.show(_bSettings, visible)
  return 0
end function

// tabIndex 0 is the profile page, 1..n are the session tabs.
// @internal
function activateTab(tabIndex)
  global _sessions
  global _active
  if tabIndex < 0 or tabIndex > len(_sessions) then return 0 end if
  sessionIndex = tabIndex - 1
  _active = sessionIndex
  _showProfilePage(tabIndex == TAB_PROFILE)
  i = 0
  while i < len(_sessions)
    tab = _sessions[i]
    if typeof(tab.term) == "struct" then terminal.show(tab.term, i == sessionIndex) end if
    i = i + 1
  end while
  chrome.setActive(_chrome, tabIndex)
  if tabIndex == TAB_PROFILE then
    _syncChrome()
    _setStatus("Bereit.")
    return 0
  end if
  tab = _sessions[sessionIndex]
  _syncChrome()
  if not tab.closed then
    terminal.focus(tab.term)
    now = time.datetime.nowUnixMillisUtc()
    _setStatus(_connectedLine(tab, now), "ok")
  else
    _setStatus(tab.title + " ist getrennt.")
  end if
  return 0
end function

// @internal
function _newTab(title, sess, term, log, logPath, profileId)
  global _sessions
  index = len(_sessions) + 1
  tab = Tab(title, sess, term, false, index, log, logPath, "", "", 0, profileId, 0, "", "", 0, "", "", -1, "", 0, 0, "", 0)
  _sessions = _sessions + [tab]
  return tab
end function

// ---------------------------------------------------------------------------
// Connection clock
// ---------------------------------------------------------------------------

// @internal
function _pad2(value)
  if value < 10 then return "0" + ("" + value) end if
  return "" + value
end function

// "aa h bb min cc sec", e.g. "0 h 05 min 09 sec".
// @internal
function _humanDuration(ms)
  total = ms div 1000
  if total < 0 then total = 0 end if
  hours = total div 3600
  minutes = (total div 60) % 60
  seconds = total % 60
  return "" + hours + " h " + _pad2(minutes) + " min " + _pad2(seconds) + " sec"
end function

// "Verbunden: user@host:port · seit HH.MM.SS (aa h bb min cc sec)".
// The clock is local wall time; the duration is measured from the moment the
// shell request succeeded, so it does not drift with wall-clock changes.
// @internal
function _connectedLine(tab, now)
  global _profiles
  stamp = time.datetime.nowLocal()
  clockText = "??.??.??"
  if typeof(stamp) == "struct" then
    clockText = _pad2(stamp.time.hour) + "." + _pad2(stamp.time.minute) + "." + _pad2(stamp.time.second)
  end if
  elapsed = 0
  if typeof(now) == "int" and tab.connectedAt > 0 then elapsed = now - tab.connectedAt end if
  summary = tab.summary
  if summary == "" then
    profile = _profileById(tab.profileId)
    if profile is not void then summary = profile.username + "@" + profile.host + ":" + profile.port end if
  end if
  line = "Verbunden: " + summary + " - seit " + clockText + " (" + _humanDuration(elapsed) + ")"
  if typeof(now) == "int" and tab.sudoAllowedUntil > now then
    line = line + " - sudo " + sudo.countdown(now, tab.sudoAllowedUntil)
  end if
  return line
end function

// Keeps the duration of the active session ticking. It only touches the status
// line while the last message was an informational one, so errors and input
// warnings stay visible.
function _refreshConnectedClock()
  global _statusKind
  global _clockTick
  tab = _activeTab()
  if tab is void or tab.closed then return 0 end if
  if _statusKind != "ok" then return 0 end if
  now = time.datetime.nowUnixMillisUtc()
  if typeof(now) != "int" then return 0 end if
  if now - _clockTick < 1000 then return 0 end if
  _clockTick = now
  _setStatus(_connectedLine(tab, now), "ok")
  return 0
end function

// ---------------------------------------------------------------------------
// Encrypted session log
// ---------------------------------------------------------------------------

function _logsDirectory()
  appData = proc.environment("APPDATA")
  if typeof(appData) == "error" or len(appData) == 0 then return "" end if
  directory = appData + "\\MiniSecureSSHClient\\logs"
  CreateDirectoryW(directory, void)
  return directory
end function

// Opens one log file per session. The session id is the file name and is bound
// into the AEAD, so a log cannot be renamed onto another session.
// @internal
function _openLog(profileId)
  global _vault
  directory = _logsDirectory()
  if directory == "" then return _error(4810, "APPDATA ist nicht gesetzt.") end if
  sessionId = "" + profileId + "-" + time.datetime.nowUnixMillisUtc()
  path = directory + "\\" + sessionId + ".mslog"
  log = try(sessionlog.open(_vault, sessionId, path))
  if typeof(log) == "error" then return log end if
  return [log, path]
end function

// Decoded terminal output with control sequences stripped, so a log entry stays
// readable text instead of raw escape codes.
// @internal
function _logText(data)
  if typeof(data) != "bytes" or len(data) == 0 then return "" end if
  filtered = bytes(len(data))
  count = 0
  for each byte in data
    if byte != 13 then
      if byte >= 32 or byte == 10 or byte == 9 then
        filtered[count] = byte
        count = count + 1
      end if
    end if
  end for
  if count == 0 then return "" end if
  return b.decodeUtf8(slice(filtered, 0, count))
end function

// Writes buffered input/output at most a few times per second so a fast shell
// cannot turn every pump into a disk write. `force` flushes on disconnect.
// @internal
function _flushLog(tab, force = false)
  if tab is void then return 0 end if
  if tab.log is void then
    tab.pendingIn = ""
    tab.pendingOut = ""
    return 0
  end if
  if len(tab.pendingIn) == 0 and len(tab.pendingOut) == 0 then return 0 end if
  now = time.datetime.nowUnixMillisUtc()
  if not force and now < tab.pendingAt then return 0 end if
  // Typed input is only written when it is complete (Enter or disconnect), so
  // the log reads like a transcript instead of one entry per keystroke.
  if force and len(tab.pendingIn) > 0 then
    try(sessionlog.append(tab.log, "input", tab.pendingIn))
    tab.pendingIn = ""
  end if
  if len(tab.pendingOut) > 0 then
    try(sessionlog.append(tab.log, "output", tab.pendingOut))
    tab.pendingOut = ""
  end if
  tab.pendingAt = now + 400
  return 0
end function

// @internal
function _closeLog(tab)
  if tab is void then return 0 end if
  _flushLog(tab, true)
  if typeof(tab.log) == "struct" then sessionlog.close(tab.log) end if
  tab.log = void
  return 0
end function

// ---------------------------------------------------------------------------
// Sessions
// ---------------------------------------------------------------------------

// @internal
function _askSecret(title, promptText)
  global _app
  global _win
  owner = 0
  if _win is not void then owner = _win.handle end if
  return prompt.ask(_app, owner, title, promptText, true)
end function

// @internal
function _confirmHostKey(app, transportHandle, host, port)
  global _vault
  known = try(hostkeys.lookup(_vault, host, port))
  fingerprint = transportHandle.hostKeyFingerprint
  if known is void then
    message = "Der Hostschlüssel von " + host + ":" + port + " ist noch unbekannt.\n\n"
    message = message + transportHandle.hostKeyAlgorithm + " " + fingerprint + "\n\n"
    message = message + "Diesem Schlüssel vertrauen und dauerhaft speichern?"
    answer = MiniGui.Dialog.showMessage(app, "Hostschlüssel bestätigen", message, "yesNo", "question")
    if answer != "yes" then return false end if
    remembered = try(hostkeys.remember(_vault, host, port, transportHandle.hostKeyAlgorithm, fingerprint))
    if typeof(remembered) == "error" then return remembered end if
    return true
  end if
  if known.fingerprint != fingerprint then
    message = "Der Hostschlüssel von " + host + ":" + port + " hat sich geändert!\n\n"
    message = message + "Gespeichert: " + known.fingerprint + "\n"
    message = message + "Jetzt:      " + fingerprint + "\n\n"
    message = message + "Die Verbindung wird aus Sicherheitsgründen nicht aufgebaut."
    MiniGui.Dialog.showError(app, "Hostschlüssel geändert", message)
    return false
  end if
  return true
end function

// @internal
function onConnect(ui, event)
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
  return _connectProfile(profile)
end function

// @internal
function _keyMaterial(profile)
  global _vault
  if typeof(profile.keyId) != "int" then return _error(4810, "Diesem Profil ist kein SSH-Schlüssel zugeordnet.") end if
  record = try(keystore.get(_vault, profile.keyId))
  if typeof(record) == "error" then return record end if
  if record is void then return _error(4811, "Der zugeordnete SSH-Schlüssel existiert nicht mehr.") end if
  point = try(clientkey.publicPoint(record.publicBlob))
  if typeof(point) == "error" then return point end if
  privateKey = try(keystore.loadPrivate(_vault, profile.keyId))
  if typeof(privateKey) == "error" then return privateKey end if
  return [privateKey, point]
end function

// @internal
function _wipeKeyMaterial(privateKey)
  if typeof(privateKey) == "bytes" then crypto.secureZero(privateKey) end if
  return 0
end function

// @internal
function _storedPassword(profile)
  global _vault
  secret = try(vault.getProfileSecret(_vault, profile.id, "password"))
  if typeof(secret) == "bytes" then return secret end if
  return bytes(0)
end function

// @internal
function _methodList(methods)
  if typeof(methods) != "array" then return "unbekannt" end if
  text = ""
  for each method in methods
    if text != "" then text = text + ", " end if
    text = text + method
  end for
  if text == "" then return "unbekannt" end if
  return text
end function

// Opens a session for a stored profile. Used by "Verbinden" and by the tab
// context menu ("Selbe Verbindung im neuen Tab"); both take the same path so a
// duplicate tab cannot bypass host-key verification or the credential handling.
// @internal
function _connectProfile(profile)
  global _app
  global _vault
  global _sessions
  global _settingsTimeoutSeconds
  global _settingsFontFace
  global _settingsFontSize
  useKey = profile.authMethod == "publickey"
  privateKey = void
  publicKey = void
  if useKey then
    material = try(_keyMaterial(profile))
    if typeof(material) == "error" then
      _setStatus("Anmeldung mit Schlüssel nicht möglich.", "error")
      MiniGui.Dialog.showError(_app, "Anmeldung mit Schlüssel", material.message)
      return 0
    end if
    privateKey = material[0]
    publicKey = material[1]
  end if

  secret = _storedPassword(profile)
  if not useKey and len(secret) == 0 then
    plain = _askSecret("Passwort für " + profile.name, "Passwort für " + profile.username + "@" + profile.host)
    if plain == "" then return 0 end if
    secret = bytes(plain)
    stored = try(vault.setProfileSecret(_vault, profile.id, "password", plain))
    if typeof(stored) == "error" then
      _setStatus("Passwort konnte nicht gespeichert werden: " + stored.message, "error")
    end if
  end if

  _setStatus("Verbinde mit " + profile.host + ":" + profile.port + " …", "busy")
  handshake = try(transport.connect(profile.host, profile.port, _settingsTimeoutSeconds * 1000))
  if typeof(handshake) == "error" then
    _wipeKeyMaterial(privateKey)
    _setStatus("Verbindung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Verbindung fehlgeschlagen", handshake.message)
    return 0
  end if

  trusted = _confirmHostKey(_app, handshake, profile.host, profile.port)
  if typeof(trusted) == "error" then
    _wipeKeyMaterial(privateKey)
    transport.close(handshake)
    _setStatus("Verbindung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Hostschlüssel", trusted.message)
    return 0
  end if
  if trusted != true then
    _wipeKeyMaterial(privateKey)
    transport.close(handshake)
    _setStatus("Verbindung abgebrochen: Hostschlüssel nicht bestätigt.")
    return 0
  end if

  // auth.login is key-only and cannot send a password; the visible fallback
  // below is the only path to password authentication in key mode.
  usedMethod = "password"
  attempt = void
  if useKey then
    attempt = try(auth.login(handshake, profile.username, privateKey, publicKey))
    if typeof(attempt) != "error" then
      if attempt.success then usedMethod = attempt.method end if
    end if
  else
    attempt = try(auth.password(handshake, profile.username, secret))
  end if
  _wipeKeyMaterial(privateKey)
  privateKey = void
  if typeof(attempt) == "error" then
    transport.close(handshake)
    _setStatus("Anmeldung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", attempt.message)
    return 0
  end if

  if not attempt.success and useKey and auth.passwordOffered(attempt.methods) then
    // The key was rejected. Ask for a password, and only because the server
    // still advertises that method; nothing is sent silently.
    plain = _askSecret("Passwort statt Schlüssel", "Schlüssel abgelehnt. Passwort für " + profile.username + ":")
    if plain == "" then
      transport.close(handshake)
      _setStatus("Anmeldung abgebrochen: Schlüssel abgelehnt.")
      return 0
    end if
    fallback = try(auth.passwordOn(handshake, profile.username, bytes(plain)))
    if typeof(fallback) == "error" then
      transport.close(handshake)
      _setStatus("Anmeldung fehlgeschlagen.", "error")
      MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", fallback.message)
      return 0
    end if
    if fallback.success then
      usedMethod = "password"
      attempt = fallback
      stored = try(vault.setProfileSecret(_vault, profile.id, "password", plain))
      if typeof(stored) == "error" then
        _setStatus("Passwort konnte nicht gespeichert werden: " + stored.message, "error")
      end if
    else
      attempt = fallback
    end if
  end if
  if not attempt.success then
    transport.close(handshake)
    _setStatus("Anmeldung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", "Die Anmeldung wurde abgelehnt. Angebotene Methoden: " + _methodList(attempt.methods))
    return 0
  end if
  if usedMethod == "publickey" then
    _setStatus("Angemeldet mit SSH-Schlüssel.")
  end if

  // Identify the server from free information: keep a known OS, otherwise use
  // the SSH banner as a hint. The exact release is read from the MOTD once the
  // shell prints it (`_maybeDetectOs`). A separate probe channel would open the
  // PAM session first and swallow the MOTD, so there is none.
  osId = profile.osId
  osName = profile.osName
  if osId == "" then
    guess = probe.fromBanner(handshake.serverVersion)
    osId = guess[0]
    osName = guess[1]
  end if

  channel = try(sshsess.open(handshake))
  if typeof(channel) == "error" then
    transport.close(handshake)
    _setStatus("Sitzung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Sitzung", channel.message)
    return 0
  end if
  pty = try(sshsess.requestPty(channel, "xterm-256color", 80, 24))
  if typeof(pty) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    _setStatus("Terminal fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Terminal", pty.message)
    return 0
  end if
  shell = try(sshsess.requestShell(channel))
  if typeof(shell) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    _setStatus("Shell fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Shell", shell.message)
    return 0
  end if

  sess = try(appsession.start(channel))
  if typeof(sess) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    _setStatus("Sitzung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Sitzung", sess.message)
    return 0
  end if

  rect = _contentRect()
  term = try(terminal.create(_win.handle, rect[0], rect[1], rect[2], rect[3]))
  if typeof(term) == "error" then
    appsession.dispose(sess)
    _setStatus("Terminal fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Terminal", term.message)
    return 0
  end if
  terminal.setFont(term, _settingsFontFace, _settingsFontSize)
  screen = terminal.screen(term)
  if screen.cols > 0 and screen.rows > 0 then
    try(appsession.resize(sess, screen.cols, screen.rows))
  end if

  tab = _newTab(profile.name, sess, term, void, "", profile.id)
  tab.summary = profile.username + "@" + profile.host + ":" + profile.port
  started = time.datetime.nowUnixMillisUtc()
  if typeof(started) == "int" then tab.connectedAt = started end if
  // Watch the first seconds of output for the MOTD, which carries the exact
  // release name. The SSH banner alone often only names the distribution.
  if typeof(started) == "int" then tab.osDeadline = started + 8000 end if
  // Persist what the connection taught us: last use, OS badge and the verified
  // host key fingerprint shown in the profile table.
  connectedAt = 0
  if typeof(started) == "int" then connectedAt = started end if
  try(profiles.setConnectionInfo(_vault, profile.id, connectedAt, osId, osName, handshake.hostKeyFingerprint))
  refreshProfiles()
  logInfo = _openLog(profile.id)
  if typeof(logInfo) == "error" then
    _setStatus("Sitzungsprotokoll nicht verfügbar: " + logInfo.message, "error")
  else
    tab.log = logInfo[0]
    tab.logPath = logInfo[1]
    try(sessionlog.append(tab.log, "event", "connect " + profile.username + "@" + profile.host + ":" + profile.port))
    try(sessionlog.append(tab.log, "event", "auth " + usedMethod))
    if profile.sudoMode == "assist" then
      windowText = "jedes Mal fragen"
      if profile.sudoWindowSeconds > 0 then windowText = "" + (profile.sudoWindowSeconds div 60) + " Minuten" end if
      try(sessionlog.append(tab.log, "event", "sudo assist (" + windowText + ", Liste: " + profile.sudoAllowlist + ")"))
    else if profile.sudoMode == "nopasswd" then
      try(sessionlog.append(tab.log, "event", "sudo nopasswd (Serverregel, kein Passwort)"))
    end if
    tab.pendingAt = time.datetime.nowUnixMillisUtc() + 400
  end if
  layoutShell()
  activateTab(tab.index)
  line = _connectedLine(tab, started)
  if tab.log is void then
    _setStatus(line + " (ohne Protokoll)", "ok")
  else
    _setStatus(line, "ok")
  end if
  return 0
end function

// @internal
function onDisconnect(ui, event)
  global _active
  tab = _activeTab()
  if tab is void then
    _setStatus("Keine Sitzung aktiv.")
    return 0
  end if
  if not tab.closed then
    appsession.dispose(tab.sess)
    tab.sess = void
    tab.closed = true
    tab.title = tab.title + " (getrennt)"
    try(sessionlog.append(tab.log, "event", "disconnect"))
    _flushLog(tab, true)
    _closeLog(tab)
    _syncChrome()
    _setStatus("Sitzung getrennt: " + tab.title)
  else
    _setStatus(tab.title + " ist bereits getrennt.")
  end if
  return 0
end function

// ---------------------------------------------------------------------------
// Tab context menu
// ---------------------------------------------------------------------------

// @internal
function _profileById(id)
  global _profiles
  for each profile in _profiles
    if profile.id == id then return profile end if
  end for
  return void
end function

// @internal
function _duplicateTab(tab)
  if tab is void then return 0 end if
  profile = _profileById(tab.profileId)
  if profile is void then
    _setStatus("Zu diesem Tab gibt es kein Profil mehr - bitte neu anlegen.", "error")
    return 0
  end if
  return _connectProfile(profile)
end function

// Rebuilds the connection in place: the old tab is dropped and a fresh session
// with the stored profile becomes active, so the lamp starts green again.
// @internal
function _reconnectTab(tab)
  global _active
  global _sessions
  if tab is void then return 0 end if
  profile = _profileById(tab.profileId)
  if profile is void then
    _setStatus("Zu diesem Tab gibt es kein Profil mehr - bitte neu anlegen.", "error")
    return 0
  end if
  oldIndex = -1
  i = 0
  while i < len(_sessions)
    if _sessions[i] == tab then oldIndex = i end if
    i = i + 1
  end while
  if not tab.closed then
    appsession.dispose(tab.sess)
    tab.sess = void
    tab.closed = true
    try(sessionlog.append(tab.log, "event", "disconnect"))
    _flushLog(tab, true)
    _closeLog(tab)
  end if
  before = len(_sessions)
  _connectProfile(profile)
  if oldIndex >= 0 and len(_sessions) > before then
    // The new session is the last tab; removing the old one renumbers and
    // reactivates the new tab because _active points past oldIndex.
    _closeTab(oldIndex)
    _setStatus(_connectedLine(_activeTab(), time.datetime.nowUnixMillisUtc()), "ok")
  end if
  return 0
end function

// Removes a tab without asking. The caller owns the decision (button, context
// menu or an approved AI call), so this path never shows a second dialog.
// @internal
function _removeTab(index)
  global _active
  global _sessions
  if index < 0 or index >= len(_sessions) then return 0 end if
  tab = _sessions[index]
  closedTitle = tab.title
  if not tab.closed then
    appsession.dispose(tab.sess)
    tab.sess = void
    tab.closed = true
    try(sessionlog.append(tab.log, "event", "disconnect"))
    _flushLog(tab, true)
    _closeLog(tab)
  end if
  if typeof(tab.term) == "struct" then
    terminal.destroy(tab.term)
    tab.term = void
  end if

  // Remove the tab and give the remaining ones their positional index again.
  remaining = []
  i = 0
  while i < len(_sessions)
    if i != index then
      entry = _sessions[i]
      entry.index = len(remaining) + 1
      remaining = remaining + [entry]
    end if
    i = i + 1
  end while
  _sessions = remaining

  wasProfile = _active < 0
  if _active == index then
    _active = index
    if _active > len(_sessions) - 1 then _active = len(_sessions) - 1 end if
  else if _active > index then
    _active = _active - 1
  end if
  if wasProfile then
    _syncChrome()
    _showProfilePage(true)
  else if _active < 0 then
    activateTab(TAB_PROFILE)
  else
    activateTab(_active + 1)
  end if
  layoutShell()
  _setStatus("Tab geschlossen: " + closedTitle)
  return 0
end function

// Closes a tab. An open session is disconnected only after the user confirmed
// it; an already disconnected tab is removed without a question.
// @internal
function _closeTab(index)
  global _app
  global _sessions
  if index < 0 or index >= len(_sessions) then return 0 end if
  tab = _sessions[index]
  if not tab.closed then
    message = "Die Sitzung " + tab.title + " wird beendet und der Tab geschlossen.\n\n"
    message = message + "Verbindung trennen und Tab schließen?"
    answer = MiniGui.Dialog.showMessage(_app, "Tab schließen", message, "yesNo", "question")
    if answer != "yes" then return 0 end if
  end if
  return _removeTab(index)
end function

// @internal
function _showTabMenu(tabIndex)
  global _active
  global _win
  global _sessions
  if _win is void then return 0 end if
  if tabIndex <= 0 or tabIndex > len(_sessions) then return 0 end if
  tab = _sessions[tabIndex - 1]
  menu = CreatePopupMenu()
  if menu == 0 then return 0 end if
  AppendMenuW(menu, MF_STRING, CMD_DUPLICATE, "Selbe Verbindung im neuen Tab")
  AppendMenuW(menu, MF_STRING, CMD_RECONNECT, "Verbindung neu aufbauen")
  if not tab.closed then
    AppendMenuW(menu, MF_STRING, CMD_DISCONNECT, "Verbindung trennen")
  end if
  AppendMenuW(menu, MF_SEPARATOR, 0, "")
  AppendMenuW(menu, MF_STRING, CMD_CLOSE_TAB, "Tab schließen")
  point = bytes(8, 0)
  GetCursorPos(point)
  x = b.readU32LE(point, 0)
  y = b.readU32LE(point, 4)
  if x >= 2147483648 then x = x - 4294967296 end if
  if y >= 2147483648 then y = y - 4294967296 end if
  SetForegroundWindow(_win.handle)
  choice = TrackPopupMenu(menu, TPM_RIGHTBUTTON | TPM_RETURNCMD, x, y, 0, _win.handle, void)
  DestroyMenu(menu)
  // A popup menu leaves the owner waiting for a message; without this the next
  // click on the tab strip would be ignored.
  PostMessageW(_win.handle, WM_NULL, 0, 0)
  if choice == CMD_DUPLICATE then return _duplicateTab(tab) end if
  if choice == CMD_RECONNECT then return _reconnectTab(tab) end if
  if choice == CMD_DISCONNECT then
    activateTab(tabIndex)
    return onDisconnect(void, void)
  end if
  if choice == CMD_CLOSE_TAB then return _closeTab(tabIndex - 1) end if
  return 0
end function

// Refines the OS badge from the MOTD in the first seconds after connect. The
// SSH banner names the distribution; the MOTD ("Welcome to Ubuntu 24.04.5 LTS")
// adds the exact release. No extra channel is opened: a probe channel would
// open the PAM session first and swallow that banner.
// @internal
function _maybeDetectOs(tab)
  global _vault
  if tab.osDeadline <= 0 then return 0 end if
  now = time.datetime.nowUnixMillisUtc()
  if typeof(now) != "int" then return 0 end if
  if now > tab.osDeadline then
    tab.osDeadline = 0
    return 0
  end if
  if tab.closed or typeof(tab.term) != "struct" then return 0 end if
  info = try(probe.fromLoginText(terminal.visibleText(tab.term, 200)))
  if typeof(info) == "error" or info[0] == "" then return 0 end if
  profile = _profileById(tab.profileId)
  tab.osDeadline = 0
  if profile is void then return 0 end if
  if profile.osId == info[0] and profile.osName == info[1] then return 0 end if
  updated = try(profiles.setConnectionInfo(_vault, profile.id, tab.connectedAt, info[0], info[1], profile.hostFingerprint))
  if typeof(updated) == "error" then return 0 end if
  refreshProfiles()
  return 0
end function

// Moves reader output into the visible terminal, forwards typing and keeps the
// remote terminal size in sync.
// ---------------------------------------------------------------------------
// sudo delegation (`assist`)
// ---------------------------------------------------------------------------
// The expectation is armed only by a locally typed line whose shell segment
// starts with `sudo`. A fake prompt printed by `echo` therefore cannot request
// the password. The password is sent straight to the PTY, never logged, never
// written into the terminal and masked out of AI console reads.

// True while a sudo password prompt sits on the cursor row and a typed sudo
// line armed the expectation. Typed input is then kept out of the session log,
// so a manually typed sudo password never ends up in the transcript.
// @internal
function _passwordPromptPending(tab)
  if typeof(tab.term) != "struct" then return false end if
  return sudo.passwordPromptPending(tab.sudoExpectAt, terminal.promptLine(tab.term))
end function

// @internal
function _noteTypedInput(tab, data, origin)
  if typeof(data) != "bytes" or len(data) == 0 then return 0 end if
  text = b.decodeUtf8(data)
  i = 0
  while i < len(text)
    ch = str.substr(text, i, 1)
    if ch == "\r" or ch == "\n" then
      line = str.trim(tab.pendingCommand)
      tab.pendingCommand = ""
      target = sudo.sudoTarget(line)
      if target != "" then
        tab.sudoExpectAt = time.datetime.nowUnixMillisUtc() + 15000
        tab.sudoExpectCommand = target
        tab.sudoExpectOrigin = origin
        tab.sudoSeenRow = -1
        tab.sudoSeenText = ""
      else if line != "" then
        // A later non-sudo command must not inherit an old expectation.
        tab.sudoExpectAt = 0
      end if
    else
      tab.pendingCommand = tab.pendingCommand + ch
    end if
    i = i + 1
  end while
  return 0
end function

// @internal
function _maybeSudoAssist(tab)
  global _app
  global _vault
  profile = _profileById(tab.profileId)
  if profile is void then return 0 end if
  if profile.sudoMode != "assist" then return 0 end if
  if tab.closed or typeof(tab.sess) != "struct" then return 0 end if
  now = time.datetime.nowUnixMillisUtc()
  if typeof(now) != "int" then return 0 end if
  if tab.sudoExpectAt <= 0 or now > tab.sudoExpectAt then return 0 end if
  line = terminal.promptLine(tab.term)
  if not sudo.isPromptLine(line) then return 0 end if
  screen = terminal.screen(tab.term)
  if screen.cursorRow == tab.sudoSeenRow and line == tab.sudoSeenText then return 0 end if
  tab.sudoSeenRow = screen.cursorRow
  tab.sudoSeenText = line

  command = tab.sudoExpectCommand
  if command == "" then command = "sudo" end if
  // The allowlist only constrains what the AI may run; the person at the
  // keyboard keeps control over their own sudo commands.
  if tab.sudoExpectOrigin == "ai" and not sudo.allowed(profile.sudoAllowlist, command) then
    try(sessionlog.append(tab.log, "event", "sudo: KI-Befehl nicht freigegeben: " + command))
    _setStatus("sudo: Befehl nicht in der Freigabeliste (" + command + ").", "error")
    tab.sudoExpectAt = 0
    return 0
  end if

  approved = tab.sudoAllowedUntil > now
  if not approved then
    message = "Der Server „" + profile.name + "“ fordert das sudo-Passwort.\n\n"
    message = message + "Befehl: " + command + "\n\n"
    message = message + "Passwort jetzt einfügen?"
    answer = MiniGui.Dialog.showMessage(_app, "sudo-Delegation", message, "yesNo", "question")
    if answer != "yes" then
      try(sessionlog.append(tab.log, "event", "sudo: Einfügen abgelehnt (" + command + ")"))
      _setStatus("sudo: Passwort nicht eingefügt.", "idle")
      tab.sudoExpectAt = 0
      return 0
    end if
    if profile.sudoWindowSeconds > 0 then
      tab.sudoAllowedUntil = now + profile.sudoWindowSeconds * 1000
    end if
  end if

  stored = try(vault.hasProfileSecret(_vault, profile.id, "password"))
  if stored != true then
    try(sessionlog.append(tab.log, "event", "sudo: kein gespeichertes Passwort"))
    _setStatus("sudo: kein gespeichertes Passwort für " + profile.name + ".", "error")
    tab.sudoExpectAt = 0
    return 0
  end if
  // sudo switches the terminal to no-echo with TCSAFLUSH right after it prints
  // the prompt; input that arrives before that flush is discarded. Queue the
  // password for a short delay instead of writing it into the race.
  tab.sudoExpectAt = 0
  tab.sudoSendAt = now + 300
  tab.sudoSendCommand = command
  _setStatus("sudo: Passwort wird eingefügt (" + command + ") ...", "busy")
  return 0
end function

// Sends the queued sudo password once the terminal no longer flushes pending
// input. The prompt is re-checked first: if the command finished or was
// cancelled in the meantime, nothing is typed.
// @internal
function _flushSudoSend(tab)
  global _vault
  if tab.sudoSendAt <= 0 then return 0 end if
  now = time.datetime.nowUnixMillisUtc()
  if typeof(now) != "int" or now < tab.sudoSendAt then return 0 end if
  command = tab.sudoSendCommand
  tab.sudoSendAt = 0
  tab.sudoSendCommand = ""
  if tab.closed or typeof(tab.sess) != "struct" then return 0 end if
  if not sudo.isPromptLine(terminal.promptLine(tab.term)) then
    try(sessionlog.append(tab.log, "event", "sudo: Eingabe nicht mehr angefordert (" + command + ")"))
    _setStatus("sudo: Passwort nicht eingefügt, keine Abfrage mehr.", "idle")
    return 0
  end if
  profile = _profileById(tab.profileId)
  if profile is void then return 0 end if
  secret = try(vault.getProfileSecret(_vault, profile.id, "password"))
  if typeof(secret) != "bytes" then
    try(sessionlog.append(tab.log, "event", "sudo: kein gespeichertes Passwort"))
    _setStatus("sudo: kein gespeichertes Passwort für " + profile.name + ".", "error")
    return 0
  end if
  plain = decode(secret)
  if plain == "" then
    _setStatus("sudo: kein gespeichertes Passwort für " + profile.name + ".", "error")
    return 0
  end if
  sent = try(appsession.send(tab.sess, bytes(plain) + bytes(1, 13)))
  if typeof(sent) == "error" then
    _setStatus("sudo: Passwort konnte nicht gesendet werden.", "error")
    return 0
  end if
  try(sessionlog.append(tab.log, "event", "sudo: Passwort eingefügt (" + command + ")"))
  tab.sudoSeenRow = -1
  tab.sudoSeenText = ""
  _setStatus("sudo: Passwort eingefügt (" + command + ").", "ok")
  return 0
end function

// @internal
function pumpSessions()
  global _sessions
  global _active
  _refreshConnectedClock()
  i = 0
  while i < len(_sessions)
    tab = _sessions[i]
    if not tab.closed and typeof(tab.sess) == "struct" then
      data = try(appsession.feed(tab.sess))
      if len(data) > 0 then
        terminal.write(tab.term, data)
        tab.pendingOut = tab.pendingOut + _logText(data)
        _maybeSudoAssist(tab)
        _maybeDetectOs(tab)
      end if
      _flushSudoSend(tab)
      if terminal.takeSizeDirty(tab.term) then
        screen = terminal.screen(tab.term)
        if screen.cols > 0 and screen.rows > 0 then
          try(appsession.resize(tab.sess, screen.cols, screen.rows))
        end if
      end if
      events = try(appsession.takeEvents(tab.sess))
      for each item in events
        try(sessionlog.append(tab.log, "event", item))
        if str.startsWith(item, "exit:") then
          _setStatus(tab.title + ": Exit " + str.substr(item, 5, len(item) - 5))
        else if item == "eof" then
          _setStatus(tab.title + ": Verbindung beendet.")
        else if str.startsWith(item, "error:") then
          _setStatus(item, "error")
        end if
      end for
      open = try(appsession.isOpen(tab.sess))
      if open != true and not tab.closed then
        tab.closed = true
        tab.title = tab.title + " (getrennt)"
        _closeLog(tab)
        _syncChrome()
        _setStatus(tab.title + " - Sitzung beendet.")
      end if
    end if
    _flushLog(tab)
    i = i + 1
  end while
  if _active >= 0 and _active < len(_sessions) then
    tab = _sessions[_active]
    if typeof(tab.term) == "struct" then
      typed = terminal.takeInput(tab.term)
      if len(typed) > 0 and tab.closed then
        // Never swallow keystrokes silently: a closed tab would look like a
        // dead console.
        _setStatus("Diese Sitzung ist getrennt - Eingabe wird nicht gesendet.", "error")
      else if len(typed) > 0 then
        hideInput = _passwordPromptPending(tab)
        sent = try(appsession.send(tab.sess, typed))
        if typeof(sent) == "error" then
          _setStatus(sent.message, "error")
        else
          _noteTypedInput(tab, typed, "user")
          // A write can only stay queued when the server never granted a send
          // window. Say so instead of looking dead.
          waiting = appsession.pending(tab.sess)
          if waiting > 0 then
            _setStatus("Der Server nimmt keine Eingabe an: " + waiting + " Bytes warten auf sein Sendefenster.", "error")
          end if
          typedText = b.decodeUtf8(typed)
          logText = typedText
          if hideInput then logText = "[Eingabe verborgen]" end if
          tab.pendingIn = tab.pendingIn + logText
          // Input is logged per line so the log reads like a transcript; an
          // interactive prompt without Enter is flushed by the timer instead.
          if str.contains(typedText, "\r") or str.contains(typedText, "\n") or len(tab.pendingIn) >= 1024 then
            _flushLog(tab, true)
          else
            _flushLog(tab)
          end if
        end if
      end if
    end if
  end if
  return 0
end function

// Runs one UI action and reports a failure in the status bar instead of letting
// it end the process.
// @internal
function _guard(result, label)
  if typeof(result) != "error" then return 0 end if
  _setStatus(label + ": " + result.message, "error")
  return 0
end function

// ---------------------------------------------------------------------------
// MCP tool layer (AI bridge)
// ---------------------------------------------------------------------------
// The AI never talks to the vault directly. A thin stdio bridge process relays
// JSON-RPC over the local named pipe; this dispatcher runs on the UI thread, so
// every AI action is visible in the tab and written to the session log. The
// tool catalogue in mcp.protocol is a fixed allowlist without secret getters.

function _aiModeText()
  global _aiMode
  if _aiMode == "allow-all" then return "Alles erlauben" end if
  if _aiMode == "ask-always" then return "Jede Aktion fragen" end if
  return "Nur Lesen"
end function

// @internal
function _aiModeLabel()
  global _aiMode
  if _aiMode == "allow-all" then return "KI: Alles" end if
  if _aiMode == "ask-always" then return "KI: Fragen" end if
  return "KI: Lesen"
end function

// @internal
function _cycleAiMode()
  global _app
  global _aiMode
  global _bAi
  next = "allow-read"
  if _aiMode == "allow-read" then
    next = "ask-always"
  else if _aiMode == "ask-always" then
    next = "allow-all"
  end if
  if next == "allow-all" then
    message = "Der Modus „Alles erlauben“ führt KI-Werkzeuge ohne Rückfrage aus, auch Konsolenbefehle und das Öffnen oder Schließen von Sitzungen.\n\n"
    message = message + "Nur für einen vertrauenswürdigen MCP-Client aktivieren. Fortfahren?"
    answer = MiniGui.Dialog.showMessage(_app, "KI-Modus", message, "yesNo", "question")
    if answer != "yes" then return 0 end if
  end if
  _aiMode = next
  if typeof(_bAi) == "struct" then button.setText(_bAi, _aiModeLabel()) end if
  _setStatus("KI-Modus: " + _aiModeText() + ".", "ok")
  return 0
end function

// @internal
function _aiIsReadTool(name)
  if name == "profiles.list" then return true end if
  if name == "profile.get" then return true end if
  if name == "session.list" then return true end if
  if name == "console.read" then return true end if
  if name == "keys.list" then return true end if
  if name == "key.public.get" then return true end if
  return false
end function

// @internal
function _aiNeedsConfirmation(name)
  global _aiMode
  if _aiMode == "allow-all" then return false end if
  if _aiMode == "allow-read" and _aiIsReadTool(name) then return false end if
  return true
end function

// Read tools run silently in `allow-read`; writes and session changes need a
// visible yes/no unless the user explicitly picked `allow-all`. The dialog shows
// the exact text the tool will send as a read-only block, so an AI command can
// never be approved sight unseen.
// @internal
function _aiConfirm(name, detail)
  global _app
  global _win
  message = "Der KI-Client möchte „" + name + "“ ausführen."
  owner = 0
  if _win is not void then owner = _win.handle end if
  return darkform.confirmDetail(_app, owner, "KI-Aktion", message, detail, "Erlauben", "primary")
end function

// @internal
function _aiProfileView(profile)
  m = hm.HashMap.new()
  m.set("id", profile.id)
  m.set("name", profile.name)
  m.set("host", profile.host)
  m.set("port", profile.port)
  m.set("username", profile.username)
  m.set("auth_method", profile.authMethod)
  m.set("key_id", profile.keyId)
  m.set("sudo_mode", profile.sudoMode)
  m.set("sudo_allowlist", profile.sudoAllowlist)
  m.set("sudo_window_seconds", profile.sudoWindowSeconds)
  m.set("last_connected_at", profile.lastConnectedAt)
  m.set("os_id", profile.osId)
  m.set("os_name", profile.osName)
  m.set("host_fingerprint", profile.hostFingerprint)
  return m
end function

// @internal
function _aiSessionById(id)
  global _sessions
  for each tab in _sessions
    if tab.index == id then return tab end if
  end for
  return void
end function

// @internal
function _aiKeyView(record)
  m = hm.HashMap.new()
  m.set("id", record.id)
  m.set("label", record.label)
  m.set("algorithm", record.keyType)
  m.set("fingerprint", keystore.fingerprint(record))
  m.set("public_key", keystore.publicLine(record))
  return m
end function

// Text arrives with LF from JSON; a shell wants CR for Enter.
// @internal
function _aiInputBytes(text)
  source = bytes(text)
  result = bytes(0)
  i = 0
  while i < len(source)
    c = source[i]
    if c == 10 then
      previous = 0
      if i > 0 then previous = source[i - 1] end if
      if previous != 13 then result = result + bytes(1, 13) end if
    else if c == 13 then
      result = result + bytes(1, 13)
    else
      result = result + bytes(1, c)
    end if
    i = i + 1
  end while
  return result
end function

// @internal
function _aiProfilesList()
  global _profiles
  items = []
  for each profile in _profiles
    items = items + [_aiProfileView(profile)]
  end for
  return mcp.textResult(json.stringify(items), false)
end function

// @internal
function _aiProfileGet(call)
  id = mcp.argumentInt(call, "id", -1)
  profile = _profileById(id)
  if profile is void then return mcp.textResult("No profile with id " + id + ".", true) end if
  return mcp.textResult(json.stringify(_aiProfileView(profile)), false)
end function

// @internal
function _aiSessionList()
  global _active
  global _sessions
  items = []
  for each tab in _sessions
    m = hm.HashMap.new()
    m.set("session_id", tab.index)
    m.set("profile_id", tab.profileId)
    m.set("title", tab.title)
    m.set("connected", not tab.closed)
    m.set("active", tab.index == _active + 1)
    items = items + [m]
  end for
  return mcp.textResult(json.stringify(items), false)
end function

// @internal
function _aiSessionOpen(call)
  global _sessions
  id = mcp.argumentInt(call, "profile_id", -1)
  profile = _profileById(id)
  if profile is void then return mcp.textResult("No profile with id " + id + ".", true) end if
  if _aiNeedsConfirmation("session.open") then
    detail = "Verbindung zu „" + profile.name + "“ (" + profile.username + "@" + profile.host + ":" + profile.port + ") öffnen?"
    if not _aiConfirm("session.open", detail) then return mcp.textResult("The user denied session.open.", true) end if
  end if
  before = len(_sessions)
  try(_connectProfile(profile))
  if len(_sessions) <= before then
    return mcp.textResult("The connection to " + profile.name + " could not be opened. See the application status bar.", true)
  end if
  tab = _sessions[len(_sessions) - 1]
  m = hm.HashMap.new()
  m.set("session_id", tab.index)
  m.set("profile_id", profile.id)
  m.set("title", tab.title)
  m.set("connected", not tab.closed)
  return mcp.textResult(json.stringify(m), false)
end function

// @internal
function _aiSessionClose(call)
  id = mcp.argumentInt(call, "session_id", -1)
  tab = _aiSessionById(id)
  if tab is void then return mcp.textResult("No session with id " + id + ".", true) end if
  if _aiNeedsConfirmation("session.close") then
    detail = "Sitzung „" + tab.title + "“ trennen und den Tab schließen?"
    if not _aiConfirm("session.close", detail) then return mcp.textResult("The user denied session.close.", true) end if
  end if
  title = tab.title
  _removeTab(tab.index - 1)
  m = hm.HashMap.new()
  m.set("session_id", id)
  m.set("title", title)
  m.set("closed", true)
  return mcp.textResult(json.stringify(m), false)
end function

// @internal
function _aiConsoleRead(call)
  global _vault
  id = mcp.argumentInt(call, "session_id", -1)
  tab = _aiSessionById(id)
  if tab is void then return mcp.textResult("No session with id " + id + ".", true) end if
  if typeof(tab.term) != "struct" then return mcp.textResult("Session " + id + " has no console.", true) end if
  maxLines = mcp.argumentInt(call, "max_lines", 200)
  if maxLines <= 0 then maxLines = 200 end if
  if maxLines > 2000 then maxLines = 2000 end if
  text = terminal.visibleText(tab.term, maxLines)
  profile = _profileById(tab.profileId)
  if profile is not void and profile.sudoMode == "assist" then
    // Defence in depth: sudo does not echo the password, but if a custom
    // prompt or terminal setting ever did, the AI must still not see it.
    secret = try(vault.getProfileSecret(_vault, profile.id, "password"))
    if typeof(secret) == "bytes" then text = sudo.mask(text, decode(secret)) end if
  end if
  try(sessionlog.append(tab.log, "event", "ai: console.read (" + maxLines + " lines)"))
  m = hm.HashMap.new()
  m.set("session_id", id)
  m.set("title", tab.title)
  m.set("connected", not tab.closed)
  m.set("text", text)
  return mcp.textResult(json.stringify(m), false)
end function

// Byte length of the UTF-8 sequence that starts at `offset`. Control and escape
// bytes count as one, so an ANSI key sequence is never split in the middle.
// @internal
function _utf8Step(data, offset)
  lead = data[offset]
  if lead >= 240 then return 4 end if
  if lead >= 224 then return 3 end if
  if lead >= 192 then return 2 end if
  return 1
end function

// Next pause in milliseconds from a small linear generator. The goal is a
// human-looking rhythm, not randomness for security, so a reproducible sequence
// is enough - and it keeps automated runs comparable.
// @internal
function _typingPause(lastByte)
  global _typingSeed
  _typingSeed = (_typingSeed * 1103515245 + 12345) & 0x7FFFFFFF
  span = TYPING_MAX_MS - TYPING_MIN_MS + 1
  pause = TYPING_MIN_MS + (_typingSeed % span)
  if lastByte == 13 or lastByte == 10 then pause = pause + TYPING_ENTER_MS end if
  return pause
end function

// Pumps the message queue and the session reader for `milliseconds`. Without
// this the echo of a typed character would only appear after the whole AI write
// finished, which is exactly what the typing mode is supposed to show.
// @internal
function _pumpWhileTyping(milliseconds)
  global _app
  deadline = time.datetime.nowUnixMillisUtc() + milliseconds
  while time.datetime.nowUnixMillisUtc() < deadline
    if _app is not void then MiniGui.Application.pump(_app, false) end if
    pumpSessions()
    time.sleep(4)
  end while
  return 0
end function

// Sends `data` to the session one UTF-8 character at a time with a short pause
// in between, so the tab shows the AI typing instead of a paste. The caller has
// already checked that the session is open.
// @internal
function _typeIntoSession(tab, data)
  offset = 0
  while offset < len(data)
    // The nested pump can process a disconnect or a tab close; typing must not
    // continue into a dead channel.
    if tab.closed then return _error(4820, "Session closed while typing.") end if
    step = _utf8Step(data, offset)
    chunk = bytes(0)
    take = 0
    while take < step and offset + take < len(data)
      chunk = chunk + bytes(1, data[offset + take])
      take = take + 1
    end while
    sent = try(appsession.send(tab.sess, chunk))
    if typeof(sent) == "error" then return sent end if
    offset = offset + step
    if offset < len(data) then _pumpWhileTyping(_typingPause(data[offset - 1])) end if
  end while
  return 0
end function

// @internal
function _aiConsoleWrite(call)
  global _typingMode
  id = mcp.argumentInt(call, "session_id", -1)
  tab = _aiSessionById(id)
  if tab is void then return mcp.textResult("No session with id " + id + ".", true) end if
  text = mcp.argumentText(call, "text")
  if len(text) == 0 then return mcp.textResult("console.write needs a non-empty text argument.", true) end if
  if tab.closed or typeof(tab.sess) != "struct" then return mcp.textResult("Session " + id + " is not connected.", true) end if
  if _aiNeedsConfirmation("console.write") then
    detail = "In Sitzung „" + tab.title + "“ tippen:\n\n" + text
    if not _aiConfirm("console.write", detail) then return mcp.textResult("The user denied console.write.", true) end if
  end if
  data = _aiInputBytes(text)
  hideInput = _passwordPromptPending(tab)
  sent = 0
  if _typingMode then
    _setStatus("KI tippt in " + tab.title + " …", "busy")
    sent = try(_typeIntoSession(tab, data))
  else
    sent = try(appsession.send(tab.sess, data))
  end if
  if typeof(sent) == "error" then return mcp.textResult("Sending failed: " + sent.message, true) end if
  _noteTypedInput(tab, data, "ai")
  logText = "ai: " + text
  if hideInput then logText = "ai: [Eingabe verborgen]" end if
  try(sessionlog.append(tab.log, "input", logText))
  if _typingMode then _setStatus("KI-Eingabe in " + tab.title + " abgeschlossen.", "ok") end if
  m = hm.HashMap.new()
  m.set("session_id", id)
  m.set("sent_bytes", len(data))
  return mcp.textResult(json.stringify(m), false)
end function

// @internal
function _aiKeysList()
  global _vault
  records = try(keystore.list(_vault))
  if typeof(records) == "error" then return records end if
  items = []
  for each record in records
    items = items + [_aiKeyView(record)]
  end for
  return mcp.textResult(json.stringify(items), false)
end function

// @internal
function _aiKeyPublicGet(call)
  global _vault
  id = mcp.argumentInt(call, "key_id", -1)
  records = try(keystore.list(_vault))
  if typeof(records) == "error" then return records end if
  for each record in records
    if record.id == id then return mcp.textResult(json.stringify(_aiKeyView(record)), false) end if
  end for
  return mcp.textResult("No key with id " + id + ".", true)
end function

// @internal
function _aiDispatch(call)
  name = call.name
  if name == "profiles.list" then return _aiProfilesList() end if
  if name == "profile.get" then return _aiProfileGet(call) end if
  if name == "session.list" then return _aiSessionList() end if
  if name == "session.open" then return _aiSessionOpen(call) end if
  if name == "session.close" then return _aiSessionClose(call) end if
  if name == "console.read" then return _aiConsoleRead(call) end if
  if name == "console.write" then return _aiConsoleWrite(call) end if
  if name == "keys.list" then return _aiKeysList() end if
  if name == "key.public.get" then return _aiKeyPublicGet(call) end if
  return mcp.textResult("Unknown tool: " + name + ". Call tools/list for the catalogue.", true)
end function

// @internal
function _aiReadDetail(name)
  if name == "profiles.list" then return "Liste der gespeicherten Server abrufen (ohne Passwörter)." end if
  if name == "profile.get" then return "Ein Serverprofil lesen (ohne Passwort)." end if
  if name == "session.list" then return "Offene Sitzungen auflisten." end if
  if name == "console.read" then return "Konsolentext einer Sitzung lesen." end if
  if name == "keys.list" then return "Öffentliche SSH-Schlüssel auflisten." end if
  if name == "key.public.get" then return "Einen öffentlichen SSH-Schlüssel lesen." end if
  return "Werkzeug ausführen."
end function

// @internal
function _aiCall(call)
  global _aiMode
  name = call.name
  // `ask-always` covers read tools too; write tools ask inside their handler
  // because only there is the detail (profile name, exact console text) known.
  if _aiMode == "ask-always" and _aiIsReadTool(name) then
    if not _aiConfirm(name, _aiReadDetail(name)) then
      _setStatus("KI: " + name + " abgelehnt.", "idle")
      return mcp.textResult("The user denied " + name + ".", true)
    end if
  end if
  _setStatus("KI: " + name + " …", "busy")
  result = try(_aiDispatch(call))
  if typeof(result) == "error" then
    _setStatus("KI: " + name + " fehlgeschlagen.", "error")
    return mcp.textResult(result.message, true)
  end if
  _setStatus("KI: " + name + " ausgeführt.", "ok")
  return result
end function

// One newline-delimited JSON-RPC message from the pipe server.
// @internal
function _mcpHandleLine(line)
  call = try(mcp.parse(line))
  if typeof(call) == "error" then return mcp.failure(void, mcp.PARSE_ERROR, call.message) end if
  if call.method == "initialize" then return mcp.ok(call.id, mcp.initializeResult()) end if
  if call.method == "tools/list" then return mcp.ok(call.id, mcp.toolsResult()) end if
  if call.method == "ping" then return mcp.ok(call.id, hm.HashMap.new()) end if
  if call.method != "tools/call" then
    if typeof(call.id) == "void" then return "" end if
    return mcp.failure(call.id, mcp.METHOD_NOT_FOUND, "method not supported: " + call.method)
  end if
  result = try(_aiCall(call))
  if typeof(result) == "error" then return mcp.ok(call.id, mcp.textResult(result.message, true)) end if
  return mcp.ok(call.id, result)
end function

// Called from the UI pump: drains at most one queued AI request per pass so
// terminal input and repaints keep their share of the loop.
function _mcpPoll()
  global _aiServer
  if _aiServer is void then return 0 end if
  request = mcpPipe.take(_aiServer)
  if typeof(request) != "struct" then return 0 end if
  answer = try(_mcpHandleLine(request.line))
  if typeof(answer) == "error" then answer = mcp.failure(void, mcp.INTERNAL_ERROR, answer.message) end if
  mcpPipe.respond(request, answer)
  return 0
end function

// Startup update check: one background request against GitHub Releases. This
// poll only reads the worker's phase, so a slow or unreachable GitHub never
// stalls the shell. The setup is downloaded and SHA-256 checked by the worker;
// this code asks before the download and again before the installer starts.
// @internal
function _pollUpdate()
  global _app
  global _win
  global _updatePrompted
  global _updateInstallPrompted
  stage = update.phase()
  if stage == "available" and not _updatePrompted then
    _updatePrompted = true
    info = update.available()
    if typeof(info) != "struct" then
      update.dismiss()
      return 0
    end if
    message = "Version " + info.version + " ist verfügbar. Installiert ist " + version.APP_VERSION + ".\n\n"
    message = message + "Das Setup wird von GitHub geladen und vor dem Start gegen die dort veröffentlichte SHA-256-Prüfsumme geprüft.\n\n"
    message = message + "Jetzt herunterladen?"
    answer = MiniGui.Dialog.showMessage(_app, "Update verfügbar", message, "yesNo", "question")
    if answer == "yes" then
      update.startDownload()
      _setStatus("Update " + info.version + " wird geladen …", "busy")
    else
      update.dismiss()
    end if
  else if stage == "ready" and not _updateInstallPrompted then
    _updateInstallPrompted = true
    path = update.setupPath()
    if typeof(path) != "string" or len(path) == 0 then
      update.dismiss()
      return 0
    end if
    message = "Das Update ist geprüft und bereit.\n\n"
    message = message + "Jetzt beenden und installieren? Der Installer übernimmt und startet die neue Version."
    answer = MiniGui.Dialog.showMessage(_app, "Update installieren", message, "yesNo", "question")
    if answer == "yes" then
      launched = try(update.installSetup())
      if typeof(launched) == "error" then
        _setStatus("Update: " + launched.message, "error")
        update.dismiss()
      else if _win is void == false then
        // The installer waits for this process through the Restart Manager, so
        // the window has to go before the new files are written.
        PostMessageW(_win.handle, WM_CLOSE, 0, 0)
      end if
    else
      update.dismiss()
    end if
  else if stage == "failed" then
    _setStatus("Update: " + update.failure(), "error")
    update.dismiss()
  end if
  return 0
end function

// @internal
function _pumpShell()
  global _chrome
  _pollUpdate()
  click = chrome.takeClick(_chrome)
  if click == -2 then
    onDisconnect(void, void)
  else if click >= 0 then
    activateTab(click)
  end if
  menu = chrome.takeMenu(_chrome)
  if menu > 0 then _guard(try(_showTabMenu(menu)), "Tab-Menü") end if
  pumpSessions()
  _guard(try(_mcpPoll()), "KI-Bridge")
  return 0
end function

// ---------------------------------------------------------------------------
// Shell
// ---------------------------------------------------------------------------

function _databasePath()
  appData = proc.environment("APPDATA")
  if typeof(appData) == "error" or len(appData) == 0 then
    return _error(4805, "APPDATA ist nicht gesetzt.")
  end if
  directory = appData + "\\MiniSecureSSHClient"
  CreateDirectoryW(directory, void)
  return directory + "\\vault.db"
end function

// @internal
function _buildProfilePage(app, win)
  global _profileList
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi
  global _bSettings

  list = table.create(win.handle, MARGIN, 140, 400, 400)
  if typeof(list) == "error" then return list end if
  _profileList = list

  hint = MiniGui.Label.create(app, win, "hint", "Name doppelklicken oder „Verbinden“ drücken. Passwörter bleiben verschlüsselt im Tresor.", MARGIN, 560, 600, HINT_H)
  MiniGui.Control.setBackground(hint, "#14171c")
  MiniGui.Control.setForeground(hint, "#8d95a3")
  MiniGui.Control.setFont(hint, "Segoe UI", 13, 400)
  _hint = hint

  connect = button.create(win.handle, 0, 0, 132, TOOLBAR_H, "Verbinden", "primary")
  _bConnect = connect
  create = button.create(win.handle, 0, 0, 142, TOOLBAR_H, "Neues Profil", "normal")
  _bNew = create
  edit = button.create(win.handle, 0, 0, 128, TOOLBAR_H, "Bearbeiten", "normal")
  _bEdit = edit
  remove = button.create(win.handle, 0, 0, 116, TOOLBAR_H, "Löschen", "danger")
  _bDelete = remove
  keys = button.create(win.handle, 0, 0, 164, TOOLBAR_H, "SSH-Schlüssel", "normal")
  _bKeys = keys
  ai = button.create(win.handle, 0, 0, 152, TOOLBAR_H, _aiModeLabel(), "normal")
  _bAi = ai
  settings = button.create(win.handle, 0, 0, 152, TOOLBAR_H, "Einstellungen", "normal")
  _bSettings = settings
  return 0
end function

// Starts the GUI, opens the vault and runs the message loop until the window closes.
// @param args Command-line arguments.
function run(args)
  global _app
  global _win
  global _chrome
  global _dbPath
  global _vault
  global _sessions
  global _active
  global _aiServer

  app = MiniGui.Application.create()
  _app = app

  path = _databasePath()
  if typeof(path) == "error" then
    MiniGui.Dialog.showError(app, "Datenbankpfad", path.message)
    MiniGui.Application.dispose(app)
    return 1
  end if
  _dbPath = path

  win = MiniGui.Window.create(app, "main", "MiniSecureSSHClient " + version.APP_VERSION, 1200, 780, true)
  _win = win
  MiniGui.Window.show(win)

  // The shell and the profile page are built and painted before the modal
  // unlock window appears: the user sees the application, not a bare dialog on
  // an empty frame.
  shell = try(chrome.create(win.handle, 0, 0, _clientWidth(), _clientHeight()))
  if typeof(shell) == "error" then
    MiniGui.Dialog.showError(app, "Oberfläche", shell.message)
    MiniGui.Application.dispose(app)
    return 1
  end if
  _chrome = shell

  built = try(_buildProfilePage(app, win))
  if typeof(built) == "error" then
    MiniGui.Dialog.showError(app, "Profilübersicht", built.message)
    MiniGui.Application.dispose(app)
    return 1
  end if
  MiniGui.Events.bindResized(app, win, onWindowResized, void)
  layoutShell()
  activateTab(TAB_PROFILE)
  _setStatus("Hauptpasswort eingeben …", "busy")
  i = 0
  while i < 40
    MiniGui.Application.pump(app, false)
    time.sleep(10)
    i = i + 1
  end while

  if not _showUnlock(app) then
    MiniGui.Application.dispose(app)
    return 1
  end if

  _loadSettings()
  refreshProfiles()

  // One quiet update check per launch, on a worker thread. The shell keeps
  // running while GitHub is contacted; `_pollUpdate` reacts to the result.
  update.startCheck()

  // The AI bridge is only reachable while the vault is unlocked. It holds no
  // secrets: every tool call runs here, on the UI thread, and is logged.
  server = try(mcpPipe.start(mcp.PIPE_NAME))
  if typeof(server) == "error" then
    _setStatus("KI-Bridge nicht verfügbar: " + server.message, "error")
  else
    _aiServer = server
  end if

  bridgeText = "KI-Bridge bereit (" + _aiModeText() + ")"
  if typeof(server) == "error" then bridgeText = "KI-Bridge nicht verfügbar" end if
  if len(_profiles) == 0 then
    _setStatus(bridgeText + ". Noch keine Profile. „Neues Profil“ anlegen.")
  else
    _setStatus("Tresor entsperrt. " + bridgeText + ".")
  end if

  while IsWindow(win.handle)
    keep = true
    while keep
      keep = MiniGui.Application.pump(app, false)
    end while
    // A defect in one action must not tear down the whole shell: report it in
    // the status bar and keep the other sessions usable.
    if button.takeClick(_bConnect) then _guard(try(onConnect(void, void)), "Verbinden") end if
    if button.takeClick(_bNew) then _guard(try(onNewProfile(void, void)), "Neues Profil") end if
    if button.takeClick(_bEdit) then _guard(try(onEditProfile(void, void)), "Bearbeiten") end if
    if button.takeClick(_bDelete) then _guard(try(onDeleteProfile(void, void)), "Löschen") end if
    if button.takeClick(_bKeys) then _guard(try(onKeys(void, void)), "Schlüssel") end if
    if button.takeClick(_bAi) then _guard(try(_cycleAiMode()), "KI-Modus") end if
    if button.takeClick(_bSettings) then _guard(try(onSettings(void, void)), "Einstellungen") end if
    if table.takeActivated(_profileList) then _guard(try(onConnect(void, void)), "Verbinden") end if
    syncClientSize()
    _guard(try(_pumpShell()), "Sitzung")
    time.sleep(15)
  end while

  i = 0
  while i < len(_sessions)
    if not _sessions[i].closed then appsession.dispose(_sessions[i].sess) end if
    _closeLog(_sessions[i])
    if typeof(_sessions[i].term) == "struct" then terminal.destroy(_sessions[i].term) end if
    i = i + 1
  end while
  if _chrome is void == false then chrome.destroy(_chrome) end if
  button.destroy(_bConnect)
  button.destroy(_bNew)
  button.destroy(_bEdit)
  button.destroy(_bDelete)
  button.destroy(_bKeys)
  button.destroy(_bSettings)
  table.destroy(_profileList)
  button.destroy(_bAi)
  mcpPipe.stop(_aiServer)
  _aiServer = void
  for each tab in _sessions
    if typeof(tab.term) == "struct" then terminal.destroy(tab.term) end if
  end for
  vault.lock(_vault)
  MiniGui.Application.dispose(app)
  return 0
end function
