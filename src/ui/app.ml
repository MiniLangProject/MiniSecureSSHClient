// MiniSecureSSHClient desktop shell: unlock, profile management, session tabs
// and the native terminal. All network progress is pumped on the GUI thread
// from a background reader, so typing and output stay in one visible place.
package ui.app

import MiniGuiLib.minigui as MiniGui
import std.bytes as b
import std.ds.hashmap as hm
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
import log.sessionlog as sessionlog
import mcp.pipe as mcpPipe
import mcp.protocol as mcp
import ui.terminal as terminal
import ui.table as table
import ui.chrome as chrome
import ui.button as button
import ui.prompt as prompt
import ui.unlock as unlock

const EM_SETPASSWORDCHAR = 0x00CC
const MARGIN = 18
const TOOLBAR_H = 36
const TOOLBAR_GAP = 8
const HINT_H = 22
const TAB_PROFILE = 0

extern function SendMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool
extern function CreatePopupMenu() from "user32.dll" returns ptr
extern function AppendMenuW(menu as ptr, flags as u32, id as u32, text as wstr) from "user32.dll" returns bool
extern function DestroyMenu(menu as ptr) from "user32.dll" returns bool
extern function TrackPopupMenu(menu as ptr, flags as u32, x as int, y as int, reserved as int, owner as ptr, rect as ptr) from "user32.dll" returns int
extern function GetCursorPos(point as bytes) from "user32.dll" returns bool
extern function SetForegroundWindow(hwnd as ptr) from "user32.dll" returns bool
extern function PostMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns bool

const MF_STRING = 0
const MF_SEPARATOR = 0x800
const TPM_RIGHTBUTTON = 2
const TPM_RETURNCMD = 0x100
const WM_NULL = 0
const CMD_DUPLICATE = 1001
const CMD_DISCONNECT = 1002
const CMD_CLOSE_TAB = 1003
const CMD_RECONNECT = 1004

struct Tab
  title,
  sess,
  term,
  closed,
  index,
  log,
  logPath,
  pendingIn,
  pendingOut,
  pendingAt,
  profileId,
  connectedAt,
  summary,
  pendingCommand,
  sudoExpectAt,
  sudoExpectCommand,
  sudoExpectOrigin,
  sudoSeenRow,
  sudoSeenText,
  sudoAllowedUntil,
  sudoSendAt,
  sudoSendCommand
end struct

struct ProfileForm
  dialog,
  name,
  host,
  port,
  user,
  secret,
  sudoMode,
  sudoWindow,
  sudoAllowlist,
  errorLabel,
  profileId
end struct

struct KeyForm
  dialog,
  list,
  items,
  errorLabel
end struct

// UI state. The shell is single threaded; the SSH reader threads only touch
// the session queues in app.channel.
_app = void
_win = void
_chrome = void
_vault = void
_dbPath = ""
_profiles = []
_sessions = []
_active = -1
_profileList = void
_hint = void
_lastWidth = 0
_lastHeight = 0
_bConnect = void
_bNew = void
_bEdit = void
_bDelete = void
_bKeys = void
_bAi = void
_profileForm = void
_keyForm = void
_statusKind = "idle"
_clockTick = 0
// AI permission mode: "ask-always", "allow-read" (default) or "allow-all".
// The mode is deliberately session-scoped so a restart starts conservative.
_aiMode = "allow-read"
_aiServer = void

function _error(code, message)
  return error(code, "ui.app: " + message)
end function

function _setStatus(text, kind = "idle")
  global _chrome
  global _statusKind
  _statusKind = kind
  if _chrome is void then return 0 end if
  chrome.setStatus(_chrome, kind, text)
  return 0
end function

function _maskPassword(box)
  if box is void then return 0 end if
  SendMessageW(box.handle, EM_SETPASSWORDCHAR, 42, 0)
  return 0
end function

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

function _profileAtIndex(index)
  global _profiles
  if index < 0 or index >= len(_profiles) then return void end if
  return _profiles[index]
end function

function _textOrEmpty(value)
  if typeof(value) == "string" then return value end if
  return ""
end function

// Unix milliseconds as local "TT.MM.JJJJ HH:MM". The stored value is UTC; the
// current local offset is applied so the column matches the user's clock.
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

// The native Win32 ListBox is filled with LB_ADDSTRING; Control.setItems only
// reaches the extension-control backend, which does not own a plain LISTBOX.
function _fillList(list, items)
  if list is void then return 0 end if
  MiniGui.Control.clearItems(list)
  for each item in items
    MiniGui.Control.addItem(list, item)
  end for
  return 0
end function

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

function layoutShell()
  global _chrome
  global _profileList
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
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
  button.move(_bAi, right - 164 - 160, top, 152, TOOLBAR_H)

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

function _style(control, size, weight)
  MiniGui.Control.setFont(control, "Segoe UI", size, weight)
  return 0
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

function onProfileSelected(ui, event)
  return 0
end function

function _showProfileError(form, message)
  MiniGui.Control.setText(form.errorLabel, message)
  return 0
end function

function _readProfileForm(form)
  name = str.trim(MiniGui.Control.getText(form.name))
  host = str.trim(MiniGui.Control.getText(form.host))
  port = parsePort(MiniGui.Control.getText(form.port))
  user = str.trim(MiniGui.Control.getText(form.user))
  secret = MiniGui.Control.getText(form.secret)
  modeIndex = MiniGui.Control.getSelectedIndex(form.sudoMode)
  if modeIndex < 0 then modeIndex = 0 end if
  mode = sudo.modeFromIndex(modeIndex)
  windowIndex = MiniGui.Control.getSelectedIndex(form.sudoWindow)
  if windowIndex < 0 then windowIndex = 0 end if
  windowSeconds = sudo.windowSeconds(windowIndex)
  allowlist = str.trim(MiniGui.Control.getText(form.sudoAllowlist))
  if name == "" then return _error(4801, "Bitte einen Namen angeben.") end if
  if host == "" then return _error(4802, "Bitte einen Host angeben.") end if
  if port < 0 then return _error(4803, "Der Port muss zwischen 1 und 65535 liegen.") end if
  if user == "" then return _error(4804, "Bitte einen Benutzernamen angeben.") end if
  return [name, host, port, user, secret, mode, windowSeconds, allowlist]
end function

function onProfileSave(ui, event)
  form = ui
  values = _readProfileForm(form)
  if typeof(values) == "error" then
    _showProfileError(form, values.message)
    return 0
  end if
  global _vault
  name = values[0]
  host = values[1]
  port = values[2]
  user = values[3]
  secret = values[4]
  mode = values[5]
  windowSeconds = values[6]
  allowlist = values[7]
  if form.profileId < 0 then
    created = try(profiles.create(_vault, name, host, port, user, "password"))
    if typeof(created) == "error" then
      _showProfileError(form, created.message)
      return 0
    end if
    form.profileId = created
    policy = try(profiles.setSudoPolicy(_vault, created, mode, allowlist, windowSeconds))
    if typeof(policy) == "error" then
      _showProfileError(form, "sudo-Regel konnte nicht gespeichert werden: " + policy.message)
      return 0
    end if
  else
    existing = try(profiles.get(_vault, form.profileId))
    if existing is void then
      _showProfileError(form, "Das Profil existiert nicht mehr.")
      return 0
    end if
    existing.name = name
    existing.host = host
    existing.port = port
    existing.username = user
    existing.sudoMode = mode
    existing.sudoAllowlist = allowlist
    existing.sudoWindowSeconds = windowSeconds
    updated = try(profiles.update(_vault, existing))
    if typeof(updated) == "error" then
      _showProfileError(form, updated.message)
      return 0
    end if
  end if
  if len(secret) > 0 then
    stored = try(vault.setProfileSecret(_vault, form.profileId, "password", secret))
    if typeof(stored) == "error" then
      _showProfileError(form, "Passwort konnte nicht gespeichert werden: " + stored.message)
      return 0
    end if
  end if
  MiniGui.Dialog.close(form.dialog, "ok")
  return 0
end function

function onProfileCancel(ui, event)
  form = ui
  MiniGui.Dialog.close(form.dialog, "cancel")
  return 0
end function

function _showProfileDialog(app, profile)
  global _profileForm
  // Initial values go into the creation call. MiniGui's custom dialog is
  // shown after this function returns, and text assigned to an already created
  // child afterwards is not visible in the native edit control.
  profileName = ""
  profileHost = ""
  profilePort = "22"
  profileUser = ""
  sudoModeIndex = 0
  sudoWindowIndex = 0
  sudoAllowlistText = ""
  profileId = -1
  if profile != void then
    profileId = profile.id
    profileName = profile.name
    profileHost = profile.host
    profilePort = "" + profile.port
    profileUser = profile.username
    sudoModeIndex = sudo.modeIndex(profile.sudoMode)
    sudoWindowIndex = sudo.windowIndex(profile.sudoWindowSeconds)
    sudoAllowlistText = profile.sudoAllowlist
  end if

  dialog = MiniGui.Dialog.createCustom(app, "profile", "Profil", 600, 612)
  win = dialog.window
  a = MiniGui.Label.create(app, win, "p_name_label", "Name", 20, 16, 200, 22)
  _style(a, 13, 600)
  nameBox = MiniGui.TextBox.create(app, win, "p_name", profileName, 20, 40, 544, 30)
  _style(nameBox, 14, 400)
  b = MiniGui.Label.create(app, win, "p_host_label", "Host", 20, 80, 200, 22)
  _style(b, 13, 600)
  hostBox = MiniGui.TextBox.create(app, win, "p_host", profileHost, 20, 104, 330, 30)
  _style(hostBox, 14, 400)
  c = MiniGui.Label.create(app, win, "p_port_label", "Port", 366, 80, 80, 22)
  _style(c, 13, 600)
  portBox = MiniGui.TextBox.create(app, win, "p_port", profilePort, 366, 104, 90, 30)
  _style(portBox, 14, 400)
  d = MiniGui.Label.create(app, win, "p_user_label", "Benutzer", 20, 144, 200, 22)
  _style(d, 13, 600)
  userBox = MiniGui.TextBox.create(app, win, "p_user", profileUser, 20, 168, 544, 30)
  _style(userBox, 14, 400)
  e = MiniGui.Label.create(app, win, "p_secret_label", "Passwort (leer = unverändert; wird verschlüsselt gespeichert)", 20, 208, 544, 22)
  _style(e, 13, 600)
  secretBox = MiniGui.TextBox.create(app, win, "p_secret", "", 20, 232, 544, 30)
  _style(secretBox, 14, 400)
  _maskPassword(secretBox)

  sudoLabel = MiniGui.Label.create(app, win, "p_sudo_label", "sudo-Delegation", 20, 276, 260, 22)
  _style(sudoLabel, 13, 600)
  sudoModes = ["Keine (manuell)", "Passwort einfügen (assist)", "NOPASSWD (Serverregel)"]
  sudoMode = MiniGui.ComboBox.create(app, win, "p_sudo_mode", "", 20, 300, 280, 28, sudoModes, sudoModeIndex)
  _style(sudoMode, 13, 400)
  windowLabel = MiniGui.Label.create(app, win, "p_sudo_window_label", "Bestätigung", 316, 276, 248, 22)
  _style(windowLabel, 13, 600)
  sudoWindows = ["Jedes Mal fragen", "5 Minuten erlauben", "15 Minuten erlauben", "60 Minuten erlauben"]
  sudoWindow = MiniGui.ComboBox.create(app, win, "p_sudo_window", "", 316, 300, 248, 28, sudoWindows, sudoWindowIndex)
  _style(sudoWindow, 13, 400)
  allowLabel = MiniGui.Label.create(app, win, "p_sudo_allow_label", "Erlaubte Befehle für die KI (optional, Komma-getrennt)", 20, 340, 544, 22)
  _style(allowLabel, 13, 600)
  sudoAllowlist = MiniGui.TextBox.create(app, win, "p_sudo_allow", sudoAllowlistText, 20, 364, 544, 30)
  _style(sudoAllowlist, 13, 400)
  note = MiniGui.Label.create(app, win, "p_sudo_note", "assist fügt das gespeicherte Passwort nach Bestätigung ein; es wird nie angezeigt oder protokolliert. nopasswd erwartet eine sudoers-Regel auf dem Server.", 20, 404, 544, 50)
  _style(note, 12, 400)
  errorLabel = MiniGui.Label.create(app, win, "p_error", "", 20, 466, 544, 38)
  _style(errorLabel, 13, 400)
  ok = MiniGui.Button.create(app, win, "p_ok", "Speichern", 336, 516, 110, 32)
  cancel = MiniGui.Button.create(app, win, "p_cancel", "Abbrechen", 454, 516, 110, 32)

  form = ProfileForm(dialog, nameBox, hostBox, portBox, userBox, secretBox, sudoMode, sudoWindow, sudoAllowlist, errorLabel, profileId)
  MiniGui.Events.bindClick(app, ok, onProfileSave, form)
  MiniGui.Events.bindClick(app, cancel, onProfileCancel, form)
  MiniGui.Control.focus(nameBox)
  _profileForm = form
  result = MiniGui.Dialog.showModal(dialog)
  return result
end function

function _profileResult(result)
  if result == "ok" then
    refreshProfiles()
    _setStatus("Profil gespeichert.")
  end if
  return 0
end function

function onNewProfile(ui, event)
  global _app
  _profileResult(_showProfileDialog(_app, void))
  return 0
end function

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

function onDeleteProfile(ui, event)
  global _app
  global _vault
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
  answer = MiniGui.Dialog.showMessage(_app, "Profil löschen", "Profil „" + profile.name + "“ wirklich löschen?", "yesNo", "question")
  if answer != "yes" then return 0 end if
  removed = try(profiles.remove(_vault, profile.id))
  if typeof(removed) == "error" then
    MiniGui.Dialog.showError(_app, "Löschen fehlgeschlagen", removed.message)
    return 0
  end if
  refreshProfiles()
  _setStatus("Profil gelöscht.")
  return 0
end function

// ---------------------------------------------------------------------------
// Key manager
// ---------------------------------------------------------------------------

function _keyItems()
  global _vault
  items = []
  records = try(keystore.list(_vault))
  if typeof(records) == "error" then return items end if
  for each record in records
    items = items + [record.label + "  (" + record.keyType + ")"]
  end for
  return items
end function

function refreshKeys()
  global _keyForm
  if _keyForm is void then return 0 end if
  _keyForm.items = try(keystore.list(_vault))
  _fillList(_keyForm.list, _keyItems())
  return 0
end function

function onKeyGenerate(ui, event)
  global _app
  global _vault
  global _keyForm
  label = MiniGui.Dialog.showInput(_app, "Neuer Schlüssel", "Bezeichnung für den Schlüssel", "id_ecdsa")
  if label == "" then return 0 end if
  pair = try(clientkey.generate(str.trim(label), ""))
  if typeof(pair) == "error" then
    MiniGui.Dialog.showError(_app, "Schlüssel erzeugen fehlgeschlagen", pair.message)
    return 0
  end if
  id = try(keystore.create(_vault, pair))
  if typeof(id) == "error" then
    MiniGui.Dialog.showError(_app, "Schlüssel speichern fehlgeschlagen", id.message)
    return 0
  end if
  clientkey.close(pair)
  refreshKeys()
  MiniGui.Control.setText(_keyForm.errorLabel, "Schlüssel erzeugt. Öffentlichen Teil über „Öffentlicher Schlüssel“ kopieren.")
  return 0
end function

function onKeyPublic(ui, event)
  global _app
  global _keyForm
  if _keyForm is void then return 0 end if
  index = MiniGui.Control.getSelectedIndex(_keyForm.list)
  if index < 0 or index >= len(_keyForm.items) then
    MiniGui.Control.setText(_keyForm.errorLabel, "Bitte zuerst einen Schlüssel auswählen.")
    return 0
  end if
  record = _keyForm.items[index]
  line = try(keystore.publicLine(record))
  if typeof(line) == "error" then
    MiniGui.Control.setText(_keyForm.errorLabel, line.message)
    return 0
  end if
  MiniGui.Dialog.showInfo(_app, "Öffentlicher Schlüssel " + record.label, line)
  return 0
end function

function onKeyDelete(ui, event)
  global _app
  global _vault
  global _keyForm
  if _keyForm is void then return 0 end if
  index = MiniGui.Control.getSelectedIndex(_keyForm.list)
  if index < 0 or index >= len(_keyForm.items) then
    MiniGui.Control.setText(_keyForm.errorLabel, "Bitte zuerst einen Schlüssel auswählen.")
    return 0
  end if
  record = _keyForm.items[index]
  answer = MiniGui.Dialog.showMessage(_app, "Schlüssel löschen", "Schlüssel „" + record.label + "“ wirklich löschen?", "yesNo", "question")
  if answer != "yes" then return 0 end if
  removed = try(keystore.remove(_vault, record.id))
  if typeof(removed) == "error" then
    MiniGui.Control.setText(_keyForm.errorLabel, removed.message)
    return 0
  end if
  refreshKeys()
  return 0
end function

function onKeyClose(ui, event)
  form = ui
  MiniGui.Dialog.close(form.dialog, "close")
  return 0
end function

function onKeys(ui, event)
  global _app
  global _keyForm
  dialog = MiniGui.Dialog.createCustom(_app, "keys", "SSH-Schlüssel", 640, 420)
  win = dialog.window
  MiniGui.Label.create(_app, win, "k_title", "Schlüssel (privat bleibt verschlüsselt, nur der öffentliche Teil ist lesbar)", 16, 12, 600, 22)
  list = MiniGui.ListBox.create(_app, win, "k_list", "", 16, 40, 600, 270, [], -1)
  errorLabel = MiniGui.Label.create(_app, win, "k_error", "", 16, 316, 600, 40)
  generate = MiniGui.Button.create(_app, win, "k_generate", "Neuer Schlüssel", 16, 360, 150, 30)
  publicButton = MiniGui.Button.create(_app, win, "k_public", "Öffentlicher Schlüssel", 176, 360, 180, 30)
  removeButton = MiniGui.Button.create(_app, win, "k_remove", "Löschen", 366, 360, 110, 30)
  closeButton = MiniGui.Button.create(_app, win, "k_close", "Schließen", 486, 360, 130, 30)
  form = KeyForm(dialog, list, [], errorLabel)
  MiniGui.Events.bindClick(_app, generate, onKeyGenerate, form)
  MiniGui.Events.bindClick(_app, publicButton, onKeyPublic, form)
  MiniGui.Events.bindClick(_app, removeButton, onKeyDelete, form)
  MiniGui.Events.bindClick(_app, closeButton, onKeyClose, form)
  _keyForm = form
  refreshKeys()
  result = MiniGui.Dialog.showModal(dialog)
  _keyForm = void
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

function _activeTab()
  global _active
  global _sessions
  if _active < 0 or _active >= len(_sessions) then return void end if
  return _sessions[_active]
end function

function _syncChrome()
  global _chrome
  global _active
  if _chrome is void then return 0 end if
  chrome.setTabs(_chrome, _tabTitles(), _tabStates(), _active + 1)
  tab = _activeTab()
  chrome.setAction(_chrome, tab != void and not tab.closed)
  return 0
end function

function _showProfilePage(visible)
  global _profileList
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi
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
  return 0
end function

// tabIndex 0 is the profile page, 1..n are the session tabs.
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

function _newTab(title, sess, term, log, logPath, profileId)
  global _sessions
  index = len(_sessions) + 1
  tab = Tab(title, sess, term, false, index, log, logPath, "", "", 0, profileId, 0, "", "", 0, "", "", -1, "", 0, 0, "")
  _sessions = _sessions + [tab]
  return tab
end function

// ---------------------------------------------------------------------------
// Connection clock
// ---------------------------------------------------------------------------

function _pad2(value)
  if value < 10 then return "0" + ("" + value) end if
  return "" + value
end function

// "aa h bb min cc sec", e.g. "0 h 05 min 09 sec".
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

function _askSecret(title, promptText)
  global _app
  global _win
  owner = 0
  if _win is not void then owner = _win.handle end if
  return prompt.ask(_app, owner, title, promptText, true)
end function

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

function onConnect(ui, event)
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
  return _connectProfile(profile)
end function

// Opens a session for a stored profile. Used by "Verbinden" and by the tab
// context menu ("Selbe Verbindung im neuen Tab"); both take the same path so a
// duplicate tab cannot bypass host-key verification or the credential handling.
function _connectProfile(profile)
  global _app
  global _vault
  global _sessions
  secret = try(vault.getProfileSecret(_vault, profile.id, "password"))
  plain = ""
  if typeof(secret) == "bytes" then plain = decode(secret) end if
  if plain == "" then
    plain = _askSecret("Passwort für " + profile.name, "Passwort für " + profile.username + "@" + profile.host)
    if plain == "" then return 0 end if
    stored = try(vault.setProfileSecret(_vault, profile.id, "password", plain))
    if typeof(stored) == "error" then
      _setStatus("Passwort konnte nicht gespeichert werden: " + stored.message, "error")
    end if
  end if

  _setStatus("Verbinde mit " + profile.host + ":" + profile.port + " …", "busy")
  handshake = try(transport.connect(profile.host, profile.port))
  if typeof(handshake) == "error" then
    _setStatus("Verbindung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Verbindung fehlgeschlagen", handshake.message)
    return 0
  end if

  trusted = _confirmHostKey(_app, handshake, profile.host, profile.port)
  if typeof(trusted) == "error" then
    transport.close(handshake)
    _setStatus("Verbindung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Hostschlüssel", trusted.message)
    return 0
  end if
  if trusted != true then
    transport.close(handshake)
    _setStatus("Verbindung abgebrochen: Hostschlüssel nicht bestätigt.")
    return 0
  end if

  attempt = try(auth.password(handshake, profile.username, bytes(plain)))
  if typeof(attempt) == "error" then
    transport.close(handshake)
    _setStatus("Anmeldung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", attempt.message)
    return 0
  end if
  if not attempt.success then
    transport.close(handshake)
    _setStatus("Anmeldung fehlgeschlagen.", "error")
    MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", "Der Server hat das Passwort abgelehnt.")
    return 0
  end if

  // Identify the server before the interactive shell starts. The probe uses a
  // short exec channel; on any failure the SSH banner remains the fallback.
  osId = ""
  osName = ""
  detected = try(probe.describe(handshake))
  if typeof(detected) != "error" then
    osId = detected[0]
    osName = detected[1]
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
  screen = terminal.screen(term)
  if screen.cols > 0 and screen.rows > 0 then
    try(appsession.resize(sess, screen.cols, screen.rows))
  end if

  tab = _newTab(profile.name, sess, term, void, "", profile.id)
  tab.summary = profile.username + "@" + profile.host + ":" + profile.port
  started = time.datetime.nowUnixMillisUtc()
  if typeof(started) == "int" then tab.connectedAt = started end if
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

function _profileById(id)
  global _profiles
  for each profile in _profiles
    if profile.id == id then return profile end if
  end for
  return void
end function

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
function _passwordPromptPending(tab)
  if typeof(tab.term) != "struct" then return false end if
  return sudo.passwordPromptPending(tab.sudoExpectAt, terminal.promptLine(tab.term))
end function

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

function _aiModeLabel()
  global _aiMode
  if _aiMode == "allow-all" then return "KI: Alles" end if
  if _aiMode == "ask-always" then return "KI: Fragen" end if
  return "KI: Lesen"
end function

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

function _aiIsReadTool(name)
  if name == "profiles.list" then return true end if
  if name == "profile.get" then return true end if
  if name == "session.list" then return true end if
  if name == "console.read" then return true end if
  if name == "keys.list" then return true end if
  if name == "key.public.get" then return true end if
  return false
end function

function _aiNeedsConfirmation(name)
  global _aiMode
  if _aiMode == "allow-all" then return false end if
  if _aiMode == "allow-read" and _aiIsReadTool(name) then return false end if
  return true
end function

// Read tools run silently in `allow-read`; writes and session changes need a
// visible yes/no unless the user explicitly picked `allow-all`.
function _aiConfirm(name, detail)
  global _app
  message = "Der KI-Client möchte „" + name + "“ ausführen.\n\n" + detail
  message = message + "\n\nAktion erlauben?"
  answer = MiniGui.Dialog.showMessage(_app, "KI-Aktion", message, "yesNo", "question")
  return answer == "yes"
end function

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

function _aiSessionById(id)
  global _sessions
  for each tab in _sessions
    if tab.index == id then return tab end if
  end for
  return void
end function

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

function _aiProfilesList()
  global _profiles
  items = []
  for each profile in _profiles
    items = items + [_aiProfileView(profile)]
  end for
  return mcp.textResult(json.stringify(items), false)
end function

function _aiProfileGet(call)
  id = mcp.argumentInt(call, "id", -1)
  profile = _profileById(id)
  if profile is void then return mcp.textResult("No profile with id " + id + ".", true) end if
  return mcp.textResult(json.stringify(_aiProfileView(profile)), false)
end function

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

function _aiConsoleWrite(call)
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
  sent = try(appsession.send(tab.sess, data))
  if typeof(sent) == "error" then return mcp.textResult("Sending failed: " + sent.message, true) end if
  _noteTypedInput(tab, data, "ai")
  logText = "ai: " + text
  if hideInput then logText = "ai: [Eingabe verborgen]" end if
  try(sessionlog.append(tab.log, "input", logText))
  m = hm.HashMap.new()
  m.set("session_id", id)
  m.set("sent_bytes", len(data))
  return mcp.textResult(json.stringify(m), false)
end function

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

function _aiReadDetail(name)
  if name == "profiles.list" then return "Liste der gespeicherten Server abrufen (ohne Passwörter)." end if
  if name == "profile.get" then return "Ein Serverprofil lesen (ohne Passwort)." end if
  if name == "session.list" then return "Offene Sitzungen auflisten." end if
  if name == "console.read" then return "Konsolentext einer Sitzung lesen." end if
  if name == "keys.list" then return "Öffentliche SSH-Schlüssel auflisten." end if
  if name == "key.public.get" then return "Einen öffentlichen SSH-Schlüssel lesen." end if
  return "Werkzeug ausführen."
end function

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

function _pumpShell()
  global _chrome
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

function _buildProfilePage(app, win)
  global _profileList
  global _hint
  global _bConnect
  global _bNew
  global _bEdit
  global _bDelete
  global _bKeys
  global _bAi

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
  return 0
end function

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

  win = MiniGui.Window.create(app, "main", "MiniSecureSSHClient", 1200, 780, true)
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

  refreshProfiles()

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
