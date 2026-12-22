/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Win32 server table: a dark, owner-painted list with a header, three columns,
// keyboard selection and a scrollbar that only appears when rows overflow.
// The control owns presentation only; the shell supplies formatted rows and
// polls `takeActivated` for double-click/Enter.
package ui.table

import std.bytes as b
import std.memory as mem
import std.string as str
import i18n

#if TARGET_OS == "windows"

// @internal
const ERR = 470
// @internal
const CLASS_NAME = "MiniSecureTable"
// @internal
const GWLP_USERDATA = -21
// @internal
const WM_PAINT = 15
// @internal
const WM_ERASEBKGND = 20
// @internal
const WM_SIZE = 5
// @internal
const WM_KEYDOWN = 256
// @internal
const WM_MOUSEMOVE = 512
// @internal
const WM_LBUTTONDOWN = 513
// @internal
const WM_LBUTTONUP = 514
// @internal
const WM_LBUTTONDBLCLK = 515
// @internal
const WM_MOUSEWHEEL = 522
// @internal
const WM_CAPTURECHANGED = 533
// @internal
const WM_SETFOCUS = 7
// @internal
const WM_KILLFOCUS = 8
// @internal
const VK_UP = 38
// @internal
const VK_DOWN = 40
// @internal
const VK_HOME = 36
// @internal
const VK_END = 35
// @internal
const VK_PRIOR = 33
// @internal
const VK_NEXT = 34
// @internal
const VK_RETURN = 13
// @internal
const IDC_ARROW = 32512
// @internal
const WS_CLIPSIBLINGS = 0x04000000
// @internal
const STYLE = 0x40000000 | 0x10000000 | WS_CLIPSIBLINGS // WS_CHILD | WS_VISIBLE
// @internal
const CS_DBLCLKS = 0x0008
// @internal
const SW_HIDE = 0
// @internal
const SW_SHOW = 5
// @internal
const SCROLLBAR_W = 10
// @internal
const SCROLLBAR_MIN_THUMB = 24
// @internal
const HEADER_H = 30
// @internal
const ROW_H = 34
// @internal
const PAD_LEFT = 16
// @internal
const PAD_COL = 12

// @internal
const DT_LEFT = 0
// @internal
const DT_VCENTER = 4
// @internal
const DT_SINGLELINE = 32
// @internal
const DT_NOPREFIX = 2048
// @internal
const DT_END_ELLIPSIS = 0x8000
// @internal
const DT_CENTER = 1

// @internal
extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" returns ptr
// @internal
extern function RegisterClassW(wndClass as bytes) from "user32.dll" returns u32
// @internal
extern function GetModuleHandleW(moduleName as ptr) from "kernel32.dll" returns ptr
// @internal
extern function LoadCursorW(instance as ptr, cursorName as ptr) from "user32.dll" returns ptr
// @internal
extern function DefWindowProcW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
// @internal
extern function SetWindowLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr
// @internal
extern function GetWindowLongPtrW(hwnd as ptr, index as int) from "user32.dll" returns ptr
// @internal
extern function GetClientRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
// @internal
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
// @internal
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
// @internal
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function SetFocus(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function BeginPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns ptr
// @internal
extern function EndPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns bool
// @internal
extern function GetDC(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseDC(hwnd as ptr, hdc as ptr) from "user32.dll" returns int
// @internal
extern function SetCapture(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseCapture() from "user32.dll" returns bool
// @internal
extern function DrawTextW(hdc as ptr, text as wstr, count as int, rect as bytes, format as u32) from "user32.dll" returns int
// @internal
extern function GetTextExtentPoint32W(hdc as ptr, text as wstr, count as int, size as bytes) from "gdi32.dll" returns bool
// @internal
extern function CreateCompatibleDC(hdc as ptr) from "gdi32.dll" returns ptr
// @internal
extern function CreateCompatibleBitmap(hdc as ptr, width as int, height as int) from "gdi32.dll" returns ptr
// @internal
extern function DeleteDC(hdc as ptr) from "gdi32.dll" returns bool
// @internal
extern function BitBlt(dest as ptr, x as int, y as int, width as int, height as int, src as ptr, srcX as int, srcY as int, rop as u32) from "gdi32.dll" returns bool
// @internal
extern function CreateFontW(height as int, width as int, escapement as int, orientation as int, weight as int, italic as int, underline as int, strikeOut as int, charSet as int, outPrecision as int, clipPrecision as int, quality as int, pitchAndFamily as int, face as wstr) from "gdi32.dll" returns ptr
// @internal
extern function CreateSolidBrush(color as u32) from "gdi32.dll" returns ptr
// @internal
extern function SelectObject(hdc as ptr, object as ptr) from "gdi32.dll" returns ptr
// @internal
extern function DeleteObject(object as ptr) from "gdi32.dll" returns bool
// @internal
extern function SetTextColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
// @internal
extern function SetBkMode(hdc as ptr, mode as int) from "gdi32.dll" returns int
// @internal
extern function FillRect(hdc as ptr, rect as bytes, brush as ptr) from "user32.dll" returns int
// @internal
extern function Ellipse(hdc as ptr, left as int, top as int, right as int, bottom as int) from "gdi32.dll" returns bool

// Profile table state: rows, selection, scroll offset and GDI resources.
struct Table
  // Handle of the owner-painted table window.
  hwnd,
  // Rows as [name, user@host:port, lastConnected, osId, osName, fingerprint].
  rows,
  // Index of the selected row, -1 when empty.
  selected,
  // Index of the top-most visible row, the scroll offset.
  first,
  // Row index under the pointer, -1 when none.
  hover,
  // Flag that a double-click or Enter opened a row.
  activated,
  // Flag that the table holds keyboard focus and draws the ring.
  focused,
  // Flag that the scrollbar thumb is being dragged.
  dragging,
  // Pointer offset inside the thumb during a drag, in pixels.
  grab,
  // Memory device context used to double-buffer the paint.
  memDC,
  // Bitmap selected into the table's memory device context.
  memBmp,
  // Pixel width the current buffer bitmap was sized for.
  memW,
  // Pixel height the current buffer bitmap was sized for.
  memH,
  // GDI font of the 15 px data rows.
  fontRow,
  // GDI font of the 12 px bold column headers.
  fontHead,
  // GDI font of the two-letter OS badge letters.
  fontBadge
end struct

// State of every live table, in creation order.
_states = []
// True once the table window class is registered.
_classRegistered = false
// UTF-16 buffer that holds the table class name.
_classNameBytes = bytes(0)
// Address of the table window procedure.
_procPtr = 0

// @internal
function _writeU32LE(buf, off, value)
  buf[off] = value & 255
  buf[off + 1] = (value >> 8) & 255
  buf[off + 2] = (value >> 16) & 255
  buf[off + 3] = (value >> 24) & 255
  return buf
end function

// @internal
function _writePtrLE(buf, off, value)
  _writeU32LE(buf, off, value & 0xFFFFFFFF)
  _writeU32LE(buf, off + 4, (value >> 32) & 0xFFFFFFFF)
  return buf
end function

// @internal
function _readI32LE(buf, off)
  value = buf[off] | (buf[off + 1] << 8) | (buf[off + 2] << 16) | (buf[off + 3] << 24)
  if value >= 2147483648 then value = value - 4294967296 end if
  return value
end function

// @internal
function _rgb(r, g, bl)
  return r | (g << 8) | (bl << 16)
end function

// @internal
function _utf16z(text)
  data = bytes(text)
  output = bytes(len(data) * 2 + 2, 0)
  i = 0
  while i < len(data)
    output[i * 2] = data[i]
    i = i + 1
  end while
  return output
end function

// @internal
function _stateOf(hwnd)
  raw = GetWindowLongPtrW(hwnd, GWLP_USERDATA)
  if raw == 0 then return void end if
  state = nativeValueFromRaw(raw)
  if typeof(state) != "struct" then return void end if
  return state
end function

// @internal
function _fillRect(hdc, x, y, width, height, color)
  rect = bytes(16, 0)
  _writeU32LE(rect, 0, x)
  _writeU32LE(rect, 4, y)
  _writeU32LE(rect, 8, x + width)
  _writeU32LE(rect, 12, y + height)
  brush = CreateSolidBrush(color)
  FillRect(hdc, rect, brush)
  DeleteObject(brush)
  return 0
end function

// @internal
function _text(hdc, x, y, width, height, text, color, align)
  if width <= 0 then return 0 end if
  SetBkMode(hdc, 1)
  SetTextColor(hdc, color)
  rect = bytes(16, 0)
  _writeU32LE(rect, 0, x)
  _writeU32LE(rect, 4, y)
  _writeU32LE(rect, 8, x + width)
  _writeU32LE(rect, 12, y + height)
  DrawTextW(hdc, text, -1, rect, align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX | DT_END_ELLIPSIS)
  return 0
end function

// Width of a string in the given font; the column layout is derived from the
// real content instead of fixed guesses, so a full `SHA256:` fingerprint stays
// readable while short columns do not waste space.
// @internal
function _textWidth(hdc, font, text)
  if hdc == 0 or text == "" then return 0 end if
  old = 0
  if font != 0 then old = SelectObject(hdc, font) end if
  size = bytes(8, 0)
  width = 0
  if GetTextExtentPoint32W(hdc, text, len(text), size) then width = _readI32LE(size, 0) end if
  if old != 0 then SelectObject(hdc, old) end if
  return width
end function

// Columns: each one is as wide as its header and widest value need, so a full
// `SHA256:` fingerprint is never clipped while short columns do not waste space.
// Spare width goes back to name and address. On a narrow window the System
// column and the timestamp give way first, then the name, then the address.
// @internal
function _fitColumns(state, hdc, width)
  headFont = state.fontHead
  rowFont = state.fontRow
  name = _textWidth(hdc, headFont, i18n.t("profiles.column.name")) + PAD_LEFT + 26
  address = _textWidth(hdc, headFont, i18n.t("profiles.column.address")) + PAD_COL
  last = _textWidth(hdc, headFont, i18n.t("profiles.column.last")) + PAD_COL
  os = _textWidth(hdc, headFont, i18n.t("profiles.column.system")) + PAD_COL
  fingerprint = _textWidth(hdc, headFont, i18n.t("profiles.column.fingerprint")) + PAD_COL
  for each row in state.rows
    value = _textWidth(hdc, rowFont, row[0]) + PAD_LEFT + 26 + PAD_COL
    if value > name then name = value end if
    value = _textWidth(hdc, rowFont, row[1]) + PAD_COL
    if value > address then address = value end if
    value = _textWidth(hdc, rowFont, row[2]) + PAD_COL
    if value > last then last = value end if
    value = _textWidth(hdc, rowFont, _osLabel(row[4], row[3])) + PAD_COL
    if value > os then os = value end if
    value = _textWidth(hdc, rowFont, row[5]) + PAD_COL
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

// Colour and short label of the operating system badge. The palette follows
// the distro colours so the row is recognisable at a glance.
// @internal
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

// @internal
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

// Round OS badge, 18 px, drawn with GDI so the table ships no image assets.
// @internal
function _badge(state, hdc, x, y, osId)
  brush = CreateSolidBrush(_badgeColor(osId))
  oldBrush = SelectObject(hdc, brush)
  Ellipse(hdc, x, y, x + 18, y + 18)
  SelectObject(hdc, oldBrush)
  DeleteObject(brush)
  oldFont = 0
  if state.fontBadge != 0 then oldFont = SelectObject(hdc, state.fontBadge) end if
  _text(hdc, x - 1, y, 20, 18, _badgeLabel(osId), _rgb(255, 255, 255), DT_CENTER)
  if oldFont != 0 then SelectObject(hdc, oldFont) end if
  return 0
end function

// @internal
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

// Visible data rows for the current client height.
// @internal
function _visibleRows(height)
  rows = (height - HEADER_H) div ROW_H
  if rows < 1 then rows = 1 end if
  return rows
end function

// @internal
function _maxFirst(state, height)
  visible = _visibleRows(height)
  max = len(state.rows) - visible
  if max < 0 then max = 0 end if
  return max
end function

// @internal
function _clampFirst(state, height)
  max = _maxFirst(state, height)
  if state.first < 0 then state.first = 0 end if
  if state.first > max then state.first = max end if
  return 0
end function

// Scrollbar geometry for a table: [visible, top, thumbHeight]. The thumb is at
// the top for the first row and at the bottom for the last page.
// @internal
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

// @internal
function _ensureBuffer(state, screenDc, width, height)
  if state.memDC != 0 and state.memW == width and state.memH == height then return 0 end if
  if state.memBmp != 0 then DeleteObject(state.memBmp) end if
  if state.memDC != 0 then DeleteDC(state.memDC) end if
  state.memBmp = 0
  state.memDC = 0
  dc = CreateCompatibleDC(screenDc)
  if dc == 0 then return 0 end if
  bmp = CreateCompatibleBitmap(screenDc, width, height)
  if bmp == 0 then
    DeleteDC(dc)
    return 0
  end if
  SelectObject(dc, bmp)
  state.memDC = dc
  state.memBmp = bmp
  state.memW = width
  state.memH = height
  return 0
end function

// @internal
function _paint(state)
  screenDc = GetDC(state.hwnd)
  if screenDc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  width = b.readU32LE(rect, 8)
  height = b.readU32LE(rect, 12)
  if width <= 0 or height <= 0 then
    ReleaseDC(state.hwnd, screenDc)
    return 0
  end if
  _ensureBuffer(state, screenDc, width, height)
  hdc = state.memDC
  if hdc == 0 then hdc = screenDc end if

  _fillRect(hdc, 0, 0, width, height, _rgb(22, 26, 32))
  // The scrollbar sits on the right edge; keep the last column clear of it.
  availWidth = width
  if len(state.rows) > _visibleRows(height) then availWidth = width - SCROLLBAR_W end if
  widths = _fitColumns(state, hdc, availWidth)
  nameW = widths[0]
  middleW = widths[1]
  lastW = widths[2]
  osW = widths[3]
  fpW = widths[4]
  lastX = nameW + middleW
  osX = lastX + lastW
  fpX = osX + osW

  // Header
  _fillRect(hdc, 0, 0, width, HEADER_H, _rgb(20, 23, 28))
  _fillRect(hdc, 0, HEADER_H - 1, width, 1, _rgb(38, 44, 54))
  old = 0
  if state.fontHead != 0 then old = SelectObject(hdc, state.fontHead) end if
  _text(hdc, PAD_LEFT, 0, nameW - PAD_LEFT, HEADER_H, i18n.t("profiles.column.name"), _rgb(141, 149, 163), DT_LEFT)
  _text(hdc, nameW + PAD_COL, 0, middleW - PAD_COL, HEADER_H, i18n.t("profiles.column.address"), _rgb(141, 149, 163), DT_LEFT)
  _text(hdc, lastX + PAD_COL, 0, lastW - PAD_COL, HEADER_H, i18n.t("profiles.column.last"), _rgb(141, 149, 163), DT_LEFT)
  _text(hdc, osX + PAD_COL, 0, osW - PAD_COL, HEADER_H, i18n.t("profiles.column.system"), _rgb(141, 149, 163), DT_LEFT)
  _text(hdc, fpX + PAD_COL, 0, fpW - PAD_COL, HEADER_H, i18n.t("profiles.column.fingerprint"), _rgb(141, 149, 163), DT_LEFT)
  if old != 0 then SelectObject(hdc, old) end if

  _clampFirst(state, height)
  visible = _visibleRows(height)
  if len(state.rows) == 0 then
    old = 0
    if state.fontHead != 0 then old = SelectObject(hdc, state.fontHead) end if
    _text(hdc, PAD_LEFT, HEADER_H, width - PAD_LEFT, (height - HEADER_H), i18n.t("profiles.empty"), _rgb(120, 128, 142), DT_LEFT)
    if old != 0 then SelectObject(hdc, old) end if
  else
    old = 0
    if state.fontRow != 0 then old = SelectObject(hdc, state.fontRow) end if
    index = state.first
    drawn = 0
    while index < len(state.rows) and drawn < visible
      row = state.rows[index]
      y = HEADER_H + drawn * ROW_H
      bg = _rgb(22, 26, 32)
      if index % 2 == 1 then bg = _rgb(25, 29, 36) end if
      if index == state.hover and index != state.selected then bg = _rgb(28, 34, 43) end if
      if index == state.selected then bg = _rgb(37, 64, 96) end if
      _fillRect(hdc, 0, y, width, ROW_H, bg)
      _fillRect(hdc, 0, y + ROW_H - 1, width, 1, _rgb(31, 37, 46))
      nameColor = _rgb(230, 235, 245)
      middleColor = _rgb(170, 179, 194)
      lastColor = _rgb(141, 149, 163)
      if index == state.selected then
        nameColor = _rgb(238, 244, 252)
        middleColor = _rgb(214, 224, 238)
        lastColor = _rgb(196, 208, 225)
      end if
      // The OS badge sits in front of the profile name, so the type of server
      // is visible without reading the System column.
      osId = row[3]
      osName = row[4]
      _badge(state, hdc, PAD_LEFT, y + (ROW_H - 18) div 2, osId)
      _text(hdc, PAD_LEFT + 26, y, nameW - PAD_LEFT - 26, ROW_H, row[0], nameColor, DT_LEFT)
      address = row[1]
      _text(hdc, nameW + PAD_COL, y, middleW - PAD_COL, ROW_H, address, middleColor, DT_LEFT)
      _text(hdc, lastX + PAD_COL, y, lastW - PAD_COL, ROW_H, row[2], lastColor, DT_LEFT)
      // The OS badge already sits in front of the profile name, so the System
      // column carries the readable release and does not repeat the icon.
      _text(hdc, osX + PAD_COL, y, osW - PAD_COL, ROW_H, _osLabel(osName, osId), middleColor, DT_LEFT)
      fingerprint = row[5]
      if fingerprint == "" then
        _text(hdc, fpX + PAD_COL, y, fpW - PAD_COL, ROW_H, "—", lastColor, DT_LEFT)
      else
        _text(hdc, fpX + PAD_COL, y, fpW - PAD_COL, ROW_H, fingerprint, _rgb(140, 156, 176), DT_LEFT)
      end if
      index = index + 1
      drawn = drawn + 1
    end while
    if old != 0 then SelectObject(hdc, old) end if
  end if

  // Focus ring
  if state.focused then
    _fillRect(hdc, 0, 0, width, 1, _rgb(53, 99, 150))
    _fillRect(hdc, 0, height - 1, width, 1, _rgb(53, 99, 150))
    _fillRect(hdc, 0, 0, 1, height, _rgb(53, 99, 150))
    _fillRect(hdc, width - 1, 0, 1, height, _rgb(53, 99, 150))
  end if

  // Scrollbar over the right edge, only when rows overflow.
  geometry = scrollbarGeometry(len(state.rows), visible, state.first, height - HEADER_H)
  if geometry[0] then
    trackTop = HEADER_H
    trackHeight = height - HEADER_H
    _fillRect(hdc, width - SCROLLBAR_W, trackTop, SCROLLBAR_W, trackHeight, _rgb(18, 21, 26))
    thumbColor = _rgb(74, 82, 96)
    if state.dragging then thumbColor = _rgb(126, 138, 158) end if
    _fillRect(hdc, width - SCROLLBAR_W + 2, trackTop + geometry[1], SCROLLBAR_W - 4, geometry[2], thumbColor)
  end if

  if state.memDC != 0 then BitBlt(screenDc, 0, 0, width, height, state.memDC, 0, 0, 0x00CC0020) end if
  ReleaseDC(state.hwnd, screenDc)
  return 0
end function

// @internal
function _rowFromPoint(state, lParam, height)
  y = (lParam >> 16) & 0xFFFF
  if y < HEADER_H then return -1 end if
  row = ((y - HEADER_H) div ROW_H) + state.first
  if row < 0 or row >= len(state.rows) then return -1 end if
  return row
end function

// @internal
function _select(state, index)
  if index < 0 or index >= len(state.rows) then return 0 end if
  state.selected = index
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  height = b.readU32LE(rect, 12)
  visible = _visibleRows(height)
  if index < state.first then state.first = index end if
  if index >= state.first + visible then state.first = index - visible + 1 end if
  _clampFirst(state, height)
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// @internal
function _scrollBy(state, lines, height)
  state.first = state.first + lines
  _clampFirst(state, height)
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// @internal
function _wndProc(hwnd, msg, wParam, lParam)
  state = _stateOf(hwnd)
  if state is void then return DefWindowProcW(hwnd, msg, wParam, lParam) end if
  rect = bytes(16, 0)
  GetClientRect(hwnd, rect)
  width = b.readU32LE(rect, 8)
  height = b.readU32LE(rect, 12)

  if msg == WM_ERASEBKGND then return 1 end if
  if msg == WM_PAINT then
    paint = bytes(72, 0)
    dc = BeginPaint(hwnd, paint)
    _paint(state)
    if dc != 0 then EndPaint(hwnd, paint) end if
    return 0
  end if
  if msg == WM_SIZE then
    InvalidateRect(hwnd, void, true)
    return 0
  end if
  if msg == WM_SETFOCUS then
    state.focused = true
    InvalidateRect(hwnd, void, false)
    return 0
  end if
  if msg == WM_KILLFOCUS then
    state.focused = false
    InvalidateRect(hwnd, void, false)
    return 0
  end if

  if msg == WM_LBUTTONDOWN then
    SetFocus(hwnd)
    x = lParam & 0xFFFF
    y = (lParam >> 16) & 0xFFFF
    visible = _visibleRows(height)
    if x >= width - SCROLLBAR_W and scrollbarGeometry(len(state.rows), visible, state.first, height - HEADER_H)[0] then
      geometry = scrollbarGeometry(len(state.rows), visible, state.first, height - HEADER_H)
      trackHeight = height - HEADER_H
      if y >= HEADER_H + geometry[1] and y < HEADER_H + geometry[1] + geometry[2] then
        state.dragging = true
        state.grab = y - (HEADER_H + geometry[1])
        SetCapture(hwnd)
      else
        if y < HEADER_H + geometry[1] then
          _scrollBy(state, 0 - visible, height)
        else
          _scrollBy(state, visible, height)
        end if
      end if
      return 0
    end if
    row = _rowFromPoint(state, lParam, height)
    if row >= 0 then _select(state, row) end if
    return 0
  end if

  if msg == WM_LBUTTONDBLCLK then
    row = _rowFromPoint(state, lParam, height)
    if row >= 0 then
      _select(state, row)
      state.activated = true
    end if
    return 0
  end if

  if msg == WM_MOUSEMOVE then
    if state.dragging then
      visible = _visibleRows(height)
      maxFirst = _maxFirst(state, height)
      geometry = scrollbarGeometry(len(state.rows), visible, state.first, height - HEADER_H)
      if geometry[0] then
        span = height - HEADER_H - geometry[2]
        if span <= 0 then
          state.first = 0
        else
          target = ((lParam >> 16) & 0xFFFF) - HEADER_H - state.grab
          if target < 0 then target = 0 end if
          if target > span then target = span end if
          state.first = (maxFirst * target) div span
        end if
        _clampFirst(state, height)
      end if
      InvalidateRect(hwnd, void, false)
      return 0
    end if
    row = _rowFromPoint(state, lParam, height)
    if row != state.hover then
      state.hover = row
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if

  if msg == WM_LBUTTONUP then
    if state.dragging then
      state.dragging = false
      ReleaseCapture()
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_CAPTURECHANGED then
    if state.dragging then
      state.dragging = false
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if

  if msg == WM_MOUSEWHEEL then
    delta = (wParam >> 16) & 0xFFFF
    if delta >= 32768 then delta = delta - 65536 end if
    _scrollBy(state, (0 - (delta div 120)) * 3, height)
    return 0
  end if

  if msg == WM_KEYDOWN then
    visible = _visibleRows(height)
    if wParam == VK_DOWN then
      target = state.selected + 1
      if len(state.rows) > 0 and target >= len(state.rows) then target = len(state.rows) - 1 end if
      _select(state, target)
    else if wParam == VK_UP then
      target = state.selected - 1
      if target < 0 then target = 0 end if
      _select(state, target)
    else if wParam == VK_PRIOR then
      _select(state, state.selected - visible)
    else if wParam == VK_NEXT then
      _select(state, state.selected + visible)
    else if wParam == VK_HOME then
      _select(state, 0)
    else if wParam == VK_END then
      _select(state, len(state.rows) - 1)
    else if wParam == VK_RETURN then
      if state.selected >= 0 and state.selected < len(state.rows) then state.activated = true end if
    end if
    return 0
  end if
  return DefWindowProcW(hwnd, msg, wParam, lParam)
end function

// @internal
function _ensureClass()
  global _classRegistered
  global _classNameBytes
  global _procPtr
  if _classRegistered then return true end if
  if _procPtr == 0 then _procPtr = nativeCallback(_wndProc, "wndproc") end if
  if _procPtr == 0 then return false end if
  _classNameBytes = _utf16z(CLASS_NAME)
  namePtr = nativeBytesPtr(_classNameBytes)
  if namePtr == 0 then return false end if
  cls = bytes(72, 0)
  _writeU32LE(cls, 0, CS_DBLCLKS)
  _writePtrLE(cls, 8, _procPtr)
  _writeU32LE(cls, 16, 0)
  _writeU32LE(cls, 20, 0)
  _writePtrLE(cls, 24, GetModuleHandleW(void))
  _writePtrLE(cls, 32, 0)
  _writePtrLE(cls, 40, LoadCursorW(void, IDC_ARROW))
  _writePtrLE(cls, 48, 0)
  _writePtrLE(cls, 56, 0)
  _writePtrLE(cls, 64, namePtr)
  atom = RegisterClassW(cls)
  _classRegistered = atom != 0
  return _classRegistered
end function

// Creates the custom-painted profile table.
// @param parent Handle of the parent window.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
function create(parent, x, y, width, height)
  global _states
  if not _ensureClass() then return error(ERR, "ui.table: cannot register the window class") end if
  if width < 8 or height < 8 then return error(ERR, "ui.table: area is too small") end if
  state = Table(0, [], -1, 0, -1, false, false, false, 0, 0, 0, 0, 0, 0, 0, 0)
  raw = nativeRawValue(state)
  hwnd = CreateWindowExW(0, CLASS_NAME, "", STYLE, x, y, width, height, parent, void, void, raw)
  if hwnd == 0 then return error(ERR, "ui.table: CreateWindowExW failed") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  state.fontRow = CreateFontW(0 - 15, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontHead = CreateFontW(0 - 12, 0, 0, 0, 600, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontBadge = CreateFontW(0 - 10, 0, 0, 0, 700, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  _states = _states + [state]
  InvalidateRect(hwnd, void, true)
  return state
end function

// Replaces all rows. `rows` is an array of [name, user@host, lastConnected].
// @param state The control state.
// @param rows Number of rows.
function setRows(state, rows)
  if state is void then return 0 end if
  state.rows = rows
  if len(rows) == 0 then
    state.selected = -1
  else if state.selected < 0 or state.selected >= len(rows) then
    state.selected = 0
  end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  _clampFirst(state, b.readU32LE(rect, 12))
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Returns the selected row index or -1.
// @param state The control state.
function selected(state)
  if state is void then return -1 end if
  return state.selected
end function

// @internal
function setSelected(state, index)
  if state is void then return 0 end if
  return _select(state, index)
end function

// Reports and clears a pending double-click or Enter activation.
// @param state The control state.
function takeActivated(state)
  if state is void then return false end if
  if not state.activated then return false end if
  state.activated = false
  return true
end function

// Moves and resizes the table.
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
function move(state, x, y, width, height)
  if state is void then return 0 end if
  if state.hwnd == 0 then return 0 end if
  MoveWindow(state.hwnd, x, y, width, height, true)
  return 0
end function

// @internal
extern function MoveWindow(hwnd as ptr, x as int, y as int, width as int, height as int, repaint as bool) from "user32.dll" returns bool

// Shows or hides the table.
// @param state The control state.
// @param visible True to show, false to hide.
function show(state, visible)
  if state is void then return 0 end if
  if visible then
    ShowWindow(state.hwnd, SW_SHOW)
  else
    ShowWindow(state.hwnd, SW_HIDE)
  end if
  return 0
end function

// @internal
function focus(state)
  if state is void then return 0 end if
  SetFocus(state.hwnd)
  return 0
end function

// Destroys the table window and its GDI resources.
// @param state The control state.
function destroy(state)
  if state is void then return 0 end if
  if state.memBmp != 0 then DeleteObject(state.memBmp) end if
  if state.memDC != 0 then DeleteDC(state.memDC) end if
  if state.fontRow != 0 then DeleteObject(state.fontRow) end if
  if state.fontHead != 0 then DeleteObject(state.fontHead) end if
  if state.fontBadge != 0 then DeleteObject(state.fontBadge) end if
  if state.hwnd != 0 then DestroyWindow(state.hwnd) end if
  return 0
end function

#endif
