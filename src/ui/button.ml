/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Flat, themed push button drawn with GDI. MiniGui's native buttons keep the
// classic Win32 look and cannot be colored, so the shell uses this control for
// its own actions. The application polls `takeClick` in its event loop.
package ui.button

#if TARGET_OS == "windows"

import std.bytes as b

// @internal
const ERR = 480
// @internal
const CLASS_NAME = "MiniSecureButton"
// @internal
const GWLP_USERDATA = -21
// @internal
const WM_PAINT = 15
// @internal
const WM_ERASEBKGND = 20
// @internal
const WM_LBUTTONDOWN = 513
// @internal
const WM_LBUTTONUP = 514
// @internal
const WM_MOUSEMOVE = 512
// @internal
const WM_MOUSELEAVE = 675
// @internal
const WM_CAPTURECHANGED = 533
// @internal
const TME_LEAVE = 2
// @internal
const WS_CLIPSIBLINGS = 0x04000000
// @internal
const SW_HIDE = 0
// @internal
const SW_SHOW = 5
// @internal
const STYLE = 0x40000000 | 0x10000000 | WS_CLIPSIBLINGS // WS_CHILD | WS_VISIBLE
// @internal
const DT_CENTER = 1
// @internal
const DT_VCENTER = 4
// @internal
const DT_SINGLELINE = 32
// @internal
const DT_NOPREFIX = 2048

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
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
// @internal
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
// @internal
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function SetCapture(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseCapture() from "user32.dll" returns bool
// @internal
extern function TrackMouseEvent(tme as bytes) from "user32.dll" returns bool
// @internal
extern function BeginPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns ptr
// @internal
extern function EndPaint(hwnd as ptr, paint as bytes) from "user32.dll" returns bool
// @internal
extern function GetDC(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseDC(hwnd as ptr, hdc as ptr) from "user32.dll" returns int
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
extern function FillRect(hdc as ptr, rect as bytes, brush as ptr) from "user32.dll" returns int
// @internal
extern function DrawTextW(hdc as ptr, text as wstr, count as int, rect as bytes, format as u32) from "user32.dll" returns int

// State of one owner-drawn button.
struct Btn
  // Handle of the button child window; 0 before creation or after destroy.
  hwnd,
  // Caption text drawn centered inside the button.
  text,
  // Visual style name: "primary", "danger" or "normal".
  kind,
  // True while the button accepts clicks and tracks the mouse.
  enabled,
  // True while the mouse pointer is inside the client area.
  hover,
  // True while the left mouse button is held on the button.
  pressed,
  // One-shot click flag set on release, cleared by takeClick.
  clicked,
  // GDI font handle used for the caption; 0 once released.
  font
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

// State of every live button, in creation order.
_states = []
// True once the button window class is registered.
_classRegistered = false
// UTF-16 buffer that holds the button class name.
_classNameBytes = bytes(0)
// Address of the shared button window procedure.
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
function _inside(state, lParam)
  x = lParam & 65535
  y = (lParam >> 16) & 65535
  if x >= 2147483648 then x = x - 4294967296 end if
  if y >= 2147483648 then y = y - 4294967296 end if
  rect = bytes(16, 0)
  if not GetClientRect(state.hwnd, rect) then return false end if
  return x >= 0 and y >= 0 and x < _readI32LE(rect, 8) and y < _readI32LE(rect, 12)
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
function _paint(state)
  paint = bytes(72, 0)
  hdc = BeginPaint(state.hwnd, paint)
  if hdc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetClientRect(state.hwnd, rect)
  width = _readI32LE(rect, 8)
  height = _readI32LE(rect, 12)

  bg = _rgb(31, 35, 43)
  border = _rgb(51, 58, 70)
  fg = _rgb(213, 218, 228)
  if state.kind == "primary" then
    bg = _rgb(47, 111, 228)
    border = _rgb(62, 127, 240)
    fg = _rgb(255, 255, 255)
  else if state.kind == "danger" then
    fg = _rgb(255, 139, 129)
  end if
  if state.pressed and state.enabled then
    if state.kind == "primary" then
      bg = _rgb(36, 89, 189)
    else
      bg = _rgb(47, 55, 70)
    end if
  else if state.hover and state.enabled then
    if state.kind == "primary" then
      bg = _rgb(61, 124, 240)
    else
      bg = _rgb(38, 44, 55)
    end if
  end if
  if not state.enabled then
    bg = _rgb(27, 31, 38)
    border = _rgb(38, 44, 54)
    fg = _rgb(92, 100, 114)
  end if

  brush = CreateSolidBrush(bg)
  pen = CreatePen(0, 1, border)
  // The rounded corners leave part of the client rect untouched; without this
  // pre-fill they keep whatever was on screen (white flecks). The buttons always
  // sit on the page background.
  page = CreateSolidBrush(_rgb(20, 23, 28))
  fullRect = bytes(16, 0)
  _writeU32LE(fullRect, 8, width)
  _writeU32LE(fullRect, 12, height)
  FillRect(hdc, fullRect, page)
  DeleteObject(page)
  oldBrush = SelectObject(hdc, brush)
  oldPen = SelectObject(hdc, pen)
  RoundRect(hdc, 0, 0, width, height, 10, 10)
  SelectObject(hdc, oldBrush)
  SelectObject(hdc, oldPen)
  DeleteObject(brush)
  DeleteObject(pen)

  if state.font != 0 then
    oldFont = SelectObject(hdc, state.font)
    SetBkMode(hdc, 1)
    SetTextColor(hdc, fg)
    textRect = bytes(16, 0)
    _writeU32LE(textRect, 0, 0)
    _writeU32LE(textRect, 4, 0)
    _writeU32LE(textRect, 8, width)
    _writeU32LE(textRect, 12, height)
    DrawTextW(hdc, state.text, -1, textRect, DT_CENTER | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX)
    SelectObject(hdc, oldFont)
  end if

  EndPaint(state.hwnd, paint)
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
  if msg == WM_MOUSEMOVE then
    if state.enabled and not state.hover then
      state.hover = true
      _trackLeave(state)
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_MOUSELEAVE then
    if state.hover then
      state.hover = false
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_LBUTTONDOWN then
    if state.enabled then
      state.pressed = true
      SetCapture(hwnd)
      InvalidateRect(hwnd, void, false)
    end if
    return 0
  end if
  if msg == WM_LBUTTONUP then
    wasPressed = state.pressed
    state.pressed = false
    ReleaseCapture()
    if wasPressed and state.enabled and _inside(state, lParam) then state.clicked = true end if
    InvalidateRect(hwnd, void, false)
    return 0
  end if
  if msg == WM_CAPTURECHANGED then
    if state.pressed then
      state.pressed = false
      InvalidateRect(hwnd, void, false)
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

// Creates a flat owner-drawn button as a child window.
// @param parent Handle of the parent window.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
// @param text The text to display or inspect.
// @param kind The control, status or event kind.
function create(parent, x, y, width, height, text, kind)
  global _states
  if not _ensureClass() then return error(ERR, "ui.button: cannot register the window class") end if
  state = Btn(0, text, kind, true, false, false, false, 0)
  raw = nativeRawValue(state)
  hwnd = CreateWindowExW(0, CLASS_NAME, text, STYLE, x, y, width, height, parent, void, void, raw)
  if hwnd == 0 then return error(ERR, "ui.button: CreateWindowExW failed") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  state.font = CreateFontW(0 - 15, 0, 0, 0, 500, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  // The first WM_PAINT is posted while the window is still being created, so it
  // can be dropped; ask for one more paint once the state and font exist.
  InvalidateRect(hwnd, void, true)
  _states = _states + [state]
  return state
end function

// Replaces the button caption and repaints the button.
// @param state The control state.
// @param text The text to display or inspect.
function setText(state, text)
  if state is void then return 0 end if
  state.text = text
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// @internal
function setEnabled(state, enabled)
  if state is void then return 0 end if
  if state.enabled == enabled then return 0 end if
  state.enabled = enabled
  if not enabled then
    state.hover = false
    state.pressed = false
  end if
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// @internal
function isEnabled(state)
  if state is void then return false end if
  return state.enabled
end function

// Returns true once after the user clicked the button and clears the flag.
// @param state The control state.
function takeClick(state)
  if state is void then return false end if
  if not state.clicked then return false end if
  state.clicked = false
  return true
end function

// Moves and resizes the button.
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

// Shows or hides the button.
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
function hwnd(state)
  if state is void then return 0 end if
  return state.hwnd
end function

// Destroys the button window and releases its font.
// @param state The control state.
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

#else

struct Btn
  // Unused handle slot; the non-Windows build never creates a window.
  hwnd
end struct

function create(parent, x, y, width, height, text, kind)
  return error(ERR, "ui.button: only Windows is supported")
end function

function setText(state, text)
  return 0
end function

function setEnabled(state, enabled)
  return 0
end function

function isEnabled(state)
  return false
end function

function takeClick(state)
  return false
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
