// Win32 terminal control: a child window that paints a terminal.vt screen with
// GDI and collects keyboard input as VT byte sequences. The control owns no
// network state; the application drains `takeInput` and writes it to the
// session, and feeds received bytes through `write`.
package ui.terminal

import std.bytes as b
import terminal.vt as vt

#if TARGET_OS == "windows"

const ERR = 470
const CLASS_NAME = "MiniSecureTerminal"
const GWLP_USERDATA = -21
const WM_PAINT = 15
const WM_ERASEBKGND = 20
const WM_SIZE = 5
const WM_CHAR = 258
const WM_KEYDOWN = 256
const WM_MOUSEWHEEL = 522
const WM_SETFOCUS = 7
const WM_KILLFOCUS = 8
const WM_LBUTTONDOWN = 513
const WM_GETDLGCODE = 135
const DLGC_WANTALLKEYS = 4
const DLGC_WANTARROWS = 1
const DLGC_WANTCHARS = 128
const VK_UP = 38
const VK_DOWN = 40
const VK_LEFT = 37
const VK_RIGHT = 39
const VK_HOME = 36
const VK_END = 35
const VK_PRIOR = 33
const VK_NEXT = 34
const VK_INSERT = 45
const VK_DELETE = 46
const VK_F1 = 112
const IDC_IBEAM = 32513
const WS_CLIPSIBLINGS = 0x04000000
const SW_HIDE = 0
const SW_SHOW = 5
const STYLE = 0x40000000 | 0x10000000 | WS_CLIPSIBLINGS // WS_CHILD | WS_VISIBLE

extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" symbol "CreateWindowExW" returns ptr
extern function RegisterClassW(wndClass as bytes) from "user32.dll" returns u32
extern function GetModuleHandleW(moduleName as ptr) from "kernel32.dll" returns ptr
extern function LoadCursorW(instance as ptr, cursorName as ptr) from "user32.dll" returns ptr
extern function DefWindowProcW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
extern function SetWindowLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr
extern function GetWindowLongPtrW(hwnd as ptr, index as int) from "user32.dll" returns ptr
extern function GetClientRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
extern function MoveWindow(hwnd as ptr, x as int, y as int, width as int, height as int, repaint as bool) from "user32.dll" returns bool
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
extern function SetFocus(hwnd as ptr) from "user32.dll" returns ptr
extern function GetAncestor(hwnd as ptr, flags as u32) from "user32.dll" returns ptr
extern function SetForegroundWindow(hwnd as ptr) from "user32.dll" returns bool
extern function BeginPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns ptr
extern function EndPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns bool
extern function GetDC(hwnd as ptr) from "user32.dll" returns ptr
extern function ReleaseDC(hwnd as ptr, hdc as ptr) from "user32.dll" returns int
extern function CreateFontW(height as int, width as int, escapement as int, orientation as int, weight as int, italic as int, underline as int, strikeOut as int, charSet as int, outPrecision as int, clipPrecision as int, quality as int, pitchAndFamily as int, face as wstr) from "gdi32.dll" returns ptr
extern function CreateSolidBrush(color as u32) from "gdi32.dll" returns ptr
extern function SelectObject(hdc as ptr, object as ptr) from "gdi32.dll" returns ptr
extern function DeleteObject(object as ptr) from "gdi32.dll" returns bool
extern function SetTextColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
extern function SetBkColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
extern function SetBkMode(hdc as ptr, mode as int) from "gdi32.dll" returns int
extern function FillRect(hdc as ptr, rect as bytes, brush as ptr) from "user32.dll" returns int
extern function TextOutW(hdc as ptr, x as int, y as int, text as wstr, count as int) from "gdi32.dll" returns bool
extern function GetTextExtentPoint32W(hdc as ptr, text as wstr, count as int, size as bytes) from "gdi32.dll" returns bool

struct Term
  hwnd,
  vt,
  font,
  cellW,
  cellH,
  cols,
  rows,
  input,
  title,
  scrollOffset,
  sizeDirty,
  focused
end struct

function _error(code, message)
  return error(ERR + code, "ui.terminal: " + message)
end function

function _writeU32LE(buf, off, value)
  buf[off] = value & 255
  buf[off + 1] = (value >> 8) & 255
  buf[off + 2] = (value >> 16) & 255
  buf[off + 3] = (value >> 24) & 255
  return buf
end function

function _writePtrLE(buf, off, value)
  _writeU32LE(buf, off, value & 0xFFFFFFFF)
  _writeU32LE(buf, off + 4, (value >> 32) & 0xFFFFFFFF)
  return buf
end function

function _readPtrLE(buf, off)
  low = b.readU32LE(buf, off)
  high = b.readU32LE(buf, off + 4)
  return low + (high << 32)
end function

// 0x00BBGGRR
function _colorRef(r, g, bl)
  return (bl << 16) | (g << 8) | r
end function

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

function _level(n)
  if n <= 0 then return 0 end if
  if n >= 5 then return 255 end if
  return 55 + n * 40
end function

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

function _bgColor(cell)
  if cell.bg == vt.DEFAULT_BG then return _colorRef(0, 0, 0) end if
  return _indexedColor(cell.bg)
end function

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
_classRegistered = false
_classNameBytes = bytes(0)
_procPtr = 0

function _stateOf(hwnd)
  raw = GetWindowLongPtrW(hwnd, GWLP_USERDATA)
  if raw == 0 then return void end if
  state = nativeValueFromRaw(raw)
  if typeof(state) != "struct" then return void end if
  return state
end function

function _createFont(state)
  state.font = CreateFontW(0 - state.cellH, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Consolas")
  if state.font == 0 then
    state.font = CreateFontW(0 - state.cellH, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Courier New")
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

function _layout(state)
  rect = bytes(16, 0)
  if not GetClientRect(state.hwnd, rect) then return 0 end if
  width = b.readU32LE(rect, 8) - b.readU32LE(rect, 0)
  height = b.readU32LE(rect, 12) - b.readU32LE(rect, 4)
  if width <= 0 or height <= 0 then return 0 end if
  cols = width div state.cellW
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

function _appendInput(state, data)
  if typeof(data) != "bytes" or len(data) == 0 then return 0 end if
  state.input = state.input + [data]
  return 0
end function

function _appendText(state, text)
  return _appendInput(state, bytes(text))
end function

function _keySequence(state, key)
  if key == VK_UP then return _appendText(state, "\x1b[A") end if
  if key == VK_DOWN then return _appendText(state, "\x1b[B") end if
  if key == VK_RIGHT then return _appendText(state, "\x1b[C") end if
  if key == VK_LEFT then return _appendText(state, "\x1b[D") end if
  if key == VK_HOME then return _appendText(state, "\x1b[H") end if
  if key == VK_END then return _appendText(state, "\x1b[F") end if
  if key == VK_INSERT then return _appendText(state, "\x1b[2~") end if
  if key == VK_DELETE then return _appendText(state, "\x1b[3~") end if
  if key == VK_PRIOR then return _appendText(state, "\x1b[5~") end if
  if key == VK_NEXT then return _appendText(state, "\x1b[6~") end if
  if key == VK_F1 then return _appendText(state, "\x1bOP") end if
  if key == VK_F1 + 1 then return _appendText(state, "\x1bOQ") end if
  if key == VK_F1 + 2 then return _appendText(state, "\x1bOR") end if
  if key == VK_F1 + 3 then return _appendText(state, "\x1bOS") end if
  if key == VK_F1 + 4 then return _appendText(state, "\x1b[15~") end if
  if key == VK_F1 + 5 then return _appendText(state, "\x1b[17~") end if
  if key == VK_F1 + 6 then return _appendText(state, "\x1b[18~") end if
  if key == VK_F1 + 7 then return _appendText(state, "\x1b[19~") end if
  if key == VK_F1 + 8 then return _appendText(state, "\x1b[20~") end if
  if key == VK_F1 + 9 then return _appendText(state, "\x1b[21~") end if
  if key == VK_F1 + 10 then return _appendText(state, "\x1b[23~") end if
  if key == VK_F1 + 11 then return _appendText(state, "\x1b[24~") end if
  return 0
end function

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

function _paint(state)
  hdc = GetDC(state.hwnd)
  if hdc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  width = b.readU32LE(rect, 8)
  height = b.readU32LE(rect, 12)
  _fillRect(hdc, 0, 0, width, height, _colorRef(0, 0, 0))

  oldFont = 0
  if state.font != 0 then oldFont = SelectObject(hdc, state.font) end if
  SetBkMode(hdc, 1) // TRANSPARENT

  screen = state.vt
  back = state.scrollOffset  // lines scrolled up from the live view
  if back < 0 then back = 0 end if
  if back > len(screen.scrollback) then back = len(screen.scrollback) end if

  row = 0
  while row < screen.rows
    y = row * state.cellH
    // Backgrounds of non-default cells.
    col = 0
    while col < screen.cols
      cell = _cellFor(screen, back, row, col)
      bg = _bgColor(cell)
      if bg != 0 then _fillRect(hdc, col * state.cellW, y, state.cellW, state.cellH, bg) end if
      col = col + 1
    end while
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
  ReleaseDC(state.hwnd, hdc)
  return 0
end function

// Cell shown at a visible row for `back` lines scrolled up from the live
// screen. Absolute line order is: scrollback lines, then the live screen.
function _cellFor(screen, back, row, col)
  history = len(screen.scrollback)
  line = history + row - back
  if line < 0 then return vt.blankCell() end if
  if line >= history then
    live = line - history
    if live >= screen.rows then return vt.blankCell() end if
    return screen.cells[live * screen.cols + col]
  end if
  return vt.historyCell(screen, line, col)
end function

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
    return 0
  end if
  if msg == WM_KEYDOWN then
    _keySequence(state, wParam)
    if len(state.input) > 0 then InvalidateRect(hwnd, void, false) end if
    return 0
  end if
  if msg == WM_CHAR then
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
    if state.scrollOffset > len(state.vt.scrollback) then state.scrollOffset = len(state.vt.scrollback) end if
    InvalidateRect(hwnd, void, false)
    return 0
  end if
  return DefWindowProcW(hwnd, msg, wParam, lParam)
end function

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
  _writePtrLE(cls, 40, LoadCursorW(void, IDC_IBEAM))
  _writePtrLE(cls, 48, 0)
  _writePtrLE(cls, 56, 0)
  _writePtrLE(cls, 64, namePtr)
  atom = RegisterClassW(cls)
  _classRegistered = atom != 0
  return _classRegistered
end function

function create(parent, x, y, width, height)
  global _states
  if not _ensureClass() then return _error(1, "cannot register the terminal window class") end if
  if width < 8 or height < 8 then return _error(2, "terminal area is too small") end if
  screen = vt.new(80, 24)
  state = Term(0, screen, 0, 8, 16, 80, 24, [], "", 0, true, false)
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

function hwnd(state)
  if state is void then return 0 end if
  return state.hwnd
end function

function screen(state)
  if state is void then return void end if
  return state.vt
end function

// Feeds channel output into the terminal and schedules a repaint.
function write(state, data)
  if state is void then return 0 end if
  vt.feed(state.vt, data)
  state.scrollOffset = 0
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Returns everything the user typed since the last call and clears the queue.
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

function takeSizeDirty(state)
  if state is void then return false end if
  was = state.sizeDirty
  state.sizeDirty = false
  return was
end function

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

function move(state, x, y, width, height)
  if state is void then return 0 end if
  MoveWindow(state.hwnd, x, y, width, height, true)
  return 0
end function

function setTitle(state, title)
  if state is void then return 0 end if
  state.title = title
  return 0
end function

function destroy(state)
  if state is void then return 0 end if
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
  hwnd
end struct

function create(parent, x, y, width, height)
  return error(ERR, "ui.terminal: only Windows is supported")
end function

#endif
