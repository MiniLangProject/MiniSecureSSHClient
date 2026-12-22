/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Dark modal form in the shell's palette. Fields are native EDIT/COMBOBOX/
// LISTBOX windows (caret, selection, IME and keyboard stay native) but the
// frame, labels and buttons are painted here, and every field gets the dark
// background through WM_CTLCOLOR*. The window is a borderless popup centered
// over its owner, exactly like ui.unlock and ui.prompt, so no light system
// dialog frame breaks the application's look.
package ui.form

#if TARGET_OS == "windows"

import MiniGuiLib.minigui as MiniGui
import std.bytes as b
import std.string as str
import std.time as time
import ui.button as button
import i18n

// @internal
const ERR = 33001
// @internal
const CLASS_NAME = "MiniSecureForm"

// @internal
const WM_PAINT = 15
// @internal
const WM_NCPAINT = 0x0085
// @internal
const WM_ERASEBKGND = 20
// @internal
const WM_CLOSE = 16
// @internal
const WM_KEYDOWN = 256
// @internal
const WM_CHAR = 258
// @internal
const WM_CTLCOLOREDIT = 0x0133
// @internal
const WM_CTLCOLORLISTBOX = 0x0134
// @internal
const WM_CTLCOLORBTN = 0x0135
// @internal
const WM_CTLCOLORSTATIC = 0x0138
// @internal
const WM_GETTEXT = 0x000D
// @internal
const WM_SETTEXT = 0x000C
// @internal
const WM_SETFONT = 0x0030
// @internal
const EM_SETPASSWORDCHAR = 0x00CC
// @internal
const EM_SETSEL = 0x00B1
// @internal
const CB_ADDSTRING = 0x0143
// @internal
const CB_RESETCONTENT = 0x014B
// @internal
const CB_SETCURSEL = 0x014E
// @internal
const CB_GETCURSEL = 0x0147
// @internal
const CB_GETDROPPEDSTATE = 0x0157
// @internal
const CB_GETLBTEXT = 0x0148
// @internal
const CB_SETITEMHEIGHT = 0x0153
// @internal
const WM_DRAWITEM = 0x002B
// @internal
const CB_GETITEMHEIGHT = 0x0154
// @internal
const CB_GETCOMBOBOXINFO = 0x0164
// @internal
const LB_ADDSTRING = 0x0180
// @internal
const LB_RESETCONTENT = 0x0184
// @internal
const LB_SETCURSEL = 0x0186
// @internal
const LB_GETCURSEL = 0x0188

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
const WS_VSCROLL = 0x00200000
// @internal
const ES_AUTOHSCROLL = 0x80
// @internal
const ES_AUTOVSCROLL = 0x40
// @internal
const ES_MULTILINE = 0x0004
// @internal
const ES_READONLY = 0x0800
// @internal
const ES_PASSWORD = 0x20
// @internal
const CBS_DROPDOWNLIST = 0x0003
// @internal
const CBS_HASSTRINGS = 0x0200
// @internal
const CBS_OWNERDRAWFIXED = 0x0010
// @internal
const LBS_NOTIFY = 0x0001
// @internal
const LBS_NOINTEGRALHEIGHT = 0x0100
// @internal
const SW_SHOW = 5

// @internal
const GWLP_WNDPROC = -4
// @internal
const GWLP_USERDATA = -21

// @internal
const VK_TAB = 9
// @internal
const VK_RETURN = 13
// @internal
const VK_ESCAPE = 27
// @internal
const VK_SHIFT = 16

// @internal
const DT_LEFT = 0
// @internal
const DT_VCENTER = 4
// @internal
const DT_SINGLELINE = 32
// @internal
const DT_NOPREFIX = 2048
// @internal
const DT_WORDBREAK = 16

// @internal
const NULL_BRUSH = 5
// @internal
const COMBO_DROP = 320

// Palette shared with ui.chrome / ui.button / ui.unlock.
// @internal
function _rgb(r, g, bl)
  return (bl << 16) | (g << 8) | r
end function

// @internal
extern function CreateWindowExW(exStyle as int, className as wstr, windowName as wstr, style as int, x as int, y as int, width as int, height as int, parent as ptr, menu as ptr, instance as ptr, param as ptr) from "user32.dll" returns ptr
// @internal
extern function RegisterClassW(wndClass as bytes) from "user32.dll" returns u32
// @internal
extern function GetModuleHandleW(moduleName as ptr) from "kernel32.dll" returns ptr
// @internal
extern function GetLastError() from "kernel32.dll" returns u32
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
extern function GetFocus() from "user32.dll" returns ptr
// @internal
extern function GetKeyState(key as int) from "user32.dll" returns int
// @internal
extern function IsWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function ShowWindow(hwnd as ptr, command as int) from "user32.dll" returns bool
// @internal
extern function DestroyWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function InvalidateRect(hwnd as ptr, rect as ptr, erase as bool) from "user32.dll" returns bool
// @internal
extern function UpdateWindow(hwnd as ptr) from "user32.dll" returns bool
// @internal
extern function RedrawWindow(hwnd as ptr, rect as ptr, region as ptr, flags as u32) from "user32.dll" returns bool
// @internal
extern function SendMessageStrW(hwnd as ptr, msg as u32, wParam as int, lParam as wstr) from "user32.dll" symbol "SendMessageW" returns int
// @internal
extern function SendMessageBufW(hwnd as ptr, msg as u32, wParam as int, lParam as bytes) from "user32.dll" symbol "SendMessageW" returns int
// @internal
extern function SendMessageIntW(hwnd as ptr, msg as u32, wParam as int, lParam as int) from "user32.dll" symbol "SendMessageW" returns int
// @internal
extern function SendMessagePtrW(hwnd as ptr, msg as u32, wParam as int, lParam as ptr) from "user32.dll" symbol "SendMessageW" returns ptr
// @internal
extern function SetWindowTheme(hwnd as ptr, subApp as wstr, subId as wstr) from "uxtheme.dll" returns int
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
extern function GetStockObject(index as int) from "gdi32.dll" returns ptr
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
// @internal
extern function GetDC(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function GetWindowDC(hwnd as ptr) from "user32.dll" returns ptr
// @internal
extern function ReleaseDC(hwnd as ptr, hdc as ptr) from "user32.dll" returns int
// @internal
extern function MoveToEx(hdc as ptr, x as int, y as int, point as ptr) from "gdi32.dll" returns bool
// @internal
extern function LineTo(hdc as ptr, x as int, y as int) from "gdi32.dll" returns bool
// @internal
extern function RtlMoveMemory(dest as bytes, src as ptr, size as int) from "kernel32.dll" returns void

// Painted label of a form.
struct FormLabel
  // Text drawn for this label, either single line or wrapped.
  text,
  // Left edge of the label in form client pixels.
  x,
  // Top edge of the label in form client pixels.
  y,
  // Width of the label rectangle in pixels.
  width,
  // Height of the label rectangle in pixels.
  height,
  // Visual style key: body, head, note, error or message.
  kind
end struct

// Child input control of a form.
struct FormField
  // Native client window handle of the input control.
  handle,
  // Left edge of the field frame in form client pixels.
  x,
  // Top edge of the field frame in form client pixels.
  y,
  // Width of the field frame in pixels.
  width,
  // Height of the field frame in pixels.
  height,
  // Previous window procedure replaced by the field hook.
  proc,
  // Field type: text, password, multiline, combo or list.
  kind
end struct

// Button of a form with its action id.
struct FormButton
  // State of the painted button control.
  btn,
  // Action id reported when the button is clicked.
  id
end struct

// Modal form state: window, labels, fields, buttons, handler and result.
struct Form
  // Handle of the borderless popup form window.
  hwnd,
  // Title painted in the form header.
  title,
  // Optional subtitle under the title, empty to hide it.
  subtitle,
  // Form width in pixels, at least 600.
  width,
  // Form height in pixels, at least 400.
  height,
  // Painted labels in insertion order.
  labels,
  // Native input controls registered as tab stops.
  fields,
  // Painted buttons together with their action ids.
  buttons,
  // Callback invoked with (form, id) on submit or click.
  handler,
  // Keyboard action queued by the hooks: ok or cancel.
  pressed,
  // Flag that ends the modal message loop.
  done,
  // Result string that ask returns once the form closes.
  result,
  // Dark background brush for EDIT and STATIC children.
  editBrush,
  // Dark background brush for LISTBOX children and combo lists.
  listBrush,
  // GDI font of the 20 px headline.
  fontTitle,
  // GDI font of the 13 px subtitle line.
  fontSubtitle,
  // GDI font of the 13 px bold section headings.
  fontHead,
  // GDI font of the 14 px body text and fields.
  fontBody,
  // GDI font of the 12 px grey note text.
  fontNote,
  // GDI font of the 13 px red error text.
  fontError
end struct

// True once the form window class is registered.
_classRegistered = false
// UTF-16 buffer that holds the form class name.
_classNameBytes = bytes(0)
// Address of the form window procedure.
_procPtr = 0
// Address of the shared field window procedure.
_fieldProcPtr = 0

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
  DrawTextTextW(hdc, text, -1, rect, align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX)
  return 0
end function

// @internal
function _block(hdc, left, top, width, height, text, color)
  SetBkMode(hdc, 1)
  SetTextColor(hdc, color)
  rect = bytes(16, 0)
  _writeU32LE(rect, 0, left)
  _writeU32LE(rect, 4, top)
  _writeU32LE(rect, 8, left + width)
  _writeU32LE(rect, 12, top + height)
  DrawTextTextW(hdc, text, -1, rect, DT_LEFT | DT_WORDBREAK | DT_NOPREFIX)
  return 0
end function

// @internal
function _frame(hdc, x, y, width, height)
  pen = CreatePen(0, 1, _rgb(51, 58, 70))
  oldPen = SelectObject(hdc, pen)
  oldBrush = SelectObject(hdc, GetStockObject(NULL_BRUSH))
  Rectangle(hdc, x, y, x + width, y + height)
  SelectObject(hdc, oldBrush)
  SelectObject(hdc, oldPen)
  DeleteObject(pen)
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
    _text(hdc, 24, 14, width - 48, 30, state.title, _rgb(238, 241, 247), DT_LEFT)
    SelectObject(hdc, old)
  end if
  if state.fontSubtitle != 0 and len(state.subtitle) > 0 then
    old = SelectObject(hdc, state.fontSubtitle)
    _text(hdc, 24, 44, width - 48, 22, state.subtitle, _rgb(141, 149, 163), DT_LEFT)
    SelectObject(hdc, old)
  end if

  for each field in state.fields
    _frame(hdc, field.x, field.y, field.width, field.height)
  end for

  for each item in state.labels
    font = state.fontBody
    color = _rgb(213, 218, 228)
    block = false
    if item.kind == "head" then
      font = state.fontHead
      color = _rgb(238, 241, 247)
    else if item.kind == "note" then
      font = state.fontNote
      color = _rgb(141, 149, 163)
      block = true
    else if item.kind == "error" then
      font = state.fontError
      color = _rgb(255, 139, 129)
    else if item.kind == "message" then
      font = state.fontBody
      color = _rgb(238, 241, 247)
      block = true
    end if
    if font != 0 then
      old = SelectObject(hdc, font)
      if block then
        _block(hdc, item.x, item.y, item.width, item.height, item.text, color)
      else
        _text(hdc, item.x, item.y, item.width, item.height, item.text, color, DT_LEFT)
      end if
      SelectObject(hdc, old)
    end if
  end for
  EndPaint(state.hwnd, paint)
  return 0
end function

// @internal
function _oldFieldProc(state, hwnd)
  for each field in state.fields
    if field.handle == hwnd then return field.proc end if
  end for
  return 0
end function

// @internal
function _fieldKind(state, hwnd)
  for each field in state.fields
    if field.handle == hwnd then return field.kind end if
  end for
  return ""
end function

// The closed combo box keeps its native arrow button (light in the classic
// theme), so every paint is finished by covering that button with the field
// colour and a small chevron. Clicks still reach the combo and open the list.
// @internal
function _paintComboArrow(hwnd)
  hdc = GetDC(hwnd)
  if hdc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetClientRect(hwnd, rect)
  width = _readI32LE(rect, 8)
  height = _readI32LE(rect, 12)
  if width > 44 and height > 12 then
    pen = CreatePen(0, 1, _rgb(51, 58, 70))
    oldPen = SelectObject(hdc, pen)
    oldBrush = SelectObject(hdc, GetStockObject(NULL_BRUSH))
    Rectangle(hdc, 0, 0, width, height)
    SelectObject(hdc, oldBrush)
    SelectObject(hdc, oldPen)
    DeleteObject(pen)
    _fill(hdc, width - 19, 1, 17, height - 2, _rgb(15, 18, 23))
    pen = CreatePen(0, 1, _rgb(152, 161, 176))
    old = SelectObject(hdc, pen)
    cx = width - 10
    cy = height div 2
    MoveToEx(hdc, cx - 4, cy - 2, void)
    LineTo(hdc, cx, cy + 2)
    LineTo(hdc, cx + 4, cy - 2)
    SelectObject(hdc, old)
    DeleteObject(pen)
  end if
  ReleaseDC(hwnd, hdc)
  return 0
end function

// The native combo draws a black 1px non-client border; redraw it in the
// field border colour used by the rest of the form.
// @internal
function _paintComboBorder(hwnd)
  hdc = GetWindowDC(hwnd)
  if hdc == 0 then return 0 end if
  rect = bytes(16, 0)
  GetWindowRect(hwnd, rect)
  width = _readI32LE(rect, 8) - _readI32LE(rect, 0)
  height = _readI32LE(rect, 12) - _readI32LE(rect, 4)
  if width > 2 and height > 2 then
    pen = CreatePen(0, 1, _rgb(51, 58, 70))
    oldPen = SelectObject(hdc, pen)
    oldBrush = SelectObject(hdc, GetStockObject(NULL_BRUSH))
    Rectangle(hdc, 0, 0, width, height)
    SelectObject(hdc, oldBrush)
    SelectObject(hdc, oldPen)
    DeleteObject(pen)
  end if
  ReleaseDC(hwnd, hdc)
  return 0
end function

// @internal
function _focusNext(state, current, backwards)
  if len(state.fields) == 0 then return 0 end if
  count = len(state.fields)
  index = 0
  found = false
  while index < count
    if state.fields[index].handle == current then
      found = true
      break
    end if
    index = index + 1
  end while
  if not found then index = 0 end if
  if backwards then
    index = index - 1
    if index < 0 then index = count - 1 end if
  else
    index = index + 1
    if index >= count then index = 0 end if
  end if
  SetFocus(state.fields[index].handle)
  return 0
end function

// Keyboard hook on every field: Tab moves inside the form, Enter submits and
// Esc cancels. Everything else stays with the native control.
// @internal
function _fieldProc(hwnd, msg, wParam, lParam)
  state = _stateOf(GetParent(hwnd))
  if state is void then return 0 end if
  kind = _fieldKind(state, hwnd)
  if msg == WM_CTLCOLORLISTBOX then
    // The drop-down list of a combo asks its combo, not the form, for colours.
    SetTextColor(wParam, _rgb(238, 241, 247))
    SetBkColor(wParam, _rgb(15, 18, 23))
    return state.listBrush
  end if
  if msg == WM_KEYDOWN then
    dropped = false
    if kind == "combo" then
      dropped = SendMessageIntW(hwnd, CB_GETDROPPEDSTATE, 0, 0) != 0
    end if
    if not dropped then
      if wParam == VK_RETURN then
        state.pressed = "ok"
        return 0
      end if
      if wParam == VK_ESCAPE then
        state.pressed = "cancel"
        return 0
      end if
      if wParam == VK_TAB then
        backwards = (GetKeyState(VK_SHIFT) & 32768) != 0
        return _focusNext(state, hwnd, backwards)
      end if
    end if
  end if
  if msg == WM_CHAR and (wParam == VK_RETURN or wParam == VK_ESCAPE or wParam == VK_TAB) then
    return 0
  end if
  old = _oldFieldProc(state, hwnd)
  if old == 0 then return DefWindowProcW(hwnd, msg, wParam, lParam) end if
  result = CallWindowProcW(old, hwnd, msg, wParam, lParam)
  if msg == WM_PAINT and kind == "combo" then _paintComboArrow(hwnd) end if
  if msg == WM_NCPAINT and kind == "combo" then _paintComboBorder(hwnd) end if
  return result
end function

// @internal
function _readPtrLE(buf, off)
  value = buf[off] | (buf[off + 1] << 8) | (buf[off + 2] << 16) | (buf[off + 3] << 24)
  value = value | (buf[off + 4] << 32) | (buf[off + 5] << 40) | (buf[off + 6] << 48) | (buf[off + 7] << 56)
  return value
end function

// @internal
function _comboText(combo, index)
  if index < 0 then return "" end if
  capacity = 1024
  buffer = bytes((capacity + 1) * 2, 0)
  length = SendMessageBufW(combo, CB_GETLBTEXT, index, buffer)
  if length <= 0 then return "" end if
  return b.decodeUtf16Z(buffer)
end function

// Owner-draw for the combo boxes: the native list would use black text on our
// dark background, so the form paints the rows and the closed field itself.
// @internal
function _drawItem(state, item)
  data = bytes(64, 0)
  RtlMoveMemory(data, item, 64)
  combo = _readPtrLE(data, 24)
  hdc = _readPtrLE(data, 32)
  index = _readI32LE(data, 8)
  itemState = b.readU32LE(data, 16)
  left = _readI32LE(data, 40)
  top = _readI32LE(data, 44)
  right = _readI32LE(data, 48)
  bottom = _readI32LE(data, 52)
  selected = (itemState & 1) != 0
  background = _rgb(15, 18, 23)
  foreground = _rgb(238, 241, 247)
  if selected then background = _rgb(59, 130, 246) end if
  _fill(hdc, left, top, right - left + 1, bottom - top + 1, background)
  shown = index
  if shown < 0 then shown = SendMessageIntW(combo, CB_GETCURSEL, 0, 0) end if
  label = _comboText(combo, shown)
  if len(label) > 0 then
    font = state.fontBody
    old = 0
    if font != 0 then old = SelectObject(hdc, font) end if
    _text(hdc, left + 8, top, right - left - 10, bottom - top, label, foreground, DT_LEFT)
    if old != 0 then SelectObject(hdc, old) end if
  end if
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
  if msg == WM_CTLCOLOREDIT or msg == WM_CTLCOLORSTATIC or msg == WM_CTLCOLORBTN then
    SetTextColor(wParam, _rgb(238, 241, 247))
    SetBkColor(wParam, _rgb(15, 18, 23))
    return state.editBrush
  end if
  if msg == WM_CTLCOLORLISTBOX then
    SetTextColor(wParam, _rgb(238, 241, 247))
    SetBkColor(wParam, _rgb(15, 18, 23))
    return state.listBrush
  end if
  if msg == WM_DRAWITEM then
    _drawItem(state, lParam)
    return 1
  end if
  if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
      state.pressed = "ok"
      return 0
    end if
    if wParam == VK_ESCAPE then
      state.pressed = "cancel"
      return 0
    end if
  end if
  if msg == WM_CLOSE then
    state.pressed = "cancel"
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

// @internal
function _center(owner, width, height)
  coords = bytes(16, 0)
  x = 200
  y = 160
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

// Creates a dark modal form window centred over its owner.
// @param owner Handle of the owning window.
// @param title The dialog or tab title.
// @param subtitle The dialog subtitle.
// @param width Width in pixels.
// @param height Height in pixels.
function create(owner, title, subtitle, width, height)
  global _fieldProcPtr
  if not _ensureClass() then return error(ERR, "ui.form: cannot register the window class") end if
  if _fieldProcPtr == 0 then _fieldProcPtr = nativeCallback(_fieldProc, "wndproc") end if
  if _fieldProcPtr == 0 then return error(ERR, "ui.form: cannot register the field hook") end if
  if width <= 0 then width = 600 end if
  if height <= 0 then height = 400 end if
  at = _center(owner, width, height)
  state = Form(0, title, subtitle, width, height, [], [], [], void, "", false, "", 0, 0, 0, 0, 0, 0, 0, 0)
  raw = nativeRawValue(state)
  style = WS_POPUP | WS_CLIPSIBLINGS
  hwnd = CreateWindowExW(0, CLASS_NAME, title, style, at[0], at[1], width, height, owner, void, void, raw)
  if hwnd == 0 then return error(ERR, "ui.form: CreateWindowExW failed (" + GetLastError() + ")") end if
  state.hwnd = hwnd
  SetWindowLongPtrW(hwnd, GWLP_USERDATA, raw)
  state.fontTitle = CreateFontW(0 - 20, 0, 0, 0, 600, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontSubtitle = CreateFontW(0 - 13, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontHead = CreateFontW(0 - 13, 0, 0, 0, 600, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontBody = CreateFontW(0 - 14, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontNote = CreateFontW(0 - 12, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.fontError = CreateFontW(0 - 13, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Segoe UI")
  state.editBrush = CreateSolidBrush(_rgb(15, 18, 23))
  state.listBrush = CreateSolidBrush(_rgb(15, 18, 23))
  InvalidateRect(hwnd, void, true)
  return state
end function

// Returns the form window handle.
// @param state The control state.
function window(state)
  if state is void then return 0 end if
  return state.hwnd
end function

// Adds a painted label and returns its index.
// @param state The control state.
// @param text The text to display or inspect.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
// @param kind The control, status or event kind.
function label(state, text, x, y, width, height, kind)
  if state is void then return -1 end if
  state.labels = state.labels + [FormLabel(text, x, y, width, height, kind)]
  InvalidateRect(state.hwnd, void, false)
  return len(state.labels) - 1
end function

// Replaces the text of one label.
// @param state The control state.
// @param index Zero-based index.
// @param text The text to display or inspect.
function setLabel(state, index, text)
  if state is void then return 0 end if
  if index < 0 or index >= len(state.labels) then return 0 end if
  item = state.labels[index]
  item.text = text
  state.labels[index] = item
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// Changes the visual kind of one label.
// @param state The control state.
// @param index Zero-based index.
// @param kind The control, status or event kind.
function setLabelKind(state, index, kind)
  if state is void then return 0 end if
  if index < 0 or index >= len(state.labels) then return 0 end if
  item = state.labels[index]
  item.kind = kind
  state.labels[index] = item
  InvalidateRect(state.hwnd, void, false)
  return 0
end function

// @internal
function _addField(state, handle, x, y, width, height, kind)
  if handle == 0 then return 0 end if
  old = SetWindowLongPtrW(handle, GWLP_WNDPROC, _fieldProcPtr)
  state.fields = state.fields + [FormField(handle, x, y, width, height, old, kind)]
  return handle
end function

// A native multiline EDIT breaks lines only on CRLF; a plain LF collapses the
// text into one line, which would hide the structure of an AI command.
// @internal
function _crlf(text)
  if typeof(text) != "string" then return text end if
  normalized = str.replaceAll(text, "\r\n", "\n")
  return str.replaceAll(normalized, "\n", "\r\n")
end function

// Field kind: "text", "password" or "multiline" (read-only text area).
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
// @param value The value to store or encode.
// @param kind The control, status or event kind.
function edit(state, x, y, width, height, value, kind)
  if state is void then return 0 end if
  style = WS_CHILD | WS_VISIBLE | WS_TABSTOP
  if kind == "multiline" then
    style = style | ES_MULTILINE | ES_READONLY
    value = _crlf(value)
  else
    style = style | ES_AUTOHSCROLL
    if kind == "password" then style = style | ES_PASSWORD end if
  end if
  handle = CreateWindowExW(0, "EDIT", "", style, x + 1, y + 1, width - 2, height - 2, state.hwnd, void, void, 0)
  if handle == 0 then return 0 end if
  if state.fontBody != 0 then SendMessagePtrW(handle, WM_SETFONT, state.fontBody, 1) end if
  if kind == "password" then SendMessageIntW(handle, EM_SETPASSWORDCHAR, 42, 0) end if
  if len(value) > 0 then SendMessageStrW(handle, WM_SETTEXT, 0, value) end if
  _addField(state, handle, x, y, width, height, kind)
  return handle
end function

// Adds an owner-drawn drop-down combo box.
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param items The list or combo items.
// @param selected The initially selected index.
function combo(state, x, y, width, items, selected)
  if state is void then return 0 end if
  style = WS_CHILD | WS_VISIBLE | WS_TABSTOP | WS_VSCROLL | CBS_DROPDOWNLIST | CBS_HASSTRINGS | CBS_OWNERDRAWFIXED
  handle = CreateWindowExW(0, "COMBOBOX", "", style, x + 1, y + 1, width - 2, COMBO_DROP, state.hwnd, void, void, 0)
  if handle == 0 then return 0 end if
  SetWindowTheme(handle, "", "")
  if state.fontBody != 0 then SendMessagePtrW(handle, WM_SETFONT, state.fontBody, 1) end if
  SendMessageIntW(handle, CB_SETITEMHEIGHT, -1, 28)
  SendMessageIntW(handle, CB_SETITEMHEIGHT, 0, 26)
  SendMessageIntW(handle, CB_RESETCONTENT, 0, 0)
  for each item in items
    SendMessageStrW(handle, CB_ADDSTRING, 0, item)
  end for
  if selected >= 0 then SendMessageIntW(handle, CB_SETCURSEL, selected, 0) end if
  closed = SendMessageIntW(handle, CB_GETITEMHEIGHT, -1, 0)
  if closed <= 0 then closed = 26 end if
  _addField(state, handle, x, y, width, closed + 2, "combo")
  return handle
end function

// Adds a list box and registers it as a form field.
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
// @param items The list or combo items.
// @param selected The initially selected index.
function listbox(state, x, y, width, height, items, selected)
  if state is void then return 0 end if
  style = WS_CHILD | WS_VISIBLE | WS_TABSTOP | WS_VSCROLL | LBS_NOTIFY | LBS_NOINTEGRALHEIGHT
  handle = CreateWindowExW(0, "LISTBOX", "", style, x + 1, y + 1, width - 2, height - 2, state.hwnd, void, void, 0)
  if handle == 0 then return 0 end if
  SetWindowTheme(handle, "", "")
  if state.fontBody != 0 then SendMessagePtrW(handle, WM_SETFONT, state.fontBody, 1) end if
  setList(state, handle, items, selected)
  _addField(state, handle, x, y, width, height, "list")
  return handle
end function

// Replaces the items of a list box.
// @param state The control state.
// @param handle The native window or pipe handle.
// @param items The list or combo items.
// @param selected The initially selected index.
function setList(state, handle, items, selected)
  if handle == 0 then return 0 end if
  SendMessageIntW(handle, LB_RESETCONTENT, 0, 0)
  for each item in items
    SendMessageStrW(handle, LB_ADDSTRING, 0, item)
  end for
  if selected >= 0 and selected < len(items) then
    SendMessageIntW(handle, LB_SETCURSEL, selected, 0)
  end if
  InvalidateRect(handle, void, true)
  return 0
end function

// Returns the selected list index or -1.
// @param handle The native window or pipe handle.
function listIndex(handle)
  if handle == 0 then return -1 end if
  return SendMessageIntW(handle, LB_GETCURSEL, 0, 0)
end function

// Returns the selected combo index or -1.
// @param handle The native window or pipe handle.
function comboIndex(handle)
  if handle == 0 then return -1 end if
  return SendMessageIntW(handle, CB_GETCURSEL, 0, 0)
end function

// Returns the current text of an edit control.
// @param handle The native window or pipe handle.
function text(handle)
  if handle == 0 then return "" end if
  capacity = 4096
  buffer = bytes((capacity + 1) * 2, 0)
  length = SendMessageBufW(handle, WM_GETTEXT, capacity, buffer)
  if length <= 0 then return "" end if
  return b.decodeUtf16Z(buffer)
end function

// Adds a painted button with an action id and returns its state.
// @param state The control state.
// @param x Horizontal position in pixels.
// @param y Vertical position in pixels.
// @param width Width in pixels.
// @param height Height in pixels.
// @param caption Button caption.
// @param kind The control, status or event kind.
// @param id The record or request identifier.
function addButton(state, x, y, width, height, caption, kind, id)
  if state is void then return void end if
  created = try(button.create(state.hwnd, x, y, width, height, caption, kind))
  if typeof(created) == "error" then return void end if
  state.buttons = state.buttons + [FormButton(created, id)]
  return created
end function

// @internal
function _activate(state, id)
  if id == "cancel" then
    state.done = true
    state.result = "cancel"
    return 0
  end if
  if typeof(state.handler) == "function" then
    outcome = state.handler(state, id)
    if typeof(outcome) == "string" and outcome != "" then
      state.done = true
      state.result = outcome
    end if
  end if
  return 0
end function

// @internal
function _dispose(state)
  if state is void then return 0 end if
  for each item in state.buttons
    button.destroy(item.btn)
  end for
  state.buttons = []
  if state.editBrush != 0 then DeleteObject(state.editBrush) end if
  if state.listBrush != 0 then DeleteObject(state.listBrush) end if
  if state.fontTitle != 0 then DeleteObject(state.fontTitle) end if
  if state.fontSubtitle != 0 then DeleteObject(state.fontSubtitle) end if
  if state.fontHead != 0 then DeleteObject(state.fontHead) end if
  if state.fontBody != 0 then DeleteObject(state.fontBody) end if
  if state.fontNote != 0 then DeleteObject(state.fontNote) end if
  if state.fontError != 0 then DeleteObject(state.fontError) end if
  state.editBrush = 0
  state.listBrush = 0
  state.fontTitle = 0
  state.fontSubtitle = 0
  state.fontHead = 0
  state.fontBody = 0
  state.fontNote = 0
  state.fontError = 0
  if state.hwnd != 0 and IsWindow(state.hwnd) then DestroyWindow(state.hwnd) end if
  state.hwnd = 0
  state.fields = []
  state.labels = []
  return 0
end function

// Paints the freshly shown form synchronously. Child windows created while the
// popup was still hidden queue their first paint and can otherwise appear blank
// for a moment, so the whole tree is redrawn before the dialog enters its loop.
// @internal
function _repaint(state)
  // RDW_INVALIDATE | RDW_ERASE | RDW_ALLCHILDREN | RDW_UPDATENOW
  RedrawWindow(state.hwnd, void, void, 0x0185)
  UpdateWindow(state.hwnd)
  return 0
end function

// Shows the form modally. `handler(form, id)` runs when Enter is pressed or a
// button is clicked. It returns "" to keep the form open (for validation
// errors) or a result string that closes it. Cancel/Esc close with "cancel".
// @param app The GUI application object.
// @param owner Handle of the owning window.
// @param state The control state.
// @param handler Form event handler.
function ask(app, owner, state, handler, onIdle = void)
  if state is void then return "" end if
  state.handler = handler
  EnableWindow(owner, false)
  ShowWindow(state.hwnd, SW_SHOW)
  SetForegroundWindow(state.hwnd)
  // Read-only text areas are viewers, not inputs: they must not open with a
  // blinking caret inside the text. Prefer the first editable field, else the
  // form itself (Enter still confirms through the window hook).
  focus = 0
  for each item in state.fields
    if focus == 0 and item.kind != "multiline" then focus = item.handle end if
  end for
  if focus != 0 then
    SetFocus(focus)
  else
    SetFocus(state.hwnd)
  end if
  _repaint(state)
  while IsWindow(state.hwnd) and not state.done
    // Drain a bounded batch: a window that keeps repainting must not starve
    // the polled buttons below.
    drained = 0
    keep = true
    while keep and drained < 64
      keep = MiniGui.Application.pump(app, false)
      drained = drained + 1
      if state.done or state.pressed != "" then keep = false end if
    end while
    if state.pressed != "" then
      pressed = state.pressed
      state.pressed = ""
      _activate(state, pressed)
    end if
    if not state.done then
      for each item in state.buttons
        if button.takeClick(item.btn) then _activate(state, item.id) end if
      end for
    end if
    if not state.done then
      if typeof(onIdle) == "function" then onIdle(state) end if
      time.sleep(10)
    end if
  end while
  result = state.result
  EnableWindow(owner, true)
  _dispose(state)
  if owner != 0 then SetForegroundWindow(owner) end if
  return result
end function

// @internal
function _onDismiss(ui, event)
  return event
end function

// Small dark confirmation: returns true for the primary button.
// @param app The GUI application object.
// @param owner Handle of the owning window.
// @param title The dialog or tab title.
// @param message The human-readable message.
// @param okText Caption of the confirmation button.
// @param kind The control, status or event kind.
function confirm(app, owner, title, message, okText, kind)
  state = create(owner, title, "", 520, 216)
  if typeof(state) == "error" then return false end if
  label(state, message, 24, 78, 472, 64, "message")
  addButton(state, 520 - 24 - 100 - 12 - 128, 156, 128, 34, okText, kind, "ok")
  addButton(state, 520 - 24 - 100, 156, 100, 34, i18n.t("common.cancel"), "normal", "cancel")
  result = ask(app, owner, state, _onDismiss)
  return result == "ok"
end function

// Dark confirmation with a read-only detail block. Used where the exact text
// matters (an AI action about to be typed), so the user sees it verbatim before
// pressing the primary button; Enter confirms, Esc cancels.
// @param app The GUI application object.
// @param owner Handle of the owning window.
// @param title The dialog or tab title.
// @param message The human-readable message.
// @param detail The detail text.
// @param okText Caption of the confirmation button.
// @param kind The control, status or event kind.
function confirmDetail(app, owner, title, message, detail, okText, kind)
  state = create(owner, title, "", 560, 320)
  if typeof(state) == "error" then return false end if
  label(state, message, 24, 78, 512, 40, "message")
  edit(state, 24, 122, 512, 112, detail, "multiline")
  addButton(state, 560 - 24 - 100 - 12 - 128, 258, 128, 34, okText, kind, "ok")
  addButton(state, 560 - 24 - 100, 258, 100, 34, i18n.t("common.cancel"), "normal", "cancel")
  result = ask(app, owner, state, _onDismiss)
  return result == "ok"
end function

// Dark message box with a single OK button.
// @param app The GUI application object.
// @param owner Handle of the owning window.
// @param title The dialog or tab title.
// @param message The human-readable message.
function alert(app, owner, title, message)
  state = create(owner, title, "", 540, 216)
  if typeof(state) == "error" then return 0 end if
  label(state, message, 24, 78, 492, 76, "message")
  addButton(state, 540 - 24 - 110, 160, 110, 34, i18n.t("common.ok"), "primary", "ok")
  ask(app, owner, state, _onDismiss)
  return 0
end function

// Dark read-only text viewer (used for the public key).
// @param app The GUI application object.
// @param owner Handle of the owning window.
// @param title The dialog or tab title.
// @param subtitle The dialog subtitle.
// @param content The text to show.
function showText(app, owner, title, subtitle, content)
  state = create(owner, title, subtitle, 660, 400)
  if typeof(state) == "error" then return 0 end if
  edit(state, 24, 84, 612, 240, content, "multiline")
  addButton(state, 660 - 24 - 110, 344, 110, 34, i18n.t("common.close"), "normal", "cancel")
  ask(app, owner, state, _onDismiss)
  return 0
end function

#else

struct Form
  // Unused placeholder handle on non-Windows targets.
  hwnd
end struct

function create(owner, title, subtitle, width, height)
  return error(33001, "ui.form: only Windows is supported")
end function

function ask(app, owner, state, handler, onIdle = void)
  return ""
end function

#endif
