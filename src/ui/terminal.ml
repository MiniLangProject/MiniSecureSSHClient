/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Win32 terminal control: a child window that paints a terminal.vt screen with
// GDI and collects keyboard input as VT byte sequences. The control owns no
// network state; the application drains `takeInput` and writes it to the
// session, and feeds received bytes through `write`.
package ui.terminal

import std.bytes as b
import std.memory as mem
import terminal.vt as vt

#if TARGET_OS == "windows"

// @internal
const ERR = 470
// @internal
const CLASS_NAME = "MiniSecureTerminal"
// @internal
const GWLP_USERDATA = -21
// @internal
const WM_PAINT = 15
// @internal
const WM_ERASEBKGND = 20
// @internal
const WM_SIZE = 5
// @internal
const WM_CHAR = 258
// @internal
const WM_KEYDOWN = 256
// @internal
const WM_SYSKEYDOWN = 260
// @internal
const WM_SYSCHAR = 262
// @internal
const WM_MOUSEWHEEL = 522
// @internal
const WM_SETFOCUS = 7
// @internal
const WM_KILLFOCUS = 8
// @internal
const WM_LBUTTONDOWN = 513
// @internal
const WM_LBUTTONUP = 514
// @internal
const WM_LBUTTONDBLCLK = 515
// @internal
const WM_MOUSEMOVE = 512
// @internal
const WM_CAPTURECHANGED = 533
// @internal
const WM_RBUTTONUP = 517
// @internal
const CF_UNICODETEXT = 13
// @internal
const GMEM_MOVEABLE = 2
// @internal
const WM_GETDLGCODE = 135
// @internal
const DLGC_WANTALLKEYS = 4
// @internal
const DLGC_WANTARROWS = 1
// @internal
const DLGC_WANTCHARS = 128
// @internal
const VK_CANCEL = 3
// @internal
const VK_TAB = 9
// @internal
const VK_SHIFT = 16
// @internal
const VK_CONTROL = 17
// @internal
const VK_MENU = 18
// @internal
const VK_SPACE = 32
// @internal
const VK_UP = 38
// @internal
const VK_DOWN = 40
// @internal
const VK_LEFT = 37
// @internal
const VK_RIGHT = 39
// @internal
const VK_HOME = 36
// @internal
const VK_END = 35
// @internal
const VK_PRIOR = 33
// @internal
const VK_NEXT = 34
// @internal
const VK_INSERT = 45
// @internal
const VK_DELETE = 46
// @internal
const VK_F1 = 112
// @internal
const VK_F4 = 115
// @internal
const VK_RMENU = 165
// @internal
const IDC_IBEAM = 32513
// @internal
const SCROLLBAR_W = 10
// @internal
const SCROLLBAR_MIN_THUMB = 24
// @internal
const WS_CLIPSIBLINGS = 0x04000000
// @internal
const SW_HIDE = 0
// @internal
const SW_SHOW = 5
// @internal
const STYLE = 0x40000000 | 0x10000000 | WS_CLIPSIBLINGS // WS_CHILD | WS_VISIBLE
// Class style that makes Windows deliver WM_LBUTTONDBLCLK to the terminal.
// @internal
const CS_DBLCLKS = 0x8

// @internal
extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" symbol "CreateWindowExW" returns ptr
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
extern function MoveWindow(hwnd as ptr, x as int, y as int, width as int, height as int, repaint as bool) from "user32.dll" returns bool
// @internal
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
// @internal
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
// @internal
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function SetFocus(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function GetAncestor(hwnd as ptr, flags as u32) from "user32.dll" returns ptr
// @internal
extern function SetForegroundWindow(hwnd as ptr) from "user32.dll" returns bool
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
extern function OpenClipboard(owner as ptr) from "user32.dll" returns bool
// @internal
extern function CloseClipboard() from "user32.dll" returns bool
// @internal
extern function EmptyClipboard() from "user32.dll" returns bool
// @internal
extern function IsClipboardFormatAvailable(format as u32) from "user32.dll" returns bool
// @internal
extern function GetClipboardData(format as u32) from "user32.dll" returns ptr
// @internal
extern function SetClipboardData(format as u32, data as ptr) from "user32.dll" returns ptr
// @internal
extern function GlobalAlloc(flags as u32, size as int) from "kernel32.dll" returns ptr
// @internal
extern function GlobalLock(handle as ptr) from "kernel32.dll" returns ptr
// @internal
extern function GlobalUnlock(handle as ptr) from "kernel32.dll" returns bool
// @internal
extern function GlobalSize(handle as ptr) from "kernel32.dll" returns int
// @internal
extern function GlobalFree(handle as ptr) from "kernel32.dll" returns ptr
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
extern function SetBkColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
// @internal
extern function SetBkMode(hdc as ptr, mode as int) from "gdi32.dll" returns int
// @internal
extern function FillRect(hdc as ptr, rect as bytes, brush as ptr) from "user32.dll" returns int
// @internal
extern function TextOutW(hdc as ptr, x as int, y as int, text as wstr, count as int) from "gdi32.dll" returns bool
// @internal
extern function GetTextExtentPoint32W(hdc as ptr, text as wstr, count as int, size as bytes) from "gdi32.dll" returns bool
// @internal
extern function SetCapture(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseCapture() from "user32.dll" returns bool
// @internal
extern function GetKeyboardState(state as bytes) from "user32.dll" returns bool

// Terminal control state: window, screen model, font metrics, input and scroll state.
struct Term
  // Native handle of the terminal window; 0 when destroyed.
  hwnd,
  // VT/xterm screen model holding cells, scrollback and cursor.
  vt,
  // GDI font handle, or 0 when no font has been created yet.
  font,
  // Character cell width in pixels derived from the "M" glyph.
  cellW,
  // Character cell height in pixels plus two pixels of leading.
  cellH,
  // Number of visible columns in the current grid.
  cols,
  // Number of visible rows in the current grid.
  rows,
  // Queue of input byte chunks waiting for the PTY.
  input,
  // Title text assigned through setTitle by the owner.
  title,
  // Scrollback lines scrolled up from the live screen.
  scrollOffset,
  // Flag set when a grid resize still has to be reported.
  sizeDirty,
  // True while the control owns the keyboard focus.
  focused,
  // One-shot flag that swallows the WM_CHAR after Shift+Tab.
  skipChar,
  // Off-screen memory DC used for flicker-free painting.
  memDC,
  // Bitmap currently selected into the memory DC.
  memBmp,
  // Width in pixels the memory bitmap was created for.
  memW,
  // Height in pixels the memory bitmap was created for.
  memH,
  // True once a drag covers more than the anchor cell.
  selActive,
  // Absolute line index where the selection started.
  selAnchorLine,
  // Column index where the selection started.
  selAnchorCol,
  // Absolute line index of the moving selection end.
  selLine,
  // Column index of the moving selection end.
  selCol,
  // True while a left-button drag extends the selection.
  dragging,
  // True while the scrollbar thumb is being dragged.
  sbDragging,
  // Pixel offset of the grab point inside the scrollbar thumb.
  sbGrab,
  // Font size in points, clamped to 8 through 32.
  fontHeight,
  // Font face name, "Consolas" unless changed.
  face
end struct

// @internal
function _error(code, message)
  return error(ERR + code, "ui.terminal: " + message)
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
function _readPtrLE(buf, off)
  low = b.readU32LE(buf, off)
  high = b.readU32LE(buf, off + 4)
  return low + (high << 32)
end function

// 0x00BBGGRR
// @internal
function _colorRef(r, g, bl)
  return (bl << 16) | (g << 8) | r
end function

// @internal
function _palette(index)
  if index == 0 then return _colorRef(0, 0, 0) end if
  if index == 1 then return _colorRef(205, 0, 0) end if
  if index == 2 then return _colorRef(0, 205, 0) end if
  if index == 3 then return _colorRef(205, 205, 0) end if
  if index == 4 then return _colorRef(0, 0, 238) end if
  if index == 5 then return _colorRef(205, 0, 205) end if
  if index == 6 then return _colorRef(0, 205, 205) end if
  if index == 7 then return _colorRef(229, 229, 229) end if
  if index == 8 then return _colorRef(127, 127, 127) end if
  if index == 9 then return _colorRef(255, 0, 0) end if
  if index == 10 then return _colorRef(0, 255, 0) end if
  if index == 11 then return _colorRef(255, 255, 0) end if
  if index == 12 then return _colorRef(92, 92, 255) end if
  if index == 13 then return _colorRef(255, 0, 255) end if
  if index == 14 then return _colorRef(0, 255, 255) end if
  return _colorRef(255, 255, 255)
end function

// @internal
function _level(n)
  if n <= 0 then return 0 end if
  if n >= 5 then return 255 end if
  return 55 + n * 40
end function

// @internal
function _indexedColor(index)
  if index < 16 then return _palette(index) end if
  if index < 232 then
    n = index - 16
    return _colorRef(_level(n div 36), _level((n % 36) div 6), _level(n % 6))
  end if
  if index < 256 then
    grey = 8 + (index - 232) * 10
    return _colorRef(grey, grey, grey)
  end if
  return _colorRef(229, 229, 229)
end function

// @internal
function _fgColor(cell)
  fg = cell.fg
  if (cell.flags & vt.F_BOLD) != 0 and fg < 8 then fg = fg + 8 end if
  if fg == vt.DEFAULT_FG then
    if (cell.flags & vt.F_BOLD) != 0 then return _colorRef(255, 255, 255) end if
    return _colorRef(229, 229, 229)
  end if
  color = _indexedColor(fg)
  if (cell.flags & vt.F_DIM) != 0 then
    r = (color & 255) div 2
    g = ((color >> 8) & 255) div 2
    bl = ((color >> 16) & 255) div 2
    return _colorRef(r, g, bl)
  end if
  return color
end function

// @internal
function _bgColor(cell)
  if cell.bg == vt.DEFAULT_BG then return _colorRef(0, 0, 0) end if
  return _indexedColor(cell.bg)
end function

// @internal
function _utf16Len(text)
  // Count UTF-16 code units for TextOutW. A UTF-8 string is converted by the
  // FFI, so the count must match the UTF-16 representation, not the bytes.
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

// UTF-8 -> UTF-16LE with terminator, for RegisterClassW.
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

// One global list keeps the MiniLang state objects reachable while a child
// window holds only their tagged raw value.
_states = []
// True once the terminal window class is registered.
_classRegistered = false
// UTF-16 buffer that holds the terminal class name.
_classNameBytes = bytes(0)
// Address of the terminal window procedure.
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
function _createFont(state)
  state.font = CreateFontW(0 - state.fontHeight, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, state.face)
  if state.font == 0 then
    state.font = CreateFontW(0 - state.fontHeight, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Courier New")
  end if
  hdc = GetDC(state.hwnd)
  if hdc != 0 and state.font != 0 then
    SelectObject(hdc, state.font)
    size = bytes(8, 0)
    if GetTextExtentPoint32W(hdc, "M", 1, size) then
      width = b.readU32LE(size, 0)
      height = b.readU32LE(size, 4)
      if width > 0 then state.cellW = width end if
      if height > 0 then state.cellH = height + 2 end if
    end if
    ReleaseDC(state.hwnd, hdc)
  end if
  return 0
end function

// @internal
function _layout(state)
  rect = bytes(16, 0)
  if not GetClientRect(state.hwnd, rect) then return 0 end if
  width = b.readU32LE(rect, 8) - b.readU32LE(rect, 0)
  height = b.readU32LE(rect, 12) - b.readU32LE(rect, 4)
  if width <= 0 or height <= 0 then return 0 end if
  if state.cellW <= 0 or state.cellH <= 0 then return 0 end if
  // The scrollbar is painted over the right edge of this window, so the grid
  // must not use those pixels: otherwise the last character of a full line is
  // hidden behind the bar (with a cell width that divides the client width the
  // bar even covers exactly one column) and the wrap looks broken. The strip is
  // reserved unconditionally so the column count does not change when the first
  // scrollback line appears and the bar becomes visible.
  cols = (width - SCROLLBAR_W) div state.cellW
  rows = height div state.cellH
  if cols < 2 then cols = 2 end if
  if rows < 2 then rows = 2 end if
  if cols != state.cols or rows != state.rows then
    state.cols = cols
    state.rows = rows
    vt.resize(state.vt, cols, rows)
    state.sizeDirty = true
  end if
  return 0
end function

// @internal
function _appendInput(state, data)
  if typeof(data) != "bytes" or len(data) == 0 then return 0 end if
  state.input = state.input + [data]
  return 0
end function

// @internal
function _appendText(state, text)
  return _appendInput(state, bytes(text))
end function

// xterm modifier code: 1 plus Shift(1), Alt(2), Ctrl(4). A modified key is
// encoded as CSI 1;<code><final>, which is what ncurses (htop, mc, vim) and
// readline understand.
// @internal
function _modifier(shift, ctrl, alt)
  code = 1
  if shift then code = code + 1 end if
  if alt then code = code + 2 end if
  if ctrl then code = code + 4 end if
  return code
end function

// VT/xterm sequence for a special key. Empty when the key is ordinary text and
// has to be taken from the WM_CHAR message instead.
// @internal
function keyText(key, shift, ctrl, alt)
  m = _modifier(shift, ctrl, alt)
  if m == 1 then
    if key == VK_UP then return "\x1b[A" end if
    if key == VK_DOWN then return "\x1b[B" end if
    if key == VK_RIGHT then return "\x1b[C" end if
    if key == VK_LEFT then return "\x1b[D" end if
    if key == VK_HOME then return "\x1b[H" end if
    if key == VK_END then return "\x1b[F" end if
    if key == VK_INSERT then return "\x1b[2~" end if
    if key == VK_DELETE then return "\x1b[3~" end if
    if key == VK_PRIOR then return "\x1b[5~" end if
    if key == VK_NEXT then return "\x1b[6~" end if
    if key == VK_F1 then return "\x1bOP" end if
    if key == VK_F1 + 1 then return "\x1bOQ" end if
    if key == VK_F1 + 2 then return "\x1bOR" end if
    if key == VK_F1 + 3 then return "\x1bOS" end if
    if key == VK_F1 + 4 then return "\x1b[15~" end if
    if key == VK_F1 + 5 then return "\x1b[17~" end if
    if key == VK_F1 + 6 then return "\x1b[18~" end if
    if key == VK_F1 + 7 then return "\x1b[19~" end if
    if key == VK_F1 + 8 then return "\x1b[20~" end if
    if key == VK_F1 + 9 then return "\x1b[21~" end if
    if key == VK_F1 + 10 then return "\x1b[23~" end if
    if key == VK_F1 + 11 then return "\x1b[24~" end if
    return ""
  end if
  if key == VK_UP then return "\x1b[1;" + m + "A" end if
  if key == VK_DOWN then return "\x1b[1;" + m + "B" end if
  if key == VK_RIGHT then return "\x1b[1;" + m + "C" end if
  if key == VK_LEFT then return "\x1b[1;" + m + "D" end if
  if key == VK_HOME then return "\x1b[1;" + m + "H" end if
  if key == VK_END then return "\x1b[1;" + m + "F" end if
  if key == VK_INSERT then return "\x1b[2;" + m + "~" end if
  if key == VK_DELETE then return "\x1b[3;" + m + "~" end if
  if key == VK_PRIOR then return "\x1b[5;" + m + "~" end if
  if key == VK_NEXT then return "\x1b[6;" + m + "~" end if
  if key == VK_F1 then return "\x1b[1;" + m + "P" end if
  if key == VK_F1 + 1 then return "\x1b[1;" + m + "Q" end if
  if key == VK_F1 + 2 then return "\x1b[1;" + m + "R" end if
  if key == VK_F1 + 3 then return "\x1b[1;" + m + "S" end if
  if key == VK_F1 + 4 then return "\x1b[15;" + m + "~" end if
  if key == VK_F1 + 5 then return "\x1b[17;" + m + "~" end if
  if key == VK_F1 + 6 then return "\x1b[18;" + m + "~" end if
  if key == VK_F1 + 7 then return "\x1b[19;" + m + "~" end if
  if key == VK_F1 + 8 then return "\x1b[20;" + m + "~" end if
  if key == VK_F1 + 9 then return "\x1b[21;" + m + "~" end if
  if key == VK_F1 + 10 then return "\x1b[23;" + m + "~" end if
  if key == VK_F1 + 11 then return "\x1b[24;" + m + "~" end if
  return ""
end function

// @internal
function _appendKey(state, text)
  if len(text) == 0 then return 0 end if
  _appendText(state, text)
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Reads the modifier state of the message being handled. GetKeyState cannot be
// used safely here because it returns a 16-bit value; GetKeyboardState fills a
// full 256-byte table with the high bit marking a pressed key.
function _modifiers()
  keys = bytes(256, 0)
  GetKeyboardState(keys)
  shift = (keys[VK_SHIFT] & 128) != 0
  ctrl = (keys[VK_CONTROL] & 128) != 0
  alt = (keys[VK_MENU] & 128) != 0
  rightAlt = (keys[VK_RMENU] & 128) != 0
  return [shift, ctrl, alt, rightAlt]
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

// Keeps one off-screen bitmap for the terminal's size. Painting into it and
// blitting once removes the clear-then-draw flash of every keystroke and every
// output chunk.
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

// Geometry of the console scrollbar for a scrollback of `history` lines on a
// track of `trackHeight` pixels. The thumb is proportional to the visible rows
// and sits at the bottom while the live screen is shown (offset 0). Returns
// [visible, top, height]; the bar only exists when there is history to scroll.
// @internal
function scrollbarGeometry(history, rows, offset, trackHeight)
  if history <= 0 or rows <= 0 or trackHeight <= 0 then return [false, 0, 0] end if
  back = offset
  if back < 0 then back = 0 end if
  if back > history then back = history end if
  total = history + rows
  thumb = (trackHeight * rows) div total
  if thumb < SCROLLBAR_MIN_THUMB then thumb = SCROLLBAR_MIN_THUMB end if
  if thumb > trackHeight then thumb = trackHeight end if
  span = trackHeight - thumb
  top = (span * (history - back)) div history
  return [true, top, thumb]
end function

// @internal
function _scrollbarHit(state, lParam)
  if vt.historyCount(state.vt) <= 0 then return false end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  width = b.readU32LE(rect, 8)
  if width <= 0 then return false end if
  x = lParam & 0xFFFF
  return x >= width - SCROLLBAR_W
end function

// Mouse y in client coordinates, sign-extended for drags above the window.
// @internal
function _mouseY(lParam)
  y = (lParam >> 16) & 0xFFFF
  if y >= 32768 then y = y - 65536 end if
  return y
end function

// @internal
function _paintScrollbar(state, hdc, width, height)
  history = vt.historyCount(state.vt)
  geometry = scrollbarGeometry(history, state.vt.rows, state.scrollOffset, height)
  if not geometry[0] then return 0 end if
  track = _colorRef(20, 23, 28)
  thumb = _colorRef(74, 82, 96)
  if state.sbDragging then thumb = _colorRef(126, 138, 158) end if
  _fillRect(hdc, width - SCROLLBAR_W, 0, SCROLLBAR_W, height, track)
  _fillRect(hdc, width - SCROLLBAR_W + 2, geometry[1], SCROLLBAR_W - 4, geometry[2], thumb)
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
  _fillRect(hdc, 0, 0, width, height, _colorRef(0, 0, 0))

  oldFont = 0
  if state.font != 0 then oldFont = SelectObject(hdc, state.font) end if
  SetBkMode(hdc, 1) // TRANSPARENT

  screen = state.vt
  back = state.scrollOffset  // lines scrolled up from the live view
  if back < 0 then back = 0 end if
  if back > vt.historyCount(screen) then back = vt.historyCount(screen) end if

  row = 0
  while row < screen.rows
    y = row * state.cellH
    // Backgrounds of non-default cells and of the current selection.
    selected = _selectionColumns(state, _lineAt(state, row))
    col = 0
    while col < screen.cols
      cell = _cellFor(screen, back, row, col)
      bg = _bgColor(cell)
      if bg != 0 then _fillRect(hdc, col * state.cellW, y, state.cellW, state.cellH, bg) end if
      col = col + 1
    end while
    if selected[0] >= 0 then
      _fillRect(hdc, selected[0] * state.cellW, y, (selected[1] - selected[0]) * state.cellW, state.cellH, _colorRef(38, 79, 120))
    end if
    // Glyphs, grouped by color to reduce state changes.
    col = 0
    while col < screen.cols
      cell = _cellFor(screen, back, row, col)
      fg = _fgColor(cell)
      if (cell.flags & vt.F_REVERSE) != 0 then
        bg = _bgColor(cell)
        fg = bg
      end if
      SetTextColor(hdc, fg)
      x = col * state.cellW
      if cell.cp > 32 then
        glyph = vt.glyphText(cell.cp)
        TextOutW(hdc, x, y, glyph, _utf16Len(glyph))
      end if
      if (cell.flags & vt.F_UNDERLINE) != 0 then
        _fillRect(hdc, x, y + state.cellH - 2, state.cellW, 1, fg)
      end if
      col = col + 1
    end while
    row = row + 1
  end while

  // Cursor block when the control has focus and shows the live screen.
  if state.focused and screen.cursorVisible and back == 0 then
    cx = screen.cursorCol * state.cellW
    cy = screen.cursorRow * state.cellH
    _fillRect(hdc, cx, cy, state.cellW, state.cellH, _colorRef(229, 229, 229))
    cell = screen.cells[screen.cursorRow * screen.cols + screen.cursorCol]
    if cell.cp > 32 then
      SetTextColor(hdc, _colorRef(0, 0, 0))
      glyph = vt.glyphText(cell.cp)
      TextOutW(hdc, cx, cy, glyph, _utf16Len(glyph))
    end if
  end if

  if oldFont != 0 then SelectObject(hdc, oldFont) end if
  _paintScrollbar(state, hdc, width, height)
  if state.memDC != 0 then BitBlt(screenDc, 0, 0, width, height, state.memDC, 0, 0, 0x00CC0020) end if
  ReleaseDC(state.hwnd, screenDc)
  return 0
end function

// Cell shown at a visible row for `back` lines scrolled up from the live
// screen. Absolute line order is: scrollback lines, then the live screen.
// @internal
function _cellFor(screen, back, row, col)
  history = vt.historyCount(screen)
  line = history + row - back
  if line < 0 then return vt.blankCell() end if
  if line >= history then
    live = line - history
    if live >= screen.rows then return vt.blankCell() end if
    return screen.cells[live * screen.cols + col]
  end if
  return vt.historyCell(screen, line, col)
end function

// Absolute line number of a visible row while `scrollOffset` lines are shown
// from the scrollback.
// @internal
function _lineAt(state, row)
  return vt.historyCount(state.vt) + row - state.scrollOffset
end function

// @internal
function _absCell(screen, line, col)
  history = vt.historyCount(screen)
  if line < 0 then return vt.blankCell() end if
  if line < history then return vt.historyCell(screen, line, col) end if
  live = line - history
  if live >= screen.rows then return vt.blankCell() end if
  return screen.cells[live * screen.cols + col]
end function

// Converts a mouse message position into [absolute line, column].
// @internal
function _cellFromPoint(state, lParam)
  x = lParam & 0xFFFF
  y = (lParam >> 16) & 0xFFFF
  col = x div state.cellW
  row = y div state.cellH
  if col < 0 then col = 0 end if
  if col >= state.cols then col = state.cols - 1 end if
  if row < 0 then row = 0 end if
  if row >= state.rows then row = state.rows - 1 end if
  return [_lineAt(state, row), col]
end function

// Character class for word selection in the PuTTY sense: 0 for blanks, 1 for
// word characters (ASCII letters, digits, underscore and anything above ASCII)
// and 2 for punctuation. A double click selects the run of equal class around
// the clicked cell, so "beta-gamma" yields "beta", "-" and "gamma".
// @internal
function _cellClass(cp)
  if cp <= 32 then return 0 end if
  if cp >= 128 then return 1 end if
  if cp >= 48 and cp <= 57 then return 1 end if
  if cp >= 65 and cp <= 90 then return 1 end if
  if cp >= 97 and cp <= 122 then return 1 end if
  if cp == 95 then return 1 end if
  return 2
end function

// Column range [first, last] of the word under `col` on the absolute line, or
// [-1, -1] when the cell is blank. Blank runs are not selectable: clicking the
// empty part of a line must not copy a block of spaces.
// @internal
function _wordBounds(state, line, col)
  klass = _cellClass(_absCell(state.vt, line, col).cp)
  if klass == 0 then return [-1, -1] end if
  first = col
  while first > 0 and _cellClass(_absCell(state.vt, line, first - 1).cp) == klass
    first = first - 1
  end while
  last = col
  while last < state.cols - 1 and _cellClass(_absCell(state.vt, line, last + 1).cp) == klass
    last = last + 1
  end while
  return [first, last]
end function

// Ordered selection corners as [firstLine, firstCol, lastLine, lastCol].
// @internal
function _selBounds(state)
  firstLine = state.selAnchorLine
  firstCol = state.selAnchorCol
  lastLine = state.selLine
  lastCol = state.selCol
  if lastLine < firstLine or (lastLine == firstLine and lastCol < firstCol) then
    firstLine = state.selLine
    firstCol = state.selCol
    lastLine = state.selAnchorLine
    lastCol = state.selAnchorCol
  end if
  return [firstLine, firstCol, lastLine, lastCol]
end function

// Highlighted columns of one absolute line as [from, to); [-1, -1] when the
// line is outside the selection.
// @internal
function _selectionColumns(state, line)
  if not state.selActive then return [-1, -1] end if
  bounds = _selBounds(state)
  if line < bounds[0] or line > bounds[2] then return [-1, -1] end if
  colFrom = 0
  colTo = state.cols
  if line == bounds[0] then colFrom = bounds[1] end if
  if line == bounds[2] then colTo = bounds[3] + 1 end if
  if colTo > state.cols then colTo = state.cols end if
  if colTo <= colFrom then return [-1, -1] end if
  return [colFrom, colTo]
end function

// Selection as UTF-8 bytes with CRLF between lines and trailing blanks
// trimmed, which is what PuTTY puts on the clipboard.
// @internal
function _selectionText(state)
  if not state.selActive then return bytes(0) end if
  bounds = _selBounds(state)
  firstLine = bounds[0]
  firstCol = bounds[1]
  lastLine = bounds[2]
  lastCol = bounds[3]
  buffer = bytes(0)
  line = firstLine
  while line <= lastLine
    colFrom = 0
    colTo = state.cols
    if line == firstLine then colFrom = firstCol end if
    if line == lastLine then colTo = lastCol + 1 end if
    if colTo > state.cols then colTo = state.cols end if
    text = bytes(0)
    col = colFrom
    while col < colTo
      cell = _absCell(state.vt, line, col)
      if cell.cp > 32 then
        text = text + bytes(vt.glyphText(cell.cp))
      else if cell.cp != vt.WIDE_TAIL then
        text = text + bytes(1, 32)
      end if
      col = col + 1
    end while
    trim = len(text)
    while trim > 0 and text[trim - 1] == 32
      trim = trim - 1
    end while
    i = 0
    while i < trim
      buffer = buffer + bytes(1, text[i])
      i = i + 1
    end while
    if line < lastLine then
      buffer = buffer + bytes(1, 13)
      buffer = buffer + bytes(1, 10)
    end if
    line = line + 1
  end while
  return buffer
end function

// @internal
function _copyToClipboard(hwnd, data)
  if typeof(data) != "bytes" or len(data) == 0 then return 0 end if
  text = b.decodeUtf8(data)
  if len(text) == 0 then return 0 end if
  if not OpenClipboard(hwnd) then return 0 end if
  EmptyClipboard()
  payload = _utf16z(text)
  handle = GlobalAlloc(GMEM_MOVEABLE, len(payload))
  if handle != 0 then
    destination = GlobalLock(handle)
    if destination != 0 then
      try(mem.writeNative(destination, payload))
      GlobalUnlock(handle)
      SetClipboardData(CF_UNICODETEXT, handle)
    else
      GlobalFree(handle)
    end if
  end if
  CloseClipboard()
  return 0
end function

// @internal
function _clipboardText(hwnd)
  if not IsClipboardFormatAvailable(CF_UNICODETEXT) then return "" end if
  if not OpenClipboard(hwnd) then return "" end if
  handle = GetClipboardData(CF_UNICODETEXT)
  text = ""
  if handle != 0 then
    size = GlobalSize(handle)
    if size > 0 then
      source = GlobalLock(handle)
      if source != 0 then
        data = try(mem.readNative(source, size))
        GlobalUnlock(handle)
        if typeof(data) == "bytes" then text = b.decodeUtf16Z(data) end if
      end if
    end if
  end if
  CloseClipboard()
  return text
end function

// Clipboard text as terminal input: line breaks become a single CR, which is
// what a shell expects from a paste.
// @internal
function _pasteText(text)
  data = bytes(text)
  buffer = bytes(0)
  i = 0
  while i < len(data)
    byte = data[i]
    if byte == 10 then
      previous = 0
      if i > 0 then previous = data[i - 1] end if
      if previous != 13 then buffer = buffer + bytes(1, 13) end if
    else if byte == 13 then
      buffer = buffer + bytes(1, 13)
    else
      buffer = buffer + bytes(1, byte)
    end if
    i = i + 1
  end while
  return buffer
end function

// @internal
function _paste(state)
  text = _clipboardText(state.hwnd)
  if len(text) == 0 then return 0 end if
  _appendInput(state, _pasteText(text))
  state.scrollOffset = 0
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// @internal
function _wndProc(hwnd, msg, wParam, lParam)
  if msg == WM_GETDLGCODE then
    return DLGC_WANTALLKEYS | DLGC_WANTARROWS | DLGC_WANTCHARS
  end if
  state = _stateOf(hwnd)
  if state is void then return DefWindowProcW(hwnd, msg, wParam, lParam) end if

  if msg == WM_ERASEBKGND then return 1 end if
  if msg == WM_PAINT then
    paint = bytes(72, 0)
    hdc = BeginPaint(hwnd, paint)
    _paint(state)
    if hdc != 0 then EndPaint(hwnd, paint) end if
    return 0
  end if
  if msg == WM_SIZE then
    _layout(state)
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
    // The scrollbar overlays the right edge of the console. A press there
    // scrolls (thumb drag or page step) instead of starting a text selection.
    if _scrollbarHit(state, lParam) then
      rect = bytes(16, 0)
      GetClientRect(hwnd, rect)
      height = b.readU32LE(rect, 12)
      history = vt.historyCount(state.vt)
      geometry = scrollbarGeometry(history, state.vt.rows, state.scrollOffset, height)
      y = _mouseY(lParam)
      if geometry[0] then
        if y >= geometry[1] and y < geometry[1] + geometry[2] then
          state.sbDragging = true
          state.sbGrab = y - geometry[1]
          SetCapture(hwnd)
        else
          if y < geometry[1] then
            state.scrollOffset = state.scrollOffset + state.vt.rows
          else
            state.scrollOffset = state.scrollOffset - state.vt.rows
          end if
          if state.scrollOffset < 0 then state.scrollOffset = 0 end if
          if state.scrollOffset > history then state.scrollOffset = history end if
        end if
        InvalidateRect(hwnd, void, false)
      end if
      return 0
    end if
    at = _cellFromPoint(state, lParam)
    state.dragging = true
    state.selActive = false
    state.selAnchorLine = at[0]
    state.selAnchorCol = at[1]
    state.selLine = at[0]
    state.selCol = at[1]
    InvalidateRect(hwnd, void, false)
    return 0
  end if
  // PuTTY semantics: a double click marks the word under the cursor (the run
  // of one character class) and copies it, exactly like a finished drag.
  if msg == WM_LBUTTONDBLCLK then
    SetFocus(hwnd)
    if _scrollbarHit(state, lParam) then return 0 end if
    state.dragging = false
    at = _cellFromPoint(state, lParam)
    bounds = _wordBounds(state, at[0], at[1])
    if bounds[0] < 0 then
      state.selActive = false
    else
      state.selAnchorLine = at[0]
      state.selAnchorCol = bounds[0]
      state.selLine = at[0]
      state.selCol = bounds[1]
      state.selActive = true
      _copyToClipboard(hwnd, _selectionText(state))
    end if
    InvalidateRect(hwnd, void, false)
    return 0
  end if
  if msg == WM_MOUSEMOVE then
    if state.sbDragging then
      rect = bytes(16, 0)
      GetClientRect(hwnd, rect)
      height = b.readU32LE(rect, 12)
      history = vt.historyCount(state.vt)
      geometry = scrollbarGeometry(history, state.vt.rows, state.scrollOffset, height)
      if geometry[0] then
        span = height - geometry[2]
        if span <= 0 then
          state.scrollOffset = 0
        else
          target = _mouseY(lParam) - state.sbGrab
          if target < 0 then target = 0 end if
          if target > span then target = span end if
          state.scrollOffset = (history * (span - target)) div span
        end if
      end if
      InvalidateRect(hwnd, void, false)
      return 0
    end if
    if state.dragging then
      at = _cellFromPoint(state, lParam)
      if at[0] != state.selLine or at[1] != state.selCol then
        state.selLine = at[0]
        state.selCol = at[1]
        state.selActive = at[0] != state.selAnchorLine or at[1] != state.selAnchorCol
        InvalidateRect(hwnd, void, false)
      end if
    end if
    return 0
  end if
  // PuTTY semantics: finishing a drag copies the marked text automatically.
  if msg == WM_LBUTTONUP then
    if state.sbDragging then
      state.sbDragging = false
      ReleaseCapture()
      InvalidateRect(hwnd, void, false)
      return 0
    end if
    if state.dragging then
      state.dragging = false
      if state.selActive then _copyToClipboard(hwnd, _selectionText(state)) end if
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  // PuTTY semantics: right click pastes the clipboard into the session.
  if msg == WM_RBUTTONUP then
    SetFocus(hwnd)
    _paste(state)
    return 0
  end if
  if msg == WM_CAPTURECHANGED then
    if state.sbDragging then
      state.sbDragging = false
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_KEYDOWN or msg == WM_SYSKEYDOWN then
    flags = _modifiers()
    shift = flags[0]
    ctrl = flags[1]
    alt = flags[2]
    // Alt+F4 belongs to the window manager, not to the remote shell.
    if msg == WM_SYSKEYDOWN and alt and wParam == VK_F4 then
      return DefWindowProcW(hwnd, msg, wParam, lParam)
    end if
    // Shift+Tab sends the back-tab sequence. Windows still queues WM_CHAR 9
    // for it, which must be swallowed or the shell would receive a tab as well.
    if wParam == VK_TAB and shift then
      _appendKey(state, "\x1b[Z")
      state.skipChar = true
      return 0
    end if
    // Ctrl+Break is the traditional interrupt and has no WM_CHAR message.
    if wParam == VK_CANCEL then
      buf = bytes(1, 3)
      _appendInput(state, buf)
      return 0
    end if
    // Alt+Space keeps its Windows meaning (system menu).
    if msg == WM_SYSKEYDOWN and alt and wParam == VK_SPACE then
      return DefWindowProcW(hwnd, msg, wParam, lParam)
    end if
    _appendKey(state, keyText(wParam, shift, ctrl, alt))
    return 0
  end if
  if msg == WM_SYSCHAR then
    flags = _modifiers()
    ctrl = flags[1]
    alt = flags[2]
    // AltGr is reported as Ctrl+Alt and produces WM_SYSCHAR for @, €, {, },
    // [, ], \ and | on a German keyboard. Those characters are text, not an
    // Escape-prefixed key.
    if ctrl and alt then
      _appendInput(state, vt.inputBytes(wParam))
      return 0
    end if
    if alt and wParam == VK_SPACE then return DefWindowProcW(hwnd, msg, wParam, lParam) end if
    // Alt+<key> is the meta prefix: Escape followed by the character.
    text = vt.inputBytes(wParam)
    if len(text) > 0 then
      _appendText(state, "\x1b")
      _appendInput(state, text)
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_CHAR then
    // A key that was already translated in WM_KEYDOWN (Shift+Tab) must not be
    // delivered twice.
    if state.skipChar then
      state.skipChar = false
      return 0
    end if
    data = vt.inputBytes(wParam)
    _appendInput(state, data)
    return 0
  end if
  if msg == WM_MOUSEWHEEL then
    delta = (wParam >> 16) & 0xFFFF
    if delta >= 32768 then delta = delta - 65536 end if
    lines = (delta div 120) * 3
    state.scrollOffset = state.scrollOffset + lines
    if state.scrollOffset < 0 then state.scrollOffset = 0 end if
    if state.scrollOffset > vt.historyCount(state.vt) then state.scrollOffset = vt.historyCount(state.vt) end if
    InvalidateRect(hwnd, void, false)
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
  // CS_DBLCLKS: without it Windows never delivers WM_LBUTTONDBLCLK, which the
  // word selection needs.
  _writeU32LE(cls, 0, CS_DBLCLKS)
  _writePtrLE(cls, 8, _procPtr)
  _writeU32LE(cls, 16, 0)
  _writeU32LE(cls, 20, 0)
  _writePtrLE(cls, 24, GetModuleHandleW(void))
  _writePtrLE(cls, 32, 0)
  _writePtrLE(cls, 40, LoadCursorW(void, IDC_IBEAM))
  _writePtrLE(cls, 48, 0)
  _writePtrLE(cls, 56, 0)
  _writePtrLE(cls, 64, namePtr)
  atom = RegisterClassW(cls)
  _classRegistered = atom != 0
  return _classRegistered
end function

// Creates the terminal control with a fresh 80x24 screen.
// @param parent Handle of the parent window.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
function create(parent, x, y, width, height)
  global _states
  if not _ensureClass() then return _error(1, "cannot register the terminal window class") end if
  if width < 8 or height < 8 then return _error(2, "terminal area is too small") end if
  screen = vt.new(80, 24)
  state = Term(0, screen, 0, 8, 16, 80, 24, [], "", 0, true, false, false, 0, 0, 0, 0, false, 0, 0, 0, 0, false, false, 0, 16, "Consolas")
  raw = nativeRawValue(state)
  hwnd = CreateWindowExW(0, CLASS_NAME, "", STYLE, x, y, width, height, parent, void, void, raw)
  if hwnd == 0 then return _error(3, "CreateWindowExW failed") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  _states = _states + [state]
  _createFont(state)
  _layout(state)
  InvalidateRect(hwnd, void, true)
  return state
end function

// Changes the terminal font and reflows the grid. The PTY resize is picked up by
// the normal sizeDirty path, so a running shell learns the new geometry.
// @param state The control state.
// @param face Font face name.
// @param size Font size in points.
function setFont(state, face, size)
  if state is void then return 0 end if
  if typeof(face) != "string" or face == "" then face = "Consolas" end if
  if typeof(size) != "int" or size < 8 then size = 8 end if
  if size > 32 then size = 32 end if
  if state.font != 0 then
    DeleteObject(state.font)
    state.font = 0
  end if
  state.fontHeight = size
  state.face = face
  _createFont(state)
  _layout(state)
  InvalidateRect(state.hwnd, void, true)
  return 0
end function

// @internal
function hwnd(state)
  if state is void then return 0 end if
  return state.hwnd
end function

// Returns the control screen model.
// @param state The control state.
function screen(state)
  if state is void then return void end if
  return state.vt
end function

// Text of the row the cursor is on, trailing blanks trimmed. Sudo prompt
// detection uses this instead of raw byte tails, so escape sequences and
// partially written lines cannot confuse it.
// @param state The control state.
function promptLine(state)
  if state is void then return "" end if
  screen = state.vt
  if screen.rows <= 0 then return "" end if
  row = screen.cursorRow
  if row < 0 or row >= screen.rows then return "" end if
  return vt.line(screen, row)
end function

// Plain text of the last `maxLines` lines (scrollback first, then the live
// screen), trailing blanks trimmed and lines separated by LF. The MCP
// `console.read` tool uses this; it never exposes the input queue or anything
// outside the visible console text.
// @param state The control state.
// @param maxLines Maximum number of lines.
function visibleText(state, maxLines)
  if state is void then return "" end if
  if typeof(maxLines) != "int" or maxLines <= 0 then maxLines = 200 end if
  if maxLines > 2000 then maxLines = 2000 end if
  screen = state.vt
  total = vt.historyCount(screen) + screen.rows
  first = total - maxLines
  if first < 0 then first = 0 end if
  lines = []
  line = first
  while line < total
    row = bytes(0)
    col = 0
    while col < screen.cols
      cell = _absCell(screen, line, col)
      if cell.cp > 32 then
        row = row + bytes(vt.glyphText(cell.cp))
      else if cell.cp != vt.WIDE_TAIL then
        row = row + bytes(1, 32)
      end if
      col = col + 1
    end while
    trim = len(row)
    while trim > 0 and row[trim - 1] == 32
      trim = trim - 1
    end while
    if trim < len(row) then
      short = bytes(0)
      i = 0
      while i < trim
        short = short + bytes(1, row[i])
        i = i + 1
      end while
      row = short
    end if
    lines = lines + [b.decodeUtf8(row)]
    line = line + 1
  end while
  // The live screen is usually taller than the text; drop the blank tail so a
  // console read ends at the prompt instead of dozens of empty lines.
  count = len(lines)
  while count > 0 and len(lines[count - 1]) == 0
    count = count - 1
  end while
  text = ""
  i = 0
  while i < count
    if i > 0 then text = text + "\n" end if
    text = text + lines[i]
    i = i + 1
  end while
  return text
end function

// Feeds channel output into the terminal and schedules a repaint.
// @param state The control state.
// @param data The byte payload.
function write(state, data)
  if state is void then return 0 end if
  before = vt.historyCount(state.vt)
  scrolled = state.vt.rowsScrolled
  wasAlt = state.vt.altActive
  vt.feed(state.vt, data)
  history = vt.historyCount(state.vt)
  moved = state.vt.rowsScrolled - scrolled
  if wasAlt != state.vt.altActive then
    state.scrollOffset = 0
    state.selActive = false
  else
    if state.scrollOffset > 0 then
      state.scrollOffset = state.scrollOffset + moved
      if state.scrollOffset > history then state.scrollOffset = history end if
    end if
    dropped = before + moved - history
    if state.selActive and dropped > 0 then
      state.selAnchorLine = state.selAnchorLine - dropped
      state.selLine = state.selLine - dropped
      if state.selAnchorLine < 0 or state.selLine < 0 then state.selActive = false end if
    end if
  end if
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Returns everything the user typed since the last call and clears the queue.
// @param state The control state.
function takeInput(state)
  if state is void then return bytes(0) end if
  if len(state.input) == 0 then return bytes(0) end if
  result = bytes(0)
  i = 0
  while i < len(state.input)
    result = result + state.input[i]
    i = i + 1
  end while
  state.input = []
  return result
end function

// Reports and clears a pending size change.
// @param state The control state.
function takeSizeDirty(state)
  if state is void then return false end if
  was = state.sizeDirty
  state.sizeDirty = false
  return was
end function

// Brings the owning window to the front and focuses the terminal.
// @param state The control state.
function focus(state)
  if state is void then return 0 end if
  // SetFocus only takes effect when the top-level window is the active one.
  // After a modal dialog closes, or when the window was raised from the
  // background, the keystrokes would otherwise go to another application and
  // the console would look dead.
  root = GetAncestor(state.hwnd, 2)
  if root != 0 then SetForegroundWindow(root) end if
  SetFocus(state.hwnd)
  return 0
end function

// Moves and resizes the terminal.
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
function move(state, x, y, width, height)
  if state is void then return 0 end if
  MoveWindow(state.hwnd, x, y, width, height, true)
  return 0
end function

// @internal
function setTitle(state, title)
  if state is void then return 0 end if
  state.title = title
  return 0
end function

// Destroys the terminal window and releases its GDI resources.
// @param state The control state.
function destroy(state)
  if state is void then return 0 end if
  if state.memBmp != 0 then
    DeleteObject(state.memBmp)
    state.memBmp = 0
  end if
  if state.memDC != 0 then
    DeleteDC(state.memDC)
    state.memDC = 0
  end if
  if state.font != 0 then
    DeleteObject(state.font)
    state.font = 0
  end if
  if state.hwnd != 0 then
    DestroyWindow(state.hwnd)
    state.hwnd = 0
  end if
  return 0
end function

// Shows or hides the terminal.
// @param state The control state.
// @param visible True to show, false to hide.
function show(state, visible)
  if state is void then return 0 end if
  if state.hwnd == 0 then return 0 end if
  if visible then
    ShowWindow(state.hwnd, SW_SHOW)
    InvalidateRect(state.hwnd, void, true)
  else
    ShowWindow(state.hwnd, SW_HIDE)
  end if
  return 0
end function

#else

struct Term
  // Native terminal window handle; unused on non-Windows builds.
  hwnd
end struct

function create(parent, x, y, width, height)
  return error(ERR, "ui.terminal: only Windows is supported")
end function

function setFont(state, face, size)
  return 0
end function

#endif
