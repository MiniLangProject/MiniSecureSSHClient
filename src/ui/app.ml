// MiniSecureSSHClient desktop shell: unlock, profile management, session tabs
// and the native terminal. All network progress is pumped on the GUI thread
// from a background reader, so typing and output stay in one visible place.
package ui.app

import MiniGuiLib.minigui as MiniGui
import std.bytes as b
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
import log.sessionlog as sessionlog
import ui.terminal as terminal
import ui.chrome as chrome
import ui.button as button

const EM_SETPASSWORDCHAR = 0x00CC
const MARGIN = 18
const TOOLBAR_H = 36
const TOOLBAR_GAP = 8
const HINT_H = 22
const TAB_PROFILE = 0

extern function SendMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool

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
  pendingAt
end struct

struct UnlockForm
  dialog,
  password,
  repeat,
  repeatLabel,
  errorLabel,
  okButton,
  mode
end struct

struct ProfileForm
  dialog,
  name,
  host,
  port,
  user,
  secret,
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
_unlockDialog = void
_unlockForm = void
_profileForm = void
_keyForm = void

function _error(code, message)
  return error(code, "ui.app: " + message)
end function

function _setStatus(text, kind = "idle")
  global _chrome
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

function _profileItems()
  global _profiles
  items = []
  for each profile in _profiles
    items = items + [profile.name + "   —   " + profile.username + "@" + profile.host + ":" + profile.port]
  end for
  return items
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
  return _profileAtIndex(MiniGui.Control.getSelectedIndex(_profileList))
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

  listTop = top + TOOLBAR_H + 14
  listHeight = rect[3] - TOOLBAR_H - 14 - HINT_H - 8
  if listHeight < 60 then listHeight = 60 end if
  MiniGui.Control.setBounds(_profileList, left, listTop, width, listHeight)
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

function _unlockVault(hasVault, password)
  global _dbPath
  if hasVault then
    opened = try(vault.unlock(_dbPath, password))
    return opened
  end if
  created = try(vault.create(_dbPath, password))
  return created
end function

function onUnlockClick(ui, event)
  global _vault
  form = ui
  if form.mode == "create" then
    first = MiniGui.Control.getText(form.password)
    second = MiniGui.Control.getText(form.repeat)
    if len(first) < 8 then
      MiniGui.Control.setText(form.errorLabel, "Das Hauptpasswort braucht mindestens 8 Zeichen.")
      return 0
    end if
    if first != second then
      MiniGui.Control.setText(form.errorLabel, "Die beiden Passwörter stimmen nicht überein.")
      return 0
    end if
    created = try(_unlockVault(false, first))
    if typeof(created) == "error" then
      MiniGui.Control.setText(form.errorLabel, created.message)
      return 0
    end if
    _vault = created
    MiniGui.Dialog.close(form.dialog, "ok")
    return 0
  end if
  opened = try(_unlockVault(true, MiniGui.Control.getText(form.password)))
  if typeof(opened) == "error" then
    if opened.code == 4202 then
      form.mode = "create"
      MiniGui.Control.setText(form.repeatLabel, "Passwort wiederholen")
      MiniGui.Control.setVisible(form.repeat, true)
      MiniGui.Control.setText(form.okButton, "Anlegen")
      MiniGui.Control.setText(form.errorLabel, "Neuer Tresor: Hauptpasswort festlegen (mindestens 8 Zeichen).")
      return 0
    end if
    MiniGui.Control.setText(form.errorLabel, "Entsperren fehlgeschlagen: " + opened.message)
    return 0
  end if
  _vault = opened
  MiniGui.Dialog.close(form.dialog, "ok")
  return 0
end function

function onUnlockCancel(ui, event)
  form = ui
  MiniGui.Dialog.close(form.dialog, "cancel")
  return 0
end function

function _style(control, size, weight)
  MiniGui.Control.setFont(control, "Segoe UI", size, weight)
  return 0
end function

function _showUnlock(app)
  global _unlockDialog
  global _unlockForm
  dialog = MiniGui.Dialog.createCustom(app, "unlock", "MiniSecureSSHClient - Entsperren", 580, 380)
  win = dialog.window
  title = MiniGui.Label.create(app, win, "unlock_title", "Hauptpasswort eingeben", 20, 18, 520, 26)
  _style(title, 17, 600)
  password = MiniGui.TextBox.create(app, win, "unlock_password", "", 20, 54, 520, 30)
  _style(password, 14, 400)
  _maskPassword(password)
  repeatLabel = MiniGui.Label.create(app, win, "unlock_repeat_label", "", 20, 94, 520, 24)
  _style(repeatLabel, 13, 600)
  repeat = MiniGui.TextBox.create(app, win, "unlock_repeat", "", 20, 120, 520, 30)
  _style(repeat, 14, 400)
  _maskPassword(repeat)
  MiniGui.Control.setVisible(repeat, false)
  errorLabel = MiniGui.Label.create(app, win, "unlock_error", "", 20, 162, 520, 48)
  _style(errorLabel, 13, 400)
  ok = MiniGui.Button.create(app, win, "unlock_ok", "Entsperren", 336, 300, 118, 32)
  cancel = MiniGui.Button.create(app, win, "unlock_cancel", "Beenden", 464, 300, 96, 32)

  form = UnlockForm(dialog, password, repeat, repeatLabel, errorLabel, ok, "unlock")
  MiniGui.Events.bindClick(app, ok, onUnlockClick, form)
  MiniGui.Events.bindClick(app, cancel, onUnlockCancel, form)
  MiniGui.Control.focus(password)
  _unlockDialog = dialog
  _unlockForm = form
  result = MiniGui.Dialog.showModal(dialog)
  if result != "ok" then return false end if
  return true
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
  if typeof(listed) == "error" then return listed end if
  _profiles = listed
  _fillList(_profileList, _profileItems())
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
  if name == "" then return _error(4801, "Bitte einen Namen angeben.") end if
  if host == "" then return _error(4802, "Bitte einen Host angeben.") end if
  if port < 0 then return _error(4803, "Der Port muss zwischen 1 und 65535 liegen.") end if
  if user == "" then return _error(4804, "Bitte einen Benutzernamen angeben.") end if
  return [name, host, port, user, secret]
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
  if form.profileId < 0 then
    created = try(profiles.create(_vault, name, host, port, user, "password"))
    if typeof(created) == "error" then
      _showProfileError(form, created.message)
      return 0
    end if
    form.profileId = created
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
  dialog = MiniGui.Dialog.createCustom(app, "profile", "Profil", 600, 420)
  win = dialog.window
  a = MiniGui.Label.create(app, win, "p_name_label", "Name", 20, 16, 200, 22)
  _style(a, 13, 600)
  nameBox = MiniGui.TextBox.create(app, win, "p_name", "", 20, 40, 544, 30)
  _style(nameBox, 14, 400)
  b = MiniGui.Label.create(app, win, "p_host_label", "Host", 20, 80, 200, 22)
  _style(b, 13, 600)
  hostBox = MiniGui.TextBox.create(app, win, "p_host", "", 20, 104, 330, 30)
  _style(hostBox, 14, 400)
  c = MiniGui.Label.create(app, win, "p_port_label", "Port", 366, 80, 80, 22)
  _style(c, 13, 600)
  portBox = MiniGui.TextBox.create(app, win, "p_port", "22", 366, 104, 90, 30)
  _style(portBox, 14, 400)
  d = MiniGui.Label.create(app, win, "p_user_label", "Benutzer", 20, 144, 200, 22)
  _style(d, 13, 600)
  userBox = MiniGui.TextBox.create(app, win, "p_user", "", 20, 168, 544, 30)
  _style(userBox, 14, 400)
  e = MiniGui.Label.create(app, win, "p_secret_label", "Passwort (wird verschlüsselt gespeichert)", 20, 208, 400, 22)
  _style(e, 13, 600)
  secretBox = MiniGui.TextBox.create(app, win, "p_secret", "", 20, 232, 544, 30)
  _style(secretBox, 14, 400)
  _maskPassword(secretBox)
  errorLabel = MiniGui.Label.create(app, win, "p_error", "", 20, 268, 544, 40)
  _style(errorLabel, 13, 400)
  ok = MiniGui.Button.create(app, win, "p_ok", "Speichern", 336, 330, 110, 32)
  cancel = MiniGui.Button.create(app, win, "p_cancel", "Abbrechen", 454, 330, 110, 32)

  profileId = -1
  if profile != void then
    profileId = profile.id
    MiniGui.Control.setText(nameBox, profile.name)
    MiniGui.Control.setText(hostBox, profile.host)
    MiniGui.Control.setText(portBox, "" + profile.port)
    MiniGui.Control.setText(userBox, profile.username)
  end if

  form = ProfileForm(dialog, nameBox, hostBox, portBox, userBox, secretBox, errorLabel, profileId)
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
  chrome.setTabs(_chrome, _tabTitles(), _active + 1)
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
  MiniGui.Control.setVisible(_profileList, visible)
  MiniGui.Control.setVisible(_hint, visible)
  button.show(_bConnect, visible)
  button.show(_bNew, visible)
  button.show(_bEdit, visible)
  button.show(_bDelete, visible)
  button.show(_bKeys, visible)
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
    _setStatus("Sitzung: " + tab.title, "ok")
  else
    _setStatus(tab.title + " ist getrennt.")
  end if
  return 0
end function

function _newTab(title, sess, term, log, logPath)
  global _sessions
  index = len(_sessions) + 1
  tab = Tab(title, sess, term, false, index, log, logPath, "", "", 0)
  _sessions = _sessions + [tab]
  return tab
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

function _askSecret(title, prompt)
  global _app
  return MiniGui.Dialog.showInput(_app, title, prompt, "")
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
  global _app
  global _vault
  global _sessions
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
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

  tab = _newTab(profile.name, sess, term, void, "")
  logInfo = _openLog(profile.id)
  if typeof(logInfo) == "error" then
    _setStatus("Sitzungsprotokoll nicht verfügbar: " + logInfo.message, "error")
  else
    tab.log = logInfo[0]
    tab.logPath = logInfo[1]
    try(sessionlog.append(tab.log, "event", "connect " + profile.username + "@" + profile.host + ":" + profile.port))
    tab.pendingAt = time.datetime.nowUnixMillisUtc() + 400
  end if
  layoutShell()
  activateTab(tab.index)
  if tab.log is void then
    _setStatus("Verbunden: " + profile.username + "@" + profile.host + ":" + profile.port + " (ohne Protokoll)", "ok")
  else
    _setStatus("Verbunden: " + profile.username + "@" + profile.host + ":" + profile.port, "ok")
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

// Moves reader output into the visible terminal, forwards typing and keeps the
// remote terminal size in sync.
function pumpSessions()
  global _sessions
  global _active
  i = 0
  while i < len(_sessions)
    tab = _sessions[i]
    if not tab.closed and typeof(tab.sess) == "struct" then
      data = try(appsession.feed(tab.sess))
      if len(data) > 0 then
        terminal.write(tab.term, data)
        tab.pendingOut = tab.pendingOut + _logText(data)
      end if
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
        sent = try(appsession.send(tab.sess, typed))
        if typeof(sent) == "error" then
          _setStatus(sent.message, "error")
        else
          // A write can only stay queued when the server never granted a send
          // window. Say so instead of looking dead.
          waiting = appsession.pending(tab.sess)
          if waiting > 0 then
            _setStatus("Der Server nimmt keine Eingabe an: " + waiting + " Bytes warten auf sein Sendefenster.", "error")
          end if
          typedText = b.decodeUtf8(typed)
          tab.pendingIn = tab.pendingIn + typedText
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

function _pumpShell()
  global _chrome
  click = chrome.takeClick(_chrome)
  if click == -2 then
    onDisconnect(void, void)
  else if click >= 0 then
    activateTab(click)
  end if
  pumpSessions()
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

  list = MiniGui.ListBox.create(app, win, "profiles", "", MARGIN, 140, 400, 400, [], -1)
  MiniGui.Control.setBackground(list, "#161a20")
  MiniGui.Control.setForeground(list, "#d5dae4")
  MiniGui.Control.setFont(list, "Segoe UI", 15, 400)
  _profileList = list
  MiniGui.Events.bindSelectionChanged(app, list, onProfileSelected, void)

  hint = MiniGui.Label.create(app, win, "hint", "Profil wählen und „Verbinden“ drücken. Passwörter bleiben verschlüsselt im Tresor.", MARGIN, 560, 600, HINT_H)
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

  if not _showUnlock(app) then
    MiniGui.Application.dispose(app)
    return 1
  end if

  shell = try(chrome.create(win.handle, 0, 0, _clientWidth(), _clientHeight()))
  if typeof(shell) == "error" then
    MiniGui.Dialog.showError(app, "Oberfläche", shell.message)
    MiniGui.Application.dispose(app)
    return 1
  end if
  _chrome = shell

  _buildProfilePage(app, win)
  MiniGui.Events.bindResized(app, win, onWindowResized, void)
  layoutShell()
  activateTab(TAB_PROFILE)

  refreshProfiles()
  if len(_profiles) == 0 then
    _setStatus("Noch keine Profile. „Neues Profil“ anlegen.")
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
  for each tab in _sessions
    if typeof(tab.term) == "struct" then terminal.destroy(tab.term) end if
  end for
  vault.lock(_vault)
  MiniGui.Application.dispose(app)
  return 0
end function
