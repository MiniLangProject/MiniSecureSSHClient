// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package ui.logs

import MiniGuiLib.minigui as gui
import MiniGuiLib.surface as surface
import std.array as arr
import std.ds.hashmap as hm
import std.string as str
import log.catalog as catalog
import ui.logsettings as logsettings
import log.sessionlog as sessionlog
import ui.table as table
import ui.button as button
import ui.stats as stats
import i18n

// Searchable presentation of a session log in the overview.
struct Row
  // Encrypted file metadata used when opening the selected log.
  file,
  // Profile label associated with the session.
  profile,
  // Formatted local date and time shown in the list.
  date,
  // Human-readable file size shown in the size column.
  size,
  // Combined search text used to filter this row.
  search
end struct

// Controls, background scan and page navigation state of the encrypted log viewer.
struct Browser
  // Table of files matching the current search.
  list,
  // Button returning to the overview or leaving the log viewer.
  back,
  // Button requesting a fresh directory scan.
  refresh,
  // Control that switches the chronological sort direction.
  sortButton,
  // Button opening the selected log file.
  openButton,
  // Button returning to an earlier page.
  previous,
  // Button advancing to the next page of entries.
  nextButton,
  // Input field containing the overview search query.
  search,
  // Read-only area holding the displayed log page.
  content,
  // MiniGui application that owns the browser controls.
  app,
  // Host window for the embedded log viewer.
  parent,
  // Button opening the logging and retention preferences.
  settingsButton,
  // Thread preparing the overview away from the UI.
  worker = void,
  // Shared state for the current directory scan.
  scan = void,
  // Whether the browser currently occupies the desktop content area.
  visible = false,
  // Whether the browser needs another paint pass.
  dirty = false,
  // Directory containing encrypted session logs.
  directory = "",
  // Unfiltered list of log rows available to the browser.
  allRows = [],
  // Last search string applied to the row list.
  filter = "",
  // Whether the overview lists the most recent session first.
  newest = true,
  // Selected log in detail mode, or void in the overview.
  current = void,
  // Navigation history of page cursors rather than decrypted log contents.
  pages = [],
  // Continuation cursor for the next page, if one exists.
  following = void,
  // Diagnostic to display when browsing or reading a log fails.
  warning = ""
end struct

// Create a single-line search field or a multiline log display.
// @param app MiniGui application owning the controls and dialogs.
// @param parent Host window for the native MiniGui controls.
// @param id Control identifier for the search or content field.
// @param multiline True for the log page display and false for the search box.
function _field(app, parent, id, multiline)
  control = void
  if multiline then
    control = gui.TextArea.create(app, parent, id, "", 0, 0, 100, 100)
    gui.Control.setReadOnly(control, true)
    gui.Control.setFont(control, "Consolas", 15, 400)
  else
    control = gui.TextBox.create(app, parent, id, "", 0, 0, 120, 34)
    gui.Control.setFont(control, "Segoe UI", 15, 400)
  end if
  gui.Control.setLayout(control, "none", "", -1, -1, -1, -1)
  gui.Control.setBackground(control, "#0f1217")
  gui.Control.setForeground(control, "#d5dae4")
  gui.Control.setBorder(control, "#333a46", 1)
  return control
end function

// Build the embedded log table, navigation actions and text controls.
// @param app MiniGui application owning the controls and dialogs.
// @param parent Host window for the native MiniGui controls.
// @param window MiniGui presentation surface used for drawing.
function create(app, parent, window)
  list = table.create(window, 0, 0, 200, 200)
  back = button.create(app, parent, "logs-back", 0, 0, 118, 36, "", "normal")
  refresh = button.create(app, parent, "logs-refresh", 0, 0, 126, 36, "", "normal")
  order = button.create(app, parent, "logs-sort", 0, 0, 162, 36, "", "normal")
  show = button.create(app, parent, "logs-open", 0, 0, 130, 36, "", "primary")
  previous = button.create(app, parent, "logs-previous", 0, 0, 140, 36, "", "normal")
  nextButton = button.create(app, parent, "logs-next", 0, 0, 140, 36, "", "normal")
  search = _field(app, parent, "logs-search", false)
  content = _field(app, parent, "logs-content", true)
  settingsButton = button.create(app, parent, "logs-settings", 0, 0, 158, 30, "", "normal")
  view = Browser(list, back, refresh, order, show, previous, nextButton, search, content, app, parent, settingsButton)
  hide(view)
  return view
end function

// Switch controls between the overview and the selected log's detail view.
// @param view Log browser with its current selection and controls.
function _visibility(view)
  overview = view.visible and view.current is void
  detail = view.visible and view.current is not void
  button.show(view.back, view.visible)
  button.show(view.refresh, view.visible)
  button.show(view.sortButton, overview)
  button.show(view.openButton, overview)
  button.show(view.settingsButton, overview)
  button.show(view.previous, detail)
  button.show(view.nextButton, detail)
  gui.Control.setVisible(view.search, overview)
  gui.Control.setVisible(view.content, detail)
  table.show(view.list, overview)
  view.dirty = true
end function

// Hide log controls and release the current viewing state.
// @param view Log browser with its current selection and controls.
function hide(view)
  if view is void then return 0 end if
  if view.worker is not void then
    scan = view.scan
    synchronized(scan.lock)
      scan.cancelled = true
    end synchronized
    view.worker.Join()
    try(view.worker.Result())
    view.worker.Close()
    view.scan.lock.close()
    view.worker = void
    view.scan = void
  end if
  view.visible = false
  view.current = void
  view.allRows = []
  view.pages = []
  view.following = void
  view.warning = ""
  view.filter = ""
  gui.Control.setText(view.content, "")
  gui.Control.setText(view.search, "")
  table.setRows(view.list, [])
  view.list.activated = false
  _visibility(view)
  return 0
end function

// Fit the browser controls into the desktop content rectangle.
// @param view Log browser with its current selection and controls.
// @param rect Content rectangle available below the toolbar.
function layout(view, rect)
  if view is void then return 0 end if
  x = rect[0]
  y = rect[1]
  width = rect[2]
  right = x + width
  narrow = width < 800
  second = y
  if narrow then second = y + 44 end if
  button.move(view.back, x, y, 118, 36)
  if width < 388 then
    button.move(view.refresh, x + 126, y, 124, 36)
    if view.current is void then second = second + 44 end if
    button.move(view.openButton, x, y + 44, 130, 36)
  else
    button.move(view.refresh, right - 262, y, 124, 36)
    button.move(view.openButton, right - 130, y, 130, 36)
  end if
  button.move(view.previous, right - 288, second, 140, 36)
  button.move(view.nextButton, right - 140, second, 140, 36)
  if view.current is not void then button.move(view.refresh, x + 126, y, 124, 36) end if
  searchX = x + 182
  sortX = right - 432
  if narrow then
    searchX = x + 56
    sortX = right - 162
  end if
  searchWidth = sortX - searchX - 8
  if searchWidth < 40 then searchWidth = 40 end if
  gui.Control.setBounds(view.search, searchX, second, searchWidth, 36)
  button.move(view.sortButton, sortX, second, 162, 36)
  top = second + 84
  button.move(view.settingsButton, right - 158, top - 38, 158, 30)
  height = rect[3] - (top - y) - 30
  if height < 68 then height = 68 end if
  table.move(view.list, x, top, width, height)
  gui.Control.setBounds(view.content, x, top, width, height)
  view.dirty = true
end function

// Apply the search query and chronological sort to the overview rows.
// @param view Log browser with its current selection and controls.
function _filter(view)
  query = str.toLowerAscii(str.trim(view.filter))
  rows = array(len(view.allRows))
  count = 0
  i = 0
  while i < len(view.allRows)
    index = i
    if not view.newest then index = len(view.allRows) - 1 - i end if
    item = view.allRows[index]
    i = i + 1
    if query != "" and not str.contains(item.search, query) then continue end if
    rows[count] = item
    count = count + 1
  end while
  view.list.first = 0
  view.list.selected = -1
  view.list.hover = -1
  table.setRows(view.list, arr.slice(rows, 0, count))
  gui.Control.setEnabled(view.openButton.control, count > 0)
  caption = i18n.t("logs.newest")
  if not view.newest then caption = i18n.t("logs.oldest") end if
  button.setText(view.sortButton, caption)
  view.dirty = true
end function

// Only immutable display data crosses to the UI. No controls or SQLite
// statements are used on this worker. Hide cancels and joins before lock.
// @param request Vault, scan state, directory, profiles, date format flag and fallback profile label.
function _scanRows(request)
  v = request[0]
  state = request[1]
  items = catalog.scan(v, request[2], state)
  names = hm.HashMap.new()
  for each profile in request[3]
    names.set("" + profile.id, profile)
  end for
  rows = array(len(items))
  i = 0
  for each item in items
    if catalog.cancelled(state) then return [] end if
    name = try(catalog.profileName(v, item, names.get("" + item.profileId)))
    if typeof(name) != "string" then
      name = "—"
      if item.profileId > 0 then name = str.replaceAll(request[5], "{0}", "" + item.profileId) end if
    end if
    date = catalog.localTime(item.started, request[4])
    size = "—"
    if item.size >= 0 then size = stats.volume(item.size) end if
    search = str.toLowerAscii(date + " " + name + " " + item.id + ".mslog")
    rows[i] = Row(item, name, date, size, search)
    i = i + 1
    if i % 64 == 0 then
      synchronized(state.lock)
        state.rows = rows
        state.ready = i
      end synchronized
    end if
  end for
  return rows
end function

// Start an asynchronous index refresh using the current profile list.
// @param view Log browser with its current selection and controls.
// @param v Unlocked vault providing the database and session key material.
// @param profiles Saved profiles available for matching log identities.
function _load(view, v, profiles)
  if view.worker is not void then return 0 end if
  view.warning = ""
  view.allRows = []
  _filter(view)
  scan = catalog.newScan()
  worker = Thread(_scanRows, "session-log-index")
  if not worker.Start([v, scan, view.directory, profiles, i18n.language() == "de", i18n.t("logs.profile_id")]) then
    worker.Close()
    scan.lock.close()
    view.warning = i18n.t("logs.load_failed")
    return 0
  end if
  view.scan = scan
  view.worker = worker
  return 0
end function

// Collect a completed directory scan without blocking the desktop.
// @param view Log browser with its current selection and controls.
function _pollIndex(view)
  if view.worker is void or view.current is not void then return 0 end if
  rows = []
  if not view.worker.Join(0) then
    state = view.scan
    synchronized(state.lock)
      if state.ready <= len(view.allRows) then return 0 end if
      rows = arr.slice(state.rows, 0, state.ready)
    end synchronized
  else
    rows = try(view.worker.Result())
    view.worker.Close()
    view.scan.lock.close()
    view.worker = void
    view.scan = void
    if typeof(rows) == "error" then
      view.warning = i18n.t("logs.load_failed")
      rows = []
    end if
  end if
  previous = table.selected(view.list)
  selected = void
  if previous >= 0 and previous < len(view.list.rows) then selected = view.list.rows[previous].file.id end if
  first = view.list.first
  view.allRows = rows
  _filter(view)
  if selected is not void then
    for i = 0 to len(view.list.rows) - 1
      if view.list.rows[i].file.id == selected then
        view.list.selected = i
        view.list.first = first + i - previous
        break
      end if
    end for
  end if
  return 0
end function

// Display the session log overview and request its initial index.
// @param view Log browser with its current selection and controls.
// @param v Unlocked vault providing the database and session key material.
// @param directory Path containing encrypted session logs.
// @param profiles Saved profiles available for matching log identities.
// @param rect Content rectangle available below the toolbar.
function open(view, v, directory, profiles, rect)
  view.directory = directory
  view.newest = true
  button.setText(view.back, i18n.t("logs.back_profiles"))
  button.setText(view.refresh, i18n.t("logs.refresh"))
  button.setText(view.openButton, i18n.t("logs.open"))
  button.setText(view.settingsButton, i18n.t("logs.settings"))
  button.setText(view.previous, i18n.t("logs.previous"))
  button.setText(view.nextButton, i18n.t("logs.next"))
  gui.Control.setPlaceholder(view.search, i18n.t("logs.filter"))
  _load(view, v, profiles)
  view.visible = true
  layout(view, rect)
  _visibility(view)
  surface.focus(view.list.window)
  view.list.focused = true
end function

// Format one decoded log entry for the multiline display.
// @param entry Decoded event with timestamp, category and text.
function _entryText(entry)
  date = catalog.localTime(entry.atMillis, i18n.language() == "de")
  kind = entry.kind
  if kind == "event" then kind = i18n.t("logs.event") end if
  if kind == "input" or kind == "in" then kind = i18n.t("logs.input") end if
  if kind == "output" or kind == "out" then kind = i18n.t("logs.output") end if
  text = sessionlog.displayText(entry.text)
  if str.startsWith(kind, "ai: console.") then
    // Keep every line of the remote text visually separate from audit headers.
    return date + "   " + kind + "\n    │  " + str.replaceAll(text, "\n", "\n    │  ")
  end if
  return date + "   " + kind + "   " + text
end function

// Load the page at the current cursor and update the continuation state.
// @param view Log browser with its current selection and controls.
// @param v Unlocked vault providing the database and session key material.
function _read(view, v)
  view.warning = ""
  view.following = void
  gui.Control.setText(view.content, "")
  cursor = view.pages[len(view.pages) - 1]
  page = try(catalog.readPage(v, view.current.file, cursor))
  if typeof(page) == "error" then
    view.warning = i18n.t("logs.read_failed")
  else
    lines = []
    for each entry in page.entries
      lines = arr.append(lines, _entryText(entry))
    end for
    text = str.join(lines, "\n\n")
    if len(lines) == 0 then text = i18n.t("logs.no_entries") end if
    gui.Control.setText(view.content, text)
    view.following = page.following
  end if
  gui.Control.setEnabled(view.previous.control, len(view.pages) > 1)
  gui.Control.setEnabled(view.nextButton.control, view.following is not void)
  view.dirty = true
end function

// Handle log browser actions and report when the user requests the Profiles view.
// @param view Log browser with its current selection and controls.
// @param v Unlocked vault providing the database and session key material.
// @param profiles Saved profiles available for matching log identities.
// @param rect Content rectangle available below the toolbar.
// @param settings Current session logging preferences.
function tick(view, v, profiles, rect, settings)
  if view is void or not view.visible then return false end if
  if button.takeClick(view.back) then
    if view.current is void then return true end if
    view.current = void
    view.pages = []
    view.following = void
    view.warning = ""
    gui.Control.setText(view.content, "")
    button.setText(view.back, i18n.t("logs.back_profiles"))
    layout(view, rect)
    _visibility(view)
    surface.focus(view.list.window)
    view.list.focused = true
    return false
  end if
  refresh = button.takeClick(view.refresh)
  if view.current is not void then
    if button.takeClick(view.previous) and len(view.pages) > 1 then
      view.pages = arr.slice(view.pages, 0, len(view.pages) - 1)
      refresh = true
    end if
    if button.takeClick(view.nextButton) and view.following is not void then
      view.pages = arr.append(view.pages, view.following)
      refresh = true
    end if
    if refresh then _read(view, v) end if
    return false
  end if
  _pollIndex(view)
  if button.takeClick(view.settingsButton) then
    logsettings.show(view.app, view.parent, v, settings)
    view.dirty = true
  end if
  if refresh then _load(view, v, profiles) end if
  query = gui.Control.getText(view.search)
  reorder = button.takeClick(view.sortButton)
  if reorder then view.newest = not view.newest end if
  if reorder or query != view.filter then
    view.filter = query
    _filter(view)
  end if
  activate = table.takeActivated(view.list)
  if button.takeClick(view.openButton) or activate then
    index = table.selected(view.list)
    if index < 0 or index >= len(view.list.rows) then return false end if
    view.current = view.list.rows[index]
    view.pages = [catalog.Cursor(0, 0)]
    button.setText(view.back, i18n.t("logs.back_list"))
    layout(view, rect)
    _visibility(view)
    _read(view, v)
  end if
  return false
end function

// Forward desktop input to the visible log table.
// @param view Log browser with its current selection and controls.
// @param event Desktop input event for the visible table.
function onEvent(view, event)
  if event.kind == "key" and event.key == 27 then view.back.pending = true end if
  if view.current is void then table.onEvent(view.list, event) end if
end function

// Draw one log table cell using the supplied font and color.
// @param list Table used to draw the log overview.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
// @param width Available width in pixels.
// @param height Available height in pixels.
// @param text Display value of the log field.
// @param color Foreground color of the cell text.
// @param size Font size in pixels.
// @param weight Font weight for the drawn text.
function _cell(list, x, y, width, height, text, color, size, weight)
  if width < 8 then return 0 end if
  return surface.textBox(list.window, list.x + x, list.y + y, width, height, text, color, size, weight, false, true)
end function

// Draw the log overview headings and return the column layout.
// @param list Table used to draw the log overview.
// @param width Available width in pixels.
function _header(list, width)
  timeW = 212
  if width < 640 then timeW = 195 end if
  profileW = width - timeW
  if width >= 640 then profileW = (width - timeW - 95) * 2 div 5 end if
  fileX = timeW + profileW
  _cell(list, 16, 0, timeW - 20, table.HEADER_H, i18n.t("logs.time"), 0x9ca9bb, 12, 600)
  _cell(list, timeW, 0, profileW - 8, table.HEADER_H, i18n.t("logs.profile"), 0x9ca9bb, 12, 600)
  if width >= 640 then
    _cell(list, fileX, 0, width - fileX - 104, table.HEADER_H, i18n.t("logs.file"), 0x9ca9bb, 12, 600)
    _cell(list, width - 95, 0, 90, table.HEADER_H, i18n.t("logs.size"), 0x9ca9bb, 12, 600)
  end if
  return [timeW, profileW, fileX, width]
end function

// Paint one session's metadata into the overview columns.
// @param list Table used to draw the log overview.
// @param row Session log row to draw.
// @param y Vertical position in parent pixels.
// @param widths Column widths in display order.
// @param primary Main text color for the row.
// @param secondary Color for secondary log metadata.
// @param muted Color for less prominent values.
function _row(list, row, y, widths, primary, secondary, muted)
  height = table.ROW_H
  _cell(list, 16, y, widths[0] - 20, height, row.date, 0x9ac4ff, 14, 500)
  _cell(list, widths[0], y, widths[1] - 8, height, row.profile, primary, 15, 600)
  if widths[3] >= 640 then
    _cell(list, widths[2], y, widths[3] - widths[2] - 104, height, row.file.id + ".mslog", muted, 13, 400)
    _cell(list, widths[3] - 95, y, 90, height, row.size, secondary, 14, 400)
  end if
end function

// Paint the visible log overview using the shared table renderer.
// @param view Log browser with its current selection and controls.
function render(view)
  list = view.list
  title = i18n.f2("logs.count", len(list.rows), len(view.allRows))
  hint = i18n.t("logs.hint")
  titleWidth = list.width
  if view.current is void then
    titleWidth = titleWidth - 166
    filterX = 134
    if list.width < 800 then filterX = 0 end if
    _cell(list, filterX, -84, 54, 36, i18n.t("logs.filter_label"), 0xb5c1d2, 14, 500)
    emptyKey = "logs.empty"
    if view.filter != "" then emptyKey = "logs.no_matches" end if
    if view.worker is not void then
      emptyKey = "logs.loading"
      hint = i18n.t("logs.loading")
    end if
    table.render(list, _header, _row, emptyKey)
  else
    title = view.current.profile + "   ·   " + view.current.date + "   ·   " + i18n.f1("logs.page", len(view.pages))
    hint = view.current.file.id + ".mslog"
  end if
  _cell(list, 0, -42, titleWidth, 40, title, 0xeef1f7, 17, 600)
  color = 0x9ca9bb
  if view.warning != "" then
    hint = view.warning
    color = 0xff8b81
  end if
  _cell(list, 0, list.height + 5, list.width, 24, hint, color, 13, 400)
  view.dirty = false
end function
