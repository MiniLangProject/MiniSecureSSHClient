// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package ui.logs

import MiniGuiLib.minigui as gui
import MiniGuiLib.surface as surface
import std.array as arr
import std.ds.hashmap as hm
import std.string as str
import log.catalog as catalog
import log.sessionlog as sessionlog
import ui.table as table
import ui.button as button
import ui.stats as stats
import i18n

struct Row
  file,
  profile,
  date,
  size,
  search
end struct

struct Browser
  list, back, refresh, sortButton, openButton, previous, nextButton, search, content,
  visible = false, dirty = false, directory = "", allRows = [], filter = "",
  newest = true, current = void, pages = [], following = void, warning = ""
end struct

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
  view = Browser(list, back, refresh, order, show, previous, nextButton, search, content)
  hide(view)
  return view
end function

function _visibility(view)
  overview = view.visible and view.current is void
  detail = view.visible and view.current is not void
  button.show(view.back, view.visible)
  button.show(view.refresh, view.visible)
  button.show(view.sortButton, overview)
  button.show(view.openButton, overview)
  button.show(view.previous, detail)
  button.show(view.nextButton, detail)
  gui.Control.setVisible(view.search, overview)
  gui.Control.setVisible(view.content, detail)
  table.show(view.list, overview)
  view.dirty = true
end function

function hide(view)
  if view is void then return 0 end if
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
  height = rect[3] - (top - y) - 30
  if height < 68 then height = 68 end if
  table.move(view.list, x, top, width, height)
  gui.Control.setBounds(view.content, x, top, width, height)
  view.dirty = true
end function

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

function _load(view, v, profiles)
  view.warning = ""
  items = try(catalog.scan(v, view.directory))
  if typeof(items) == "error" then
    items = []
    view.warning = i18n.t("logs.load_failed")
  end if
  names = hm.HashMap.new()
  for each profile in profiles
    names.set("" + profile.id, profile.name)
  end for
  rows = array(len(items))
  i = 0
  for each item in items
    name = names.get("" + item.profileId)
    if name is void then
      name = "—"
      if item.profileId > 0 then name = i18n.f1("logs.profile_id", item.profileId) end if
    end if
    date = catalog.localTime(item.started, i18n.language() == "de")
    size = "—"
    if item.size >= 0 then size = stats.volume(item.size) end if
    search = str.toLowerAscii(date + " " + name + " " + item.id + ".mslog")
    rows[i] = Row(item, name, date, size, search)
    i = i + 1
  end for
  view.allRows = rows
  _filter(view)
end function

function open(view, v, directory, profiles, rect)
  view.directory = directory
  view.newest = true
  button.setText(view.back, i18n.t("logs.back_profiles"))
  button.setText(view.refresh, i18n.t("logs.refresh"))
  button.setText(view.openButton, i18n.t("logs.open"))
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

function tick(view, v, profiles, rect)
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

function onEvent(view, event)
  if event.kind == "key" and event.key == 27 then view.back.pending = true end if
  if view.current is void then table.onEvent(view.list, event) end if
end function

function _cell(list, x, y, width, height, text, color, size, weight)
  if width < 8 then return 0 end if
  return surface.textBox(list.window, list.x + x, list.y + y, width, height, text, color, size, weight, false, true)
end function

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

function _row(list, row, y, widths, primary, secondary, muted)
  height = table.ROW_H
  _cell(list, 16, y, widths[0] - 20, height, row.date, 0x9ac4ff, 14, 500)
  _cell(list, widths[0], y, widths[1] - 8, height, row.profile, primary, 15, 600)
  if widths[3] >= 640 then
    _cell(list, widths[2], y, widths[3] - widths[2] - 104, height, row.file.id + ".mslog", muted, 13, 400)
    _cell(list, widths[3] - 95, y, 90, height, row.size, secondary, 14, 400)
  end if
end function

function render(view)
  list = view.list
  title = i18n.f2("logs.count", len(list.rows), len(view.allRows))
  hint = i18n.t("logs.hint")
  if view.current is void then
    filterX = 134
    if list.width < 800 then filterX = 0 end if
    _cell(list, filterX, -84, 54, 36, i18n.t("logs.filter_label"), 0xb5c1d2, 14, 500)
    emptyKey = "logs.empty"
    if view.filter != "" then emptyKey = "logs.no_matches" end if
    table.render(list, _header, _row, emptyKey)
  else
    title = view.current.profile + "   ·   " + view.current.date + "   ·   " + i18n.f1("logs.page", len(view.pages))
    hint = view.current.file.id + ".mslog"
  end if
  _cell(list, 0, -42, list.width, 40, title, 0xeef1f7, 17, 600)
  color = 0x9ca9bb
  if view.warning != "" then
    hint = view.warning
    color = 0xff8b81
  end if
  _cell(list, 0, list.height + 5, list.width, 24, hint, color, 13, 400)
  view.dirty = false
end function
