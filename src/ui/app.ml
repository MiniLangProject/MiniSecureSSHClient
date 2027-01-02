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
import MiniGuiLib.surface as surface
import MiniGuiLib.view_host as hosts
import MiniGuiLib.presentation as presentation
import app.paths as paths
import std.bytes as b
import std.crypto as crypto
import std.ds.hashmap as hm
import std.fs as fs
import std.json as json
import std.io.file as file
import std.string as str
import std.time as time
import vault.vault as vault
import storage.profiles as profiles
import storage.publishfile as publishfile
import storage.hostkeys as hostkeys
import storage.keys as keystore
import ssh.transport as transport
import ssh.auth as auth
import ssh.agent as agent
import ssh.sftp as sftp
import ssh.forward as forward
import ssh.metrics as metrics
import ssh.session as sshsess
import ssh.clientkey as clientkey
import ssh.keyfile as keyfile
import ssh.keyimport as keyimport
import ssh.keyexport as keyexport
import app.channel as appsession
import app.probe as probe
import app.sudopolicy as sudo
import app.update as update
import app.version as version
import i18n
import log.sessionlog as sessionlog
import log.policy as logpolicy
import log.passwordchange as passwordchange
import mcp.http as mcpHttp
import mcp.protocol as mcp
import ui.terminal as terminal
import ui.sftp as files
import ui.stats as stats
import ui.logs as logs
import ui.table as table
import ui.chrome as chrome
import ui.button as button
import ui.prompt as prompt
import ui.unlock as unlock
import ui.form as darkform

// @internal
const MARGIN = 18
// @internal
const TOOLBAR_H = 36
// @internal
const TOOLBAR_GAP = 8
// Width reserved for the tab's localized AI permission label.
const TAB_AI_BUTTON_W = 240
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
const CMD_DUPLICATE = 1001
// @internal
const CMD_DISCONNECT = 1002
// @internal
const CMD_CLOSE_TAB = 1003
// @internal
const CMD_RECONNECT = 1004
// Tab command that opens the SFTP browser.
const CMD_SFTP = 1005
// Tab command denying AI access on this session.
const CMD_MCP_NONE = 1006
// Tab command granting read-only console access.
const CMD_MCP_READ = 1007
// Tab command granting console reads and writes.
const CMD_MCP_WRITE = 1008
// Tab command restoring the global AI permission default.
const CMD_MCP_INHERIT = 1009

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
  // Stable process-local tool ID, independent of the tab strip's positions.
  sessionId,
  // "inherit" or an explicit tab choice, independent of client approval.
  mcpChoice,
  // Local connection policy, independent of the read and write settings.
  mcpPrompt,
  // Approved client generation associated with the tab's AI grant.
  mcpGeneration,
  // Technical close reason retained after the SSH handle is disposed.
  diagnostic,
  // Encrypted audit event log and write failure state.
  log,
  // Whether a session log write has already failed.
  logFailed,
  // Database id of the profile this session was opened from.
  profileId,
  // Snapshot of the profile used for the authenticated connection.
  connectionProfile,
  // Revocable profile binding for sudo assistance.
  sudoProfile,
  // Keeps console output private from MCP when sudo password assistance is enabled.
  sudoPrivate,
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
  osDeadline,
  // Latency and throughput counters shared with this tab's file transfers.
  meter,
  // Number of bytes queued so far during a simulated AI typing operation.
  typingBytes = 0,
  // Optional local TCP forward stopped when this session ends.
  tunnel = void
end struct

// @internal
struct ForwardForm
  localEdit, hostEdit, portEdit, status, choice = void
end struct

// In-place controls for global and per-tab AI settings.
struct AiAccessForm
  // Target SSH tab, or void for global settings.
  tab,
  // Live caption of the effective access mode.
  subtitle,
  // Choice controls keyed by their unique action IDs.
  choices,
  // Highlighted access and connection choices, in row order.
  selected,
  // Tab connection status shown when no approval is pending.
  hint,
  // Optional one-client grant button on the tab dialog.
  grant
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
  // Vault IDs or agent fingerprints, aligned with the key combo.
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

// Controls of the export format dialog.
struct ExportForm
  // Handle of the export dialog that owns the controls.
  form,
  // Combo box choosing the output format.
  combo,
  // Format identifiers in display order for this key and platform.
  formats
end struct

// Controls of the name dialog shared by "new key", "import" and "rename".
struct NameForm
  // Handle of the dialog that owns the controls.
  form,
  // Edit field carrying the proposed or current label.
  edit,
  // Label index used for the validation error.
  statusIndex,
  // Optional algorithm picker shown for new login keys.
  algorithm = void,
  // Selected algorithm captured before the dialog destroys its controls.
  ed = false
end struct

// Controls of the passphrase dialog used for encrypted export formats.
struct ExportPassForm
  // Handle of the dialog that owns the controls.
  form,
  // Password edit for the first passphrase entry.
  firstEdit,
  // Password edit for the repeated entry.
  repeatEdit,
  // Label index used for validation errors.
  statusIndex,
  // Passphrase to hand to the exporter, empty while it is not valid.
  passphrase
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
  // Combo box choosing the interface language.
  languageBox,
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
// MiniGui drawing surface for the main desktop window.
_surface = void
// Whether the desktop can still process events and accept completed operations.
_shellOpen = false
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
// Profiles toolbar button that opens the session log browser.
_bLogs = void
// Embedded session log browser, created on demand.
_logView = void
// Current console recording, size and retention preferences.
_logSettings = void
// Active session button for remote file transfers.
_bFiles = void
// Active session button for the statistics window.
_bStats = void
// Local forwarding action for the currently connected tab.
_bForward = void
// Active forwarding dialog, cleared when the dialog is dismissed.
_forwardForm = void
// Session toolbar button displaying the effective AI permission.
_bTabAi = void
// Open profile editor dialog, void when closed.
_profileForm = void
// Open key manager dialog, void when closed.
_keyForm = void
// Open export format dialog, void when closed.
_exportForm = void
// Open export passphrase dialog, void when closed.
_exportPassForm = void
// Open name dialog for a new, imported or renamed key, void when closed.
_nameForm = void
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
// Default for tabs without an explicit choice. Each launch starts with AI off.
_aiMode = "disabled"
// Ask before connecting unless the operator opts in for this run.
_aiPrompt = "ask"
// Current generation authorized for global tools and inherited connections.
_aiGlobalGrant = 0
// Loopback MCP HTTP server, void while AI access is not started.
_aiServer = void
// Next session identifier allocated independently of the visible tab index.
_nextSessionId = 1
// Generation of the currently approved local AI client.
_aiConnection = 0
// Previously rejected generation for which approval should not be requested again.
_aiDeniedConnection = 0
// True once the offer dialog for an available update was shown this run.
_updatePrompted = false
// A canceled SFTP connection worker awaiting cleanup.
_cancelledSftpDial = void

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
    labels = labels + [i18n.f1("settings.pixels", size)]
  end for
  return labels
end function

// @internal
function _timeoutLabels()
  values = _timeoutValues()
  labels = []
  for each value in values
    labels = labels + [i18n.f1("settings.seconds", value)]
  end for
  return labels
end function

// @internal
function _typingLabels()
  return [i18n.t("settings.typing.off"), i18n.t("settings.typing.on")]
end function

// Display names of the loaded catalogues, in the order `_languageIndex` maps to.
// @internal
function _languageLabels()
  labels = []
  for each code in i18n.languages()
    labels = labels + [i18n.languageName(code)]
  end for
  return labels
end function

// Index of the selected catalogue inside `i18n.languages()`.
// @internal
function _languageIndex()
  return _indexOfText(i18n.languages(), i18n.language())
end function

// @internal
function parsePort(text)
  raw = bytes(str.trim(text))
  if len(raw) == 0 then return -1 end if
  value = 0
  for each ch in raw
    if ch < 48 or ch > 57 then return -1 end if
    value = value * 10 + (ch - 48)
    if value > 65535 then return -1 end if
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
  return _surface.width
end function

// @internal
function _clientHeight()
  global _win
  return _surface.height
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
  global _bLogs
  global _logView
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
  y = top
  if width >= 1144 then
    button.move(_bConnect, left, top, 132, TOOLBAR_H)
    button.move(_bNew, left + 140, top, 142, TOOLBAR_H)
    button.move(_bEdit, left + 290, top, 128, TOOLBAR_H)
    button.move(_bDelete, left + 426, top, 116, TOOLBAR_H)
    button.move(_bKeys, right - 164, top, 164, TOOLBAR_H)
    button.move(_bAi, right - 324, top, 152, TOOLBAR_H)
    button.move(_bSettings, right - 484, top, 152, TOOLBAR_H)
    button.move(_bLogs, right - 594, top, 102, TOOLBAR_H)
  else
    x = left
    for each item in [[_bConnect, 132], [_bNew, 142], [_bEdit, 128], [_bDelete, 116], [_bSettings, 152], [_bAi, 152], [_bKeys, 164], [_bLogs, 102]]
      if x > left and x + item[1] > right then
        x = left
        y = y + TOOLBAR_H + TOOLBAR_GAP
      end if
      button.move(item[0], x, y, item[1], TOOLBAR_H)
      x = x + item[1] + TOOLBAR_GAP
    end for
  end if
  button.move(_bFiles, left, top, 120, TOOLBAR_H)
  button.move(_bStats, left + 128, top, 120, TOOLBAR_H)
  tabAiX = left + 256
  tabAiY = top
  if tabAiX + TAB_AI_BUTTON_W > right then
    tabAiX = left
    tabAiY = top + TOOLBAR_H + TOOLBAR_GAP
  end if
  button.move(_bTabAi, tabAiX, tabAiY, TAB_AI_BUTTON_W, TOOLBAR_H)
  forwardX = tabAiX + TAB_AI_BUTTON_W + TOOLBAR_GAP
  forwardY = tabAiY
  if forwardX + 164 > right then
    forwardX = left
    forwardY = tabAiY + TOOLBAR_H + TOOLBAR_GAP
  end if
  button.move(_bForward, forwardX, forwardY, 164, TOOLBAR_H)

  listTop = y + TOOLBAR_H + 14
  listHeight = top + rect[3] - listTop - HINT_H - 8
  if listHeight < 60 then listHeight = 60 end if
  table.move(_profileList, left, listTop, width, listHeight)
  if _logView is not void and _logView.visible then logs.layout(_logView, rect) end if
  MiniGui.Control.setBounds(_hint, left, listTop + listHeight + 8, width, HINT_H)

  terminalTop = forwardY + TOOLBAR_H + TOOLBAR_GAP
  terminalHeight = top + rect[3] - terminalTop
  if terminalHeight < 80 then terminalHeight = 80 end if
  for each tab in _sessions
    if typeof(tab.term) == "struct" then
      terminal.move(tab.term, left, terminalTop, width, terminalHeight)
    end if
  end for
  return 0
end function

// Keep the hosted controls and terminal viewport aligned to the surface.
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

// The shell is painted before the vault dialog opens.
// Returns true once the vault is open.
// @internal
function _showUnlock(app)
  global _vault
  global _win
  owner = _win
  mode = "unlock"
  title = i18n.t("unlock.title")
  hint = i18n.t("unlock.hint")
  okText = i18n.t("unlock.button")
  errorText = ""
  while true
    answer = try(unlock.ask(app, owner, mode == "create", title, hint, errorText, okText))
    if typeof(answer) == "error" then
      _setStatus(i18n.f1("unlock.failed", answer.message), "error")
      return false
    end if
    if not answer[0] then return false end if
    first = answer[1]
    second = answer[2]
    if mode == "create" then
      if len(first) < 8 then
        errorText = i18n.t("unlock.error_min_length")
        continue
      end if
      if first != second then
        errorText = i18n.t("unlock.error_mismatch")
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
        title = i18n.t("unlock.create_title")
        hint = i18n.t("unlock.create_hint")
        okText = i18n.t("unlock.create_button")
        errorText = ""
        continue
      end if
      errorText = i18n.f1("unlock.failed", opened.message)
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
    _setStatus(i18n.f1("profiles.load_failed", listed.message), "error")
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
  if authIndex == 2 then authMethod = "agent" end if
  keyIndex = darkform.comboIndex(form.keyBox)
  if keyIndex < 0 then keyIndex = 0 end if
  keyId = void
  if keyIndex > 0 and keyIndex < len(form.keyIds) then keyId = form.keyIds[keyIndex] end if
  if name == "" then return _error(4801, i18n.t("profile.error.name")) end if
  if host == "" then return _error(4802, i18n.t("profile.error.host")) end if
  if port < 0 then return _error(4803, i18n.t("profile.error.port")) end if
  if user == "" then return _error(4804, i18n.t("profile.error.user")) end if
  agentFingerprint = ""
  if authMethod == "publickey" and typeof(keyId) != "int" then
    return _error(4805, i18n.t("profile.error.key"))
  end if
  if authMethod == "agent" then
    if typeof(keyId) != "string" then return _error(4805, i18n.t("profile.error.agent")) end if
    agentFingerprint = keyId
  end if
  if authMethod != "publickey" then keyId = void end if
  return [name, host, port, user, secret, mode, windowSeconds, allowlist, authMethod, keyId, agentFingerprint]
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
  agentFingerprint = values[10]
  saved = try(profiles.save(_vault, form.profileId, name, host, port, user, authMethod, keyId,
    agentFingerprint, mode, allowlist, windowSeconds, secret))
  if typeof(saved) == "error" then
    _profileError(form, saved.message)
    return ""
  end if
  form.profileId = saved
  _revokeSudo(saved)
  return "ok"
end function

// Read public identities from the local SSH agent on a background thread.
// @param _ignored Unused argument required by the worker entry point.
function _agentKeysWorker(_ignored)
  return agent.identities()
end function

// Load the agent identities offered by the profile editor.
function _profileAgentKeys()
  worker = Thread(_agentKeysWorker, "agent-identities")
  if not worker.Start(void) then
    worker.Close()
    return []
  end if
  listed = try(_waitWorker(worker, true))
  if typeof(listed) != "array" then return [] end if
  return listed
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
  title = i18n.t("profile.title.new")
  if profile != void then
    profileId = profile.id
    profileName = profile.name
    profileHost = profile.host
    profilePort = "" + profile.port
    profileUser = profile.username
    sudoModeIndex = sudo.modeIndex(profile.sudoMode)
    sudoWindowIndex = sudo.windowIndex(profile.sudoWindowSeconds)
    sudoAllowlistText = profile.sudoAllowlist
    title = i18n.t("profile.title.edit")
  end if
  agentKeys = _profileAgentKeys()
  owner = _win
  state = darkform.create(owner, title, i18n.t("profile.subtitle"), 600, 668)
  if typeof(state) == "error" then
    darkform.alert(app, owner, i18n.t("profile.alert"), state.message)
    return "cancel"
  end if
  keyRecords = try(keystore.list(_vault))
  if typeof(keyRecords) == "error" then keyRecords = [] end if
  keyLabels = [i18n.t("profile.key.none")]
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
  if profile != void and profile.authMethod == "agent" then authIndex = 2 end if
  for each identity in agentKeys
    label = i18n.f2("profile.key.agent_label", identity.algorithm, identity.fingerprint)
    keyLabels = keyLabels + [label]
    keyIds = keyIds + [identity.fingerprint]
    if authIndex == 2 and profile.agentFingerprint == identity.fingerprint then keyIndex = len(keyIds) - 1 end if
  end for
  if authIndex == 2 and keyIndex == 0 and profile.agentFingerprint != "" then
    keyLabels = keyLabels + [i18n.f1("profile.key.missing_agent", profile.agentFingerprint)]
    keyIds = keyIds + [profile.agentFingerprint]
    keyIndex = len(keyIds) - 1
  end if
  darkform.label(state, i18n.t("profile.field.name"), 24, 80, 552, 20, "head")
  nameEdit = darkform.edit(state, 24, 102, 552, 32, profileName, "text")
  darkform.label(state, i18n.t("profile.field.host"), 24, 142, 340, 20, "head")
  hostEdit = darkform.edit(state, 24, 164, 340, 32, profileHost, "text")
  darkform.label(state, i18n.t("profile.field.port"), 376, 142, 200, 20, "head")
  portEdit = darkform.edit(state, 376, 164, 200, 32, profilePort, "text")
  darkform.label(state, i18n.t("profile.field.user"), 24, 204, 552, 20, "head")
  userEdit = darkform.edit(state, 24, 226, 552, 32, profileUser, "text")
  darkform.label(state, i18n.t("profile.field.auth"), 24, 266, 260, 20, "head")
  authBox = darkform.combo(state, 24, 288, 260, [i18n.t("profile.auth.password"), i18n.t("profile.auth.key"), i18n.t("profile.auth.agent")], authIndex)
  darkform.label(state, i18n.t("profile.field.key"), 316, 266, 260, 20, "head")
  keyBox = darkform.combo(state, 316, 288, 260, keyLabels, keyIndex)
  darkform.label(state, i18n.t("profile.field.password"), 24, 328, 552, 20, "head")
  secretEdit = darkform.edit(state, 24, 350, 552, 32, "", "password")
  darkform.label(state, i18n.t("profile.field.sudo"), 24, 390, 280, 20, "head")
  sudoModes = [i18n.t("profile.sudo.none"), i18n.t("profile.sudo.assist"), i18n.t("profile.sudo.nopasswd")]
  sudoModeBox = darkform.combo(state, 24, 412, 280, sudoModes, sudoModeIndex)
  darkform.label(state, i18n.t("profile.field.window"), 316, 390, 260, 20, "head")
  sudoWindows = [i18n.t("profile.sudo.window.ask"), i18n.t("profile.sudo.window.5"), i18n.t("profile.sudo.window.15"), i18n.t("profile.sudo.window.60")]
  sudoWindowBox = darkform.combo(state, 316, 412, 260, sudoWindows, sudoWindowIndex)
  darkform.label(state, i18n.t("profile.field.allowlist"), 24, 452, 552, 20, "head")
  allowlistEdit = darkform.edit(state, 24, 474, 552, 32, sudoAllowlistText, "text")
  darkform.label(state, i18n.t("profile.note.assist"), 24, 514, 552, 34, "note")
  darkform.label(state, i18n.t("profile.note.agent"), 24, 552, 552, 20, "note")
  errorIndex = darkform.label(state, "", 24, 584, 552, 20, "error")
  darkform.addButton(state, 312, 616, 140, 34, i18n.t("common.save"), "primary", "ok")
  darkform.addButton(state, 464, 616, 112, 34, i18n.t("common.cancel"), "normal", "cancel")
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
    _setStatus(i18n.t("profile.saved"))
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
    _setStatus(i18n.t("profiles.select_first"))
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
    _setStatus(i18n.t("profiles.select_first"))
    return 0
  end if
  owner = _win
  confirmed = darkform.confirm(_app, owner, i18n.t("profile.delete.title"), i18n.f1("profile.delete.confirm", profile.name), i18n.t("common.delete"), "danger")
  if not confirmed then return 0 end if
  removed = try(profiles.remove(_vault, profile.id))
  if typeof(removed) == "error" then
    darkform.alert(_app, owner, i18n.t("profile.delete.failed"), removed.message)
    return 0
  end if
  _revokeSudo(profile.id)
  refreshProfiles()
  _setStatus(i18n.t("profile.deleted"))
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

// ---------------------------------------------------------------------------
// Key import and export
// ---------------------------------------------------------------------------

// Strips directories and the extension from a dialog path.
// @internal
function _fileStem(path)
  name = path
  start = 0
  for i = 0 to len(name) - 1
    if name[i] == "\\" or name[i] == "/" then start = i + 1 end if
  end for
  name = str.substr(name, start, len(name) - start)
  stop = len(name)
  if len(name) > 1 then
    for i = 1 to len(name) - 1
      if name[i] == "." then stop = i end if
    end for
  end if
  return str.substr(name, 0, stop)
end function

// Reduces a label to a safe file name stem. Non-ASCII characters become
// separators so the suggested name is portable.
// @internal
function _fileSafeStem(label)
  text = str.trim(label)
  output = ""
  for i = 0 to len(text) - 1
    ch = text[i]
    raw = bytes(ch)
    code = 0
    if len(raw) > 0 then code = raw[0] end if
    keep = (code >= 48 and code <= 57) or (code >= 65 and code <= 90) or (code >= 97 and code <= 122) or code == 45 or code == 95 or code == 46
    if keep then
      output = output + ch
    else
      output = output + "-"
    end if
    if len(output) >= 48 then break end if
  end for
  while len(output) > 0 and str.startsWith(output, "-")
    output = str.substr(output, 1, len(output) - 1)
  end while
  while len(output) > 0 and str.endsWith(output, "-")
    output = str.substr(output, 0, len(output) - 1)
  end while
  if output == "" then output = "ssh-key" end if
  return output
end function

// Maps an import or export error to localized text. Technical module text stays
// English, but the common user-facing failures have their own sentence.
// @internal
function _keyMessage(result)
  if typeof(result) != "error" then return "" end if
  if result.code == keyfile.ERR_PASSPHRASE_REQUIRED then return i18n.t("keys.import.error.passphrase") end if
  if result.code == keyfile.ERR_PASSPHRASE_WRONG then return i18n.t("keys.import.error.passphrase") end if
  if result.code == keyfile.ERR_FORMAT then return i18n.t("keys.import.error.format") end if
  if result.code == keyfile.ERR_MALFORMED then return i18n.t("keys.import.error.malformed") end if
  if result.code == keyfile.ERR_ENCRYPTION then return i18n.t("keys.import.error.encryption") end if
  if result.code == keyfile.ERR_NOT_EXPORTABLE then return i18n.t("keys.import.error.not_exportable") end if
  if result.code == keyfile.ERR_KEY_TYPE then return i18n.t("keys.import.error.key_type") end if
  if result.code == keyfile.ERR_TOO_LARGE then return i18n.t("keys.import.error.too_large") end if
  return result.message
end function

// @internal
function _keyWorker(request)
  format = request[0]
  data = request[1]
  passphrase = request[2]
  if format == "import" then return keyimport.parse(data, passphrase) end if
  if format == "openssh" or format == "openssh-enc" then return keyexport.openssh(data, data.label, passphrase) end if
  if format == "ppk" or format == "ppk-enc" then return keyexport.ppk(data, data.label, passphrase) end if
  if format == "ppk3" or format == "ppk3-enc" then return keyexport.ppk3(data, data.label, passphrase) end if
  if format == "pkcs8" or format == "pkcs8-enc" then return keyexport.pkcs8Pem(data, passphrase) end if
  if format == "pkcs1" then return keyexport.pkcs1Pem(data) end if
  return error(keyfile.ERR_FORMAT, "Unknown export format")
end function

// Keep Argon2, bcrypt and PBKDF2 off the GUI thread.
// @internal
function _keyJob(request)
  worker = Thread(_keyWorker, "key-format")
  if not worker.Start(request) then
    worker.Close()
    return _error(4815, i18n.t("status.thread_failed"))
  end if
  return _waitWorker(worker, true)
end function

// Parses a key file, asking for the passphrase when the format needs one.
// Returns void when the user cancels the prompt.
// @internal
function _parseKeyFile(data, owner)
  global _app
  result = try(_keyJob(["import", data, ""]))
  if typeof(result) != "error" then return result end if
  if result.code != keyfile.ERR_PASSPHRASE_REQUIRED and result.code != keyfile.ERR_PASSPHRASE_WRONG then return result end if
  for attempt = 1 to 3
    passphrase = prompt.ask(_app, owner, i18n.t("keys.import.passphrase.title"), i18n.t("keys.import.passphrase.prompt"), true)
    if passphrase == "" then return void end if
    result = try(_keyJob(["import", data, passphrase]))
    if typeof(result) != "error" then return result end if
    if result.code != keyfile.ERR_PASSPHRASE_WRONG then return result end if
  end for
  return result
end function

// @internal
function _importLabel(key, path)
  label = keyfile.cleanLabel(key.label)
  if label == "" then label = keyfile.cleanLabel(_fileStem(path)) end if
  if label == "" then label = "ssh-key" end if
  return label
end function

// Stores an imported key under a unique label, asking again when the name is
// taken. Returns true, an error, or void when the user cancels the name dialog.
// @internal
function _storeImportedKey(key, label, owner)
  global _vault
  current = label
  for attempt = 1 to 5
    key.label = current
    created = try(keystore.create(_vault, key))
    if typeof(created) != "error" then return true end if
    if created.code != 4501 then return created end if
    entered = _askKeyLabel(owner, i18n.t("keys.import.name.title"), i18n.t("keys.name.subtitle"), i18n.t("keys.name.prompt"), current, i18n.f1("keys.import.name_taken", current))
    if entered == "" or entered == "cancel" then return void end if
    current = entered
  end for
  return _error(4813, i18n.t("keys.import.name_failed"))
end function

// Loads the private material of a stored key into a KeyData for the exporters.
// ECDSA needs the public point in addition to the scalar.
// @internal
function _exportKeyData(record)
  global _vault
  privateKey = try(keystore.loadPrivate(_vault, record.id))
  if typeof(privateKey) == "error" then return privateKey end if
  point = void
  if record.keyType == "ecdsa-sha2-nistp256" then
    point = try(clientkey.publicPoint(record.publicBlob))
    if typeof(point) == "error" then
      crypto.secureZero(privateKey)
      return point
    end if
  end if
  return keyfile.KeyData(record.label, record.keyType, privateKey, point, record.publicBlob, record.label, "export")
end function

// @internal
function _onExportFormat(state, id)
  global _exportForm
  if id != "export" and id != "ok" then return "" end if
  if _exportForm is void then return "" end if
  index = darkform.comboIndex(_exportForm.combo)
  if index < 0 or index >= len(_exportForm.formats) then return "" end if
  return _exportForm.formats[index]
end function

// Asks for the output format. Returns the format id, "cancel" or an error.
// @internal
function _askExportFormat(owner, record)
  global _app
  global _exportForm
  formats = ["openssh"]
#if TARGET_OS == "windows"
  formats = formats + ["ppk", "ppk-enc"]
#endif
  selected = len(formats)
  formats = formats + ["openssh-enc", "ppk3", "ppk3-enc"]
  if record.keyType != "ssh-ed25519" then
    formats = formats + ["pkcs8"]
#if TARGET_OS == "windows"
    formats = formats + ["pkcs8-enc"]
#endif
  end if
  if record.keyType == "ssh-rsa" then formats = formats + ["pkcs1"] end if
  labels = []
  for each format in formats
    labels = labels + [i18n.t("keys.format." + str.replaceAll(format, "-", "_"))]
  end for
  state = darkform.create(owner, i18n.t("keys.export.title"), i18n.f1("keys.export.subtitle", record.label + " (" + record.keyType + ")"), 640, 268)
  if typeof(state) == "error" then return state end if
  darkform.label(state, i18n.t("keys.export.format"), 24, 78, 592, 20, "note")
  combo = darkform.combo(state, 24, 100, 592, labels, selected)
  darkform.label(state, i18n.t("keys.export.warning"), 24, 142, 592, 44, "error")
  darkform.addButton(state, 24, 210, 170, 34, i18n.t("keys.export.action"), "normal", "export")
  darkform.addButton(state, 446, 210, 170, 34, i18n.t("common.cancel"), "normal", "cancel")
  _exportForm = ExportForm(state, combo, formats)
  choice = darkform.ask(_app, owner, state, _onExportFormat)
  _exportForm = void
  return choice
end function

// @internal
function _onExportPassphrase(state, id)
  global _exportPassForm
  if id != "export" and id != "ok" then return "" end if
  form = _exportPassForm
  if form is void then return "" end if
  first = darkform.text(form.firstEdit)
  repeated = darkform.text(form.repeatEdit)
  if len(first) < 8 then
    darkform.setLabel(form.form, form.statusIndex, i18n.t("keys.export.passphrase.length"))
    darkform.setLabelKind(form.form, form.statusIndex, "error")
    return ""
  end if
  if first != repeated then
    darkform.setLabel(form.form, form.statusIndex, i18n.t("keys.export.passphrase.mismatch"))
    darkform.setLabelKind(form.form, form.statusIndex, "error")
    return ""
  end if
  form.passphrase = first
  return "export"
end function

// Asks for a passphrase twice. Returns "" when the user cancels.
// @internal
function _askExportPassphrase(owner)
  global _app
  global _exportPassForm
  state = darkform.create(owner, i18n.t("keys.export.passphrase.title"), i18n.t("keys.export.passphrase.subtitle"), 560, 326)
  if typeof(state) == "error" then return "" end if
  darkform.label(state, i18n.t("keys.export.passphrase.first"), 24, 78, 512, 20, "note")
  firstEdit = darkform.edit(state, 24, 100, 512, 30, "", "password")
  darkform.label(state, i18n.t("keys.export.passphrase.repeat"), 24, 142, 512, 20, "note")
  repeatEdit = darkform.edit(state, 24, 164, 512, 30, "", "password")
  statusIndex = darkform.label(state, "", 24, 202, 512, 40, "note")
  darkform.addButton(state, 24, 262, 160, 34, i18n.t("keys.export.action"), "normal", "export")
  darkform.addButton(state, 376, 262, 160, 34, i18n.t("common.cancel"), "normal", "cancel")
  form = ExportPassForm(state, firstEdit, repeatEdit, statusIndex, "")
  _exportPassForm = form
  outcome = darkform.ask(_app, owner, state, _onExportPassphrase)
  _exportPassForm = void
  if outcome != "export" then return "" end if
  return form.passphrase
end function

// Confirms, then writes one stored key to a user-chosen file. The private
// material is wiped after it has been rendered; the dialog path never contains
// a secret.
// @internal
function _exportKey(form, record)
  global _app
  owner = darkform.window(form.form)
  confirmed = darkform.confirm(_app, owner, i18n.t("keys.export.title"), i18n.t("keys.export.confirm"), i18n.t("keys.export.action"), "danger")
  if not confirmed then return "" end if
  format = _askExportFormat(owner, record)
  if typeof(format) == "error" then
    _keyStatus(form, format.message, "error")
    return ""
  end if
  if format == "" or format == "cancel" then return "" end if
  passphrase = ""
  if str.endsWith(format, "-enc") then
    passphrase = _askExportPassphrase(owner)
    if passphrase == "" then return "" end if
  end if
  filter = i18n.t("keys.filter.all")
  extension = "pem"
  if format == "openssh" or format == "openssh-enc" then
    filter = i18n.t("keys.filter.openssh")
    extension = "key"
  end if
  if str.startsWith(format, "ppk") then
    filter = i18n.t("keys.filter.ppk")
    extension = "ppk"
  end if
  path = MiniGui.Dialog.fileWithPath(_app, i18n.t("keys.export.save"), filter, true, _fileSafeStem(record.label), extension)
  if typeof(path) == "error" then
    _keyStatus(form, path.message, "error")
    return ""
  end if
  if path == "" then return "" end if
  replace = file.fileExists(path)
  if replace then
    allowed = darkform.confirm(_app, owner, i18n.t("sftp.replace.title"), i18n.f1("sftp.replace.local", path), i18n.t("common.replace"), "danger")
    if not allowed then return "" end if
  end if
  data = _exportKeyData(record)
  if typeof(data) == "error" then
    _keyStatus(form, _keyMessage(data), "error")
    return ""
  end if
  text = try(_keyJob([format, data, passphrase]))
  crypto.secureZero(data.privateKey)
  if typeof(text) == "error" then
    _keyStatus(form, _keyMessage(text), "error")
    return ""
  end if
  encoded = bytes(text)
  written = try(publishfile.savePrivate(path, encoded, replace))
  crypto.secureZero(encoded)
  if typeof(written) == "error" then
    _keyStatus(form, written.message, "error")
    return ""
  end if
  _keyStatus(form, i18n.f1("keys.export.done", _fileStem(path)), "note")
  return ""
end function

// @internal
function _onNameForm(state, id)
  global _nameForm
  if id != "ok" then return "" end if
  form = _nameForm
  if form is void then return "" end if
  label = keyfile.cleanLabel(darkform.text(form.edit))
  if label == "" then
    darkform.setLabel(form.form, form.statusIndex, i18n.t("keys.name.empty"))
    darkform.setLabelKind(form.form, form.statusIndex, "error")
    return ""
  end if
  if form.algorithm is not void then form.ed = darkform.comboIndex(form.algorithm) == 1 end if
  return label
end function

// Asks for a key label with a prefilled suggestion. `note` is shown as an error
// below the field, for a taken name. Returns the cleaned label or "" when the
// user cancels.
// @internal
function _askKeyLabel(owner, title, subtitle, promptText, suggestion, note = "", generating = false)
  global _app
  global _nameForm
  state = darkform.create(owner, title, subtitle, 560, 262)
  if typeof(state) == "error" then return "" end if
  fieldWidth = 512
  picker = void
  if generating then
    fieldWidth = 288
    darkform.label(state, i18n.t("keys.algorithm"), 326, 78, 210, 20, "note")
  end if
  darkform.label(state, promptText, 24, 78, fieldWidth, 20, "note")
  edit = darkform.edit(state, 24, 100, fieldWidth, 30, suggestion, "text")
  if generating then picker = darkform.combo(state, 326, 100, 210, ["ECDSA P-256", "Ed25519"], 0) end if
  statusIndex = darkform.label(state, note, 24, 142, 512, 40, "note")
  if note != "" then darkform.setLabelKind(state, statusIndex, "error") end if
  darkform.addButton(state, 24, 198, 160, 34, i18n.t("common.ok"), "primary", "ok")
  darkform.addButton(state, 376, 198, 160, 34, i18n.t("common.cancel"), "normal", "cancel")
  form = NameForm(state, edit, statusIndex, picker, false)
  _nameForm = form
  outcome = darkform.ask(_app, owner, state, _onNameForm)
  _nameForm = void
  if outcome == "cancel" or outcome == "" then return "" end if
  if generating then return [outcome, form.ed] end if
  return outcome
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
    choice = _askKeyLabel(owner, i18n.t("keys.name.title"), i18n.t("keys.name.subtitle"), i18n.t("keys.name.prompt"), "", "", true)
    if typeof(choice) != "array" then return "" end if
    pair = void
    if choice[1] then
      pair = try(clientkey.generateEd(choice[0]))
    else
      pair = try(clientkey.generate(choice[0]))
    end if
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
    _keyStatus(form, i18n.t("keys.generated"), "note")
    return ""
  end if
  if id == "public" then
    index = darkform.listIndex(form.list)
    if index < 0 or index >= len(form.items) then
      _keyStatus(form, i18n.t("keys.select_first"), "error")
      return ""
    end if
    record = form.items[index]
    line = try(keystore.publicLine(record))
    if typeof(line) == "error" then
      _keyStatus(form, line.message, "error")
      return ""
    end if
    darkform.showText(_app, owner, i18n.f1("keys.public.title", record.label), i18n.t("keys.public.hint"), line)
    return ""
  end if
  if id == "import" then
    path = MiniGui.Dialog.fileWithPath(_app, i18n.t("keys.import.title"), i18n.t("keys.import.filter"), false, "", "")
    if typeof(path) == "error" then
      _keyStatus(form, path.message, "error")
      return ""
    end if
    if path == "" then return "" end if
    raw = try(fs.readAllBytes(path))
    if typeof(raw) == "error" then
      _keyStatus(form, raw.message, "error")
      return ""
    end if
    key = _parseKeyFile(raw, owner)
    if typeof(key) == "error" then
      _keyStatus(form, _keyMessage(key), "error")
      return ""
    end if
    if key is void then return "" end if
    chosen = _askKeyLabel(owner, i18n.t("keys.import.name.title"), i18n.t("keys.name.subtitle"), i18n.t("keys.name.prompt"), _importLabel(key, path))
    if chosen == "" or chosen == "cancel" then
      keyfile.close(key)
      return ""
    end if
    stored = _storeImportedKey(key, chosen, owner)
    label = key.label
    keyfile.close(key)
    if typeof(stored) == "error" then
      _keyStatus(form, stored.message, "error")
      return ""
    end if
    if stored is void then return "" end if
    refreshKeys()
    _keyStatus(form, i18n.f1("keys.import.done", label), "note")
    return ""
  end if
  if id == "export" then
    index = darkform.listIndex(form.list)
    if index < 0 or index >= len(form.items) then
      _keyStatus(form, i18n.t("keys.select_first"), "error")
      return ""
    end if
    return _exportKey(form, form.items[index])
  end if
  if id == "rename" then
    index = darkform.listIndex(form.list)
    if index < 0 or index >= len(form.items) then
      _keyStatus(form, i18n.t("keys.select_first"), "error")
      return ""
    end if
    record = form.items[index]
    label = _askKeyLabel(owner, i18n.t("keys.rename.title"), i18n.t("keys.name.subtitle"), i18n.t("keys.name.prompt"), record.label)
    if label == "" or label == "cancel" or label == record.label then return "" end if
    renamed = try(keystore.rename(_vault, record.id, label))
    if typeof(renamed) == "error" then
      if renamed.code == 4501 then
        _keyStatus(form, i18n.f1("keys.import.name_taken", label), "error")
      else
        _keyStatus(form, renamed.message, "error")
      end if
      return ""
    end if
    refreshKeys()
    _keyStatus(form, i18n.f1("keys.renamed", label), "note")
    return ""
  end if
  if id == "remove" then
    index = darkform.listIndex(form.list)
    if index < 0 or index >= len(form.items) then
      _keyStatus(form, i18n.t("keys.select_first"), "error")
      return ""
    end if
    record = form.items[index]
    confirmed = darkform.confirm(_app, owner, i18n.t("keys.delete.title"), i18n.f1("keys.delete.confirm", record.label), i18n.t("common.delete"), "danger")
    if not confirmed then return "" end if
    used = try(keystore.inUse(_vault, record.id))
    if typeof(used) == "error" then
      _keyStatus(form, used.message, "error")
      return ""
    end if
    if used then
      _keyStatus(form, i18n.t("keys.in_use"), "error")
      return ""
    end if
    removed = try(keystore.remove(_vault, record.id))
    if typeof(removed) == "error" then
      _keyStatus(form, removed.message, "error")
      return ""
    end if
    refreshKeys()
    _keyStatus(form, i18n.t("keys.deleted"), "note")
    return ""
  end if
  return ""
end function

// @internal
function onKeys(ui, event)
  global _app
  global _keyForm
  global _win
  owner = _win
  state = darkform.create(owner, i18n.t("keys.title"), i18n.t("keys.subtitle"), 720, 470)
  if typeof(state) == "error" then
    darkform.alert(_app, owner, i18n.t("keys.title"), state.message)
    return 0
  end if
  list = darkform.listbox(state, 24, 80, 672, 240, [], -1)
  statusIndex = darkform.label(state, "", 24, 330, 672, 20, "note")
  darkform.addButton(state, 24, 362, 154, 34, i18n.t("keys.new"), "normal", "generate")
  darkform.addButton(state, 190, 362, 182, 34, i18n.t("keys.public"), "normal", "public")
  darkform.addButton(state, 384, 362, 150, 34, i18n.t("keys.import"), "normal", "import")
  darkform.addButton(state, 546, 362, 150, 34, i18n.t("keys.export"), "normal", "export")
  darkform.addButton(state, 24, 404, 110, 34, i18n.t("common.delete"), "danger", "remove")
  darkform.addButton(state, 146, 404, 140, 34, i18n.t("keys.rename"), "normal", "rename")
  darkform.addButton(state, 586, 404, 110, 34, i18n.t("common.close"), "normal", "close")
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

// Wait for a worker while processing desktop events, cancellation and progress updates.
// @param worker Background thread whose result is awaited.
// @param pumpTerminals Whether to service terminal output during the wait.
// @param browser Optional SFTP browser whose cancellation requests should be monitored.
// @param request Optional setup request carrying cancellation information.
// @param progress Optional log recovery counters to display.
function _waitWorker(worker, pumpTerminals, browser = void, request = void, progress = void)
  global _cancelledSftpDial
  interrupted = false
  previous = -1
  while not worker.Join(10)
    if progress is not void then
      total = 0
      done = 0
      synchronized(progress.lock)
        total = progress.total
        done = progress.done
      end synchronized
      if total > 0 and done != previous then
        _setStatus(i18n.f2("logs.progress", done, total), "busy")
        previous = done
      end if
    end if
    if _shellOpen then _pumpDesktop() end if
    if pumpTerminals then pumpSessions() end if
    if not interrupted and files.openingCancelled(browser) then
      if request[0] == "connect" then
        // Wake a pending SSH read. A DNS lookup can still finish in the
        // background and is reaped without ever sending credentials.
        transport.cancelDial(request[4])
        _cancelledSftpDial = worker
        return void
      end if
      // An authentication worker may still be using decrypted key material.
      // Interrupt only the SFTP socket and join before wiping those buffers.
      transport.interrupt(request[1])
      interrupted = true
    end if
  end while
  result = try(worker.Result())
  worker.Close()
  return result
end function

// Finish cleanup of a cancelled SFTP connection attempt once its worker stops.
function _reapSftpDial()
  global _cancelledSftpDial
  worker = _cancelledSftpDial
  if worker is void then return true end if
  if not worker.Join(0) then return false end if
  result = try(worker.Result())
  worker.Close()
  _cancelledSftpDial = void
  if typeof(result) == "struct" then transport.close(result) end if
  return true
end function

// Rotate the master password and protected records outside the UI thread.
// @param request Vault, log directory, current password and replacement password.
function _changePasswordWorker(request)
  return passwordchange.change(request[0], request[1], request[2], request[3])
end function

// Resume interrupted log replacements on a background worker.
// @param request Vault, log directory, retention period and recovery progress.
function _recoverLogWorker(request)
  paths.protectLogs(request[1])
  passwordchange.recover(request[0], request[1], request[3])
  if request[2] > 0 then
    cleaned = try(logpolicy.expire(request[0], request[1], request[2], time.datetime.nowUnixMillisUtc()))
    if typeof(cleaned) == "error" then return false end if
  end if
  return true
end function

// Complete pending log recovery and apply the configured retention period.
// @param directory Directory containing pending and completed session logs.
// @param days Retention period in days, zero to keep all logs.
function _recoverLogs(directory, days = 0)
  global _vault
  worker = Thread(_recoverLogWorker, "vault-log-recovery")
  progress = passwordchange.newProgress()
  defer progress.lock.close()
  if not worker.Start([_vault, directory, days, progress]) then
    worker.Close()
    return _error(4850, i18n.t("password.error.start"))
  end if
  return _waitWorker(worker, false, void, void, progress)
end function

// Collect the password change inputs and track the background vault update.
// @param form Password change form containing the submitted fields.
function _changeMasterPassword(form)
  global _vault
  global _sessions
  current = darkform.text(form.currentEdit)
  fresh = darkform.text(form.newEdit)
  repeated = darkform.text(form.repeatEdit)
  if current == "" then
    _passwordStatus(form, i18n.t("password.error.current"), "error")
    return ""
  end if
  if len(fresh) < 8 then
    _passwordStatus(form, i18n.t("password.error.length"), "error")
    return ""
  end if
  if fresh != repeated then
    _passwordStatus(form, i18n.t("password.error.mismatch"), "error")
    return ""
  end if
  for each tab in _sessions
    if not tab.closed then
      _passwordStatus(form, i18n.t("password.error.sessions"), "error")
      return ""
    end if
  end for
  directory = try(_logsDirectory())
  if typeof(directory) == "error" then
    _passwordStatus(form, directory.message, "error")
    return ""
  end if
  worker = Thread(_changePasswordWorker, "vault-password-change")
  if not worker.Start([_vault, directory, current, fresh]) then
    worker.Close()
    _passwordStatus(form, i18n.t("password.error.start"), "error")
    return ""
  end if
  _passwordStatus(form, i18n.t("password.busy"), "busy")
  changed = try(_waitWorker(worker, false))
  if typeof(changed) == "error" then
    _passwordStatus(form, changed.message, "error")
    return ""
  end if
  recovered = try(_recoverLogs(directory))
  if recovered != true then
    _passwordStatus(form, i18n.t("password.pending"), "error")
    return ""
  end if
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
  state = darkform.create(owner, i18n.t("password.title"), i18n.t("password.subtitle"), 560, 420)
  if typeof(state) == "error" then
    darkform.alert(_app, owner, i18n.t("settings.password"), state.message)
    return ""
  end if
  darkform.label(state, i18n.t("password.current"), 24, 80, 512, 20, "head")
  currentEdit = darkform.edit(state, 24, 102, 512, 32, "", "password")
  darkform.label(state, i18n.t("password.new"), 24, 150, 512, 20, "head")
  newEdit = darkform.edit(state, 24, 172, 512, 32, "", "password")
  darkform.label(state, i18n.t("password.repeat"), 24, 220, 512, 20, "head")
  repeatEdit = darkform.edit(state, 24, 242, 512, 32, "", "password")
  darkform.label(state, i18n.t("password.note"), 24, 292, 512, 40, "note")
  errorIndex = darkform.label(state, "", 24, 344, 512, 20, "error")
  darkform.addButton(state, 254, 378, 170, 34, i18n.t("password.button"), "primary", "ok")
  darkform.addButton(state, 436, 378, 100, 34, i18n.t("common.cancel"), "normal", "cancel")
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
      _settingsStatus(form, i18n.t("password.changed_note"), "note")
      _setStatus(i18n.t("password.changed"))
    end if
    return ""
  end if
  if id == "hostremove" then
    index = darkform.listIndex(form.hostList)
    if index < 0 or index >= len(form.hostKeys) then
      _settingsStatus(form, i18n.t("settings.hosts.select"), "error")
      return ""
    end if
    record = form.hostKeys[index]
    confirmed = darkform.confirm(_app, owner, i18n.t("settings.hosts.remove_title"), i18n.f1("settings.hosts.remove_confirm", record.hostKey), i18n.t("common.remove"), "danger")
    if not confirmed then return "" end if
    cut = str.lastIndexOf(record.hostKey, ":")
    if cut <= 0 then
      _settingsStatus(form, i18n.t("settings.hosts.bad_host"), "error")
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
    _settingsStatus(form, i18n.t("settings.hosts.removed"), "note")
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
    langs = i18n.languages()
    languageIndex = darkform.comboIndex(form.languageBox)
    if languageIndex < 0 or languageIndex >= len(langs) then languageIndex = 0 end if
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
    languageCode = ""
    if len(langs) > 0 then languageCode = langs[languageIndex] end if
    if languageCode != "" and languageCode != i18n.language() then
      switched = try(i18n.setLanguage(languageCode))
      if typeof(switched) == "error" then
        _settingsStatus(form, switched.message, "error")
        return ""
      end if
      try(i18n.saveCode(languageCode))
      _retranslateShell()
    end if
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
  owner = _win
  faces = _fontFaces()
  sizes = _fontSizes()
  timeouts = _timeoutValues()
  typingIndex = 0
  if _typingMode then typingIndex = 1 end if
  state = darkform.create(owner, i18n.t("settings.title"), i18n.t("settings.subtitle"), 600, 880)
  if typeof(state) == "error" then
    darkform.alert(_app, owner, i18n.t("settings.title"), state.message)
    return 0
  end if
  darkform.label(state, i18n.t("settings.section.appearance"), 24, 78, 552, 20, "head")
  darkform.label(state, i18n.t("settings.font"), 24, 104, 260, 20, "head")
  faceBox = darkform.combo(state, 24, 126, 260, faces, _indexOfText(faces, _settingsFontFace))
  darkform.label(state, i18n.t("settings.size"), 316, 104, 260, 20, "head")
  sizeBox = darkform.combo(state, 316, 126, 260, _sizeLabels(), _indexOfInt(sizes, _settingsFontSize))
  darkform.label(state, i18n.t("settings.language"), 24, 178, 260, 20, "head")
  languageBox = darkform.combo(state, 24, 200, 260, _languageLabels(), _languageIndex())
  darkform.label(state, i18n.t("settings.language.note"), 316, 172, 260, 60, "note")
  darkform.label(state, i18n.t("settings.section.connection"), 24, 300, 552, 20, "head")
  darkform.label(state, i18n.t("settings.timeout"), 24, 326, 260, 20, "head")
  timeoutBox = darkform.combo(state, 24, 348, 260, _timeoutLabels(), _indexOfInt(timeouts, _settingsTimeoutSeconds))
  darkform.label(state, i18n.t("settings.timeout.note"), 24, 384, 260, 48, "note")
  darkform.label(state, i18n.t("settings.typing"), 316, 326, 260, 20, "head")
  typingBox = darkform.combo(state, 316, 348, 260, _typingLabels(), typingIndex)
  darkform.label(state, i18n.t("settings.typing.note"), 316, 384, 260, 48, "note")
  darkform.label(state, i18n.t("settings.hosts"), 24, 446, 552, 20, "head")
  darkform.label(state, i18n.t("settings.hosts.note"), 24, 470, 552, 20, "note")
  hostList = darkform.listbox(state, 24, 494, 552, 120, [], -1)
  darkform.addButton(state, 24, 622, 220, 32, i18n.t("settings.hosts.remove"), "normal", "hostremove")
  darkform.label(state, i18n.t("settings.password"), 24, 674, 552, 20, "head")
  darkform.label(state, i18n.t("settings.password.note"), 24, 698, 552, 40, "note")
  darkform.addButton(state, 24, 740, 240, 34, i18n.t("settings.password.button"), "normal", "password")
  errorIndex = darkform.label(state, "", 24, 784, 552, 20, "error")
  darkform.addButton(state, 312, 818, 140, 34, i18n.t("common.save"), "primary", "ok")
  darkform.addButton(state, 464, 818, 112, 34, i18n.t("common.cancel"), "normal", "cancel")
  form = SettingsForm(state, faceBox, sizeBox, timeoutBox, typingBox, hostList, [], languageBox, errorIndex)
  _settingsForm = form
  refreshSettingsHosts()
  result = darkform.ask(_app, owner, state, _onSettingsAction)
  _settingsForm = void
  if result == "ok" then _setStatus(i18n.t("settings.saved")) end if
  return 0
end function

// ---------------------------------------------------------------------------
// Tabs and pages
// ---------------------------------------------------------------------------

function _tabTitles()
  global _sessions
  titles = [i18n.t("tabs.profiles")]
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
  visible = tab != void and not tab.closed
  button.show(_bFiles, visible)
  button.show(_bForward, visible)
  if visible then _forwardCaption(tab) end if
  button.show(_bStats, tab != void)
  if visible then _refreshTabAiCaption() end if
  button.show(_bTabAi, visible)
  return 0
end function

// Rebuilds the captions of the main window in the selected language. Dialogs
// that are already open keep the language they were built with; the next one
// opens translated. Terminal contents and running session titles stay as they
// are.
// @internal
function _retranslateShell()
  global _hint
  global _bLogs
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi
  global _bSettings
  global _bFiles
  global _bStats
  global _statusKind
  global _win
  if _win is not void then surface.setTitle(_surface, i18n.f1("app.title", version.APP_VERSION)) end if
  if _hint is not void then MiniGui.Control.setText(_hint, i18n.t("toolbar.hint")) end if
  button.setText(_bConnect, i18n.t("toolbar.connect"))
  button.setText(_bNew, i18n.t("toolbar.new_profile"))
  button.setText(_bEdit, i18n.t("toolbar.edit"))
  button.setText(_bDelete, i18n.t("toolbar.delete"))
  button.setText(_bKeys, i18n.t("toolbar.keys"))
  button.setText(_bAi, _aiModeLabel())
  button.setText(_bSettings, i18n.t("toolbar.settings"))
  button.setText(_bLogs, i18n.t("toolbar.logs"))
  button.setText(_bFiles, i18n.t("toolbar.sftp"))
  _forwardCaption(_activeTab())
  button.setText(_bStats, i18n.t("stats.title"))
  refreshProfiles()
  _syncChrome()
  tab = _activeTab()
  if tab is void then
    _setStatus(i18n.t("status.ready"))
  else if not tab.closed and _statusKind == "ok" then
    _setStatus(_connectedLine(tab, time.datetime.nowUnixMillisUtc()), "ok")
  end if
  return 0
end function

// @internal
function _showProfilePage(visible)
  global _profileList
  global _bLogs
  global _logView
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi
  global _bSettings
  table.show(_profileList, visible)
  if _logView is not void and _logView.visible then logs.hide(_logView) end if
  button.show(_bLogs, visible)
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
  if tabIndex == TAB_PROFILE then
    _syncChrome()
    _setStatus(i18n.t("status.ready"))
    return 0
  end if
  tab = _sessions[sessionIndex]
  _syncChrome()
  if not tab.closed then
    terminal.focus(tab.term)
    now = time.datetime.nowUnixMillisUtc()
    _setStatus(_connectedLine(tab, now), "ok")
  else
    _setStatus(i18n.f1("status.already_disconnected", tab.title))
  end if
  return 0
end function

// @internal
function _newTab(title, sess, term, profile)
  global _sessions
  global _nextSessionId
  global _aiGlobalGrant
  index = len(_sessions) + 1
  tab = Tab(title, sess, term, false, index, _nextSessionId, "inherit", "inherit", _aiGlobalGrant, "", void, false, profile.id, profile, profile, profile.sudoMode == "assist", 0, "", "", 0, "", "", -1, "", 0, 0, "", 0, sess.channel.meter)
  _nextSessionId = _nextSessionId + 1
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
  return i18n.f3("status.duration", hours, _pad2(minutes), _pad2(seconds))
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
    profile = tab.connectionProfile
    if profile is not void then summary = profile.username + "@" + profile.host + ":" + profile.port end if
  end if
  line = i18n.f3("status.connected", summary, clockText, _humanDuration(elapsed))
  if typeof(now) == "int" and tab.sudoAllowedUntil > now then
    line = line + i18n.f1("status.connected.sudo", sudo.countdown(now, tab.sudoAllowedUntil))
  end if
  if tab.logFailed then line = line + i18n.t("status.connected.log_failed") end if
  if tab.log is not void and tab.log.limited then line = line + i18n.t("logs.limited") end if
  if _mcpTabAccess(tab, false) then
    if _tabMode(tab) == "write" then
      line = line + i18n.t("status.connected.ai_write")
    else
      line = line + i18n.t("status.connected.ai_read")
    end if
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
  base = paths.dataDirectory()
  if base == "" then return _error(4810, i18n.t("app.error.apdata")) end if
  return paths.privateDirectory(fs.joinPath(base, "logs"))
end function

// Open the encrypted log browser within the main client area.
function _openLogs()
  global _logView
  global _vault
  global _profiles
  global _app
  global _win
  global _surface
  if _activeTab() is not void then return 0 end if
  directory = _logsDirectory()
  if _logView is void then _logView = logs.create(_app, _win, _surface) end if
  _showProfilePage(false)
  result = try(logs.open(_logView, _vault, directory, _profiles, _contentRect()))
  if typeof(result) == "error" then
    _showProfilePage(true)
    return result
  end if
  _setStatus(i18n.t("logs.status"))
  return 0
end function

// Opens one log file per session. The session id is the file name and is bound
// into the AEAD, so a log cannot be renamed onto another session.
// @internal
function _openLog(profileId)
  global _vault
  directory = _logsDirectory()
  sessionId = "" + profileId + "-" + time.datetime.nowUnixMillisUtc() + "-" + b.toHex(crypto.secureRandom(8))
  path = fs.joinPath(directory, sessionId + ".mslog")
  log = try(sessionlog.open(_vault, sessionId, path))
  if typeof(log) == "error" then return log end if
  return log
end function

// Only the two authorized MCP console handlers supply a content entry.
// Never record raw SSH input, server streams or injected credentials here.
// @param tab Terminal tab whose session and permissions are in scope.
// @param kind Event category used by the session logging policy.
// @param text Text to record in the session log.
function _logEntry(tab, kind, text)
  global _logSettings
  if tab.log is void or tab.logFailed then return false end if
  written = try(logpolicy.record(_logSettings, tab.log, kind, text))
  if written == false then return false end if
  if typeof(written) == "error" then
    tab.logFailed = true
    _setStatus(i18n.t("status.log_write_failed"), "error")
    return false
  end if
  return true
end function

// Record a session lifecycle event using the tab's current log policy.
// @param tab Terminal tab whose session and permissions are in scope.
// @param text Text to record in the session log.
function _logEvent(tab, text)
  return _logEntry(tab, "event", text)
end function

// Log how many bytes reached the queue before simulated typing was interrupted.
// @param tab Terminal tab whose session and permissions are in scope.
function _logInterruptedTyping(tab)
  if tab.typingBytes > 0 then
    _logEvent(tab, "ai: console.write interrupted (" + tab.typingBytes + " bytes queued)")
    tab.typingBytes = 0
  end if
  return 0
end function

// Finish and release the session's encrypted log.
// @param tab Terminal tab whose session and permissions are in scope.
function _closeLog(tab)
  if tab is void then return 0 end if
  _stopForward(tab)
  _logInterruptedTyping(tab)
  _logEvent(tab, "disconnect")
  if typeof(tab.log) == "struct" then sessionlog.close(tab.log) end if
  tab.log = void
  return 0
end function

// ---------------------------------------------------------------------------
// Sessions
// ---------------------------------------------------------------------------

// @internal
function _askSecret(title, promptText, owner = void)
  global _app
  global _win
  if owner is void then owner = _win end if
  return prompt.ask(_app, owner, title, promptText, true)
end function

// @internal
// Zero is reserved for interactive, locally initiated connections.
function _expired(deadline)
  return deadline > 0 and time.ticks() >= deadline
end function

// Ask the user to confirm the presented host key within the connection deadline.
// @param app MiniGui application owning the controls and dialogs.
// @param transportHandle SSH connection presenting the server's host key.
// @param host SSH server hostname or IP address.
// @param port TCP port of the SSH service.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _confirmHostKey(app, transportHandle, host, port, deadline)
  global _vault
  known = try(hostkeys.lookup(_vault, host, port))
  fingerprint = transportHandle.hostKeyFingerprint
  if known is void then
    message = i18n.f4("hostkey.unknown.body", host, port, transportHandle.hostKeyAlgorithm, fingerprint)
    answer = MiniGui.Dialog.showMessage(app, i18n.t("hostkey.unknown.title"), message, "yesNo", "question")
    if answer != "yes" or _expired(deadline) then return false end if
    remembered = try(hostkeys.remember(_vault, host, port, transportHandle.hostKeyAlgorithm, fingerprint))
    if typeof(remembered) == "error" then return remembered end if
    return true
  end if
  if known.fingerprint != fingerprint then
    message = i18n.f4("hostkey.changed.body", host, port, known.fingerprint, fingerprint)
    MiniGui.Dialog.showError(app, i18n.t("hostkey.changed.title"), message)
    return false
  end if
  return true
end function

// @internal
function onConnect(ui, event)
  profile = _selectedProfile()
  if profile is void then
    _setStatus(i18n.t("profiles.select_first"))
    return 0
  end if
  return _connectProfile(profile)
end function

// @internal
function _keyMaterial(profile)
  global _vault
  if typeof(profile.keyId) != "int" then return _error(4810, i18n.t("profile.error.key")) end if
  record = try(keystore.get(_vault, profile.keyId))
  if typeof(record) == "error" then return record end if
  if record is void then return _error(4811, i18n.t("profile.error.key_missing")) end if
  privateKey = try(keystore.loadPrivate(_vault, profile.keyId))
  if typeof(privateKey) == "error" then return privateKey end if
  // Imported RSA keys are stored as PKCS#1 DER; generated keys are P-256
  // scalars whose point has to be extracted from the public blob.
  if record.keyType == "ssh-ed25519" then return [privateKey, record.publicBlob, "ssh-ed25519"] end if
  if record.keyType == "ssh-rsa" then return [privateKey, void, "ssh-rsa"] end if
  if record.keyType != "ecdsa-sha2-nistp256" then
    _wipeKeyMaterial(privateKey)
    return _error(4812, i18n.f1("profile.error.key_type", record.keyType))
  end if
  point = try(clientkey.publicPoint(record.publicBlob))
  if typeof(point) == "error" then
    _wipeKeyMaterial(privateKey)
    return point
  end if
  return [privateKey, point, "ecdsa-sha2-nistp256"]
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
// @param request Connection phase name followed by its transport or login arguments.
function _connectionWorker(request)
  phase = request[0]
  if phase == "connect" then return transport.connect(request[1], request[2], request[3], request[4]) end if
  if phase == "key" then return auth.login(request[1], request[2], request[3], request[4]) end if
  if phase == "edkey" then return auth.loginEd(request[1], request[2], request[3], request[4]) end if
  if phase == "rsakey" then return auth.loginRsa(request[1], request[2], request[3]) end if
  if phase == "agent" then return auth.agentLogin(request[1], request[2], request[3]) end if
  if phase == "sftp" then return sftp.open(request[1]) end if
  if phase == "password" then return auth.password(request[1], request[2], request[3]) end if
  if phase == "fallback" then return auth.passwordOn(request[1], request[2], request[3]) end if
  channel = sshsess.open(request[1])
  sshsess.requestPty(channel, "xterm-256color", 80, 24)
  sshsess.requestShell(channel)
  return channel
end function

// Run one connection phase while monitoring its deadline and browser cancellation.
// @param request Connection phase name followed by its transport or login arguments.
// @param browser File browser coordinating the connection or transfer.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _connectionPhase(request, browser = void, deadline = 0)
  if _expired(deadline) then return _error(4821, "Request expired.") end if
  if files.openingCancelled(browser) then return void end if
  worker = Thread(_connectionWorker, "ssh-setup")
  if not worker.Start(request) then
    worker.Close()
    return _error(4815, i18n.t("status.thread_failed"))
  end if
  return _waitWorker(worker, true, browser, request)
end function

// Connection result pairing an authenticated transport with the login method used.
struct Authenticated
  // Live transport ready to open SSH channels.
  transport,
  // Authentication method that succeeded for this connection.
  method
end struct

// Authenticate the profile while honoring cancellation and the connection deadline.
// @param t SSH transport for the connection.
// @param profile Saved server profile selected for the connection.
// @param remember Whether this login may save a successfully used password in the vault.
// @param browser File browser coordinating the connection or transfer.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _authenticate(t, profile, remember, browser, deadline)
  global _vault
  global _settingsTimeoutSeconds
  timeout = _settingsTimeoutSeconds * 1000
  owner = void
  if browser is not void then owner = darkform.window(browser.state) end if
  usedMethod = "password"
  plain = ""
  attempt = void
  if profile.authMethod == "publickey" then
    material = _keyMaterial(profile)
    if typeof(material) == "error" then return material end if
    transport.setDeadline(t, timeout)
    if material[2] == "ssh-ed25519" then
      attempt = try(_connectionPhase(["edkey", t, profile.username, material[0], material[1]], browser, deadline))
    else if material[2] == "ssh-rsa" then
      attempt = try(_connectionPhase(["rsakey", t, profile.username, material[0]], browser, deadline))
    else
      attempt = try(_connectionPhase(["key", t, profile.username, material[0], material[1]], browser, deadline))
    end if
    _wipeKeyMaterial(material[0])
    usedMethod = "publickey"
  else if profile.authMethod == "agent" then
    transport.setDeadline(t, timeout)
    attempt = try(_connectionPhase(["agent", t, profile.username, profile.agentFingerprint], browser, deadline))
    usedMethod = "agent"
  else
    secret = _storedPassword(profile)
    if len(secret) == 0 then
      plain = _askSecret(i18n.f1("auth.password.title", profile.name), i18n.f2("auth.password.prompt", profile.username, profile.host), owner)
      if plain == "" then return void end if
      secret = bytes(plain)
    end if
    transport.setDeadline(t, timeout)
    attempt = try(_connectionPhase(["password", t, profile.username, secret], browser, deadline))
    crypto.secureZero(secret)
  end if
  if _expired(deadline) or files.openingCancelled(browser) then return void end if
  if typeof(attempt) == "error" then return attempt end if
  if not attempt.success and usedMethod != "password" and auth.passwordOffered(attempt.methods) then
    plain = _askSecret(i18n.t("auth.fallback.title"), i18n.f2("auth.fallback.prompt", profile.username, profile.host), owner)
    if plain == "" then return void end if
    transport.setDeadline(t, timeout)
    secret = bytes(plain)
    attempt = try(_connectionPhase(["fallback", t, profile.username, secret], browser, deadline))
    crypto.secureZero(secret)
    if _expired(deadline) or files.openingCancelled(browser) then return void end if
    if typeof(attempt) == "error" then return attempt end if
    usedMethod = "password"
  end if
  if not attempt.success then
    return _error(4816, i18n.f1("status.login_rejected", _methodList(attempt.methods)))
  end if
  if remember and profile.authMethod != "agent" and plain != "" then
    _revokeSudo(profile.id)
    stored = try(vault.setProfileSecret(_vault, profile.id, "password", plain))
    if typeof(stored) == "error" then _setStatus(i18n.f1("status.secret_save_failed", stored.message), "error") end if
  end if
  return Authenticated(t, usedMethod)
end function

// Check the negotiated host identity against the profile and any expected fingerprint.
// @param t SSH transport for the connection.
// @param profile Saved server profile selected for the connection.
// @param expected Required host key fingerprint, empty for normal profile verification.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _connectionHost(t, profile, expected, deadline)
  if _expired(deadline) then return false end if
  global _app
  global _vault
  if expected == "" then return _confirmHostKey(_app, t, profile.host, profile.port, deadline) end if
  known = hostkeys.lookup(_vault, profile.host, profile.port)
  if known is void or known.fingerprint != expected or t.hostKeyFingerprint != expected then
    return _error(4817, i18n.t("status.hostkey_mismatch"))
  end if
  return true
end function

// Establish and authenticate a transport for an interactive tab or SFTP browser.
// @param profile Saved server profile selected for the connection.
// @param expected Required host key fingerprint, empty for normal profile verification.
// @param browser File browser coordinating the connection or transfer.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _openAuthenticated(profile, expected = "", browser = void, deadline = 0)
  global _settingsTimeoutSeconds
  if browser is void then _setStatus(i18n.f2("status.connecting", profile.host, profile.port), "busy") end if
  dial = void
  if browser is not void then dial = transport.newDial() end if
  t = _connectionPhase(["connect", profile.host, profile.port, _settingsTimeoutSeconds * 1000, dial], browser, deadline)
  if t is void then return void end if
  trusted = try(_connectionHost(t, profile, expected, deadline))
  if trusted != true or _expired(deadline) then
    transport.close(t)
    if typeof(trusted) == "error" then return trusted end if
    return void
  end if
  if browser is not void then files.setStatus(browser, i18n.t("sftp.status.authenticating")) end if
  result = try(_authenticate(t, profile, expected == "", browser, deadline))
  if typeof(result) != "struct" then transport.close(t) end if
  return result
end function

// Connect a saved profile and add its terminal session to the desktop.
// @param profile Saved server profile selected for the connection.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _connectProfile(profile, deadline = 0)
  global _app
  global _settingsFontFace
  global _settingsFontSize
  global _win
  global _vault
  opened = try(_openAuthenticated(profile, "", void, deadline))
  if typeof(opened) == "error" then
    _setStatus(i18n.t("status.connect_failed"), "error")
    MiniGui.Dialog.showError(_app, i18n.t("status.connect_failed.title"), opened.message)
    return 0
  end if
  if opened is void then
    _setStatus(i18n.t("status.connect_cancelled"))
    return 0
  end if
  handshake = opened.transport
  usedMethod = opened.method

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

  channel = try(_connectionPhase(["shell", handshake], void, deadline))
  if typeof(channel) == "error" then
    transport.close(handshake)
    _setStatus(i18n.t("status.session_failed"), "error")
    MiniGui.Dialog.showError(_app, i18n.t("status.session.title"), channel.message)
    return 0
  end if

  if not _shellOpen or _expired(deadline) then
    transport.close(handshake)
    return 0
  end if
  sess = try(appsession.start(channel))
  if typeof(sess) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    _setStatus(i18n.t("status.session_failed"), "error")
    MiniGui.Dialog.showError(_app, i18n.t("status.session.title"), sess.message)
    return 0
  end if

  rect = _contentRect()
  term = try(terminal.create(_surface, rect[0], rect[1], rect[2], rect[3]))
  if typeof(term) == "error" then
    appsession.dispose(sess)
    _setStatus(i18n.t("status.terminal_failed"), "error")
    MiniGui.Dialog.showError(_app, i18n.t("status.terminal.title"), term.message)
    return 0
  end if
  terminal.setFont(term, _settingsFontFace, _settingsFontSize)
  screen = terminal.screen(term)
  if screen.cols > 0 and screen.rows > 0 then
    try(appsession.resize(sess, screen.cols, screen.rows))
  end if

  if _expired(deadline) then
    terminal.destroy(term)
    appsession.dispose(sess)
    return 0
  end if
  tab = _newTab(profile.name, sess, term, profile)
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
    _setStatus(i18n.f1("status.log_unavailable", logInfo.message), "error")
  else
    tab.log = logInfo
    _logEvent(tab, "connect " + profile.username + "@" + profile.host + ":" + profile.port)
    _logEntry(tab, "profile", profile.name)
    _logEvent(tab, "auth " + usedMethod)
    if profile.sudoMode == "assist" then
      windowText = "jedes Mal fragen"
      if profile.sudoWindowSeconds > 0 then windowText = "" + (profile.sudoWindowSeconds div 60) + " Minuten" end if
      _logEvent(tab, "sudo assist (" + windowText + ")")
    else if profile.sudoMode == "nopasswd" then
      _logEvent(tab, "sudo nopasswd (Serverregel, kein Passwort)")
    end if
  end if
  layoutShell()
  activateTab(tab.index)
  line = _connectedLine(tab, started)
  if tab.logFailed then
    _setStatus(line, "error")
  else if tab.log is void then
    _setStatus(i18n.f1("status.no_log", line), "ok")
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
    _setStatus(i18n.t("status.no_session"))
    return 0
  end if
  if not tab.closed then
    appsession.dispose(tab.sess)
    tab.sess = void
    tab.closed = true
    tab.title = tab.title + i18n.t("status.disconnected_suffix")
    _closeLog(tab)
    _syncChrome()
    _setStatus(i18n.f1("status.disconnected", tab.title))
  else
    _setStatus(i18n.f1("status.already_disconnected", tab.title))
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
  if not profiles.sameTarget(profile, tab.connectionProfile) then
    _setStatus(i18n.t("status.profile_changed"), "error")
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
  if not profiles.sameTarget(profile, tab.connectionProfile) then
    _setStatus(i18n.t("status.profile_changed"), "error")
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
  stats.closeFor(tab.meter)
  if not tab.closed then
    appsession.dispose(tab.sess)
    tab.sess = void
    tab.closed = true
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
  _setStatus(i18n.f1("status.tab_closed", closedTitle))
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
    message = i18n.f1("tab.close.body", tab.title)
    message = message
    answer = MiniGui.Dialog.showMessage(_app, i18n.t("tab.close.title"), message, "yesNo", "question")
    if answer != "yes" then return 0 end if
  end if
  return _removeTab(index)
end function

// @internal
function _forwardCaption(tab)
  text = i18n.t("forward.title")
  if tab is not void and tab.tunnel is not void then text = i18n.f1("forward.active", tab.tunnel.port) end if
  return button.setText(_bForward, text)
end function

// @internal
function _stopForward(tab)
  if tab.tunnel is void then return 0 end if
  tunnel = tab.tunnel
  tab.tunnel = void
  try(forward.stop(tunnel))
  _logEvent(tab, "local forward stopped " + tunnel.port)
  if tab.index == _active + 1 and _shellOpen then _forwardCaption(tab) end if
  return 0
end function

// @internal
function _monitorForward(tab)
  if forward.ended(tab.tunnel) then
    _stopForward(tab)
    _setStatus(i18n.f1("forward.ended", tab.title), "error")
  else if forward.takeRefusals(tab.tunnel) > 0 then
    _setStatus(i18n.f1("forward.refused", tab.title), "error")
    _logEvent(tab, "local forward connection refused")
  end if
  return 0
end function

// @internal
function _forwardIdle(state)
  return pumpSessions()
end function

// @internal
function _forwardAction(state, id)
  global _forwardForm
  form = _forwardForm
  if id != "ok" or form is void then return "" end if
  localPort = parsePort(darkform.text(form.localEdit))
  host = str.trim(darkform.text(form.hostEdit))
  target = parsePort(darkform.text(form.portEdit))
  if localPort < 1 or not forward.valid(localPort, host, target) then
    darkform.setLabel(state, form.status, i18n.t("forward.invalid"))
    darkform.setLabelKind(state, form.status, "error")
    return ""
  end if
  form.choice = [localPort, host, target]
  return "start"
end function

// @internal
function _showForward(tab)
  global _app
  global _win
  global _forwardForm
  if tab is void or tab.closed then return 0 end if
  if tab.tunnel is not void then
    t = tab.tunnel
    summary = i18n.f3("forward.stop_prompt", t.port, t.host, t.target)
    if darkform.confirm(_app, _win, i18n.t("forward.title"), summary, i18n.t("forward.stop"), "danger") then
      _stopForward(tab)
      _setStatus(i18n.t("forward.stopped"), "ok")
    end if
    return 0
  end if
#if TARGET_OS == "minux"
  if not forward.loopbackAvailable() then
    darkform.alert(_app, _win, i18n.t("forward.title"), i18n.t("forward.unsupported"))
    return 0
  end if
#endif
  state = darkform.create(_win, i18n.t("forward.title"), tab.summary, 590, 322)
  darkform.label(state, i18n.t("forward.local"), 24, 78, 126, 20, "note")
  darkform.label(state, i18n.t("forward.host"), 164, 78, 258, 20, "note")
  darkform.label(state, i18n.t("forward.target"), 436, 78, 130, 20, "note")
  localEdit = darkform.edit(state, 24, 100, 126, 32, "", "text")
  hostEdit = darkform.edit(state, 164, 100, 258, 32, "127.0.0.1", "text")
  portEdit = darkform.edit(state, 436, 100, 130, 32, "", "text")
  darkform.label(state, i18n.t("forward.hint"), 24, 148, 542, 64, "note")
  status = darkform.label(state, "", 24, 214, 542, 34, "note")
  darkform.addButton(state, 242, 260, 156, 36, i18n.t("forward.start"), "primary", "ok")
  darkform.addButton(state, 410, 260, 156, 36, i18n.t("common.cancel"), "normal", "cancel")
  form = ForwardForm(localEdit, hostEdit, portEdit, status)
  _forwardForm = form
  result = try(darkform.ask(_app, _win, state, _forwardAction, _forwardIdle))
  _forwardForm = void
  if typeof(result) == "error" then return result end if
  if result != "start" or tab.closed or not _shellOpen then return 0 end if
  profile = _profileById(tab.profileId)
  snapshot = tab.connectionProfile
  if not profiles.sameTarget(profile, snapshot) or profile.updatedAt != snapshot.updatedAt then return _error(4818, i18n.t("status.profile_changed")) end if
  opened = _openAuthenticated(profile, tab.sess.channel.transport.hostKeyFingerprint)
  if opened is void then return 0 end if
  if tab.closed or not _shellOpen then
    transport.close(opened.transport)
    return 0
  end if
  choice = form.choice
  tunnel = try(forward.start(opened.transport, choice[0], choice[1], choice[2]))
  if typeof(tunnel) == "error" then
    transport.close(opened.transport)
    return _error(4857, i18n.f1("forward.failed", choice[0]))
  end if
  tab.tunnel = tunnel
  _forwardCaption(tab)
  _logEvent(tab, "local forward started " + tunnel.port + " -> " + tunnel.host + ":" + tunnel.target)
  _setStatus(i18n.f3("forward.running", tunnel.port, tunnel.host, tunnel.target), "ok")
  return 0
end function

// Create a separate SFTP connection for the browser bound to the selected tab.
// @param browser File browser coordinating the connection or transfer.
// @param tab Terminal tab whose session and permissions are in scope.
function _openSftpForBrowser(browser, tab)
  if tab.closed or typeof(tab.sess) != "struct" then return void end if
  expected = tab.sess.channel.transport.hostKeyFingerprint
  snapshot = tab.connectionProfile
  profile = _profileById(tab.profileId)
  if not profiles.sameTarget(profile, snapshot) or profile.updatedAt != snapshot.updatedAt then
    return _error(4818, i18n.t("status.profile_changed"))
  end if
  if not _reapSftpDial() then return _error(4819, i18n.t("sftp.status.cancel_pending")) end if
  opened = _openAuthenticated(profile, expected, browser)
  if opened is void then return void end if
  if tab.closed or not _shellOpen or files.openingCancelled(browser) then
    transport.close(opened.transport)
    return void
  end if
  files.setStatus(browser, i18n.t("sftp.status.starting"))
  client = try(_connectionPhase(["sftp", opened.transport], browser))
  if typeof(client) == "error" then
    transport.close(opened.transport)
    return client
  end if
  if client is void or tab.closed or not _shellOpen or files.openingCancelled(browser) then
    transport.close(opened.transport)
    return void
  end if
  _logEvent(tab, "sftp opened")
  return client
end function

// Open the file browser and keep terminal and statistics updates running.
// @param tab Terminal tab whose session and permissions are in scope.
function _showSftpForTab(tab)
  global _app
  global _win
  if tab.closed or typeof(tab.sess) != "struct" then return 0 end if
  result = try(files.show(_app, _win, tab.summary, _openSftpForBrowser, tab, tab.meter, pumpSessions))
  if result == true then _logEvent(tab, "sftp closed") end if
  if typeof(result) == "error" then _setStatus(result.message, "error") end if
  return 0
end function

// Display the metrics collected by the selected session.
// @param tab Terminal tab whose session and permissions are in scope.
function _showStatistics(tab)
  global _win
  if tab is void then return 0 end if
  return stats.open(_win, tab.meter, tab.title + " · " + tab.summary)
end function

// Check the effective tab permission and whether its client generation is active.
// @param tab Terminal tab whose session and permissions are in scope.
// @param writing True for a console write and false for a read.
function _mcpTabAccess(tab, writing)
  global _aiConnection
  global _aiServer
  if tab is void or tab.closed then return false end if
  if not mcp.tabAllows(_tabMode(tab), tab.mcpGeneration, _aiConnection, writing) then return false end if
  return mcpHttp.active(_aiServer, _aiConnection)
end function

// Resolve the tab's explicit AI choice against the global default.
// @param tab Terminal tab whose session and permissions are in scope.
function _tabMode(tab)
  global _aiMode
  if tab is void then return "none" end if
  return mcp.tabMode(_aiMode, tab.mcpChoice)
end function

// Build the localized caption for the effective AI access level.
// @param tab Terminal tab whose session and permissions are in scope.
function _tabAiCaption(tab)
  return i18n.f1("toolbar.tab_ai", i18n.t("ai.access." + _tabMode(tab)))
end function

// Refresh the AI access button for the active terminal.
function _refreshTabAiCaption()
  return button.setText(_bTabAi, _tabAiCaption(_activeTab()))
end function

// Start the local MCP listener on demand or reuse the running server.
function _ensureAiServer()
  global _aiServer
  if _aiServer is not void then return true end if
  server = try(mcpHttp.start())
  if typeof(server) == "error" then
    _setStatus(i18n.f1("ai.server_unavailable", server.message), "error")
    return false
  end if
  _aiServer = server
  return true
end function

// Also called from the main pump after a disconnect or a closed tab.
// Never tear down the server inside a running console.write or session.close.
function _stopUnusedAiServer()
  global _aiMode
  global _aiServer
  global _aiConnection
  global _aiDeniedConnection
  global _aiGlobalGrant
  global _sessions
  global _bAi
  if _aiServer is void or _aiMode != "disabled" then return 0 end if
  for each tab in _sessions
    if not tab.closed and _tabMode(tab) != "none" then return 0 end if
  end for
  mcpHttp.stop(_aiServer)
  _aiServer = void
  _aiConnection = 0
  _aiGlobalGrant = 0
  _aiDeniedConnection = 0
  for each tab in _sessions
    tab.mcpGeneration = 0
  end for
  button.setText(_bAi, _aiModeLabel())
  return 0
end function

// Apply a per-session permission choice and refresh the listener and tab indicator.
// @param tab Terminal tab whose session and permissions are in scope.
// @param choice Explicit AI permission or the option to inherit the global default.
function _setTabMcp(tab, choice)
  global _aiMode
  global _bAi
  if tab is void or tab.closed then return 0 end if
  mode = mcp.tabMode(_aiMode, choice)
  if mode != "none" and not _ensureAiServer() then return 0 end if
  tab.mcpChoice = choice
  _refreshTabAiCaption()
  button.setText(_bAi, _aiModeLabel())
  _logEvent(tab, "mcp access " + mode + " (" + choice + ")")
  _setStatus(_tabAiCaption(tab), "ok")
  return 0
end function

// Create a persistent view of the current AI choices.
// @param tab Terminal tab to edit or void for the global settings.
// @param title Translation key for the dialog title.
// @param height Height of the dialog in pixels.
function _aiForm(tab, title, height)
  global _win
  state = darkform.create(_win, i18n.t(title), "", 620, height)
  subtitle = darkform.label(state, "", 24, 46, 572, 22, "note")
  state.context = AiAccessForm(tab, subtitle, hm.HashMap.new(), [], void, void)
  return state
end function

// Add a choice and retain its control for in-place selection changes.
// @param state Form containing the permission buttons.
// @param id Action identifier unique across both rows.
// @param key Translation key for the button label.
// @param x Horizontal position in parent pixels.
// @param width Available width in pixels.
// @param y Vertical position in parent pixels.
function _aiChoice(state, id, key, x, width, y = 114)
  control = darkform.addButton(state, x, y, width, 36, i18n.t(key), "normal", id)
  state.context.choices.set(id, control)
  return control
end function

// Check whether the operator can grant this client access to the tab.
// @param tab Terminal tab displayed by the access dialog.
function _canGrantClient(tab)
  global _aiServer
  global _aiConnection
  return not tab.closed and _tabMode(tab) != "none" and tab.mcpGeneration != _aiConnection and mcpHttp.active(_aiServer, _aiConnection)
end function

// Read back the applied settings, including listener failures and resets.
// @param state Open global or per-tab AI form.
function _refreshAiForm(state)
  global _aiMode
  global _aiPrompt
  global _aiServer
  global _aiConnection
  form = state.context
  tab = form.tab
  selected = [_aiMode, _aiPrompt]
  caption = i18n.f1("ai.access.default", _aiModeText())
  if tab is not void then
    selected = [tab.mcpChoice, tab.mcpPrompt]
    if tab.mcpPrompt == "inherit" then selected[1] = "prompt-default" end if
    caption = tab.title + " · " + _tabAiCaption(tab)
    waiting = _canGrantClient(tab)
    hint = "ai.access.note"
    if mcpHttp.active(_aiServer, _aiConnection) then hint = "ai.access.connected" end if
    darkform.setLabel(state, form.hint, i18n.t(hint))
    MiniGui.Control.setVisible(form.grant, waiting)
    MiniGui.Control.setVisible(form.hint, not waiting)
  end if
  darkform.setLabel(state, form.subtitle, caption)
  for i = 0 to 1
    if len(form.selected) > 0 then
      if form.selected[i] == selected[i] then continue end if
      button.applyPalette(form.choices.get(form.selected[i]), "normal")
    end if
    button.applyPalette(form.choices.get(selected[i]), "primary")
  end for
  form.selected = selected
  return 0
end function

// Apply the action without ending the modal loop. Close and Escape are
// handled by the shared dialog code.
// @param state Open global or per-tab AI form.
// @param id Identifier of the selected button.
function _pickAiAction(state, id)
  global _aiConnection
  tab = state.context.tab
  if id == "ask" or id == "auto" then
    _setConnectionPrompt(tab, id)
  else if tab is void then
    _setAiMode(id)
  else if id == "prompt-default" then
    _setConnectionPrompt(tab, "inherit")
  else if id == "grant" then
    if _canGrantClient(tab) then
      tab.mcpGeneration = _aiConnection
      _logEvent(tab, "mcp connection approved for this tab")
      _setStatus(_tabAiCaption(tab), "ok")
    end if
  else if id == "inherit" or id == "none" or id == "read" or id == "write" then
    _setTabMcp(tab, id)
    if tab.typingBytes == 0 then _stopUnusedAiServer() end if
  end if
  _refreshAiForm(state)
  return ""
end function

// Add the connection policy row below the existing access controls.
// @param state Form containing the access choices.
// @param tab A live tab, or void for the global settings.
// @param top Vertical position of the section heading.
function _connectionChoices(state, tab, top)
  global _aiPrompt
  heading = i18n.t("ai.prompt.title")
  if tab is not void then
    heading = i18n.f1("ai.prompt.tab", i18n.t("ai.prompt." + _aiPrompt))
  end if
  darkform.label(state, heading, 24, top, 572, 22, "head")
  y = top + 29
  if tab is void then
    _aiChoice(state, "ask", "ai.prompt.ask", 24, 281, y)
    _aiChoice(state, "auto", "ai.prompt.auto", 315, 281, y)
  else
    _aiChoice(state, "prompt-default", "ai.access.inherit", 24, 166, y)
    _aiChoice(state, "ask", "ai.prompt.ask", 200, 156, y)
    _aiChoice(state, "auto", "ai.prompt.auto", 366, 230, y)
  end if
  darkform.label(state, i18n.t("ai.prompt.note"), 24, y + 46, 572, 38, "note")
  return 0
end function

// Update only the connection policy. Changing access alone never authorizes
// a waiting client. Changing back to Ask withdraws automatic grants.
// @param tab A live tab, or void for the global settings.
// @param choice Selected connection policy, ask, auto or inherit.
function _setConnectionPrompt(tab, choice)
  global _aiPrompt
  global _aiConnection
  global _aiGlobalGrant
  global _sessions
  if tab is void then
    if choice == _aiPrompt then return 0 end if
    _aiPrompt = choice
    _aiGlobalGrant = mcp.connectionGrant(_aiPrompt, "inherit", _aiConnection, false)
    for each item in _sessions
      if item.mcpPrompt == "inherit" then
        item.mcpGeneration = 0
        if not item.closed then item.mcpGeneration = _aiGlobalGrant end if
      end if
    end for
  else
    if tab.closed or choice == tab.mcpPrompt then return 0 end if
    tab.mcpPrompt = choice
    tab.mcpGeneration = mcp.connectionGrant(_aiPrompt, choice, _aiConnection, false)
    if choice == "inherit" then tab.mcpGeneration = _aiGlobalGrant end if
    _logEvent(tab, "mcp connection policy " + choice)
  end if
  policy = "ask"
  if mcp.automaticConnection(_aiPrompt, choice) then policy = "auto" end if
  _setStatus(i18n.f1("ai.prompt.status", i18n.t("ai.prompt." + policy)), "ok")
  return 0
end function

// Show the AI access choices for one terminal tab.
// @param tab Terminal tab whose session and permissions are in scope.
function _showTabMcp(tab)
  global _app
  global _win
  if tab is void or tab.closed then return 0 end if
  state = _aiForm(tab, "ai.access.title", 364)
  darkform.label(state, i18n.f1("ai.access.default", _aiModeText()), 24, 76, 572, 26, "message")
  _aiChoice(state, "inherit", "ai.access.inherit", 24, 166)
  _aiChoice(state, "none", "ai.access.none", 200, 104)
  _aiChoice(state, "read", "ai.access.read", 314, 100)
  _aiChoice(state, "write", "ai.access.write", 424, 172)
  _connectionChoices(state, tab, 174)
  state.context.hint = darkform.label(state, "", 24, 304, 422, 40, "note")
  state.context.grant = darkform.addButton(state, 24, 306, 280, 34, i18n.t("ai.prompt.grant"), "normal", "grant")
  darkform.addButton(state, 472, 306, 124, 34, i18n.t("common.close"), "normal", "cancel")
  _refreshAiForm(state)
  darkform.ask(_app, _win, state, _pickAiAction)
  return 0
end function

// Present actions for a valid session tab or just its access controls.
// @param tabIndex Session tab number with the Profiles tab at zero.
// @param accessOnly True to open the permission controls directly.
function _showTabMenu(tabIndex, accessOnly = false)
  global _win
  global _sessions
  if _win is void or tabIndex <= 0 or tabIndex > len(_sessions) then return 0 end if
  tab = _sessions[tabIndex - 1]
  actions = []
  if not accessOnly then
    actions = [[CMD_DUPLICATE, i18n.t("tabmenu.duplicate"), false], [CMD_RECONNECT, i18n.t("tabmenu.reconnect"), false]]
    if not tab.closed then
      actions = actions + [[CMD_SFTP, i18n.t("tabmenu.sftp"), false], [CMD_DISCONNECT, i18n.t("tabmenu.disconnect"), false]]
    end if
    actions = actions + [[0, "", false], [CMD_CLOSE_TAB, i18n.t("tabmenu.close"), false]]
    if not tab.closed then actions = actions + [[0, "", false]] end if
  end if
  if not tab.closed then
    for each item in [[CMD_MCP_INHERIT, "inherit", "tabmenu.mcp_inherit"], [CMD_MCP_NONE, "none", "tabmenu.mcp_none"], [CMD_MCP_READ, "read", "tabmenu.mcp_read"], [CMD_MCP_WRITE, "write", "tabmenu.mcp_write"]]
      actions = actions + [[item[0], i18n.t(item[2]), tab.mcpChoice == item[1]]]
    end for
  end if
  if len(actions) == 0 then return 0 end if
  choice = MiniGui.Dialog.chooseMenu(_win, actions)
  if choice == CMD_MCP_INHERIT then return _setTabMcp(tab, "inherit") end if
  if choice == CMD_MCP_NONE then return _setTabMcp(tab, "none") end if
  if choice == CMD_MCP_READ then return _setTabMcp(tab, "read") end if
  if choice == CMD_MCP_WRITE then return _setTabMcp(tab, "write") end if
  if choice == CMD_SFTP then return _showSftpForTab(tab) end if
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
  if not profiles.sameTarget(profile, tab.connectionProfile) then return 0 end if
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

// Clear pending sudo assistance and remembered approvals in every tab for a profile.
// @param profileId Identifier of the profile whose cached approval must be cleared.
function _revokeSudo(profileId)
  global _sessions
  for each tab in _sessions
    if tab.profileId == profileId then
      tab.sudoProfile = void
      tab.pendingCommand = ""
      tab.sudoExpectAt = 0
      tab.sudoAllowedUntil = 0
      tab.sudoSendAt = 0
    end if
  end for
end function

// Resolve the profile still eligible for sudo assistance on this live tab.
// @param tab Terminal tab whose session and permissions are in scope.
function _sudoProfile(tab)
  global _vault
  snapshot = tab.sudoProfile
  if snapshot is void or snapshot.sudoMode != "assist" or tab.closed or typeof(tab.sess) != "struct" then return void end if
  profile = _profileById(tab.profileId)
  if profile is void or profile.updatedAt != snapshot.updatedAt then return void end if
  if profile.host != snapshot.host or profile.port != snapshot.port or profile.username != snapshot.username then return void end if
  pinned = try(hostkeys.lookup(_vault, snapshot.host, snapshot.port))
  if typeof(pinned) != "struct" or pinned.fingerprint != tab.sess.channel.transport.hostKeyFingerprint then return void end if
  return snapshot
end function

// @internal
function _noteTypedInput(tab, data, origin)
  if typeof(data) != "bytes" or len(data) == 0 or tab.sudoProfile is void or not tab.sudoPrivate then return 0 end if
  text = b.decodeUtf8(data)
  i = 0
  while i < len(text)
    ch = str.substr(text, i, 1)
    if ch == "\r" or ch == "\n" then
      line = ""
      if typeof(tab.pendingCommand) == "string" then line = str.trim(tab.pendingCommand) end if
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
    else if typeof(tab.pendingCommand) == "string" then
      if len(tab.pendingCommand) >= 4096 then
        tab.pendingCommand = void
        tab.sudoExpectAt = 0
      else
        tab.pendingCommand = tab.pendingCommand + ch
      end if
    end if
    i = i + 1
  end while
  return 0
end function

// @internal
function _maybeSudoAssist(tab)
  global _app
  global _vault
  profile = _sudoProfile(tab)
  if profile is void then return 0 end if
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
    _logEvent(tab, "sudo: KI-Befehl nicht freigegeben")
    _setStatus(i18n.f1("sudo.status.allowlist", command), "error")
    tab.sudoExpectAt = 0
    return 0
  end if

  approved = tab.sudoAllowedUntil > now
  if not approved then
    message = i18n.f2("sudo.confirm.body", tab.summary, command)
    answer = MiniGui.Dialog.showMessage(_app, i18n.t("sudo.confirm.title"), message, "yesNo", "question")
    if answer != "yes" then
      _logEvent(tab, "sudo: Einfügen abgelehnt")
      _setStatus(i18n.t("sudo.status.declined"), "idle")
      tab.sudoExpectAt = 0
      return 0
    end if
    if profile.sudoWindowSeconds > 0 then
      tab.sudoAllowedUntil = now + profile.sudoWindowSeconds * 1000
    end if
  end if

  stored = try(vault.hasProfileSecret(_vault, profile.id, "password"))
  if stored != true then
    _logEvent(tab, "sudo: kein gespeichertes Passwort")
    _setStatus(i18n.f1("sudo.status.no_secret", profile.name), "error")
    tab.sudoExpectAt = 0
    return 0
  end if
  // sudo switches the terminal to no-echo with TCSAFLUSH right after it prints
  // the prompt; input that arrives before that flush is discarded. Queue the
  // password for a short delay instead of writing it into the race.
  tab.sudoExpectAt = 0
  tab.sudoSendAt = now + 300
  tab.sudoSendCommand = command
  _setStatus(i18n.f1("sudo.status.inserting", command), "busy")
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
    _logEvent(tab, "sudo: Eingabe nicht mehr angefordert")
    _setStatus(i18n.t("sudo.status.not_requested"), "idle")
    return 0
  end if
  profile = _sudoProfile(tab)
  if profile is void then return 0 end if
  secret = try(vault.getProfileSecret(_vault, profile.id, "password"))
  if typeof(secret) != "bytes" or len(secret) == 0 then
    _logEvent(tab, "sudo: kein gespeichertes Passwort")
    _setStatus(i18n.f1("sudo.status.no_secret", profile.name), "error")
    return 0
  end if
  payload = secret + bytes(1, 13)
  crypto.secureZero(secret)
  sent = try(appsession.send(tab.sess, payload))
  crypto.secureZero(payload)
  if typeof(sent) == "error" then
    _setStatus(i18n.t("sudo.status.send_failed"), "error")
    return 0
  end if
  _logEvent(tab, "sudo: Passwort eingefügt")
  tab.sudoSeenRow = -1
  tab.sudoSeenText = ""
  _setStatus(i18n.f1("sudo.status.inserted", command), "ok")
  return 0
end function

// @internal
function pumpSessions()
  global _sessions
  global _active
  _refreshConnectedClock()
  now = time.ticks()
  i = 0
  while i < len(_sessions)
    tab = _sessions[i]
    if not tab.closed and typeof(tab.sess) == "struct" then
      if tab.tunnel is not void then _monitorForward(tab) end if
      data = appsession.feed(tab.sess, false)
      if len(data) > 0 then
        terminal.write(tab.term, data)
        appsession.consume(tab.sess, len(data))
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
        if str.startsWith(item, "error:") then
          _logEvent(tab, "session error")
        else
          _logEvent(tab, item)
        end if
        if str.startsWith(item, "exit:") then
          _setStatus(i18n.f2("status.exit", tab.title, str.substr(item, 5, len(item) - 5)))
        else if item == "eof" then
          _setStatus(i18n.f1("status.eof", tab.title))
        else if str.startsWith(item, "error:") then
          tab.diagnostic = str.substr(item, 6, len(item) - 6)
          _setStatus(item, "error")
        else if item == "close:reset" then
          tab.diagnostic = appsession.errorMessage(tab.sess)
        end if
      end for
      open = try(appsession.isOpen(tab.sess))
      if open != true and not appsession.hasOutput(tab.sess) then
        if tab.diagnostic == "" then tab.diagnostic = appsession.errorMessage(tab.sess) end if
        if tab.diagnostic == "" then tab.diagnostic = "SSH channel closed without a transport error" end if
        appsession.dispose(tab.sess)
        tab.sess = void
        tab.closed = true
        tab.title = tab.title + i18n.t("status.disconnected_suffix")
        _closeLog(tab)
        _syncChrome()
        _setStatus(i18n.f1("status.session_ended", tab.title))
      end if
    end if
    metrics.sample(tab.meter, now, not tab.closed)
    i = i + 1
  end while
  stats.tick()
  if _active >= 0 and _active < len(_sessions) then
    tab = _sessions[_active]
    if typeof(tab.term) == "struct" then
      typed = terminal.takeInput(tab.term)
      if len(typed) > 0 and tab.closed then
        // Never swallow keystrokes silently: a closed tab would look like a
        // dead console.
        _setStatus(i18n.t("status.input_closed"), "error")
      else if len(typed) > 0 then
        sent = try(appsession.send(tab.sess, typed))
        if typeof(sent) == "error" then
          _setStatus(sent.message, "error")
        else
          _noteTypedInput(tab, typed, "user")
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
// MCP tool layer (direct loopback HTTP)
// ---------------------------------------------------------------------------
// The AI never talks to the vault directly. The loopback HTTP listener queues
// JSON-RPC requests; this dispatcher runs on the UI thread, so
// every AI action is visible in the tab and written to the session log. The
// tool catalogue in mcp.protocol is a fixed allowlist without secret getters.

function _aiModeText()
  global _aiMode
  if _aiMode == "disabled" then return i18n.t("ai.mode.disabled") end if
  if _aiMode == "allow-all" then return i18n.t("ai.access.write") end if
  if _aiMode == "ask-always" then return i18n.t("ai.mode.ask") end if
  return i18n.t("ai.access.read")
end function

// @internal
function _aiModeLabel()
  global _aiMode
  global _aiServer
  if _aiMode == "disabled" and _aiServer is not void then return i18n.t("ai.mode.label.tabs") end if
  if _aiMode == "disabled" then return i18n.t("ai.mode.label.disabled") end if
  if _aiMode == "allow-all" then return i18n.t("ai.mode.label.all") end if
  if _aiMode == "ask-always" then return i18n.t("ai.mode.label.ask") end if
  return i18n.t("ai.mode.label.read")
end function

// @internal
function _showAiMode()
  global _app
  global _win
  state = _aiForm(void, "ai.mode.title", 408)
  darkform.label(state, i18n.t("ai.mode.note"), 24, 73, 572, 40, "message")
  _aiChoice(state, "disabled", "ai.mode.disabled", 24, 90)
  _aiChoice(state, "allow-read", "ai.access.read", 124, 108)
  _aiChoice(state, "allow-all", "ai.access.write", 242, 174)
  _aiChoice(state, "ask-always", "ai.mode.ask", 426, 170)
  darkform.label(state, i18n.t("ai.mode.details"), 24, 164, 572, 58, "note")
  _connectionChoices(state, void, 220)
  darkform.addButton(state, 24, 348, 212, 36, i18n.t("ai.mode.revoke_all"), "danger", "revoke")
  darkform.addButton(state, 472, 348, 124, 36, i18n.t("common.close"), "normal", "cancel")
  _refreshAiForm(state)
  darkform.ask(_app, _win, state, _pickAiAction)
  return 0
end function

// Apply the global permission or reset all grants and prompt choices.
// @param choice Global access mode or the revoke action.
function _setAiMode(choice)
  global _aiMode
  global _aiPrompt
  global _sessions
  global _bAi
  if choice == "revoke" then
    _aiPrompt = "ask"
    for each tab in _sessions
      tab.mcpChoice = "inherit"
      tab.mcpPrompt = "inherit"
      tab.mcpGeneration = 0
    end for
    choice = "disabled"
  else if choice == "allow-read" or choice == "allow-all" or choice == "ask-always" then
    if not _ensureAiServer() then return 0 end if
  else if choice != "disabled" then
    return 0
  end if
  // Closed tabs can report diagnostics to their current client, but
  // changing defaults must never grant access to a previously hidden one.
  for each tab in _sessions
    if tab.closed and tab.mcpChoice == "inherit" then
      if _aiMode == "disabled" or choice == "disabled" then tab.mcpGeneration = 0 end if
    end if
  end for
  _aiMode = choice
  _stopUnusedAiServer()
  button.setText(_bAi, _aiModeLabel())
  _refreshTabAiCaption()
  _setStatus(i18n.f1("ai.access.default", _aiModeText()), "ok")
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
  // The explicit write grant authorizes normal input in this tab.
  if name == "console.write" then return _aiMode == "ask-always" end if
  if _aiMode == "allow-read" and _aiIsReadTool(name) then return false end if
  return true
end function

// Read tools run silently in `allow-read`; session changes need a visible
// yes/no unless the user explicitly picked `allow-all`. In `ask-always` the dialog shows
// the exact text the tool will send as a read-only block, so an AI command can
// never be approved sight unseen.
// @internal
function _aiConfirm(name, detail)
  global _app
  global _win
  message = i18n.f1("ai.confirm.message", name)
  owner = _win
  return darkform.confirmDetail(_app, owner, i18n.t("ai.confirm.title"), message, detail, i18n.t("common.allow"), "primary")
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
    if tab.sessionId == id then return tab end if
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
  global _aiConnection
  global _aiServer
  items = []
  if not mcpHttp.active(_aiServer, _aiConnection) then return mcp.textResult("[]", false) end if
  for each tab in _sessions
    mode = _tabMode(tab)
    if not mcp.tabAllows(mode, tab.mcpGeneration, _aiConnection, false) then continue end if
    m = hm.HashMap.new()
    m.set("session_id", tab.sessionId)
    m.set("profile_id", tab.profileId)
    m.set("title", tab.title)
    m.set("connected", not tab.closed)
    m.set("access", mode)
    m.set("active", tab.index == _active + 1)
    if tab.closed then m.set("diagnostic", tab.diagnostic) end if
    items = items + [m]
  end for
  return mcp.textResult(json.stringify(items), false)
end function

// @internal
function _checkDeadline(deadline)
  if _expired(deadline) then return _error(4821, "Request expired. Check the session before retrying.") end if
  return true
end function

// Handle an AI request to open a saved session before the request expires.
// @param call Parsed MCP session request.
// @param deadline Absolute monotonic request deadline, or zero without a deadline.
function _aiSessionOpen(call, deadline)
  global _sessions
  id = mcp.argumentInt(call, "profile_id", -1)
  profile = _profileById(id)
  if profile is void then return mcp.textResult("No profile with id " + id + ".", true) end if
  detail = i18n.f4("ai.confirm.detail.open", profile.name, profile.username, profile.host, profile.port)
  if _aiNeedsConfirmation("session.open") and not _aiConfirm("session.open", detail) then return mcp.textResult("The user denied session.open.", true) end if
  _checkDeadline(deadline)
  before = len(_sessions)
  try(_connectProfile(profile, deadline))
  if len(_sessions) <= before then
    return mcp.textResult("The connection to " + profile.name + " could not be opened. See the application status bar.", true)
  end if
  tab = _sessions[len(_sessions) - 1]
  m = hm.HashMap.new()
  m.set("session_id", tab.sessionId)
  m.set("access", _tabMode(tab))
  m.set("profile_id", profile.id)
  m.set("title", tab.title)
  m.set("connected", not tab.closed)
  return mcp.textResult(json.stringify(m), false)
end function

// @internal
function _aiSessionClose(call, deadline)
  id = mcp.argumentInt(call, "session_id", -1)
  tab = _aiSessionById(id)
  if not _mcpTabAccess(tab, true) then return mcp.textResult("This tab has not granted the requested access.", true) end if
  if _aiNeedsConfirmation("session.close") then
    detail = i18n.f1("ai.confirm.detail.close", tab.title)
    if not _aiConfirm("session.close", detail) then return mcp.textResult("The user denied session.close.", true) end if
  end if
  if not _mcpTabAccess(tab, true) then return mcp.textResult("Tab access has ended.", true) end if
  _checkDeadline(deadline)
  title = tab.title
  _removeTab(tab.index - 1)
  m = hm.HashMap.new()
  m.set("session_id", id)
  m.set("title", title)
  m.set("closed", true)
  return mcp.textResult(json.stringify(m), false)
end function

// @internal
function _aiConsoleRead(call, deadline)
  global _vault
  id = mcp.argumentInt(call, "session_id", -1)
  tab = _aiSessionById(id)
  if not _mcpTabAccess(tab, false) then return mcp.textResult("This tab has not granted the requested access.", true) end if
  if typeof(tab.term) != "struct" then return mcp.textResult("Session " + id + " has no console.", true) end if
  maxLines = mcp.argumentInt(call, "max_lines", 200)
  if maxLines <= 0 then maxLines = 200 end if
  if maxLines > 2000 then maxLines = 2000 end if
  if tab.sudoPrivate then return mcp.textResult("Console reads are disabled for sessions with sudo password assistance.", true) end if
  _checkDeadline(deadline)
  text = terminal.visibleText(tab.term, maxLines, 65536)
  if text is void then return mcp.textResult("Console response is too large. Request fewer lines.", true) end if
  _logEntry(tab, "ai: console.read (max_lines=" + maxLines + ")", text)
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
function _pumpWhileTyping(milliseconds, expires)
  global _app
  global _chrome
  untilTick = time.ticks() + milliseconds
  while time.ticks() < untilTick and not _expired(expires)
    if _shellOpen then _pumpDesktop() end if
    menu = chrome.takeMenu(_chrome)
    if menu > 0 then _showTabMenu(menu, true) end if
    if button.takeClick(_bTabAi) then _showTabMcp(_activeTab()) end if
    pumpSessions()
    time.sleep(4)
  end while
  return 0
end function

// Sends `data` to the session one UTF-8 character at a time with a short pause
// in between, so the tab shows the AI typing instead of a paste. The caller has
// already checked that the session is open.
// @internal
function _typeIntoSession(tab, data, deadline)
  offset = 0
  while offset < len(data)
    // The nested pump can process a disconnect or a tab close; typing must not
    // continue into a dead channel.
    if not _mcpTabAccess(tab, true) then return _error(4820, "Tab access ended while typing.") end if
    step = _utf8Step(data, offset)
    chunk = bytes(0)
    take = 0
    while take < step and offset + take < len(data)
      chunk = chunk + bytes(1, data[offset + take])
      take = take + 1
    end while
    _checkDeadline(deadline)
    sent = try(appsession.send(tab.sess, chunk))
    if typeof(sent) == "error" then return sent end if
    offset = offset + sent
    tab.typingBytes = offset
    if offset < len(data) then _pumpWhileTyping(_typingPause(data[offset - 1]), deadline) end if
  end while
  return 0
end function

// @internal
function _aiConsoleWrite(call, deadline)
  global _typingMode
  id = mcp.argumentInt(call, "session_id", -1)
  tab = _aiSessionById(id)
  if not _mcpTabAccess(tab, true) then return mcp.textResult("This tab has not granted the requested access.", true) end if
  text = mcp.argumentText(call, "text")
  if len(text) == 0 then return mcp.textResult("console.write needs a non-empty text argument.", true) end if
  if len(bytes(text)) > 4096 or (_typingMode and len(bytes(text)) > 1024) then
    return mcp.textResult("console.write exceeds the input limit for this mode.", true)
  end if
  if tab.closed or typeof(tab.sess) != "struct" then return mcp.textResult("Session " + id + " is not connected.", true) end if
  if _aiNeedsConfirmation("console.write") then
    detail = i18n.f2("ai.confirm.detail.write", tab.title, text)
    if not _aiConfirm("console.write", detail) then return mcp.textResult("The user denied console.write.", true) end if
  end if
  if not _mcpTabAccess(tab, true) then return mcp.textResult("Tab access has ended.", true) end if
  _checkDeadline(deadline)
  data = _aiInputBytes(text)
  sent = 0
  if _typingMode then
    _setStatus(i18n.f1("ai.typing", tab.title), "busy")
    sent = try(_typeIntoSession(tab, data, deadline))
  else
    _checkDeadline(deadline)
    sent = try(appsession.send(tab.sess, data))
  end if
  if typeof(sent) == "error" then
    _logInterruptedTyping(tab)
    return mcp.textResult("Sending failed, input may be partial. Check the console before retrying. " + sent.message, true)
  end if
  tab.typingBytes = 0
  _noteTypedInput(tab, data, "ai")
  _logEntry(tab, "ai: console.write (" + len(data) + " bytes)", text)
  if _typingMode then _setStatus(i18n.f1("ai.typed", tab.title), "ok") end if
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
function _aiDispatch(call, deadline)
  name = call.name
  if name == "profiles.list" then return _aiProfilesList() end if
  if name == "profile.get" then return _aiProfileGet(call) end if
  if name == "session.list" then return _aiSessionList() end if
  if name == "session.open" then return _aiSessionOpen(call, deadline) end if
  if name == "session.close" then return _aiSessionClose(call, deadline) end if
  if name == "console.read" then return _aiConsoleRead(call, deadline) end if
  if name == "console.write" then return _aiConsoleWrite(call, deadline) end if
  if name == "keys.list" then return _aiKeysList() end if
  if name == "key.public.get" then return _aiKeyPublicGet(call) end if
  return mcp.textResult("Unknown tool: " + name + ". Call tools/list for the catalogue.", true)
end function

// @internal
function _aiReadDetail(name)
  if name == "profiles.list" then return i18n.t("ai.read_detail.profiles") end if
  if name == "profile.get" then return i18n.t("ai.read_detail.profile") end if
  if name == "session.list" then return i18n.t("ai.read_detail.sessions") end if
  if name == "console.read" then return i18n.t("ai.read_detail.console") end if
  if name == "keys.list" then return i18n.t("ai.read_detail.keys") end if
  if name == "key.public.get" then return i18n.t("ai.read_detail.key") end if
  return i18n.t("ai.read_detail.default")
end function

// Ask once for the indicated connection scope, including the logging policy.
// @param scope Local client label or description of the requested scope.
function _confirmConnection(scope)
  global _app
  global _logSettings
  key = "ai.connection.body"
  if not _logSettings.full then key = "ai.connection.metadata" end if
  return MiniGui.Dialog.showMessage(_app, i18n.t("ai.connection.title"), i18n.f1(key, scope), "yesNo", "question") == "yes"
end function

// A mixed-policy client can initialize for an automatic tab without gaining
// access to a protected tab or global tools. Do not prompt just to list the
// already authorized tabs. Check the target before asking for a wider grant.
// @param call Parsed MCP tool request.
// @param deadline Monotonic deadline including any time in the prompt.
function _confirmConnectionScope(call, deadline)
  global _aiServer
  global _aiConnection
  global _aiGlobalGrant
  global _sessions
  generation = _aiConnection
  if _expired(deadline) or not mcpHttp.active(_aiServer, generation) then return false end if
  name = call.name
  if name == "session.list" then return true end if
  if mcp.tabTool(name) then
    tab = _aiSessionById(mcp.argumentInt(call, "session_id", -1))
    if tab is void or tab.closed then return false end if
    mode = _tabMode(tab)
    if mode == "none" or (name != "console.read" and mode != "write") then return false end if
    if tab.mcpGeneration == generation then return true end if
    if not _confirmConnection(i18n.f1("ai.prompt.scope.tab", tab.title)) then return false end if
    if _expired(deadline) or tab.closed or not mcpHttp.active(_aiServer, generation) then return false end if
    tab.mcpGeneration = generation
    _logEvent(tab, "mcp connection approved for this tab")
    return true
  end if
  if _aiGlobalGrant == generation then return true end if
  if not _aiIsReadTool(name) and name != "session.open" then return false end if
  if not _confirmConnection(i18n.t("ai.prompt.scope.global")) then return false end if
  if _expired(deadline) or not mcpHttp.active(_aiServer, generation) then return false end if
  _aiGlobalGrant = generation
  for each item in _sessions
    if not item.closed and item.mcpPrompt == "inherit" then item.mcpGeneration = generation end if
  end for
  return true
end function

// @internal
function _aiCall(call, deadline)
  global _aiMode
  name = call.name
  if _aiMode == "disabled" and not mcp.tabTool(name) then
    return mcp.textResult("Only explicitly shared tabs are accessible while global AI access is off.", true)
  end if
  if not _confirmConnectionScope(call, deadline) then
    return mcp.textResult("This client does not have the requested access.", true)
  end if
  // `ask-always` covers read tools too; write tools ask inside their handler
  // because only there is the detail (profile name, exact console text) known.
  if _aiMode == "ask-always" and _aiIsReadTool(name) then
    if not _aiConfirm(name, _aiReadDetail(name)) then
      _setStatus(i18n.f1("ai.denied", name), "idle")
      return mcp.textResult("The user denied " + name + ".", true)
    end if
  end if
  _checkDeadline(deadline)
  _setStatus(i18n.f1("ai.running", name), "busy")
  result = try(_aiDispatch(call, deadline))
  if typeof(result) == "error" then
    _setStatus(i18n.f1("ai.failed", name), "error")
    return mcp.textResult(result.message, true)
  end if
  _setStatus(i18n.f1("ai.done", name), "ok")
  return result
end function

// One JSON-RPC message from the loopback HTTP server.
// @internal
function _mcpHandleLine(line, deadline)
  call = try(mcp.parse(line))
  if typeof(call) == "error" then return mcp.failure(void, mcp.PARSE_ERROR, call.message) end if
  if call.method == "initialize" then return mcp.ok(call.id, mcp.initializeResult()) end if
  if call.method == "tools/list" then return mcp.ok(call.id, mcp.toolsResult()) end if
  if call.method == "ping" then return mcp.ok(call.id, hm.HashMap.new()) end if
  if call.method != "tools/call" then
    if typeof(call.id) == "void" then return "" end if
    return mcp.failure(call.id, mcp.METHOD_NOT_FOUND, "method not supported: " + call.method)
  end if
  result = try(_aiCall(call, deadline))
  if typeof(result) == "error" then result = mcp.textResult(result.message, true) end if
  answer = mcp.ok(call.id, result)
  stats.recordToolCall(len(bytes(line)), len(bytes(answer)))
  return answer
end function

// Called from the UI pump: drains at most one queued AI request per pass so
// terminal input and repaints keep their share of the loop.
function _mcpPoll()
  global _aiMode
  global _aiPrompt
  global _aiGlobalGrant
  global _aiServer
  global _aiConnection
  global _aiDeniedConnection
  global _sessions
  _stopUnusedAiServer()
  if _aiServer is void then return 0 end if
  request = mcpHttp.take(_aiServer)
  if typeof(request) != "struct" then return 0 end if
  if time.ticks() >= request.deadline then return 0 end if
  if request.generation != _aiConnection and request.generation != _aiDeniedConnection then
    automatic = mcp.canAutoConnect(_aiMode, _aiPrompt, _sessions)
    if automatic or _confirmConnection(request.client) then
      if not _expired(request.deadline) and mcpHttp.authorize(_aiServer, request.generation) then
        _aiConnection = request.generation
        _aiGlobalGrant = mcp.connectionGrant(_aiPrompt, "inherit", _aiConnection, not automatic)
        for each tab in _sessions
          if not tab.closed then
            tab.mcpGeneration = mcp.connectionGrant(_aiPrompt, tab.mcpPrompt, _aiConnection, not automatic)
          end if
        end for
      else
        _aiDeniedConnection = request.generation
        _setStatus(i18n.t("ai.connection.failed"), "error")
      end if
    else
      _aiDeniedConnection = request.generation
    end if
  end if
  if request.generation != _aiConnection or time.ticks() >= request.deadline or not mcpHttp.active(_aiServer, request.generation) then
    call = try(mcp.parse(request.line))
    id = void
    if typeof(call) == "struct" then id = call.id end if
    mcpHttp.respond(request, mcp.ok(id, mcp.textResult("The local MCP connection is not approved.", true)))
    return 0
  end if
  answer = try(_mcpHandleLine(request.line, request.deadline))
  if typeof(answer) == "error" then answer = mcp.failure(void, mcp.INTERNAL_ERROR, answer.message) end if
  mcpHttp.respond(request, answer)
  return 0
end function

// Offer the official release page after the background metadata check.
function _pollUpdate()
  global _app
  global _updatePrompted
  if _updatePrompted then return 0 end if
  info = update.available()
  if typeof(info) != "struct" then return 0 end if
  _updatePrompted = true
#if TARGET_OS == "minux"
  // MinUX has no external URL handler. Show the trusted address in the dialog.
  message = i18n.f4("update.minux", info.version, version.APP_VERSION, update.releaseUrl(info), info.assetName)
  MiniGui.Dialog.showInfo(_app, i18n.t("update.title"), message)
#else
  message = i18n.f2("update.body", info.version, version.APP_VERSION)
  if MiniGui.Dialog.showMessage(_app, i18n.t("update.title"), message, "yesNo", "question") == "yes" then
    opened = try(surface.openExternal(_surface, update.releaseUrl(info)))
    if typeof(opened) == "error" then _setStatus(opened.message, "error") end if
  end if
#endif
  return 0
end function

// Dispatch desktop events and redraw changed tabs, log views and terminal content.
function _pumpDesktop()
  global _shellOpen
  global _logView
  global _surface
  global _chrome
  global _sessions
  if not _shellOpen then return 0 end if
  redraw = false
  for count = 0 to 63
    event = surface.poll(_surface)
    if event.kind == "close" then
      _shellOpen = false
      return 0
    end if
    if event.kind == "none" then break end if
    if event.kind == "resize" or event.kind == "dpiChanged" then
      syncClientSize()
      if event.kind == "dpiChanged" then
        for each item in _sessions
          if item.term is not void then terminal.updateDpi(item.term) end if
        end for
      end if
    end if
    if event.kind == "resize" or event.kind == "dpiChanged" or event.kind == "redraw" then redraw = true end if
    if not chrome.onEvent(_chrome, event) then
      tab = _activeTab()
      if tab is not void and tab.term is not void then
        terminal.onEvent(tab.term, event)
      else if _logView is not void and _logView.visible then
        logs.onEvent(_logView, event)
      else
        table.onEvent(_profileList, event)
      end if
    end if
  end for
  tab = _activeTab()
  term = void
  if tab is not void then term = tab.term end if
  browsing = _logView is not void and _logView.visible
  if browsing and (_logView.dirty or (_logView.list.visible and _logView.list.dirty)) then redraw = true end if
  if redraw or _chrome.dirty or (_profileList.visible and _profileList.dirty) or (term is not void and term.dirty) then
    chrome.render(_chrome)
    if _profileList.visible then table.render(_profileList) end if
    if browsing then logs.render(_logView) end if
    if term is not void then terminal.render(term) end if
    surface.present(_surface)
  end if
  return 0
end function

// @internal
function _pumpShell()
  global _logSettings
  global _chrome
  global _logView
  global _vault
  global _profiles
  if _logView is not void and _logView.visible then
    if logs.tick(_logView, _vault, _profiles, _contentRect(), _logSettings) then activateTab(TAB_PROFILE) end if
  end if
  _reapSftpDial()
  _pollUpdate()
  click = chrome.takeClick(_chrome)
  if click == -2 then
    onDisconnect(void, void)
  else if click >= 0 then
    activateTab(click)
  end if
  menu = chrome.takeMenu(_chrome)
  if menu > 0 then _guard(try(_showTabMenu(menu)), i18n.t("action.tab_menu")) end if
  pumpSessions()
  _guard(try(_mcpPoll()), i18n.t("action.ai_mcp"))
  return 0
end function

// ---------------------------------------------------------------------------
// Shell
// ---------------------------------------------------------------------------

function _databasePath()
  directory = paths.dataDirectory()
  if directory == "" then return _error(4805, i18n.t("error.appdata_missing")) end if
  paths.privateDirectory(directory)
  return paths.protectExisting(fs.joinPath(directory, "vault.db"))
end function

// @internal
function _buildProfilePage(app, win)
  global _profileList
  global _bLogs
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi
  global _bSettings
  global _bFiles
  global _bStats
  global _bForward
  global _bTabAi

  list = table.create(_surface, MARGIN, 140, 400, 400)
  if typeof(list) == "error" then return list end if
  _profileList = list

  hint = MiniGui.Label.create(app, win, "hint", i18n.t("toolbar.hint"), MARGIN, 560, 600, HINT_H)
  MiniGui.Control.setLayout(hint, "none", "", -1, -1, -1, -1)
  MiniGui.Control.setBackground(hint, "#14171c")
  MiniGui.Control.setForeground(hint, "#8d95a3")
  MiniGui.Control.setFont(hint, "Segoe UI", 13, 400)
  _hint = hint

  connect = button.create(app, win, "connect", 0, 0, 132, TOOLBAR_H, i18n.t("toolbar.connect"), "primary")
  _bConnect = connect
  create = button.create(app, win, "new-profile", 0, 0, 142, TOOLBAR_H, i18n.t("toolbar.new_profile"), "normal")
  _bNew = create
  edit = button.create(app, win, "edit-profile", 0, 0, 128, TOOLBAR_H, i18n.t("toolbar.edit"), "normal")
  _bEdit = edit
  remove = button.create(app, win, "delete-profile", 0, 0, 116, TOOLBAR_H, i18n.t("toolbar.delete"), "danger")
  _bDelete = remove
  keys = button.create(app, win, "keys", 0, 0, 164, TOOLBAR_H, i18n.t("toolbar.keys"), "normal")
  _bKeys = keys
  ai = button.create(app, win, "ai", 0, 0, 152, TOOLBAR_H, _aiModeLabel(), "normal")
  _bAi = ai
  settings = button.create(app, win, "settings", 0, 0, 152, TOOLBAR_H, i18n.t("toolbar.settings"), "normal")
  _bSettings = settings
  _bLogs = button.create(app, win, "logs", 0, 0, 102, TOOLBAR_H, i18n.t("toolbar.logs"), "normal")
  _bFiles = button.create(app, win, "files", 0, 0, 120, TOOLBAR_H, i18n.t("toolbar.sftp"), "normal")
  _bForward = button.create(app, win, "forward", 0, 0, 164, TOOLBAR_H, i18n.t("forward.title"), "normal")
  _bStats = button.create(app, win, "stats", 0, 0, 120, TOOLBAR_H, i18n.t("stats.title"), "normal")
  _bTabAi = button.create(app, win, "tab-ai", 0, 0, TAB_AI_BUTTON_W, TOOLBAR_H, _tabAiCaption(void), "normal")
  return 0
end function

// Starts the GUI, opens the vault and runs the message loop until the window closes.
// @param args Command-line arguments.
function run(args)
  // Load the catalogues before any window exists so the unlock dialog and
  // the shell already use the stored language. A missing `lang` directory is
  // not fatal: every lookup then falls back to the key itself.
  try(i18n.init())
  path = _databasePath()
  lock = file.openReadWrite(path + ".lock", true)
  acquired = try(file.lock(lock, "exclusive", false))
  if typeof(acquired) == "error" then
    file.close(lock)
    app = MiniGui.Application.create()
    MiniGui.Application.setCenterDialogsOnScreen(app, true)
    MiniGui.Dialog.showError(app, i18n.t("app.error.vault"), i18n.t("app.error.vault_locked"))
    MiniGui.Application.dispose(app)
    return 1
  end if
  result = try(_run(path))
  file.close(lock)
  return result
end function

// Run the MiniGui desktop against the selected vault and release resources on exit.
// @param path Path of the local vault database.
function _run(path)
  global _logSettings
  global _app
  global _win
  global _surface
  global _shellOpen
  global _chrome
  global _dbPath
  global _vault
  global _sessions
  global _active
  global _aiServer

  desktop = surface.open(i18n.f1("app.title", version.APP_VERSION), 1184, 741, true)
  defer surface.close(desktop)
  host = hosts.fromSurface(desktop, "main", presentation.Rect(0, 0, desktop.width, desktop.height))
  app = host.app
  win = host.parent
  MiniGui.Application.setStartupWindow(app, win)
  MiniGui.Application.setCenterDialogsOnScreen(app, true)
  _app = app
  _win = win
  _surface = desktop
  _shellOpen = true
  _dbPath = path
  _chrome = chrome.create(desktop)
  built = try(_buildProfilePage(app, win))
  if typeof(built) == "error" then
    MiniGui.Dialog.showError(app, i18n.t("app.error.profile_page"), built.message)
    return 1
  end if
  syncClientSize()
  activateTab(TAB_PROFILE)
  _setStatus(i18n.t("app.status.enter_password"), "busy")
  _pumpDesktop()

  if not _showUnlock(app) then
    return 1
  end if

  directory = try(_logsDirectory())
  recovered = directory
  _logSettings = try(logpolicy.load(_vault))
  if typeof(_logSettings) == "error" then _logSettings = logpolicy.Settings(false, 0, 0) end if
  if typeof(directory) == "string" then
    _setStatus(i18n.t("logs.recovering"), "busy")
    recovered = try(_recoverLogs(directory, _logSettings.days))
  end if
  if typeof(recovered) == "error" then
    MiniGui.Dialog.showError(app, i18n.t("app.error.logs"), i18n.f1("app.error.log_recovery", recovered.message))
    vault.lock(_vault)
    return 1
  end if

  if recovered == false then MiniGui.Dialog.showError(app, i18n.t("app.error.logs"), i18n.t("logs.cleanup_failed")) end if
  _loadSettings()
  refreshProfiles()

  // One quiet update check per launch, on a worker thread. The shell keeps
  // running while GitHub is contacted; `_pollUpdate` reacts to the result.
  update.startCheck()

  bridgeText = i18n.t("ai.server_off")
  if len(_profiles) == 0 then
    _setStatus(i18n.f1("ai.no_profiles", bridgeText))
  else
    _setStatus(i18n.f1("ai.vault_unlocked", bridgeText))
  end if

  while _shellOpen
    _pumpDesktop()
    if not _shellOpen then break end if
    // A defect in one action must not tear down the whole shell: report it in
    // the status bar and keep the other sessions usable.
    if button.takeClick(_bConnect) then _guard(try(onConnect(void, void)), i18n.t("action.connect")) end if
    if button.takeClick(_bNew) then _guard(try(onNewProfile(void, void)), i18n.t("action.new_profile")) end if
    if button.takeClick(_bEdit) then _guard(try(onEditProfile(void, void)), i18n.t("action.edit")) end if
    if button.takeClick(_bDelete) then _guard(try(onDeleteProfile(void, void)), i18n.t("action.delete")) end if
    if button.takeClick(_bKeys) then _guard(try(onKeys(void, void)), i18n.t("action.keys")) end if
    if button.takeClick(_bAi) then _guard(try(_showAiMode()), i18n.t("action.ai_mode")) end if
    if button.takeClick(_bSettings) then _guard(try(onSettings(void, void)), i18n.t("action.settings")) end if
    if button.takeClick(_bLogs) then _guard(try(_openLogs()), i18n.t("app.error.logs")) end if
    if button.takeClick(_bTabAi) then _guard(try(_showTabMcp(_activeTab())), i18n.t("action.tab_ai")) end if
    if button.takeClick(_bForward) then _guard(try(_showForward(_activeTab())), i18n.t("forward.title")) end if
    if button.takeClick(_bStats) then _guard(try(_showStatistics(_activeTab())), i18n.t("stats.title")) end if
    if button.takeClick(_bFiles) then
      tab = _activeTab()
      if tab is not void then _guard(try(_showSftpForTab(tab)), i18n.t("action.sftp")) end if
    end if
    if table.takeActivated(_profileList) and _profileList.visible then _guard(try(onConnect(void, void)), i18n.t("action.connect")) end if
    syncClientSize()
    _guard(try(_pumpShell()), i18n.t("action.session"))
    time.sleep(15)
  end while

  i = 0
  while i < len(_sessions)
    if not _sessions[i].closed then appsession.dispose(_sessions[i].sess) end if
    _closeLog(_sessions[i])
    if typeof(_sessions[i].term) == "struct" then terminal.destroy(_sessions[i].term) end if
    i = i + 1
  end while
  stats.close()
  if _logView is not void and _logView.visible then logs.hide(_logView) end if
  mcpHttp.stop(_aiServer)
  _aiServer = void
  vault.lock(_vault)
  return 0
end function
