/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Dark, modal password prompt in the shell's palette. Enter confirms and Esc
// cancels - the user does not have to aim at the button. The edit control is a
// native EDIT window (masked, dark through WM_CTLCOLOREDIT) so caret, selection
// and IME behaviour stay correct; the frame, title and label are painted here.
package ui.prompt

#if TARGET_OS == "windows"

import MiniGuiLib.minigui as MiniGui
import std.bytes as b
import std.time as time
import ui.button as button
import i18n

// @internal
const CLASS_NAME = "MiniSecurePrompt"
// @internal
const ERR = 31001

// @internal
const WM_PAINT = 15
// @internal
const WM_ERASEBKGND = 20
// @internal
const WM_CLOSE = 16
// @internal
const WM_DESTROY = 2
// @internal
const WM_KEYDOWN = 256
// @internal
const WM_CHAR = 258
// @internal
const WM_CTLCOLOREDIT = 0x0133
// @internal
const WM_GETTEXT = 0x000D
// @internal
const WM_SETFONT = 0x0030
// @internal
const EM_SETPASSWORDCHAR = 0x00CC
// @internal
const EM_SETSEL = 0x00B1

// @internal
const WS_POPUP = 0x80000000
// @internal
const WS_VISIBLE = 0x10000000
// @internal
const WS_CLIPSIBLINGS = 0x04000000
// @internal
const WS_CHILD = 0x40000000
// @internal
const WS_TABSTOP = 0x00010000
// @internal
const ES_AUTOHSCROLL = 0x80
// @internal
const ES_PASSWORD = 0x20
// @internal
const SW_SHOW = 5

// @internal
const GWLP_WNDPROC = -4
// @internal
const GWLP_USERDATA = -21

// @internal
const VK_RETURN = 13
// @internal
const VK_ESCAPE = 27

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
const PROMPT_W = 440
// @internal
const PROMPT_H = 196

// @internal
extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" returns ptr
// @internal
extern function RegisterClassW(wndClass as bytes) from "user32.dll" returns u32
// @internal
extern function GetModuleHandleW(moduleName as ptr) from "kernel32.dll" returns ptr
// @internal
extern function DefWindowProcW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
// @internal
extern function CallWindowProcW(prev as ptr, hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns ptr
// @internal
extern function SetWindowLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr
// @internal
extern function GetWindowLongPtrW(hwnd as ptr, index as int) from "user32.dll" returns ptr
// @internal
extern function GetParent(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function EnableWindow(hwnd as ptr, enable as bool) from "user32.dll" returns bool
// @internal
extern function GetWindowRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
// @internal
extern function GetClientRect(hwnd as ptr, rect as bytes) from "user32.dll" returns bool
// @internal
extern function SetForegroundWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function SetFocus(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
// @internal
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
// @internal
extern function PositionUpdate(hwnd as ptr, insertAfter as ptr, x as int, y as int, width as int, height as int, flags as u32) from "user32.dll" symbol "SetWindowPos" returns bool
// @internal
extern function SendMessageTextW(hwnd as ptr, msg as u32, wParam as int, lParam as bytes) from "user32.dll" symbol "SendMessageW" returns int
// @internal
extern function SendMessageFontW(hwnd as ptr, msg as u32, font as ptr, redraw as int) from "user32.dll" symbol "SendMessageW" returns int
// @internal
extern function SendMessageCharW(hwnd as ptr, msg as u32, wParam as int, lParam as int) from "user32.dll" symbol "SendMessageW" returns int
// @internal
extern function BeginPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns ptr
// @internal
extern function EndPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns bool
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
extern function SetBkColor(hdc as ptr, color as u32) from "gdi32.dll" returns u32
// @internal
extern function SetBkMode(hdc as ptr, mode as int) from "gdi32.dll" returns int
// @internal
extern function RoundRect(hdc as ptr, left as int, top as int, right as int, bottom as int, width as int, height as int) from "gdi32.dll" returns bool
// @internal
extern function Rectangle(hdc as ptr, left as int, top as int, right as int, bottom as int) from "gdi32.dll" returns bool
// @internal
extern function DrawTextTextW(hdc as ptr, text as wstr, count as int, rect as bytes, format as u32) from "user32.dll" symbol "DrawTextW" returns int

// State of the single-value prompt dialog.
struct Prompt
  // Native handle of the prompt window, cleared by dispose.
  hwnd,
  // Heading text of the prompt window.
  title,
  // Label describing the requested value.
  prompt,
  // Handle of the single-line EDIT control.
  edit,
  // Primary OK button state returned by button.create.
  ok,
  // Cancel button returned by button.create, void after dispose.
  cancel,
  // Set once the prompt loop should stop.
  done,
  // True when OK was pressed instead of cancel.
  confirmed,
  // Original window procedure of the EDIT control.
  oldEditProc,
  // Brush that paints the dark EDIT background.
  editBrush,
  // Font handle for the heading text.
  fontTitle,
  // Font handle for the prompt label.
  fontLabel,
  // Font handle used inside the EDIT control.
  fontEdit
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
function _writeI32LE(buf, off, value)
  if value < 0 then value = value + 4294967296 end if
  return _writeU32LE(buf, off, value)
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

// State of the open prompt dialogs, in creation order.
_states = []
// True once the prompt window class is registered.
_classRegistered = false
// UTF-16 buffer that holds the prompt class name.
_classNameBytes = bytes(0)
// Address of the prompt window procedure.
_procPtr = 0
// Address of the prompt edit-field window procedure.
_editProcPtr = 0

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
function _text(hdc, left, top, width, height, text, color, align)
  SetBkMode(hdc, 1)
  SetTextColor(hdc, color)
  rect = bytes(16, 0)
  _writeU32LE(rect, 0, left)
  _writeU32LE(rect, 4, top)
  _writeU32LE(rect, 8, left + width)
  _writeU32LE(rect, 12, top + height)
  DrawTextTextW(hdc, text, -1, rect, align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX | DT_END_ELLIPSIS)
  return 0
end function

// @internal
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
    _text(hdc, 24, 16, width - 48, 30, state.title, _rgb(238, 241, 247), DT_LEFT)
    SelectObject(hdc, old)
  end if
  if state.fontLabel != 0 then
    old = SelectObject(hdc, state.fontLabel)
    _text(hdc, 24, 52, width - 48, 22, state.prompt, _rgb(152, 161, 176), DT_LEFT)
    SelectObject(hdc, old)
  end if
  EndPaint(state.hwnd, paint)
  return 0
end function

// Keyboard on the edit: Enter confirms, Esc cancels. Every other key goes to
// the original EDIT window procedure so editing keeps working.
// @internal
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
  end if
  if msg == WM_CHAR and (wParam == VK_RETURN or wParam == VK_ESCAPE) then
    return 0
  end if
  return CallWindowProcW(state.oldEditProc, hwnd, msg, wParam, lParam)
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

// Centers a PROMPT_W x PROMPT_H window over the owner's screen rectangle.
// @internal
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

// @internal
function create(owner, title, prompt, password)
  global _states
  global _editProcPtr
  if not _ensureClass() then return error(ERR, "ui.prompt: cannot register the window class") end if
  if _editProcPtr == 0 then _editProcPtr = nativeCallback(_editProc, "wndproc") end if
  if _editProcPtr == 0 then return error(ERR, "ui.prompt: cannot register the edit hook") end if
  at = _center(owner, PROMPT_W, PROMPT_H)
  state = Prompt(0, title, prompt, 0, void, void, false, false, 0, 0, 0, 0, 0)
  raw = nativeRawValue(state)
  style = WS_POPUP | WS_CLIPSIBLINGS
  hwnd = CreateWindowExW(0, CLASS_NAME, "", style, at[0], at[1], PROMPT_W, PROMPT_H, owner, void, void, raw)
  if hwnd == 0 then return error(ERR, "ui.prompt: CreateWindowExW failed") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  state.fontTitle = CreateFontW(0 - 20, 0, 0, 0, 600, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontLabel = CreateFontW(0 - 14, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontEdit = CreateFontW(0 - 16, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.editBrush = CreateSolidBrush(_rgb(15, 18, 23))
  editStyle = WS_CHILD | WS_VISIBLE | WS_TABSTOP | ES_AUTOHSCROLL
  if password then editStyle = editStyle | ES_PASSWORD end if
  state.edit = CreateWindowExW(0, "EDIT", "", editStyle, 24, 84, PROMPT_W - 48, 32, hwnd, void, void, 0)
  if state.edit != 0 then
    if state.fontEdit != 0 then SendMessageFontW(state.edit, WM_SETFONT, state.fontEdit, 1) end if
    if password then SendMessageCharW(state.edit, EM_SETPASSWORDCHAR, 42, 0) end if
    state.oldEditProc = SetWindowLongPtrW(state.edit, GWLP_WNDPROC, _editProcPtr)
  end if
  state.ok = button.create(hwnd, 176, 136, 108, 36, i18n.t("common.ok"), "primary")
  state.cancel = button.create(hwnd, 296, 136, 120, 36, i18n.t("common.cancel"), "normal")
  InvalidateRect(hwnd, void, true)
  _states = _states + [state]
  return state
end function

// @internal
function _readEdit(state)
  if state.edit == 0 then return "" end if
  capacity = 1024
  buffer = bytes((capacity + 1) * 2, 0)
  length = SendMessageTextW(state.edit, WM_GETTEXT, capacity, buffer)
  if length <= 0 then return "" end if
  return b.decodeUtf16Z(buffer)
end function

// @internal
function _dispose(state)
  if state is void then return 0 end if
  button.destroy(state.ok)
  button.destroy(state.cancel)
  state.ok = void
  state.cancel = void
  if state.editBrush != 0 then DeleteObject(state.editBrush) end if
  if state.fontTitle != 0 then DeleteObject(state.fontTitle) end if
  if state.fontLabel != 0 then DeleteObject(state.fontLabel) end if
  if state.fontEdit != 0 then DeleteObject(state.fontEdit) end if
  state.editBrush = 0
  state.fontTitle = 0
  state.fontLabel = 0
  state.fontEdit = 0
  if state.hwnd != 0 and IsWindow(state.hwnd) then DestroyWindow(state.hwnd) end if
  state.hwnd = 0
  state.edit = 0
  return 0
end function

// Shows the modal prompt and returns the entered text ("" when cancelled).
// Enter confirms, Esc cancels; the buttons work as well.
// @param app The GUI application object.
// @param owner Handle of the owning window.
// @param title The dialog or tab title.
// @param prompt The prompt text.
// @param password The password value.
function ask(app, owner, title, prompt, password = true)
  state = create(owner, title, prompt, password)
  if typeof(state) == "error" then return "" end if
  EnableWindow(owner, false)
  ShowWindow(state.hwnd, SW_SHOW)
  SetForegroundWindow(state.hwnd)
  SetFocus(state.edit)
  SendMessageCharW(state.edit, EM_SETSEL, 0, -1)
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
  result = ""
  if state.confirmed then result = _readEdit(state) end if
  EnableWindow(owner, true)
  _dispose(state)
  if owner != 0 then SetForegroundWindow(owner) end if
  return result
end function

#else

struct Prompt
  // Native handle kept for the non-Windows stub; always unused.
  hwnd
end struct

function create(owner, title, prompt, password)
  return error(31001, "ui.prompt: only Windows is supported")
end function

function ask(app, owner, title, prompt, password = true)
  return ""
end function

#endif
