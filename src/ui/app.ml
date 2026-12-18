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
import ui.terminal as terminal

const EM_SETPASSWORDCHAR = 0x00CC
const TERM_X = 324
const TERM_Y = 48
const TERM_W = 770
const TERM_H = 600
const TAB_X = 324
const TAB_Y = 12
const TAB_W = 124
const TAB_H = 28

extern function SendMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool

struct Tab
  title,
  sess,
  term,
  button,
  index,
  closed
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
_vault = void
_dbPath = ""
_profiles = []
_selected = -1
_sessions = []
_active = -1
_statusLabel = void
_profileList = void
_connectButton = void
_disconnectButton = void
_unlockDialog = void
_unlockForm = void
_profileForm = void
_keyForm = void
_emptyLabel = void

function _error(code, message)
  return error(code, "ui.app: " + message)
end function

function _setStatus(text)
  global _statusLabel
  if _statusLabel is void then return 0 end if
  MiniGui.Control.setText(_statusLabel, text)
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
    items = items + [profile.name + "  (" + profile.username + "@" + profile.host + ":" + profile.port + ")"]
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

function _showUnlock(app)
  global _unlockDialog
  global _unlockForm
  dialog = MiniGui.Dialog.createCustom(app, "unlock", "MiniSecureSSHClient - Entsperren", 520, 250)
  win = dialog.window
  title = MiniGui.Label.create(app, win, "unlock_title", "Hauptpasswort eingeben", 18, 16, 470, 24)
  password = MiniGui.TextBox.create(app, win, "unlock_password", "", 18, 44, 470, 26)
  _maskPassword(password)
  repeatLabel = MiniGui.Label.create(app, win, "unlock_repeat_label", "", 18, 78, 470, 22)
  repeat = MiniGui.TextBox.create(app, win, "unlock_repeat", "", 18, 100, 470, 26)
  _maskPassword(repeat)
  MiniGui.Control.setVisible(repeat, false)
  errorLabel = MiniGui.Label.create(app, win, "unlock_error", "", 18, 136, 470, 40)
  ok = MiniGui.Button.create(app, win, "unlock_ok", "Entsperren", 300, 190, 110, 30)
  cancel = MiniGui.Button.create(app, win, "unlock_cancel", "Beenden", 416, 190, 110, 30)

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
  dialog = MiniGui.Dialog.createCustom(app, "profile", "Profil", 560, 360)
  win = dialog.window
  MiniGui.Label.create(app, win, "p_name_label", "Name", 16, 14, 200, 20)
  nameBox = MiniGui.TextBox.create(app, win, "p_name", "", 16, 36, 512, 26)
  MiniGui.Label.create(app, win, "p_host_label", "Host", 16, 70, 200, 20)
  hostBox = MiniGui.TextBox.create(app, win, "p_host", "", 16, 92, 290, 26)
  MiniGui.Label.create(app, win, "p_port_label", "Port", 320, 70, 80, 20)
  portBox = MiniGui.TextBox.create(app, win, "p_port", "22", 320, 92, 80, 26)
  MiniGui.Label.create(app, win, "p_user_label", "Benutzer", 16, 126, 200, 20)
  userBox = MiniGui.TextBox.create(app, win, "p_user", "", 16, 148, 512, 26)
  MiniGui.Label.create(app, win, "p_secret_label", "Passwort (wird verschlüsselt gespeichert)", 16, 182, 400, 20)
  secretBox = MiniGui.TextBox.create(app, win, "p_secret", "", 16, 204, 512, 26)
  _maskPassword(secretBox)
  errorLabel = MiniGui.Label.create(app, win, "p_error", "", 16, 238, 512, 40)
  ok = MiniGui.Button.create(app, win, "p_ok", "Speichern", 296, 292, 110, 30)
  cancel = MiniGui.Button.create(app, win, "p_cancel", "Abbrechen", 412, 292, 110, 30)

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

function onNewProfile(ui, event)
  global _app
  result = _showProfileDialog(_app, void)
  if result == "ok" then
    refreshProfiles()
  end if
  return 0
end function

function onEditProfile(ui, event)
  global _app
  profile = _selectedProfile()
  if profile is void then
    _setStatus("Bitte zuerst ein Profil auswählen.")
    return 0
  end if
  result = _showProfileDialog(_app, profile)
  if result == "ok" then
    refreshProfiles()
  end if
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

function onKeyClose(ui, event)
  form = ui
  MiniGui.Dialog.close(form.dialog, "close")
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

function _newTab(title, sess, term)
  global _sessions
  index = len(_sessions)
  x = TAB_X + index * (TAB_W + 6)
  button = MiniGui.Button.create(_app, _win, "tab_" + index, title, x, TAB_Y, TAB_W, TAB_H)
  MiniGui.Events.bindClick(_app, button, onTabClick, index)
  tab = Tab(title, sess, term, button, index, false)
  _sessions = _sessions + [tab]
  return tab
end function

function activateTab(index)
  global _sessions
  global _active
  if index < 0 or index >= len(_sessions) then return 0 end if
  i = 0
  while i < len(_sessions)
    visible = i == index
    terminal.show(_sessions[i].term, visible)
    if visible then
      MiniGui.Control.setText(_sessions[i].button, "▸ " + _sessions[i].title)
    else
      MiniGui.Control.setText(_sessions[i].button, _sessions[i].title)
    end if
    i = i + 1
  end while
  _active = index
  tab = _sessions[index]
  if typeof(tab.term) != "struct" then
    _setStatus("Sitzung: " + tab.title)
    return 0
  end if
  terminal.focus(tab.term)
  screen = terminal.screen(tab.term)
  if typeof(screen) == "struct" then
    try(appsession.resize(tab.sess, screen.cols, screen.rows))
  end if
  _setStatus("Sitzung: " + tab.title)
  return 0
end function

function onTabClick(ui, event)
  activateTab(ui)
  return 0
end function

function onConnect(ui, event)
  global _app
  global _vault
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
      _setStatus("Passwort konnte nicht gespeichert werden: " + stored.message)
    end if
  end if

  _setStatus("Verbinde mit " + profile.host + ":" + profile.port + " …")
  handshake = try(transport.connect(profile.host, profile.port))
  if typeof(handshake) == "error" then
    _setStatus("Verbindung fehlgeschlagen.")
    MiniGui.Dialog.showError(_app, "Verbindung fehlgeschlagen", handshake.message)
    return 0
  end if

  trusted = _confirmHostKey(_app, handshake, profile.host, profile.port)
  if typeof(trusted) == "error" then
    transport.close(handshake)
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
    MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", attempt.message)
    return 0
  end if
  if not attempt.success then
    transport.close(handshake)
    MiniGui.Dialog.showError(_app, "Anmeldung fehlgeschlagen", "Der Server hat das Passwort abgelehnt.")
    return 0
  end if

  channel = try(sshsess.open(handshake))
  if typeof(channel) == "error" then
    transport.close(handshake)
    MiniGui.Dialog.showError(_app, "Sitzung", channel.message)
    return 0
  end if
  pty = try(sshsess.requestPty(channel, "xterm-256color", 80, 24))
  if typeof(pty) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    MiniGui.Dialog.showError(_app, "Terminal", pty.message)
    return 0
  end if
  shell = try(sshsess.requestShell(channel))
  if typeof(shell) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    MiniGui.Dialog.showError(_app, "Shell", shell.message)
    return 0
  end if

  sess = try(appsession.start(channel))
  if typeof(sess) == "error" then
    sshsess.close(channel)
    transport.close(handshake)
    MiniGui.Dialog.showError(_app, "Sitzung", sess.message)
    return 0
  end if

  term = try(terminal.create(_win.handle, TERM_X, TERM_Y, TERM_W, TERM_H))
  if typeof(term) == "error" then
    appsession.dispose(sess)
    MiniGui.Dialog.showError(_app, "Terminal", term.message)
    return 0
  end if
  screen = terminal.screen(term)
  if screen.cols > 0 and screen.rows > 0 then
    try(appsession.resize(sess, screen.cols, screen.rows))
  end if
  terminal.show(term, false)
  tab = _newTab(profile.name, sess, term)
  activateTab(tab.index)
  MiniGui.Control.setVisible(_emptyLabel, false)
  _setStatus("Verbunden: " + profile.username + "@" + profile.host + ":" + profile.port)
  return 0
end function

function onDisconnect(ui, event)
  global _sessions
  global _active
  if _active < 0 or _active >= len(_sessions) then
    _setStatus("Keine Sitzung aktiv.")
    return 0
  end if
  tab = _sessions[_active]
  if not tab.closed then
    appsession.dispose(tab.sess)
    terminal.destroy(tab.term)
    tab.closed = true
    tab.term = void
    tab.sess = void
    _setStatus("Sitzung getrennt: " + tab.title)
    tab.title = tab.title + " (getrennt)"
    MiniGui.Control.setText(tab.button, tab.title)
    MiniGui.Control.setEnabled(tab.button, false)
  else
    _setStatus("Sitzung getrennt: " + tab.title)
  end if
  _active = -1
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
    if not tab.closed then
      data = try(appsession.feed(tab.sess))
      if len(data) > 0 then terminal.write(tab.term, data) end if
      if terminal.takeSizeDirty(tab.term) then
        screen = terminal.screen(tab.term)
        if screen.cols > 0 and screen.rows > 0 then
          try(appsession.resize(tab.sess, screen.cols, screen.rows))
        end if
      end if
      events = try(appsession.takeEvents(tab.sess))
      for each item in events
        if str.startsWith(item, "exit:") then
          _setStatus(tab.title + ": Exit " + str.substr(item, 5, len(item) - 5))
        else if item == "eof" then
          _setStatus(tab.title + ": Verbindung beendet.")
        end if
      end for
      open = try(appsession.isOpen(tab.sess))
      if open != true and not tab.closed then
        tab.closed = true
        tab.title = tab.title + " (getrennt)"
        MiniGui.Control.setText(tab.button, tab.title)
        MiniGui.Control.setEnabled(tab.button, false)
        _setStatus(tab.title + " - Sitzung beendet.")
      end if
    end if
    i = i + 1
  end while
  if _active >= 0 and _active < len(_sessions) then
    tab = _sessions[_active]
    if not tab.closed then
      typed = terminal.takeInput(tab.term)
      if len(typed) > 0 then
        sent = try(appsession.send(tab.sess, typed))
        if typeof(sent) == "error" then _setStatus(sent.message) end if
      end if
    end if
  end if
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

function run(args)
  global _app
  global _win
  global _dbPath
  global _statusLabel
  global _profileList
  global _emptyLabel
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

  win = MiniGui.Window.create(app, "main", "MiniSecureSSHClient", 1120, 720)
  _win = win
  MiniGui.Window.show(win)

  if not _showUnlock(app) then
    MiniGui.Application.dispose(app)
    return 1
  end if

  MiniGui.Label.create(app, win, "profiles_title", "Profile", 12, 12, 300, 20)
  list = MiniGui.ListBox.create(app, win, "profiles", "", 12, 36, 300, 470, [], -1)
  _profileList = list
  MiniGui.Events.bindSelectionChanged(app, list, onProfileSelected, void)
  connectButton = MiniGui.Button.create(app, win, "connect", "Verbinden", 12, 512, 145, 30)
  MiniGui.Events.bindClick(app, connectButton, onConnect, void)
  newButton = MiniGui.Button.create(app, win, "new_profile", "Neues Profil", 167, 512, 145, 30)
  MiniGui.Events.bindClick(app, newButton, onNewProfile, void)
  editButton = MiniGui.Button.create(app, win, "edit_profile", "Bearbeiten", 12, 548, 145, 30)
  MiniGui.Events.bindClick(app, editButton, onEditProfile, void)
  deleteButton = MiniGui.Button.create(app, win, "delete_profile", "Löschen", 167, 548, 145, 30)
  MiniGui.Events.bindClick(app, deleteButton, onDeleteProfile, void)
  keysButton = MiniGui.Button.create(app, win, "keys", "SSH-Schlüssel", 12, 584, 145, 30)
  MiniGui.Events.bindClick(app, keysButton, onKeys, void)
  disconnectButton = MiniGui.Button.create(app, win, "disconnect", "Trennen", 167, 584, 145, 30)
  MiniGui.Events.bindClick(app, disconnectButton, onDisconnect, void)

  empty = MiniGui.Label.create(app, win, "empty", "Keine Sitzung geöffnet. Profil wählen und „Verbinden“ drücken.", TERM_X + 20, TERM_Y + 20, TERM_W - 40, 24)
  _emptyLabel = empty
  status = MiniGui.Label.create(app, win, "status", "Bereit.", 12, 668, 1080, 22)
  _statusLabel = status

  refreshProfiles()
  if len(_profiles) == 0 then
    _setStatus("Noch keine Profile. „Neues Profil“ anlegen.")
  end if

  while IsWindow(win.handle)
    keep = true
    while keep
      keep = MiniGui.Application.pump(app, false)
    end while
    pumpSessions()
    time.sleep(15)
  end while

  i = 0
  while i < len(_sessions)
    if not _sessions[i].closed then
      appsession.dispose(_sessions[i].sess)
      terminal.destroy(_sessions[i].term)
    end if
    i = i + 1
  end while
  vault.lock(_vault)
  MiniGui.Application.dispose(app)
  return 0
end function

