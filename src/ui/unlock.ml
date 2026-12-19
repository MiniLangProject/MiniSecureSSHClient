// Dark modal master-password window. It is shown after the shell has been
// painted, so the application never appears as a bare light system dialog. The
// window frame, title, hint and error line are painted here; the password
// fields are native EDIT controls (masked, dark through WM_CTLCOLOREDIT) so
// caret, selection and IME behaviour stay correct.
package ui.unlock

#if TARGET_OS == "windows"

import MiniGuiLib.minigui as MiniGui
import std.bytes as b
import std.time as time
import ui.button as button

const CLASS_NAME = "MiniSecureUnlock"
const ERR = 32001

const WM_PAINT = 15
const WM_ERASEBKGND = 20
const WM_CLOSE = 16
const WM_KEYDOWN = 256
const WM_CHAR = 258
const WM_CTLCOLOREDIT = 0x0133
const WM_GETTEXT = 0x000D
const WM_SETFONT = 0x0030
const WM_SETFOCUS = 0x0007
const EM_SETPASSWORDCHAR = 0x00CC
const EM_SETSEL = 0x00B1

const WS_POPUP = 0x80000000
const WS_VISIBLE = 0x10000000
const WS_CLIPSIBLINGS = 0x04000000
const WS_CHILD = 0x40000000
const WS_TABSTOP = 0x00010000
const ES_AUTOHSCROLL = 0x80
const ES_PASSWORD = 0x20
const SW_SHOW = 5

const GWLP_WNDPROC = -4
const GWLP_USERDATA = -21

const VK_TAB = 9
const VK_RETURN = 13
const VK_ESCAPE = 27

const DT_LEFT = 0
const DT_VCENTER = 4
const DT_SINGLELINE = 32
const DT_NOPREFIX = 2048

const PANEL_W = 520
const PANEL_H = 276
const PAD = 24

extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" returns ptr
extern function RegisterClassW(wndClass as bytes) from "user32.dll" returns u32
extern function GetModuleHandleW(moduleName as ptr) from "kernel32.dll" returns ptr
extern function DefWindowProcW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
extern function CallWindowProcW(prev as ptr, hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
extern function SetWindowLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr
extern function GetWindowLongPtrW(hwnd as ptr, index as int) from "user32.dll" returns ptr
extern function GetParent(hwnd as ptr) from "user32.dll" returns ptr
extern function EnableWindow(hwnd as ptr, enable as bool) from "user32.dll" returns bool
extern function GetWindowRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
extern function GetClientRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
extern function SetForegroundWindow(hwnd as ptr) from "user32.dll" returns bool
extern function SetFocus(hwnd as ptr) from "user32.dll" returns ptr
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
extern function IsWindowVisible(hwnd as ptr) from "user32.dll" returns bool
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
extern function SendMessageTextW(hwnd as ptr, msg as u32, wParam as int, lParam as bytes) from "user32.dll" symbol "SendMessageW" returns int
extern function SendMessageFontW(hwnd as ptr, msg as u32, font as ptr, redraw as int) from "user32.dll" symbol "SendMessageW" returns int
extern function SendMessageCharW(hwnd as ptr, msg as u32, wParam as int, lParam as int) from "user32.dll" symbol "SendMessageW" returns int
extern function BeginPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns ptr
extern function EndPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns bool
extern function CreateFontW(height as int, width as int, escapement as int, orientation as int, weight as int, italic as int, underline as int, strikeOut as int, charSet as int, outPrecision as int, clipPrecision as int, quality as int, pitchAndFamily as int, face as wstr) from "gdi32.dll" returns ptr
extern function CreateSolidBrush(color as u32) from "gdi32.dll" returns ptr
extern function CreatePen(style as int, width as int, color as u32) from "gdi32.dll" returns ptr
extern function SelectObject(hdc as ptr, object as ptr) from "gdi32.dll" returns ptr
extern function DeleteObject(object as ptr) from "gdi32.dll" returns bool
extern function SetTextColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
extern function SetBkColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
extern function SetBkMode(hdc as ptr, mode as int) from "gdi32.dll" returns int
extern function RoundRect(hdc as ptr, left as int, top as int, right as int, bottom as int, width as int, height as int) from "gdi32.dll" returns bool
extern function Rectangle(hdc as ptr, left as int, top as int, right as int, bottom as int) from "gdi32.dll" returns bool
extern function DrawTextTextW(hdc as ptr, text as wstr, count as int, rect as bytes, format as u32) from "user32.dll" symbol "DrawTextW" returns int

struct Unlock
  hwnd,
  title,
  hint,
  errorText,
  okText,
  createMode,
  edit,
  repeatEdit,
  ok,
  cancel,
  done,
  confirmed,
  oldEditProc,
  oldRepeatProc,
  editBrush,
  fontTitle,
  fontHint,
  fontLabel,
  fontEdit,
  fontError
end struct

function _rgb(r, g, bl)
  return (bl << 16) | (g << 8) | r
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

function _readI32LE(buf, off)
  value = b.readU32LE(buf, off)
  if value >= 2147483648 then value = value - 4294967296 end if
  return value
end function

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

_classRegistered = false
_classNameBytes = bytes(0)
_procPtr = 0
_editProcPtr = 0

function _stateOf(hwnd)
  raw = GetWindowLongPtrW(hwnd, GWLP_USERDATA)
  if raw == 0 then return void end if
  state = nativeValueFromRaw(raw)
  if typeof(state) != "struct" then return void end if
  return state
end function

function _fill(hdc, left, top, width, height, color)
  brush = CreateSolidBrush(color)
  old = SelectObject(hdc, brush)
  Rectangle(hdc, left, top, left + width, top + height)
  SelectObject(hdc, old)
  DeleteObject(brush)
  return 0
end function

function _text(hdc, left, top, width, height, text, color, align)
  SetBkMode(hdc, 1)
  SetTextColor(hdc, color)
  rect = bytes(16, 0)
  _writeU32LE(rect, 0, left)
  _writeU32LE(rect, 4, top)
  _writeU32LE(rect, 8, left + width)
  _writeU32LE(rect, 12, top + height)
  DrawTextTextW(hdc, text, -1, rect, align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX)
  return 0
end function

function _paint(state)
  paint = bytes(72, 0)
  hdc = BeginPaint(state.hwnd, paint)
  if hdc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  width = _readI32LE(rect, 8)
  height = _readI32LE(rect, 12)

  _fill(hdc, 0, 0, width, height, _rgb(23, 27, 33))
  brush = CreateSolidBrush(_rgb(23, 27, 33))
  pen = CreatePen(0, 1, _rgb(51, 58, 70))
  oldBrush = SelectObject(hdc, brush)
  oldPen = SelectObject(hdc, pen)
  RoundRect(hdc, 0, 0, width, height, 12, 12)
  SelectObject(hdc, oldBrush)
  SelectObject(hdc, oldPen)
  DeleteObject(brush)
  DeleteObject(pen)

  if state.fontTitle != 0 then
    old = SelectObject(hdc, state.fontTitle)
    _text(hdc, PAD, 20, width - 2 * PAD, 30, state.title, _rgb(238, 241, 247), DT_LEFT)
    SelectObject(hdc, old)
  end if
  if state.fontHint != 0 then
    old = SelectObject(hdc, state.fontHint)
    _text(hdc, PAD, 54, width - 2 * PAD, 22, state.hint, _rgb(152, 161, 176), DT_LEFT)
    SelectObject(hdc, old)
  end if
  if state.createMode and state.fontLabel != 0 then
    old = SelectObject(hdc, state.fontLabel)
    _text(hdc, PAD, 126, width - 2 * PAD, 20, "Passwort wiederholen", _rgb(152, 161, 176), DT_LEFT)
    SelectObject(hdc, old)
  end if
  if len(state.errorText) > 0 and state.fontError != 0 then
    old = SelectObject(hdc, state.fontError)
    _text(hdc, PAD, 188, width - 2 * PAD, 28, state.errorText, _rgb(255, 139, 129), DT_LEFT)
    SelectObject(hdc, old)
  end if
  EndPaint(state.hwnd, paint)
  return 0
end function

// Enter confirms, Esc cancels, Tab moves between the two password fields.
function _editProc(hwnd, msg, wParam, lParam)
  parent = GetParent(hwnd)
  state = _stateOf(parent)
  if state is void then return 0 end if
  if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
      state.confirmed = true
      state.done = true
      return 0
    end if
    if wParam == VK_ESCAPE then
      state.done = true
      return 0
    end if
    if wParam == VK_TAB and state.repeatEdit != 0 and IsWindowVisible(state.repeatEdit) then
      if hwnd == state.edit then
        SetFocus(state.repeatEdit)
      else
        SetFocus(state.edit)
      end if
      return 0
    end if
  end if
  if msg == WM_CHAR and (wParam == VK_RETURN or wParam == VK_ESCAPE or wParam == VK_TAB) then
    return 0
  end if
  return CallWindowProcW(state.oldEditProc, hwnd, msg, wParam, lParam)
end function

function _wndProc(hwnd, msg, wParam, lParam)
  state = _stateOf(hwnd)
  if state is void then return DefWindowProcW(hwnd, msg, wParam, lParam) end if
  if msg == WM_ERASEBKGND then return 1 end if
  if msg == WM_PAINT then
    _paint(state)
    return 0
  end if
  if msg == WM_CTLCOLOREDIT then
    SetTextColor(wParam, _rgb(238, 241, 247))
    SetBkColor(wParam, _rgb(15, 18, 23))
    return state.editBrush
  end if
  if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
      state.confirmed = true
      state.done = true
      return 0
    end if
    if wParam == VK_ESCAPE then
      state.done = true
      return 0
    end if
  end if
  if msg == WM_CLOSE then
    state.done = true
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
  _writePtrLE(cls, 40, 0)
  _writePtrLE(cls, 48, 0)
  _writePtrLE(cls, 56, 0)
  _writePtrLE(cls, 64, namePtr)
  atom = RegisterClassW(cls)
  _classRegistered = atom != 0
  return _classRegistered
end function

function _center(owner, width, height)
  coords = bytes(16, 0)
  x = 200
  y = 200
  if GetWindowRect(owner, coords) then
    left = _readI32LE(coords, 0)
    top = _readI32LE(coords, 4)
    right = _readI32LE(coords, 8)
    bottom = _readI32LE(coords, 12)
    x = left + ((right - left) - width) div 2
    y = top + ((bottom - top) - height) div 2
  end if
  return [x, y]
end function

function _readEdit(hwnd)
  if hwnd == 0 then return "" end if
  capacity = 1024
  buffer = bytes((capacity + 1) * 2, 0)
  length = SendMessageTextW(hwnd, WM_GETTEXT, capacity, buffer)
  if length <= 0 then return "" end if
  return b.decodeUtf16Z(buffer)
end function

function _dispose(state)
  if state is void then return 0 end if
  button.destroy(state.ok)
  button.destroy(state.cancel)
  state.ok = void
  state.cancel = void
  if state.editBrush != 0 then DeleteObject(state.editBrush) end if
  if state.fontTitle != 0 then DeleteObject(state.fontTitle) end if
  if state.fontHint != 0 then DeleteObject(state.fontHint) end if
  if state.fontLabel != 0 then DeleteObject(state.fontLabel) end if
  if state.fontEdit != 0 then DeleteObject(state.fontEdit) end if
  if state.fontError != 0 then DeleteObject(state.fontError) end if
  state.editBrush = 0
  state.fontTitle = 0
  state.fontHint = 0
  state.fontLabel = 0
  state.fontEdit = 0
  state.fontError = 0
  if state.hwnd != 0 and IsWindow(state.hwnd) then DestroyWindow(state.hwnd) end if
  state.hwnd = 0
  state.edit = 0
  state.repeatEdit = 0
  return 0
end function

function _create(owner, createMode, title, hint, errorText, okText)
  global _editProcPtr
  if not _ensureClass() then return error(ERR, "ui.unlock: cannot register the window class") end if
  if _editProcPtr == 0 then _editProcPtr = nativeCallback(_editProc, "wndproc") end if
  if _editProcPtr == 0 then return error(ERR, "ui.unlock: cannot register the edit hook") end if
  at = _center(owner, PANEL_W, PANEL_H)
  state = Unlock(0, title, hint, errorText, okText, createMode, 0, 0, void, void, false, false, 0, 0, 0, 0, 0, 0, 0, 0)
  raw = nativeRawValue(state)
  style = WS_POPUP | WS_CLIPSIBLINGS
  hwnd = CreateWindowExW(0, CLASS_NAME, "", style, at[0], at[1], PANEL_W, PANEL_H, owner, void, void, raw)
  if hwnd == 0 then return error(ERR, "ui.unlock: CreateWindowExW failed") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  state.fontTitle = CreateFontW(0 - 20, 0, 0, 0, 600, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontHint = CreateFontW(0 - 14, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontLabel = CreateFontW(0 - 13, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontEdit = CreateFontW(0 - 16, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontError = CreateFontW(0 - 13, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.editBrush = CreateSolidBrush(_rgb(15, 18, 23))
  fieldStyle = WS_CHILD | WS_VISIBLE | WS_TABSTOP | ES_AUTOHSCROLL | ES_PASSWORD
  state.edit = CreateWindowExW(0, "EDIT", "", fieldStyle, PAD, 84, PANEL_W - 2 * PAD, 32, hwnd, void, void, 0)
  if createMode then
    state.repeatEdit = CreateWindowExW(0, "EDIT", "", fieldStyle, PAD, 150, PANEL_W - 2 * PAD, 32, hwnd, void, void, 0)
  end if
  if state.edit != 0 then
    if state.fontEdit != 0 then SendMessageFontW(state.edit, WM_SETFONT, state.fontEdit, 1) end if
    SendMessageCharW(state.edit, EM_SETPASSWORDCHAR, 42, 0)
    state.oldEditProc = SetWindowLongPtrW(state.edit, GWLP_WNDPROC, _editProcPtr)
  end if
  if state.repeatEdit != 0 then
    if state.fontEdit != 0 then SendMessageFontW(state.repeatEdit, WM_SETFONT, state.fontEdit, 1) end if
    SendMessageCharW(state.repeatEdit, EM_SETPASSWORDCHAR, 42, 0)
    state.oldRepeatProc = SetWindowLongPtrW(state.repeatEdit, GWLP_WNDPROC, _editProcPtr)
  end if
  okWidth = 150
  cancelWidth = 120
  okX = PANEL_W - PAD - cancelWidth - 12 - okWidth
  state.ok = button.create(hwnd, okX, 222, okWidth, 36, okText, "primary")
  state.cancel = button.create(hwnd, PANEL_W - PAD - cancelWidth, 222, cancelWidth, 36, "Beenden", "normal")
  InvalidateRect(hwnd, void, true)
  return state
end function

// Shows the dark unlock window modally and returns [confirmed, first, second].
function ask(app, owner, createMode, title, hint, errorText, okText)
  state = _create(owner, createMode, title, hint, errorText, okText)
  if typeof(state) == "error" then return [false, "", ""] end if
  EnableWindow(owner, false)
  ShowWindow(state.hwnd, SW_SHOW)
  SetForegroundWindow(state.hwnd)
  SetFocus(state.edit)
  while IsWindow(state.hwnd) and not state.done
    keep = true
    while keep
      keep = MiniGui.Application.pump(app, false)
      if state.done then keep = false end if
    end while
    if button.takeClick(state.ok) then
      state.confirmed = true
      state.done = true
    end if
    if button.takeClick(state.cancel) then state.done = true end if
    if not state.done then time.sleep(10) end if
  end while
  first = ""
  second = ""
  if state.confirmed then
    first = _readEdit(state.edit)
    second = _readEdit(state.repeatEdit)
  end if
  EnableWindow(owner, true)
  _dispose(state)
  if owner != 0 then SetForegroundWindow(owner) end if
  return [state.confirmed, first, second]
end function

#else

function ask(app, owner, createMode, title, hint, errorText, okText)
  return [false, "", ""]
end function

#endif
