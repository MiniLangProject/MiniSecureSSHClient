// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package ui.sftp

import MiniGuiLib.minigui as MiniGui
import std.array as arr
import std.io.file as file
import std.string as str
import ssh.sftp as sftp
import ssh.metrics as metrics
import ui.stats as stats
import ssh.transport as transport
import ui.form as form
import i18n

// Filter shown by the native file dialogs of the SFTP browser. Kept as a
// function so the caption follows the selected language.
// @internal
function _filter()
  return i18n.t("sftp.filter")
end function

// One file browser job, including its worker and cancellation state.
struct Operation
  // Operation requested from the SFTP worker.
  kind,
  // Local source or destination path for the transfer.
  localPath,
  // Remote directory, source or destination for the operation.
  remotePath,
  // Whether the user approved replacing an existing file.
  replace,
  // Shared byte counters and cancellation signal for the worker.
  progress,
  // Background thread executing this job.
  thread,
  // SFTP client used for the operation.
  connection,
  // Bytes already added to the session throughput meter.
  reported = 0,
  // Whether cancellation is pending while the worker finishes.
  cancelling = false
end struct

// Modal file browser and the connection dedicated to its operations.
struct Browser
  // MiniGui application hosting the browser.
  app,
  // Modal form containing the file browser controls.
  state,
  // Active SFTP client after connection setup succeeds.
  client,
  // Remote path currently shown in the directory listing.
  directory,
  // List box displaying remote directory entries.
  list,
  // Control showing the canonical directory path.
  pathLabel,
  // Control displaying connection or transfer progress.
  statusLabel,
  // Last status text sent to the display.
  status,
  // Remote entries corresponding to the visible list rows.
  entries,
  // Current background operation, or void when idle.
  active,
  // One-shot callback that establishes the dedicated SFTP connection.
  connector,
  // Session information passed to the connector.
  connectionContext,
  // Browser controls enabled after the connection is ready.
  commands,
  // Whether the user cancelled the initial connection.
  cancelled,
  // Session counter receiving uploaded and downloaded byte deltas.
  meter,
  // Tab description used by the transfer statistics window.
  label,
  // Callback keeping the main desktop responsive during file operations.
  pump
end struct

// Browser currently receiving modal callbacks.
_browser = void

// Change the progress label only when the status text differs.
// @param browser File browser coordinating the connection or transfer.
// @param text New connection status or transfer progress message.
function setStatus(browser, text)
  if text != browser.status then
    browser.status = text
    form.setLabel(browser.state, browser.statusLabel, text)
  end if
end function

// Run a directory or transfer request on the browser worker.
// @param job File operation and its associated worker state.
function _worker(job)
  if job.kind == "list" then
    path = sftp.realPath(job.connection, job.remotePath)
    return [path, sftp.list(job.connection, path, job.progress)]
  end if
  if job.kind == "stat" then return sftp.prepareUpload(job.connection, job.remotePath, job.progress) end if
  if job.kind == "download" then
    return sftp.download(job.connection, job.remotePath, job.localPath, job.replace, job.progress)
  end if
  return sftp.upload(job.connection, job.localPath, job.remotePath, job.replace, job.progress)
end function

// Start a background file operation with optional shared progress state.
// @param browser File browser coordinating the connection or transfer.
// @param kind Requested directory, upload or download operation.
// @param remote Remote path for the requested operation.
// @param local Optional local source or destination path.
// @param replace Whether the destination may be overwritten.
// @param progress Optional progress object retained between operation phases.
function _start(browser, kind, remote, local = "", replace = false, progress = void)
  if progress is void then progress = sftp.newTransfer() end if
  worker = Thread(_worker, "sftp-operation")
  job = Operation(kind, local, remote, replace, progress, worker, browser.client)
  if not worker.Start(job) then
    worker.Close()
    progress.lock.close()
    setStatus(browser, i18n.t("sftp.status.start_failed"))
    return false
  end if
  browser.active = job
  setStatus(browser, i18n.t("sftp.status.waiting"))
  return true
end function

// Prepare a remote filename for the single-line directory listing.
// @param name Raw remote directory entry name.
function _displayName(name)
  return str.replaceAll(str.replaceAll(str.replaceAll(name, "\r", " "), "\n", " "), "\t", " ")
end function

// Replace the listing and path label with a completed directory result.
// @param browser File browser coordinating the connection or transfer.
// @param result Directory listing returned by the worker.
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
  setStatus(browser, i18n.f1("sftp.entries", len(browser.entries)))
end function

// Check the remote destination and ask before replacing a regular file.
// @param browser File browser coordinating the connection or transfer.
// @param job File operation and its associated worker state.
// @param info Current destination attributes, or void if the file is absent.
function _confirmUpload(browser, job, info)
  replace = false
  if info is not void then
    if info.kind != "file" then
      setStatus(browser, i18n.t("sftp.error.not_regular"))
      return 0
    end if
    if not browser.client.posixRename then
      setStatus(browser, i18n.t("sftp.error.no_atomic"))
      return 0
    end if
    replace = form.confirm(browser.app, form.window(browser.state), i18n.t("sftp.replace.title"),
      i18n.f1("sftp.replace.remote", _displayName(job.remotePath)), i18n.t("common.replace"), "danger")
    if not replace then
      setStatus(browser, i18n.t("sftp.status.upload_cancelled"))
      return 0
    end if
  end if
  if not job.cancelling then _start(browser, "upload", job.remotePath, job.localPath, replace, job.progress) end if
  return 0
end function

// Setup is advanced by the UI thread, which can still service the modal window
// while an SSH worker waits. Both buttons can stop the separate connection.
// @param browser File browser coordinating the connection or transfer.
function openingCancelled(browser)
  if browser is void then return false end if
  if browser.cancelled then return true end if
  if not MiniGui.Window.isOpen(form.window(browser.state)) then
    browser.cancelled = true
  else if browser.state.pressed == "abort" or browser.state.pressed == "cancel" then
    browser.cancelled = true
    setStatus(browser, i18n.t("sftp.status.cancelling"))
  end if
  return browser.cancelled
end function

// Invoke the deferred connector and prepare the initial directory request.
// @param browser File browser coordinating the connection or transfer.
function _connect(browser)
  connect = browser.connector
  browser.connector = void
  result = try(connect(browser, browser.connectionContext))
  if typeof(result) == "struct" then browser.client = result end if
  if openingCancelled(browser) or result is void then
    MiniGui.Dialog.close(browser.state.dialog, "cancel")
  else if typeof(result) == "error" then
    form.setLabelKind(browser.state, browser.statusLabel, "error")
    setStatus(browser, i18n.f1("sftp.status.open_failed", result.message))
  else
    _start(browser, "list", ".")
    for each command in browser.commands
      MiniGui.Control.setEnabled(command, true)
    end for
  end if
  return 0
end function

// Record only the transfer bytes added since the previous poll.
// @param browser File browser coordinating the connection or transfer.
// @param job File operation and its associated worker state.
function _measureTransfer(browser, job)
  if job is void or (job.kind != "upload" and job.kind != "download") then return void end if
  index = metrics.SFTP_UP
  if job.kind == "download" then index = metrics.SFTP_DOWN end if
  amount = sftp.progress(job.progress)
  metrics.record(browser.meter, index, amount[0] - job.reported)
  job.reported = amount[0]
  return amount
end function

// Update an active transfer while its statistics dialog is open.
// @param browser File browser coordinating the connection or transfer.
function _transferIdle(browser)
  amount = _measureTransfer(browser, browser.active)
  pump = browser.pump
  pump()
  return amount
end function

// Advance connection setup or poll the active job between UI events.
// @param _ui Form supplied by the dialog callback.
function _idle(_ui)
  global _browser
  browser = _browser
  if typeof(browser.connector) == "function" then return _connect(browser) end if
  job = browser.active
  amount = _transferIdle(browser)
  if job is void then return 0 end if
  if not job.thread.Join(0) then
    if amount is not void and not job.cancelling then
      text = i18n.f1("sftp.status.transferred_unknown", amount[0])
      if typeof(amount[1]) == "int" then text = i18n.f2("sftp.status.transferred", amount[0], amount[1]) end if
      speed = 0
      if browser.meter.count > 0 then
        latest = metrics.at(browser.meter, browser.meter.count - 1)
        if job.kind == "upload" then speed = latest.sftpUp else speed = latest.sftpDown end if
      end if
      setStatus(browser, text + " · " + stats.rate(speed))
    end if
    return 0
  end if
  _measureTransfer(browser, job)
  result = try(job.thread.Result())
  job.thread.Close()
  browser.active = void
  if job.kind == "stat" and job.cancelling then
    setStatus(browser, i18n.t("sftp.status.upload_cancelled"))
  else if typeof(result) == "error" then
    setStatus(browser, result.message)
  else if job.kind == "list" then
    _showList(browser, result)
  else if job.kind == "stat" then
    _confirmUpload(browser, job, result)
  else if job.kind == "upload" then
    _start(browser, "list", browser.directory)
  else
    amount = sftp.progress(job.progress)
    setStatus(browser, i18n.f1("sftp.status.download_done", amount[0]))
  end if
  // Only stat -> upload hands the same token to another worker.
  if browser.active is void or browser.active.progress != job.progress then job.progress.lock.close() end if
  return 0
end function

// Extract the filename component of a local or remote path.
// @param path File path whose final component is required.
function _baseName(path)
  slash = str.lastIndexOf(path, "/")
  backslash = str.lastIndexOf(path, "\\")
  if backslash > slash then slash = backslash end if
  return str.substr(path, slash + 1, len(path) - slash - 1)
end function

// Choose a local source and begin the upload destination check.
// @param browser File browser coordinating the connection or transfer.
function _upload(browser)
  local = MiniGui.Dialog.pickOpenFile(browser.app, i18n.t("sftp.pick_upload"), _filter())
  if local == "" then return 0 end if
  target = sftp.childPath(browser.directory, _baseName(local))
  _start(browser, "stat", target, local)
  return 0
end function

// Choose a local destination and start downloading the remote entry.
// @param browser File browser coordinating the connection or transfer.
// @param entry Selected remote file metadata.
// @param remote Full remote source path.
function _download(browser, entry, remote)
  if entry.kind != "file" and entry.kind != "unknown" then
    setStatus(browser, i18n.t("sftp.error.select_file"))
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

// Dispatch file navigation, transfer, statistics and cancellation commands.
// @param _ui Form supplied by the dialog callback.
// @param id Browser button action identifier.
function _onAction(_ui, id)
  global _browser
  browser = _browser
  if id == "abort" then
    if browser.active is not void then
      sftp.cancel(browser.active.progress)
      browser.active.cancelling = true
      setStatus(browser, i18n.t("sftp.status.cancelling"))
    end if
    return ""
  end if
  if id == "stats" then
    stats.showDuringTransfer(form.window(browser.state), browser.meter, browser.label, _transferIdle, browser)
    return ""
  end if
  if browser.client is void or browser.active is not void then return "" end if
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

// Handle a browser command and surface any operation error in the status label.
// @param ui Modal form forwarding the browser action.
// @param id Browser button action identifier.
function _action(ui, id)
  global _browser
  result = try(_onAction(ui, id))
  if typeof(result) == "error" then setStatus(_browser, result.message) end if
  return ""
end function

// Run the SFTP browser with a deferred connector and a shared session meter.
// @param app MiniGui application owning the controls and dialogs.
// @param owner Window that owns the dialog.
// @param label Description of the session displayed in transfer statistics.
// @param connect Callback that establishes the SFTP channel.
// @param context Tab data passed to the connection callback.
// @param meter Session meter shared by the terminal and file transfers.
// @param pump Desktop event callback invoked during file operations.
function show(app, owner, label, connect, context, meter, pump)
  global _browser
  state = form.create(owner, i18n.t("sftp.title"), label, 744, 570)
  path = form.label(state, "", 24, 80, 696, 25, "head")
  list = form.listbox(state, 24, 116, 696, 322, [], -1)
  status = form.label(state, "", 24, 451, 696, 42, "note")
  up = form.addButton(state, 24, 496, 64, 34, i18n.t("sftp.up"), "normal", "up")
  openFolder = form.addButton(state, 96, 496, 108, 34, i18n.t("sftp.open_folder"), "normal", "ok")
  refresh = form.addButton(state, 212, 496, 100, 34, i18n.t("sftp.refresh"), "normal", "refresh")
  upload = form.addButton(state, 320, 496, 100, 34, i18n.t("sftp.upload"), "primary", "upload")
  download = form.addButton(state, 428, 496, 108, 34, i18n.t("sftp.download"), "primary", "download")
  form.addButton(state, 544, 496, 84, 34, i18n.t("common.cancel"), "normal", "abort")
  form.addButton(state, 636, 496, 84, 34, i18n.t("common.close"), "normal", "cancel")
  viewStats = form.addButton(state, 584, 20, 136, 34, i18n.t("stats.title"), "normal", "stats")
  commands = [up, openFolder, refresh, upload, download, viewStats]
  for each command in commands
    MiniGui.Control.setEnabled(command, false)
  end for
  browser = Browser(app, state, void, ".", list, path, status, "", [], void, connect, context, commands, false, meter, label, pump)
  _browser = browser
  setStatus(browser, i18n.t("sftp.status.connecting"))
  result = try(form.ask(app, owner, state, _action, _idle))
  if browser.active is not void then
    job = browser.active
    sftp.cancel(job.progress)
    if not job.thread.Join(300) then
      transport.interrupt(browser.client.channel.transport)
      job.thread.Join()
    end if
    _measureTransfer(browser, job)
    job.thread.Close()
    job.progress.lock.close()
  end if
  sftp.close(browser.client)
  _browser = void
  if typeof(result) == "error" then return result end if
  return browser.client is not void
end function
