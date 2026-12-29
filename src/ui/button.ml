/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.button

import MiniGuiLib.minigui as gui

struct ActionButton
  control,
  pending
end struct

function _onClick(state, event)
  state.pending = true
  return 0
end function

function applyPalette(control, kind)
  colors = ["#14171c", "#1f232b", "#262c37", "#2f3746", "#333a46", "#d5dae4", "#1b1f26", "#262c36", "#5c6472"]
  if kind == "primary" then
    colors = ["#14171c", "#2f6fe4", "#3d7cf0", "#2459bd", "#3e7ff0", "#ffffff", "#1b1f26", "#262c36", "#5c6472"]
  else if kind == "danger" then
    colors[5] = "#ff8b81"
  end if
  gui.Control.setFont(control, "Segoe UI", 15, 500)
  return gui.Control.setButtonPalette(control, colors)
end function

function create(app, parent, id, x, y, width, height, text, kind)
  control = gui.Button.create(app, parent, id, text, x, y, width, height)
  // The shell already lays out and wraps its toolbar in client coordinates.
  gui.Control.setLayout(control, "none", "", -1, -1, -1, -1)
  applyPalette(control, kind)
  state = ActionButton(control, false)
  gui.Events.bindClick(app, control, _onClick, state)
  return state
end function

function setText(state, text)
  return gui.Control.setText(state.control, text)
end function

function takeClick(state)
  clicked = state.pending
  state.pending = false
  return clicked
end function

function move(state, x, y, width, height)
  return gui.Control.setBounds(state.control, x, y, width, height)
end function

function show(state, visible)
  return gui.Control.setVisible(state.control, visible)
end function
