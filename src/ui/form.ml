/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.form

import MiniGuiLib.minigui as gui
import i18n
import ui.button as button

struct Form
  dialog,
  owner,
  handler,
  focus,
  secrets,
  sequence,
  context,
  pressed,
  onIdle
end struct

struct FormAction
  form,
  id
end struct

function _nextId(state)
  state.sequence = state.sequence + 1
  return "field-" + state.sequence
end function

function create(owner, title, subtitle, width, height, showHeading = true)
  app = gui.Window.application(owner)
  dialog = gui.Dialog.createCustom(app, "form", title, width, height, true, true)
  state = Form(dialog, owner, void, void, [], 0, void, "", void)
  gui.Control.setBackground(dialog.window, "#171b21")
  gui.Control.setBorder(dialog.window, "#333a46", 1)
  if showHeading then
    label(state, title, 24, 15, width - 48, 28, "title")
    if subtitle != "" then label(state, subtitle, 24, 46, width - 48, 22, "note") end if
  end if
  return state
end function

function window(state)
  return state.dialog.window
end function

function label(state, value, x, y, width, height, kind)
  control = gui.Label.create(state.dialog.app, window(state), _nextId(state), value, x, y, width, height)
  size = 14
  weight = 400
  if kind == "title" then
    size = 20
    weight = 600
  else if kind == "head" then
    size = 13
    weight = 600
  else if kind == "note" then
    size = 12
  else if kind == "error" then
    size = 13
  end if
  gui.Control.setFont(control, "Segoe UI", size, weight)
  gui.Control.setBackground(control, "#171b21")
  if kind == "message" or kind == "note" or kind == "error" then
    gui.Control.setTextWrap(control, true)
  end if
  setLabelKind(state, control, kind)
  return control
end function

function setLabel(state, control, value)
  return gui.Control.setText(control, value)
end function

function setLabelKind(state, control, kind)
  if kind == "error" then return gui.Control.setForeground(control, "#ff8b81") end if
  if kind == "ok" then return gui.Control.setForeground(control, "#8bd5a0") end if
  if kind == "note" then return gui.Control.setForeground(control, "#8d95a3") end if
  if kind == "body" then return gui.Control.setForeground(control, "#d5dae4") end if
  return gui.Control.setForeground(control, "#eef1f7")
end function

function _focusField(state, control)
  if state.focus is void then state.focus = control end if
  return control
end function

function _fieldStyle(control, fontSize)
  gui.Control.setBackground(control, "#0f1217")
  gui.Control.setForeground(control, "#d5dae4")
  gui.Control.setBorder(control, "#333a46", 1)
  gui.Control.setFont(control, "Segoe UI", fontSize, 400)
  return control
end function

function edit(state, x, y, width, height, value, kind, fontSize = 14)
  app = state.dialog.app
  parent = window(state)
  id = _nextId(state)
  if kind == "multiline" then
    control = gui.TextArea.create(app, parent, id, value, x, y, width, height)
    gui.Control.setReadOnly(control, true)
    return _fieldStyle(control, fontSize)
  end if
  control = void
  if kind == "password" then
    control = gui.PasswordBox.create(app, parent, id, value, x, y, width, height)
    state.secrets = state.secrets + [control]
  else
    control = gui.TextBox.create(app, parent, id, value, x, y, width, height)
  end if
  return _focusField(state, _fieldStyle(control, fontSize))
end function

function combo(state, x, y, width, items, selected)
  control = gui.ComboBox.create(state.dialog.app, window(state), _nextId(state), "", x, y, width, 32, items, selected, ["#0f1217", "#eef1f7", "#3b82f6", "#98a1b0"])
  return _focusField(state, _fieldStyle(control, 14))
end function

function listbox(state, x, y, width, height, items, selected)
  control = gui.ListBox.create(state.dialog.app, window(state), _nextId(state), "", x + 1, y + 1, width - 2, height - 2, items, selected, true)
  return _focusField(state, _fieldStyle(control, 14))
end function

function setList(state, control, items, selected)
  gui.Control.setItems(control, items)
  return gui.Control.setSelectedIndex(control, selected)
end function

function listIndex(control)
  return gui.Control.getSelectedIndex(control)
end function

function comboIndex(control)
  return gui.Control.getSelectedIndex(control)
end function

function text(control)
  return gui.Control.getText(control)
end function

function _onAction(action, event)
  action.form.pressed = action.id
  return 0
end function

function _idle(state)
  id = state.pressed
  state.pressed = ""
  if id == "" then
    if typeof(state.onIdle) == "function" then state.onIdle(state) end if
    return 0
  end if
  if id == "cancel" then
    gui.Dialog.close(state.dialog, "cancel")
    return 0
  end if
  if typeof(state.handler) == "function" then
    outcome = state.handler(state, id)
    if typeof(outcome) == "string" and outcome != "" then gui.Dialog.close(state.dialog, outcome) end if
  end if
  return 0
end function

function addButton(state, x, y, width, height, caption, kind, id)
  control = gui.Button.create(state.dialog.app, window(state), _nextId(state), caption, x, y, width, height)
  button.applyPalette(control, kind)
  gui.Events.bindClick(state.dialog.app, control, _onAction, FormAction(state, id))
  if id == "ok" then gui.Dialog.setDefault(state.dialog, control) end if
  return control
end function

function _dispose(state)
  for each control in state.secrets
    gui.Control.setText(control, "")
  end for
  gui.Dialog.disposeCustom(state.dialog)
  return 0
end function

function ask(app, owner, state, handler, onIdle = void)
  state.handler = handler
  state.onIdle = onIdle
  result = try(gui.Dialog.showModal(state.dialog, owner, _idle, state, state.focus))
  _dispose(state)
  return result
end function

function _onDismiss(ui, event)
  return event
end function

// Small confirmation: returns true for the primary button.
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

// confirmation with a read-only detail block. Used where the exact text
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

// message box with a single OK button.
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

// read-only text viewer (used for the public key).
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
