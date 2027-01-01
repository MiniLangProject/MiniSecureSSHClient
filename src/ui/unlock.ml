/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.unlock

import i18n
import MiniGuiLib.minigui as gui
import ui.form as form

// Input controls and result for the vault unlock or creation form.
struct Credentials
  // Primary master password input field.
  first,
  // Confirmation field present only while creating a vault.
  second,
  // Submission flag and password values returned to the caller.
  answer
end struct

// Rounded shapes on the shared, rectangle-only canvas. Each inset is one
// row of the curve, mirrored around the centre of the 64 px canvas.
// @param canvas MiniGui canvas for the lock illustration.
// @param y Vertical position in parent pixels.
// @param width Available width in pixels.
// @param height Available height in pixels.
// @param insets Per-row margins forming the curved edges.
// @param color Fill color of the rounded shape.
function _rounded(canvas, y, width, height, insets, color)
  x = (64 - width) div 2
  row = 0
  for each inset in insets
    gui.DrawingCanvas.fillRect(canvas, x + inset, y + row, width - 2 * inset, 1, color)
    gui.DrawingCanvas.fillRect(canvas, x + inset, y + height - row - 1, width - 2 * inset, 1, color)
    row = row + 1
  end for
  return gui.DrawingCanvas.fillRect(canvas, x, y + row, width, height - 2 * row, color)
end function

// Create the padlock illustration between the unlock title and password prompt.
// @param app MiniGui application owning the controls and dialogs.
// @param state Vault unlock or creation form.
function _padlock(app, state)
  canvas = gui.DrawingCanvas.create(app, form.window(state), "padlock", "", 228, 54, 64, 64)
  gui.DrawingCanvas.fillRect(canvas, 0, 0, 64, 64, "#171b21")
  _rounded(canvas, 2, 34, 44, [13, 10, 8, 7, 5, 4, 4, 3, 2, 2, 1, 1, 1], "#c2d7f7")
  _rounded(canvas, 8, 22, 32, [8, 5, 4, 3, 2, 1, 1, 1], "#171b21")
  _rounded(canvas, 25, 50, 37, [5, 3, 2, 1, 1], "#2459bd")
  _rounded(canvas, 25, 50, 34, [5, 3, 2, 1, 1], "#2f6fe4")
  gui.DrawingCanvas.fillRect(canvas, 12, 25, 40, 1, "#75acff")
  _rounded(canvas, 34, 10, 10, [3, 1, 1], "#eef5ff")
  _rounded(canvas, 40, 4, 11, [1], "#eef5ff")
  return 0
end function

// Collect the master password and optional confirmation in a modal dialog.
// @param app MiniGui application owning the controls and dialogs.
// @param owner Window that owns the dialog.
// @param createMode Whether to request a second password for confirmation.
// @param title Localized dialog title.
// @param hint Instructions displayed above the password field.
// @param errorText Validation feedback from the previous submission.
// @param okText Caption of the primary form action.
function ask(app, owner, createMode, title, hint, errorText, okText)
  state = form.create(owner, title, "", 520, 276, false)
  form.label(state, title, 24, 22, 472, 30, "title")
  hintY = 56
  if not createMode then
    _padlock(app, state)
    hintY = 122
  end if
  form.label(state, hint, 24, hintY, 472, 22, "message")
  first = form.edit(state, 24, hintY + 28, 472, 32, "", "password", 16)
  second = void
  if createMode then
    form.label(state, i18n.t("unlock.repeat"), 24, 128, 472, 20, "note")
    second = form.edit(state, 24, 150, 472, 32, "", "password", 16)
  end if
  form.label(state, errorText, 24, 194, 472, 22, "error")
  form.addButton(state, 214, 222, 150, 36, okText, "primary", "ok")
  form.addButton(state, 376, 222, 120, 36, i18n.t("common.quit"), "normal", "cancel")
  credentials = Credentials(first, second, [false, "", ""])
  state.context = credentials
  form.ask(app, owner, state, _confirm)
  return credentials.answer
end function

// Capture both input values before the form clears its secret controls.
// @param state Vault unlock or creation form.
// @param id Identifier of the submitted action.
function _confirm(state, id)
  credentials = state.context
  repeated = ""
  if credentials.second is not void then repeated = form.text(credentials.second) end if
  credentials.answer = [true, form.text(credentials.first), repeated]
  return id
end function
