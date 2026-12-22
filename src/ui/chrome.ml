/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Draws the shell chrome: application title, session tab strip and status bar.
// The window fills the client area behind the content controls and reports tab
// clicks to the application, which keeps the tab state and switches pages.
package ui.chrome

#if TARGET_OS == "windows"

import std.bytes as b
import i18n

// @internal
const ERR = 481
// @internal
const CLASS_NAME = "MiniSecureChrome"
// @internal
const GWLP_USERDATA = -21
// @internal
const WM_PAINT = 15
// @internal
const WM_ERASEBKGND = 20
// @internal
const WM_SIZE = 5
// @internal
const WM_MOUSEMOVE = 512
// @internal
const WM_MOUSELEAVE = 675
// @internal
const WM_LBUTTONDOWN = 513
// @internal
const WM_RBUTTONUP = 517
// @internal
const WM_SETCURSOR = 32
// @internal
const TME_LEAVE = 2
// @internal
const HTCLIENT = 1
// @internal
const IDC_HAND = 32649
// @internal
const WS_CLIPSIBLINGS = 0x04000000
// @internal
const SW_HIDE = 0
// @internal
const SW_SHOW = 5
// @internal
const HWND_BOTTOM = 1
// @internal
const SWP_NOSIZE = 1
// @internal
const SWP_NOMOVE = 2
// @internal
const SWP_NOACTIVATE = 16
// @internal
const STYLE = 0x40000000 | 0x10000000 | WS_CLIPSIBLINGS // WS_CHILD | WS_VISIBLE
// @internal
const DT_LEFT = 0
// @internal
const DT_CENTER = 1
// @internal
const DT_VCENTER = 4
// @internal
const DT_SINGLELINE = 32
// @internal
const DT_NOPREFIX = 2048

// @internal
const HEADER_H = 84
// @internal
const STATUS_H = 26
// @internal
const TAB_Y = 46
// @internal
const TAB_H = 30
// @internal
const TAB_GAP = 8
// @internal
const TAB_PAD = 34
// @internal
const TAB_MIN = 92
// @internal
const ACTION_W = 104

// @internal
extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" returns ptr
// @internal
extern function RegisterClassW(wndClass as bytes) from "user32.dll" returns u32
// @internal
extern function GetModuleHandleW(moduleName as ptr) from "kernel32.dll" returns ptr
// @internal
extern function DefWindowProcW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
// @internal
extern function SetWindowLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr
// @internal
extern function GetWindowLongPtrW(hwnd as ptr, index as int) from "user32.dll" returns ptr
// @internal
extern function GetClientRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
// @internal
extern function MoveWindow(hwnd as ptr, x as int, y as int, width as int, height as int, repaint as bool) from "user32.dll" returns bool
// @internal
extern function SetWindowPos(hwnd as ptr, insertAfter as ptr, x as int, y as int, width as int, height as int, flags as u32) from "user32.dll" returns bool
// @internal
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
// @internal
extern function SetWindowTextW(hwnd as ptr, text as wstr) from "user32.dll" returns bool
// @internal
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
// @internal
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function TrackMouseEvent(tme as bytes) from "user32.dll" returns bool
// @internal
extern function SetCursor(cursor as ptr) from "user32.dll" returns ptr
// @internal
extern function LoadCursorW(instance as ptr, cursorName as ptr) from "user32.dll" returns ptr
// @internal
extern function BeginPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns ptr
// @internal
extern function EndPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns bool
// @internal
extern function GetDC(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseDC(hwnd as ptr, hdc as ptr) from "user32.dll" returns int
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
extern function CreatePen(style as int, width as int, color as u32) from "gdi32.dll" returns ptr
// @internal
extern function SelectObject(hdc as ptr, object as ptr) from "gdi32.dll" returns ptr
// @internal
extern function DeleteObject(object as ptr) from "gdi32.dll" returns bool
// @internal
extern function SetTextColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
// @internal
extern function SetBkMode(hdc as ptr, mode as int) from "gdi32.dll" returns int
// @internal
extern function RoundRect(hdc as ptr, left as int, top as int, right as int, bottom as int, width as int, height as int) from "gdi32.dll" returns bool
// @internal
extern function Rectangle(hdc as ptr, left as int, top as int, right as int, bottom as int) from "gdi32.dll" returns bool
// @internal
extern function GetTextExtentPoint32W(hdc as ptr, text as wstr, count as int, size as bytes) from "gdi32.dll" returns bool
// @internal
extern function DrawTextW(hdc as ptr, text as wstr, count as int, rect as bytes, format as u32) from "user32.dll" returns int

// Chrome state: tabs, widths, active tab, action button, status line and GDI resources.
struct Chrome
  // Handle of the chrome child window that paints the shell.
  hwnd,
  // Chrome client width in pixels, refreshed on WM_SIZE.
  width,
  // Chrome client height in pixels, refreshed on WM_SIZE.
  height,
  // Tab titles; index 0 is the fixed profile tab.
  tabs,
  // Measured pixel width of every tab, same order as tabs.
  widths,
  // Per-tab lamp state: none, connected or closed.
  states,
  // Index of the active tab, 0 for the profile page.
  active,
  // Flag that shows the disconnect action in the tab row.
  actionVisible,
  // Tab index under the pointer, -1 when none.
  hover,
  // Flag that the pointer rests on the disconnect action.
  actionHover,
  // Consumed tab click index, -2 for the disconnect action.
  pending,
  // Consumed right-click tab index, -1 when none.
  menuPending,
  // Status severity: idle, busy, ok or error.
  statusKind,
  // Text painted in the status bar and mirrored as window title.
  statusText,
  // GDI font of the application title.
  fontTitle,
  // GDI font of the tab captions and their measurement.
  fontTab,
  // GDI font of the status bar line.
  fontStatus,
  // Memory device context of the double buffer.
  memDC,
  // Memory bitmap selected into memDC.
  memBmp,
  // Width in pixels the buffer was created for.
  memW,
  // Height in pixels the buffer was created for.
  memH
end struct

// @internal
function _rgb(r, g, bl)
  return (bl << 16) | (g << 8) | r
end function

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
  value = b.readU32LE(buf, off)
  if value >= 2147483648 then value = value - 4294967296 end if
  return value
end function

// @internal
function _utf16Len(text)
  data = bytes(text)
  count = 0
  i = 0
  while i < len(data)
    byte = data[i]
    if byte < 128 then
      count = count + 1
      i = i + 1
    else if byte < 224 then
      count = count + 1
      i = i + 2
    else if byte < 240 then
      count = count + 1
      i = i + 3
    else
      count = count + 2
      i = i + 4
    end if
  end while
  return count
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

// State of every live chrome, in creation order.
_states = []
// True once the chrome window class is registered.
_classRegistered = false
// UTF-16 buffer that holds the chrome class name.
_classNameBytes = bytes(0)
// Address of the chrome window procedure.
_procPtr = 0

// @internal
function _stateOf(hwnd)
  raw = GetWindowLongPtrW(hwnd, GWLP_USERDATA)
  if raw == 0 then return void end if
  state = nativeValueFromRaw(raw)
  if typeof(state) != "struct" then return void end if
  return state
end function

// @internal
function _fill(hdc, left, top, width, height, color)
  brush = CreateSolidBrush(color)
  old = SelectObject(hdc, brush)
  Rectangle(hdc, left, top, left + width, top + height)
  SelectObject(hdc, old)
  DeleteObject(brush)
  return 0
end function

// @internal
function _pill(hdc, left, top, width, height, bg, border)
  brush = CreateSolidBrush(bg)
  pen = CreatePen(0, 1, border)
  oldBrush = SelectObject(hdc, brush)
  oldPen = SelectObject(hdc, pen)
  RoundRect(hdc, left, top, left + width, top + height, 10, 10)
  SelectObject(hdc, oldBrush)
  SelectObject(hdc, oldPen)
  DeleteObject(brush)
  DeleteObject(pen)
  return 0
end function

// @internal
function _text(hdc, left, top, width, height, text, color, align)
  SetBkMode(hdc, 1)
  SetTextColor(hdc, color)
  rect = bytes(16, 0)
  _writeU32LE(rect, 0, left)
  _writeU32LE(rect, 4, top)
  _writeU32LE(rect, 8, left + width)
  _writeU32LE(rect, 12, top + height)
  DrawTextW(hdc, text, -1, rect, align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX)
  return 0
end function

// @internal
function _measure(state, text)
  hdc = GetDC(state.hwnd)
  if hdc == 0 then return TAB_MIN end if
  old = 0
  if state.fontTab != 0 then old = SelectObject(hdc, state.fontTab) end if
  size = bytes(8, 0)
  width = 0
  if GetTextExtentPoint32W(hdc, text, _utf16Len(text), size) then width = _readI32LE(size, 0) end if
  if old != 0 then SelectObject(hdc, old) end if
  ReleaseDC(state.hwnd, hdc)
  width = width + TAB_PAD
  if width < TAB_MIN then width = TAB_MIN end if
  return width
end function

// @internal
function _tabStart(state, index)
  x = 20
  i = 0
  while i < index
    x = x + state.widths[i] + TAB_GAP
    i = i + 1
  end while
  return x
end function

// @internal
function _actionX(state)
  return state.width - 20 - ACTION_W
end function

// @internal
function _tabAt(state, x, y)
  if y < TAB_Y - 2 or y > TAB_Y + TAB_H + 2 then return -1 end if
  i = 0
  while i < len(state.widths)
    left = _tabStart(state, i)
    if x >= left and x < left + state.widths[i] then return i end if
    i = i + 1
  end while
  return -1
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
  paint = bytes(72, 0)
  screenDc = BeginPaint(state.hwnd, paint)
  if screenDc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  width = _readI32LE(rect, 8)
  height = _readI32LE(rect, 12)
  _ensureBuffer(state, screenDc, width, height)
  hdc = state.memDC
  if hdc == 0 then hdc = screenDc end if

  _fill(hdc, 0, 0, width, height, _rgb(20, 23, 28))
  _fill(hdc, 0, 0, width, HEADER_H, _rgb(23, 27, 33))
  _fill(hdc, 0, HEADER_H - 1, width, 1, _rgb(35, 42, 52))
  _fill(hdc, 16, 17, 3, 20, _rgb(59, 130, 246))

  titleFont = 0
  if state.fontTitle != 0 then titleFont = SelectObject(hdc, state.fontTitle) end if
  _text(hdc, 28, 10, width - 40, 32, "MiniSecureSSHClient", _rgb(238, 241, 247), DT_LEFT)
  if titleFont != 0 then SelectObject(hdc, titleFont) end if

  tabFont = 0
  if state.fontTab != 0 then tabFont = SelectObject(hdc, state.fontTab) end if
  i = 0
  while i < len(state.tabs)
    left = _tabStart(state, i)
    w = state.widths[i]
    if left + w > width - 20 then
      i = len(state.tabs)
      continue
    end if
    isActive = i == state.active
    isHover = i == state.hover
    textLeft = left
    textWidth = w
    lamp = "none"
    if i < len(state.states) then lamp = state.states[i] end if
    if i > 0 and (lamp == "connected" or lamp == "closed") then
      // Reserve room on the left for the status lamp and center the title in
      // the remaining space.
      textLeft = left + 16
      textWidth = w - 16
    end if
    if isActive then
      _pill(hdc, left, TAB_Y, w, TAB_H, _rgb(35, 42, 54), _rgb(49, 58, 73))
      _fill(hdc, left + 14, TAB_Y + TAB_H - 5, w - 28, 2, _rgb(59, 130, 246))
    else
      if isHover then _pill(hdc, left, TAB_Y, w, TAB_H, _rgb(27, 32, 40), _rgb(35, 42, 52)) end if
    end if
    if i > 0 and lamp == "connected" then
      _pill(hdc, left + 10, TAB_Y + TAB_H div 2 - 4, 8, 8, _rgb(46, 160, 67), _rgb(46, 160, 67))
    else if i > 0 and lamp == "closed" then
      _pill(hdc, left + 10, TAB_Y + TAB_H div 2 - 4, 8, 8, _rgb(248, 81, 73), _rgb(248, 81, 73))
    end if
    if isActive then
      _text(hdc, textLeft, TAB_Y, textWidth, TAB_H, state.tabs[i], _rgb(242, 246, 252), DT_CENTER)
    else
      _text(hdc, textLeft, TAB_Y, textWidth, TAB_H, state.tabs[i], _rgb(152, 161, 176), DT_CENTER)
    end if
    i = i + 1
  end while
  if tabFont != 0 then SelectObject(hdc, tabFont) end if

  // Disconnect action, shown while an open session tab is active.
  if state.active > 0 and state.actionVisible then
    ax = _actionX(state)
    if ax > 40 then
      if state.actionHover then
        _pill(hdc, ax, TAB_Y, ACTION_W, TAB_H, _rgb(42, 31, 35), _rgb(58, 40, 45))
      else
        _pill(hdc, ax, TAB_Y, ACTION_W, TAB_H, _rgb(32, 38, 47), _rgb(51, 59, 73))
      end if
      _text(hdc, ax, TAB_Y, ACTION_W, TAB_H, i18n.t("chrome.disconnect"), _rgb(255, 139, 129), DT_CENTER)
    end if
  end if

  _fill(hdc, 0, height - STATUS_H, width, STATUS_H, _rgb(17, 20, 25))
  _fill(hdc, 0, height - STATUS_H, width, 1, _rgb(29, 35, 44))
  dot = _rgb(91, 100, 114)
  textColor = _rgb(141, 149, 163)
  if state.statusKind == "busy" then dot = _rgb(59, 130, 246) end if
  if state.statusKind == "ok" then dot = _rgb(46, 160, 67) end if
  if state.statusKind == "error" then
    dot = _rgb(248, 81, 73)
    textColor = _rgb(255, 180, 171)
  end if
  _fill(hdc, 18, height - STATUS_H div 2 - 4, 8, 8, dot)
  statusFont = 0
  if state.fontStatus != 0 then statusFont = SelectObject(hdc, state.fontStatus) end if
  _text(hdc, 34, height - STATUS_H, width - 50, STATUS_H, state.statusText, textColor, DT_LEFT)
  if statusFont != 0 then SelectObject(hdc, statusFont) end if

  if state.memDC != 0 then BitBlt(screenDc, 0, 0, width, height, state.memDC, 0, 0, 0x00CC0020) end if
  EndPaint(state.hwnd, paint)
  return 0
end function

// @internal
function _trackLeave(state)
  tme = bytes(24, 0)
  _writeU32LE(tme, 0, 24)
  _writeU32LE(tme, 4, TME_LEAVE)
  _writePtrLE(tme, 8, state.hwnd)
  TrackMouseEvent(tme)
  return 0
end function

// @internal
function _wndProc(hwnd, msg, wParam, lParam)
  state = _stateOf(hwnd)
  if state is void then return DefWindowProcW(hwnd, msg, wParam, lParam) end if
  if msg == WM_ERASEBKGND then return 1 end if
  if msg == WM_PAINT then
    _paint(state)
    return 0
  end if
  if msg == WM_SIZE then
    rect = bytes(16, 0)
    if GetClientRect(hwnd, rect) then
      state.width = _readI32LE(rect, 8)
      state.height = _readI32LE(rect, 12)
    end if
    return 0
  end if
  if msg == WM_MOUSEMOVE then
    x = lParam & 65535
    y = (lParam >> 16) & 65535
    hover = _tabAt(state, x, y)
    actionHover = state.active > 0 and state.actionVisible and x >= _actionX(state) and x < _actionX(state) + ACTION_W and hover < 0 and y >= TAB_Y - 2 and y <= TAB_Y + TAB_H + 2
    changed = false
    if hover != state.hover then
      state.hover = hover
      changed = true
    end if
    if actionHover != state.actionHover then
      state.actionHover = actionHover
      changed = true
    end if
    if changed then InvalidateRect(hwnd, void, false) end if
    _trackLeave(state)
    return 0
  end if
  if msg == WM_MOUSELEAVE then
    if state.hover != -1 or state.actionHover then
      state.hover = -1
      state.actionHover = false
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_LBUTTONDOWN then
    x = lParam & 65535
    y = (lParam >> 16) & 65535
    tab = _tabAt(state, x, y)
    if tab >= 0 then
      state.pending = tab
      InvalidateRect(hwnd, void, false)
    else if state.active > 0 and state.actionVisible and x >= _actionX(state) and x < _actionX(state) + ACTION_W and y >= TAB_Y - 2 and y <= TAB_Y + TAB_H + 2 then
      state.pending = -2
    end if
    return 0
  end if
  if msg == WM_RBUTTONUP then
    x = lParam & 65535
    y = (lParam >> 16) & 65535
    tab = _tabAt(state, x, y)
    if tab >= 0 then state.menuPending = tab end if
    return 0
  end if
  if msg == WM_SETCURSOR then
    if (lParam & 65535) == HTCLIENT then
      SetCursor(LoadCursorW(void, IDC_HAND))
      return 1
    end if
    return DefWindowProcW(hwnd, msg, wParam, lParam)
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
  _writeU32LE(cls, 0, 0)
  _writePtrLE(cls, 8, _procPtr)
  _writeU32LE(cls, 16, 0)
  _writeU32LE(cls, 20, 0)
  _writePtrLE(cls, 24, GetModuleHandleW(void))
  _writePtrLE(cls, 32, 0)
  _writePtrLE(cls, 40, 0)
  _writePtrLE(cls, 48, 0)
  _writePtrLE(cls, 56, 0)
  _writePtrLE(cls, 64, namePtr)
  atom = RegisterClassW(cls)
  _classRegistered = atom != 0
  return _classRegistered
end function

// Creates the chrome window that paints header, tab strip and status line.
// @param parent Handle of the parent window.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
function create(parent, x, y, width, height)
  global _states
  if not _ensureClass() then return error(ERR, "ui.chrome: cannot register the window class") end if
  if width < 200 or height < 200 then return error(ERR, "ui.chrome: area is too small") end if
  state = Chrome(0, width, height, [i18n.t("tabs.profiles")], [TAB_MIN], ["none"], 0, false, -1, false, -1, -1, "idle", i18n.t("status.ready"), 0, 0, 0, 0, 0, 0, 0)
  raw = nativeRawValue(state)
  hwnd = CreateWindowExW(0, CLASS_NAME, "", STYLE, x, y, width, height, parent, void, void, raw)
  if hwnd == 0 then return error(ERR, "ui.chrome: CreateWindowExW failed") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  SetWindowPos(hwnd, HWND_BOTTOM, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_NOACTIVATE)
  state.fontTitle = CreateFontW(0 - 20, 0, 0, 0, 600, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontTab = CreateFontW(0 - 15, 0, 0, 0, 500, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontStatus = CreateFontW(0 - 12, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  InvalidateRect(hwnd, void, true)
  _states = _states + [state]
  return state
end function

// Replaces the tab titles, their lamp states and the active tab.
// @param state The control state.
// @param titles The tab titles.
// @param states Per-tab lamp states.
// @param active Index of the active tab.
function setTabs(state, titles, states, active)
  if state is void then return 0 end if
  state.tabs = titles
  state.states = states
  widths = []
  for each title in titles
    widths = widths + [_measure(state, title)]
  end for
  state.widths = widths
  state.active = active
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Selects the active tab and repaints the tab strip.
// @param state The control state.
// @param active Index of the active tab.
function setActive(state, active)
  if state is void then return 0 end if
  if state.active == active then return 0 end if
  state.active = active
  state.actionHover = false
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Shows or hides the disconnect action in the tab row.
// @param state The control state.
// @param visible True to show, false to hide.
function setAction(state, visible)
  if state is void then return 0 end if
  if state.actionVisible == visible then return 0 end if
  state.actionVisible = visible
  if not visible then state.actionHover = false end if
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Updates the status text and colour and mirrors it into the window title.
// @param state The control state.
// @param kind The control, status or event kind.
// @param text The text to display or inspect.
function setStatus(state, kind, text)
  if state is void then return 0 end if
  state.statusKind = kind
  state.statusText = text
  // The status line is painted, not a control. Mirroring it into the window
  // title keeps it readable for accessibility tools and UI automation.
  SetWindowTextW(state.hwnd, text)
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Returns the pending click: >= 0 is a tab index, -2 is the disconnect action,
// -1 means nothing happened. The value is consumed.
// @param state The control state.
function takeClick(state)
  if state is void then return -1 end if
  pending = state.pending
  state.pending = -1
  return pending
end function

// Returns the pending menu request: >= 0 is a tab index, -1 means nothing
// happened. The value is consumed.
// @param state The control state.
function takeMenu(state)
  if state is void then return -1 end if
  pending = state.menuPending
  state.menuPending = -1
  return pending
end function

// Returns the height of the header and tab strip.
// @param state The control state.
function headerHeight(state)
  return HEADER_H
end function

// Returns the height of the status line.
// @param state The control state.
function statusHeight(state)
  return STATUS_H
end function

// Moves and resizes the chrome and keeps it at the bottom of the z-order.
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
function move(state, x, y, width, height)
  if state is void then return 0 end if
  state.width = width
  state.height = height
  // Keep the chrome at the bottom of the z-order. MoveWindow/ShowWindow raise a
  // child window, and an opaque chrome on top would hide the buttons, the list
  // and the terminal and swallow every click.
  SetWindowPos(state.hwnd, HWND_BOTTOM, x, y, width, height, SWP_NOACTIVATE)
  InvalidateRect(state.hwnd, void, true)
  return 0
end function

// @internal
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
function hwnd(state)
  if state is void then return 0 end if
  return state.hwnd
end function

// Destroys the chrome window and its GDI resources.
// @param state The control state.
function destroy(state)
  if state is void then return 0 end if
  if state.memBmp != 0 then DeleteObject(state.memBmp) end if
  if state.memDC != 0 then DeleteDC(state.memDC) end if
  state.memBmp = 0
  state.memDC = 0
  if state.fontTitle != 0 then DeleteObject(state.fontTitle) end if
  if state.fontTab != 0 then DeleteObject(state.fontTab) end if
  if state.fontStatus != 0 then DeleteObject(state.fontStatus) end if
  state.fontTitle = 0
  state.fontTab = 0
  state.fontStatus = 0
  if state.hwnd != 0 then
    DestroyWindow(state.hwnd)
    state.hwnd = 0
  end if
  return 0
end function

#else

struct Chrome
  // Unused window handle placeholder off Windows.
  hwnd
end struct

function create(parent, x, y, width, height)
  return error(ERR, "ui.chrome: only Windows is supported")
end function

function setTabs(state, titles, states, active)
  return 0
end function

function setActive(state, active)
  return 0
end function

function setAction(state, visible)
  return 0
end function

function setStatus(state, kind, text)
  return 0
end function

function takeClick(state)
  return -1
end function

function takeMenu(state)
  return -1
end function

function headerHeight(state)
  return 84
end function

function statusHeight(state)
  return 26
end function

function move(state, x, y, width, height)
  return 0
end function

function show(state, visible)
  return 0
end function

function hwnd(state)
  return 0
end function

function destroy(state)
  return 0
end function

#endif
