/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Shared profile and session log table. Metrics, palette and row behavior match
// across MiniGui surface backends.
package ui.table

import MiniGuiLib.surface as surface
import std.string as str
import i18n

const SCROLLBAR_W = 10
const SCROLLBAR_MIN_THUMB = 24
const HEADER_H = 30
const ROW_H = 34
const PAD_LEFT = 16
const PAD_COL = 12

struct ProfileTable
  window,
  x,
  y,
  width,
  height,
  rows = [],
  selected = -1,
  first = 0,
  hover = -1,
  dragging = false,
  grab = 0,
  dirty = true,
  focused = false,
  activated = false,
  visible = true
end struct

function _rgb(r, g, b)
  return (r << 16) | (g << 8) | b
end function

function _fill(state, x, y, width, height, color)
  return surface.rect(state.window, state.x + x, state.y + y, width, height, color)
end function

function _text(state, x, y, width, height, text, color, size, weight = 400, center = false)
  return surface.textBox(state.window, state.x + x, state.y + y, width, height, text, color, size, weight, center, true)
end function

function _fitColumns(state, width)
  name = surface.measureText(state.window, i18n.t("profiles.column.name"), 12, true) + PAD_LEFT + 26
  address = surface.measureText(state.window, i18n.t("profiles.column.address"), 12, true) + PAD_COL
  last = surface.measureText(state.window, i18n.t("profiles.column.last"), 12, true) + PAD_COL
  os = surface.measureText(state.window, i18n.t("profiles.column.system"), 12, true) + PAD_COL
  fingerprint = surface.measureText(state.window, i18n.t("profiles.column.fingerprint"), 12, true) + PAD_COL
  for each row in state.rows
    value = surface.measureText(state.window, row[0], 15) + PAD_LEFT + 26 + PAD_COL
    if value > name then name = value end if
    value = surface.measureText(state.window, row[1], 15) + PAD_COL
    if value > address then address = value end if
    value = surface.measureText(state.window, row[2], 15) + PAD_COL
    if value > last then last = value end if
    value = surface.measureText(state.window, _osLabel(row[4], row[3]), 15) + PAD_COL
    if value > os then os = value end if
    value = surface.measureText(state.window, row[5], 15) + PAD_COL
    if value > fingerprint then fingerprint = value end if
  end for
  // A couple of pixels of slack: DrawText would otherwise ellipsize a value
  // that just fits because of GDI rounding.
  name = name + 2
  address = address + 2
  last = last + 2
  os = os + 2
  fingerprint = fingerprint + 2
  if name < 150 then name = 150 end if
  if address < 130 then address = 130 end if
  if last < 122 then last = 122 end if
  if os < 110 then os = 110 end if
  if fingerprint < 240 then fingerprint = 240 end if

  // Keep the same right margin as the left one.
  outer = width - PAD_COL
  if outer < 240 then outer = width end if
  total = name + address + last + os + fingerprint
  if total <= outer then
    spare = outer - total
    name = name + spare * 55 div 100
    address = address + spare - spare * 55 div 100
    return [name, address, last, os, fingerprint]
  end if
  over = total - outer
  // Shrink priority: the System column (the badge already names the distro)
  // gives way first, then the timestamp, then the profile name and the address.
  // The fingerprint keeps its room the longest so it never ends in an ellipsis
  // while a short profile name would have fit. The last three floors keep the
  // column headers readable.
  if over > 0 then
    take = over
    if take > os - 62 then take = os - 62 end if
    os = os - take
    over = over - take
  end if
  if over > 0 then
    take = over
    if take > last - 125 then take = last - 125 end if
    last = last - take
    over = over - take
  end if
  if over > 0 then
    take = over
    if take > name - 150 then take = name - 150 end if
    name = name - take
    over = over - take
  end if
  if over > 0 then
    take = over
    if take > address - 130 then take = address - 130 end if
    address = address - take
    over = over - take
  end if
  if over > 0 then
    take = over
    if take > fingerprint - 240 then take = fingerprint - 240 end if
    fingerprint = fingerprint - take
    over = over - take
  end if
  if over > 0 then
    // Window narrower than the fixed parts: share by weight and let it clip.
    scale = outer * 100 div total
    return [name * scale div 100, address * scale div 100, last * scale div 100, os * scale div 100, fingerprint * scale div 100]
  end if
  return [name, address, last, os, fingerprint]
end function

function _badgeColor(osId)
  if osId == "ubuntu" then return _rgb(233, 84, 32) end if
  if osId == "debian" then return _rgb(168, 29, 51) end if
  if osId == "fedora" then return _rgb(41, 65, 114) end if
  if osId == "alpine" then return _rgb(13, 89, 127) end if
  if osId == "arch" then return _rgb(23, 147, 209) end if
  if osId == "suse" then return _rgb(48, 186, 120) end if
  if osId == "rhel" then return _rgb(238, 0, 0) end if
  if osId == "freebsd" then return _rgb(171, 43, 40) end if
  if osId == "windows" then return _rgb(0, 120, 212) end if
  if osId == "linux" then return _rgb(75, 85, 99) end if
  return _rgb(58, 65, 80)
end function

function _badgeLabel(osId)
  if osId == "ubuntu" then return "UB" end if
  if osId == "debian" then return "DE" end if
  if osId == "fedora" then return "FE" end if
  if osId == "alpine" then return "AL" end if
  if osId == "arch" then return "AR" end if
  if osId == "suse" then return "SU" end if
  if osId == "rhel" then return "RH" end if
  if osId == "freebsd" then return "BS" end if
  if osId == "windows" then return "WI" end if
  if osId == "linux" then return "LX" end if
  return "?"
end function

function _osLabel(osName, osId)
  if osName != "" then
    label = osName
    // Drop the LTS suffix: it adds nothing to identification and the column
    // is narrow.
    if str.endsWith(label, " LTS") then label = str.substr(label, 0, len(label) - 4) end if
    return label
  end if
  if osId == "" then return "—" end if
  if osId == "ubuntu" then return "Ubuntu" end if
  if osId == "debian" then return "Debian" end if
  if osId == "fedora" then return "Fedora" end if
  if osId == "alpine" then return "Alpine" end if
  if osId == "arch" then return "Arch" end if
  if osId == "suse" then return "openSUSE" end if
  if osId == "rhel" then return "RHEL" end if
  if osId == "freebsd" then return "FreeBSD" end if
  if osId == "windows" then return "Windows" end if
  if osId == "linux" then return "Linux" end if
  return osId
end function

function _visibleRows(height)
  rows = (height - HEADER_H) div ROW_H
  if rows < 1 then rows = 1 end if
  return rows
end function

function _maxFirst(state, height)
  visible = _visibleRows(height)
  max = len(state.rows) - visible
  if max < 0 then max = 0 end if
  return max
end function

function _clampFirst(state, height)
  max = _maxFirst(state, height)
  if state.first < 0 then state.first = 0 end if
  if state.first > max then state.first = max end if
  return 0
end function

function scrollbarGeometry(rows, visible, first, trackHeight)
  if rows <= visible or visible <= 0 or trackHeight <= 0 then return [false, 0, 0] end if
  maxFirst = rows - visible
  top = first
  if top < 0 then top = 0 end if
  if top > maxFirst then top = maxFirst end if
  thumb = (trackHeight * visible) div rows
  if thumb < SCROLLBAR_MIN_THUMB then thumb = SCROLLBAR_MIN_THUMB end if
  if thumb > trackHeight then thumb = trackHeight end if
  span = trackHeight - thumb
  y = (span * top) div maxFirst
  return [true, y, thumb]
end function

function _select(state, index)
  if index < 0 or index >= len(state.rows) then return 0 end if
  state.selected = index
  height = state.height
  visible = _visibleRows(height)
  if index < state.first then state.first = index end if
  if index >= state.first + visible then state.first = index - visible + 1 end if
  _clampFirst(state, height)
  state.dirty = true
  return 0
end function

function _scrollBy(state, lines, height)
  state.first = state.first + lines
  _clampFirst(state, height)
  state.dirty = true
  return 0
end function

function _badge(state, x, y, os)
  surface.ellipse(state.window, state.x + x, state.y + y, 18, 18, 0)
  surface.ellipse(state.window, state.x + x + 1, state.y + y + 1, 16, 16, _badgeColor(os))
  return _text(state, x - 1, y, 20, 18, _badgeLabel(os), 0xffffff, 10, 700, true)
end function

function _profileHeader(state, availWidth)
  widths = _fitColumns(state, availWidth)
  nameW = widths[0]
  middleW = widths[1]
  lastW = widths[2]
  osW = widths[3]
  fpW = widths[4]
  lastX = nameW + middleW
  osX = lastX + lastW
  fpX = osX + osW

  _text(state, PAD_LEFT, 0, nameW - PAD_LEFT, HEADER_H, i18n.t("profiles.column.name"), _rgb(141, 149, 163), 12, 600)
  _text(state, nameW + PAD_COL, 0, middleW - PAD_COL, HEADER_H, i18n.t("profiles.column.address"), _rgb(141, 149, 163), 12, 600)
  _text(state, lastX + PAD_COL, 0, lastW - PAD_COL, HEADER_H, i18n.t("profiles.column.last"), _rgb(141, 149, 163), 12, 600)
  _text(state, osX + PAD_COL, 0, osW - PAD_COL, HEADER_H, i18n.t("profiles.column.system"), _rgb(141, 149, 163), 12, 600)
  _text(state, fpX + PAD_COL, 0, fpW - PAD_COL, HEADER_H, i18n.t("profiles.column.fingerprint"), _rgb(141, 149, 163), 12, 600)
  return widths
end function

function _profileRow(state, row, y, widths, nameColor, middleColor, lastColor)
  nameW = widths[0]
  middleW = widths[1]
  lastW = widths[2]
  osW = widths[3]
  fpW = widths[4]
  lastX = nameW + middleW
  osX = lastX + lastW
  fpX = osX + osW

  // The OS badge sits in front of the profile name, so the type of server
  // is visible without reading the System column.
  osId = row[3]
  osName = row[4]
  _badge(state, PAD_LEFT, y + (ROW_H - 18) div 2, osId)
  _text(state, PAD_LEFT + 26, y, nameW - PAD_LEFT - 26, ROW_H, row[0], nameColor, 15)
  address = row[1]
  _text(state, nameW + PAD_COL, y, middleW - PAD_COL, ROW_H, address, middleColor, 15)
  _text(state, lastX + PAD_COL, y, lastW - PAD_COL, ROW_H, row[2], lastColor, 15)
  // The OS badge already sits in front of the profile name, so the System
  // column carries the readable release and does not repeat the icon.
  _text(state, osX + PAD_COL, y, osW - PAD_COL, ROW_H, _osLabel(osName, osId), middleColor, 15)
  fingerprint = row[5]
  if fingerprint == "" then
    _text(state, fpX + PAD_COL, y, fpW - PAD_COL, ROW_H, "—", lastColor, 15)
  else
    _text(state, fpX + PAD_COL, y, fpW - PAD_COL, ROW_H, fingerprint, _rgb(140, 156, 176), 15)
  end if
  return 0
end function

function render(state, header = void, paintRow = void, emptyKey = "profiles.empty")
  if not state.visible then return 0 end if
  width = state.width
  height = state.height
  surface.clip(state.window, state.x, state.y, width, height)

  _fill(state, 0, 0, width, height, _rgb(22, 26, 32))
  // The scrollbar sits on the right edge; keep the last column clear of it.
  availWidth = width
  if len(state.rows) > _visibleRows(height) then availWidth = width - SCROLLBAR_W end if
  // Header
  _fill(state, 0, 0, width, HEADER_H, _rgb(20, 23, 28))
  _fill(state, 0, HEADER_H - 1, width, 1, _rgb(38, 44, 54))
  if header is void then header = _profileHeader end if
  if paintRow is void then paintRow = _profileRow end if
  widths = header(state, availWidth)
  _clampFirst(state, height)
  visible = _visibleRows(height)
  if len(state.rows) == 0 then
    _text(state, PAD_LEFT, HEADER_H, width - PAD_LEFT, (height - HEADER_H), i18n.t(emptyKey), _rgb(120, 128, 142), 12, 600)

  else
    index = state.first
    drawn = 0
    while index < len(state.rows) and drawn < visible
      row = state.rows[index]
      y = HEADER_H + drawn * ROW_H
      bg = _rgb(22, 26, 32)
      if index % 2 == 1 then bg = _rgb(25, 29, 36) end if
      if index == state.hover and index != state.selected then bg = _rgb(28, 34, 43) end if
      if index == state.selected then bg = _rgb(37, 64, 96) end if
      _fill(state, 0, y, width, ROW_H, bg)
      _fill(state, 0, y + ROW_H - 1, width, 1, _rgb(31, 37, 46))
      nameColor = _rgb(230, 235, 245)
      middleColor = _rgb(170, 179, 194)
      lastColor = _rgb(141, 149, 163)
      if index == state.selected then
        nameColor = _rgb(238, 244, 252)
        middleColor = _rgb(214, 224, 238)
        lastColor = _rgb(196, 208, 225)
      end if
      paintRow(state, row, y, widths, nameColor, middleColor, lastColor)
      index = index + 1
      drawn = drawn + 1
    end while

  end if

  // Focus ring
  if state.focused then
    _fill(state, 0, 0, width, 1, _rgb(53, 99, 150))
    _fill(state, 0, height - 1, width, 1, _rgb(53, 99, 150))
    _fill(state, 0, 0, 1, height, _rgb(53, 99, 150))
    _fill(state, width - 1, 0, 1, height, _rgb(53, 99, 150))
  end if

  // Scrollbar over the right edge, only when rows overflow.
  geometry = scrollbarGeometry(len(state.rows), visible, state.first, height - HEADER_H)
  if geometry[0] then
    trackTop = HEADER_H
    trackHeight = height - HEADER_H
    _fill(state, width - SCROLLBAR_W, trackTop, SCROLLBAR_W, trackHeight, _rgb(18, 21, 26))
    thumbColor = _rgb(74, 82, 96)
    if state.dragging then thumbColor = _rgb(126, 138, 158) end if
    _fill(state, width - SCROLLBAR_W + 2, trackTop + geometry[1], SCROLLBAR_W - 4, geometry[2], thumbColor)
  end if

  surface.resetClip(state.window)
  state.dirty = false
  return 0
end function

function create(window, x, y, width, height)
  return ProfileTable(window, x, y, width, height)
end function

function setRows(state, rows)
  state.rows = rows
  if len(rows) == 0 then
    state.selected = -1
  else if state.selected < 0 or state.selected >= len(rows) then
    state.selected = 0
  end if
  _clampFirst(state, state.height)
  state.dirty = true
  return 0
end function

function selected(state)
  return state.selected
end function

function takeActivated(state)
  activated = state.activated
  state.activated = false
  return activated
end function

function move(state, x, y, width, height)
  state.x = x
  state.y = y
  state.width = width
  state.height = height
  _clampFirst(state, height)
  state.dirty = true
  return 0
end function

function show(state, visible)
  if state.visible == visible then return 0 end if
  state.visible = visible
  state.focused = false
  state.dirty = true
  return 0
end function

function _hit(state, x, y)
  return x >= 0 and x < state.width and y >= 0 and y < state.height
end function

function onEvent(state, event)
  if not state.visible then return 0 end if
  x = event.x - state.x
  y = event.y - state.y
  inside = _hit(state, x, y)
  if event.kind == "captureLost" or (event.kind == "mouseup" and event.key == 1) then
    if state.dragging then state.dirty = true end if
    state.dragging = false
    return 0
  end if
  if event.kind == "wheel" and inside then return _scrollBy(state, 0 - event.key * 3, state.height) end if
  visible = _visibleRows(state.height)
  row = -1
  if inside and y >= HEADER_H then
    item = (y - HEADER_H) div ROW_H
    if item < visible and state.first + item < len(state.rows) then row = state.first + item end if
  end if
  if event.kind == "mouse" and event.key == 1 then
    state.focused = inside
    state.dirty = true
    if not inside then return 0 end if
    geometry = scrollbarGeometry(len(state.rows), visible, state.first, state.height - HEADER_H)
    if geometry[0] and x >= state.width - SCROLLBAR_W then
      start = HEADER_H + geometry[1]
      if y < start then return _scrollBy(state, 0 - visible, state.height) end if
      if y >= start + geometry[2] then return _scrollBy(state, visible, state.height) end if
      state.dragging = true
      state.grab = y - start
    else if row >= 0 then
      _select(state, row)
      if event.clickCount >= 2 then state.activated = true end if
    end if
  end if
  if event.kind == "move" then
    if state.dragging then
      geometry = scrollbarGeometry(len(state.rows), visible, state.first, state.height - HEADER_H)
      span = state.height - HEADER_H - geometry[2]
      if span > 0 then state.first = (_maxFirst(state, state.height) * (y - HEADER_H - state.grab)) div span end if
      _clampFirst(state, state.height)
      state.dirty = true
    else if row != state.hover then
      state.hover = row
      state.dirty = true
    end if
  end if
  if event.kind == "key" and state.focused and len(state.rows) > 0 then
    key = event.key
    if key == 13 then state.activated = state.selected >= 0 end if
    if key == 38 then _select(state, state.selected - 1) end if
    if key == 40 then _select(state, state.selected + 1) end if
    if key == 33 then _select(state, state.selected - visible) end if
    if key == 34 then _select(state, state.selected + visible) end if
    if key == 36 then _select(state, 0) end if
    if key == 35 then _select(state, len(state.rows) - 1) end if
  end if
  return 0
end function
