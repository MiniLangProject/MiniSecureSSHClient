/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.prompt

import i18n
import ui.form as form

// Input field and submitted result of a single-value prompt.
struct Answer
  // Text or password control holding the current input.
  field,
  // Result retained after the prompt closes.
  value
end struct

// Collect the prompt value for the selected action.
// @param state Prompt form containing the answer context.
// @param id Identifier of the selected prompt action.
function _confirm(state, id)
  answer = state.context
  answer.value = form.text(answer.field)
  return id
end function

// Open a single-field prompt with optional password masking.
// @param app MiniGui application owning the controls and dialogs.
// @param owner Window that owns the dialog.
// @param title Localized dialog title.
// @param message Prompt displayed above the entry field.
// @param password Whether the text field must mask its input.
function ask(app, owner, title, message, password = true)
  state = form.create(owner, title, "", 440, 196, false)
  form.label(state, title, 24, 18, 392, 30, "title")
  form.label(state, message, 24, 54, 392, 28, "message")
  kind = "text"
  if password then kind = "password" end if
  edit = form.edit(state, 24, 84, 392, 32, "", kind, 16)
  form.addButton(state, 176, 136, 108, 36, i18n.t("common.ok"), "primary", "ok")
  form.addButton(state, 296, 136, 120, 36, i18n.t("common.cancel"), "normal", "cancel")
  answer = Answer(edit, "")
  state.context = answer
  result = form.ask(app, owner, state, _confirm)
  if result != "ok" then return "" end if
  return answer.value
end function
