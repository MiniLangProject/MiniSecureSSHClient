/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.button

import MiniGuiLib.minigui as gui

// Button control with a click flag consumed by the application loop.
struct ActionButton
  // MiniGui button hosted in the parent window.
  control,
  // Whether a click has arrived since the last poll.
  pending
end struct

// Mark a button click for handling on the next desktop iteration.
// @param state Toolbar button and its pending click flag.
// @param event Click notification from MiniGui.
function _onClick(state, event)
  state.pending = true
  return 0
end function

// Apply the application's button colors for the requested visual role.
// @param control Button control to style.
// @param kind Visual role determining the button palette.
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

// Create a styled button and wire its click callback to the pending flag.
// @param app MiniGui application owning the controls and dialogs.
// @param parent Host window for the native MiniGui controls.
// @param id Identifier unique among the parent window's controls.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
// @param width Available width in pixels.
// @param height Available height in pixels.
// @param text Localized button caption.
// @param kind Visual role determining the button palette.
function create(app, parent, id, x, y, width, height, text, kind)
  control = gui.Button.create(app, parent, id, text, x, y, width, height)
  // The shell already lays out and wraps its toolbar in client coordinates.
  gui.Control.setLayout(control, "none", "", -1, -1, -1, -1)
  applyPalette(control, kind)
  state = ActionButton(control, false)
  gui.Events.bindClick(app, control, _onClick, state)
  return state
end function

// Update the caption of a hosted action button.
// @param state Toolbar button and its pending click flag.
// @param text Localized button caption.
function setText(state, text)
  return gui.Control.setText(state.control, text)
end function

// Return the pending click flag and clear it for the next poll.
// @param state Toolbar button and its pending click flag.
function takeClick(state)
  clicked = state.pending
  state.pending = false
  return clicked
end function

// Set the button bounds in parent coordinates.
// @param state Toolbar button and its pending click flag.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
// @param width Available width in pixels.
// @param height Available height in pixels.
function move(state, x, y, width, height)
  return gui.Control.setBounds(state.control, x, y, width, height)
end function

// Show or hide a toolbar action without recreating its control.
// @param state Toolbar button and its pending click flag.
// @param visible True to display the control and false to hide it.
function show(state, visible)
  return gui.Control.setVisible(state.control, visible)
end function
