// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
package ui.logsettings

import log.policy as policy
import ui.form as form
import i18n

// Controls and selections of the current log settings dialog.
_dialog = void

// Validate a settings action and persist the selected logging policy.
// @param ui Form hosting the log settings controls.
// @param id Identifier of the selected settings action.
function _action(ui, id)
  global _dialog
  if id != "ok" then return "cancel" end if
  d = _dialog
  mode = form.comboIndex(d[0])
  size = form.comboIndex(d[1])
  age = form.comboIndex(d[2])
  if mode < 0 or size < 0 or age < 0 then return "" end if
  d[3] = mode
  d[4] = size
  d[5] = age
  return "ok"
end function

// Present the content, size limit and retention choices for session logs.
// @param app MiniGui application owning the controls and dialogs.
// @param owner Window that owns the dialog.
// @param v Unlocked vault providing the database and session key material.
// @param settings In-memory logging policy to display and update.
function show(app, owner, v, settings)
  global _dialog
  state = form.create(owner, i18n.t("logs.settings"), i18n.t("logs.settings.subtitle"), 560, 426)
  mode = 1
  if settings.full then mode = 0 end if
  form.label(state, i18n.t("logs.content"), 24, 78, 512, 20, "head")
  content = form.combo(state, 24, 102, 512, [i18n.t("logs.full"), i18n.t("logs.metadata")], mode)
  form.label(state, i18n.t("logs.sensitive"), 24, 142, 512, 42, "note")
  sizes = policy.limits()
  ages = policy.ages()
  form.label(state, i18n.t("logs.limit"), 24, 192, 246, 20, "head")
  limits = [i18n.t("logs.unlimited"), "1 MiB", "16 MiB", "64 MiB", "256 MiB"]
  size = form.combo(state, 24, 216, 246, limits, policy.index(sizes, settings.maxBytes))
  form.label(state, i18n.t("logs.retention"), 290, 192, 246, 20, "head")
  choices = [i18n.t("logs.keep")]
  for i = 1 to len(ages) - 1
    choices = choices + [i18n.f1("logs.days", ages[i])]
  end for
  age = form.combo(state, 290, 216, 246, choices, policy.index(ages, settings.days))
  form.label(state, i18n.t("logs.policy_hint"), 24, 270, 512, 82, "note")
  form.addButton(state, 278, 368, 120, 34, i18n.t("common.save"), "primary", "ok")
  form.addButton(state, 410, 368, 126, 34, i18n.t("common.cancel"), "normal", "cancel")
  _dialog = [content, size, age, 0, 0, 0]
  result = try(form.ask(app, owner, state, _action))
  options = _dialog
  _dialog = void
  if result != "ok" then return 0 end if
  days = ages[options[5]]
  if days > 0 and days != settings.days then
    if not form.confirm(app, owner, i18n.t("logs.retention"), i18n.f1("logs.confirm_delete", days),
      i18n.t("logs.enable"), "danger") then return 0 end if
  end if
  saved = try(policy.save(v, settings, options[3] == 0, sizes[options[4]], days))
  if typeof(saved) == "error" then form.alert(app, owner, i18n.t("logs.settings"), saved.message) end if
  return 0
end function
