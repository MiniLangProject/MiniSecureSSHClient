/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.unlock

import i18n
import ui.form as form

struct Credentials
  first,
  second,
  answer
end struct

function ask(app, owner, createMode, title, hint, errorText, okText)
  state = form.create(owner, title, "", 520, 276, false)
  form.label(state, title, 24, 22, 472, 30, "title")
  form.label(state, hint, 24, 56, 472, 22, "message")
  first = form.edit(state, 24, 84, 472, 32, "", "password", 16)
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

function _confirm(state, id)
  credentials = state.context
  repeated = ""
  if credentials.second is not void then repeated = form.text(credentials.second) end if
  credentials.answer = [true, form.text(credentials.first), repeated]
  return id
end function
