// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package ui.sftp

import MiniGuiLib.minigui as MiniGui
import std.array as arr
import std.io.file as file
import std.string as str
import ssh.sftp as sftp
import ssh.transport as transport
import ui.form as form
import i18n

// Filter shown by the native file dialogs of the SFTP browser. Kept as a
// function so the caption follows the selected language.
// @internal
function _filter()
  return i18n.t("sftp.filter")
end function

struct Operation
  kind,
  localPath,
  remotePath,
  replace,
  progress,
  thread,
  connection
end struct

struct Browser
  app,
  state,
  client,
  directory,
  list,
  pathLabel,
  statusLabel,
  status,
  entries,
  active
end struct

_browser = void

function _status(browser, text)
  if text != browser.status then
    browser.status = text
    form.setLabel(browser.state, browser.statusLabel, text)
  end if
end function

function _worker(job)
  if job.kind == "list" then
    path = sftp.realPath(job.connection, job.remotePath)
    return [path, sftp.list(job.connection, path, job.progress)]
  end if
  if job.kind == "stat" then return sftp.stat(job.connection, job.remotePath) end if
  if job.kind == "download" then
    return sftp.download(job.connection, job.remotePath, job.localPath, job.replace, job.progress)
  end if
  return sftp.upload(job.connection, job.localPath, job.remotePath, job.replace, job.progress)
end function

function _start(browser, kind, remote, local = "", replace = false)
  worker = Thread(_worker, "sftp-operation")
  job = Operation(kind, local, remote, replace, sftp.newTransfer(), worker, browser.client)
  if not worker.Start(job) then
    worker.Close()
    _status(browser, i18n.t("sftp.status.start_failed"))
    return false
  end if
  browser.active = job
  _status(browser, i18n.t("sftp.status.waiting"))
  return true
end function

function _displayName(name)
  return str.replaceAll(str.replaceAll(str.replaceAll(name, "\r", " "), "\n", " "), "\t", " ")
end function

function _showList(browser, result)
  browser.directory = result[0]
  browser.entries = result[1]
  form.setLabel(browser.state, browser.pathLabel, _displayName(browser.directory))
  labels = []
  for each entry in browser.entries
    suffix = ""
    if entry.kind == "directory" then suffix = i18n.t("sftp.suffix.folder") end if
    if entry.kind == "link" then suffix = i18n.t("sftp.suffix.link") end if
    if entry.kind == "file" and typeof(entry.size) == "int" then suffix = i18n.f1("sftp.entry_size", entry.size) end if
    labels = arr.append(labels, _displayName(entry.name) + suffix)
  end for
  form.setList(browser.state, browser.list, labels, -1)
  _status(browser, i18n.f1("sftp.entries", len(browser.entries)))
end function

function _confirmUpload(browser, job, info)
  replace = false
  if info is not void then
    if info.kind != "file" then
      _status(browser, i18n.t("sftp.error.not_regular"))
      return 0
    end if
    if not browser.client.posixRename then
      _status(browser, i18n.t("sftp.error.no_atomic"))
      return 0
    end if
    replace = form.confirm(browser.app, form.window(browser.state), i18n.t("sftp.replace.title"),
      i18n.f1("sftp.replace.remote", _displayName(job.remotePath)), i18n.t("common.replace"), "danger")
    if not replace then
      _status(browser, i18n.t("sftp.status.upload_cancelled"))
      return 0
    end if
  end if
  _start(browser, "upload", job.remotePath, job.localPath, replace)
  return 0
end function

function _idle(_ui)
  global _browser
  browser = _browser
  job = browser.active
  if job is void then return 0 end if
  if not job.thread.Join(0) then
    if job.kind == "upload" or job.kind == "download" then
      amount = sftp.progress(job.progress)
      text = i18n.f1("sftp.status.transferred_unknown", amount[0])
      if typeof(amount[1]) == "int" then text = i18n.f2("sftp.status.transferred", amount[0], amount[1]) end if
      _status(browser, text)
    end if
    return 0
  end if
  result = try(job.thread.Result())
  job.thread.Close()
  browser.active = void
  if typeof(result) == "error" then
    _status(browser, result.message)
  else if job.kind == "list" then
    _showList(browser, result)
  else if job.kind == "stat" then
    _confirmUpload(browser, job, result)
  else if job.kind == "upload" then
    _start(browser, "list", browser.directory)
  else
    amount = sftp.progress(job.progress)
    _status(browser, i18n.f1("sftp.status.download_done", amount[0]))
  end if
  return 0
end function

function _baseName(path)
  slash = str.lastIndexOf(path, "/")
  backslash = str.lastIndexOf(path, "\\")
  if backslash > slash then slash = backslash end if
  return str.substr(path, slash + 1, len(path) - slash - 1)
end function

function _upload(browser)
  local = MiniGui.Dialog.pickOpenFile(browser.app, i18n.t("sftp.pick_upload"), _filter())
  if local == "" then return 0 end if
  target = sftp.childPath(browser.directory, _baseName(local))
  _start(browser, "stat", target, local)
  return 0
end function

function _download(browser, entry, remote)
  if entry.kind != "file" and entry.kind != "unknown" then
    _status(browser, i18n.t("sftp.error.select_file"))
    return 0
  end if
  local = MiniGui.Dialog.pickSaveFile(browser.app, i18n.f1("sftp.pick_save", _displayName(entry.name)), _filter())
  if local == "" then return 0 end if
  replace = file.fileExists(local)
  if replace then
    allowed = form.confirm(browser.app, form.window(browser.state), i18n.t("sftp.replace.title"),
      i18n.f1("sftp.replace.local", local), i18n.t("common.replace"), "danger")
    if not allowed then return 0 end if
  end if
  _start(browser, "download", remote, local, replace)
  return 0
end function

function _onAction(_ui, id)
  global _browser
  browser = _browser
  if id == "abort" then
    if browser.active is not void then
      sftp.cancel(browser.active.progress)
      _status(browser, i18n.t("sftp.status.cancelling"))
    end if
    return ""
  end if
  if browser.active is not void then return "" end if
  if id == "refresh" then
    _start(browser, "list", browser.directory)
    return ""
  end if
  if id == "up" then
    if browser.directory != "/" then _start(browser, "list", browser.directory + "/..") end if
    return ""
  end if
  if id == "upload" then
    _upload(browser)
    return ""
  end if
  index = form.listIndex(browser.list)
  if index < 0 or index >= len(browser.entries) then return "" end if
  entry = browser.entries[index]
  remote = sftp.childPath(browser.directory, entry.name)
  if id == "ok" and (entry.kind == "directory" or entry.kind == "unknown") then
    _start(browser, "list", remote)
  else if id == "download" then
    _download(browser, entry, remote)
  end if
  return ""
end function

function _action(ui, id)
  global _browser
  result = try(_onAction(ui, id))
  if typeof(result) == "error" then _status(_browser, result.message) end if
  return ""
end function

function show(app, owner, client, label)
  global _browser
  state = try(form.create(owner, i18n.t("sftp.title"), label, 744, 570))
  if typeof(state) == "error" then
    sftp.close(client)
    return state
  end if
  path = form.label(state, "", 24, 80, 696, 25, "head")
  list = form.listbox(state, 24, 116, 696, 322, [], -1)
  status = form.label(state, "", 24, 451, 696, 27, "note")
  form.addButton(state, 24, 496, 64, 34, i18n.t("sftp.up"), "normal", "up")
  form.addButton(state, 96, 496, 108, 34, i18n.t("sftp.open_folder"), "normal", "ok")
  form.addButton(state, 212, 496, 100, 34, i18n.t("sftp.refresh"), "normal", "refresh")
  form.addButton(state, 320, 496, 100, 34, i18n.t("sftp.upload"), "primary", "upload")
  form.addButton(state, 428, 496, 108, 34, i18n.t("sftp.download"), "primary", "download")
  form.addButton(state, 544, 496, 84, 34, i18n.t("common.cancel"), "normal", "abort")
  form.addButton(state, 636, 496, 84, 34, i18n.t("common.close"), "normal", "cancel")
  browser = Browser(app, state, client, ".", list, path, status, "", [], void)
  _browser = browser
  _start(browser, "list", ".")
  result = try(form.ask(app, owner, state, _action, _idle))
  if browser.active is not void then
    job = browser.active
    sftp.cancel(job.progress)
    if not job.thread.Join(300) then
      transport.interrupt(client.channel.transport)
      job.thread.Join()
    end if
    job.thread.Close()
  end if
  sftp.close(client)
  _browser = void
  return result
end function
