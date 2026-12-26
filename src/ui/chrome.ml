/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Tab strip and status area shared by both MiniGui backends.
package ui.chrome

import MiniGuiLib.surface as surface
import i18n

const HEADER_H = 84
const STATUS_H = 26
const TAB_Y = 46
const TAB_H = 30
const ACTION_W = 104
const ARROW_W = 30

struct Chrome
  window,
  tabs,
  states,
  width = 0,
  height = 0,
  active = 0,
  first = 0,
  boxes = [],
  more = false,
  hover = -1,
  actionHover = false,
  action = false,
  dirty = true,
  click = -1,
  menu = -1,
  kind = "idle",
  text = ""
end struct

function create(window)
  return Chrome(window, [i18n.t("tabs.profiles")], ["none"])
end function

function headerHeight(state)
  return HEADER_H
end function

function statusHeight(state)
  return STATUS_H
end function

function move(state, x, y, width, height)
  state.width = width
  state.height = height
  state.dirty = true
  return 0
end function

function setTabs(state, titles, states, active)
  state.tabs = titles
  state.states = states
  if state.first >= len(titles) then state.first = len(titles) - 1 end if
  return setActive(state, active)
end function

function setActive(state, active)
  if active < 0 or active >= len(state.tabs) then return 0 end if
  state.active = active
  if active < state.first then state.first = active end if
  width = 0
  for index = state.first to active
    width = width + _tabWidth(state, index) + 4
  end for
  available = _right(state) - 18 - 2 * (ARROW_W + 4)
  while width > available and state.first < active
    width = width - _tabWidth(state, state.first) - 4
    state.first = state.first + 1
  end while
  state.dirty = true
  return 0
end function

function setAction(state, visible)
  if state.action != visible then state.dirty = true end if
  state.action = visible
  return 0
end function

function setStatus(state, kind, text)
  if state.kind != kind or state.text != text then state.dirty = true end if
  state.kind = kind
  state.text = text
  return 0
end function

function takeClick(state)
  value = state.click
  state.click = -1
  return value
end function

function takeMenu(state)
  value = state.menu
  state.menu = -1
  return value
end function

function _right(state)
  right = state.width - 20
  if state.action then right = right - ACTION_W - 8 end if
  return right
end function

function _tabWidth(state, index)
  width = surface.measureText(state.window, state.tabs[index], 15) + 34
  if width < 92 then return 92 end if
  if width > 220 then return 220 end if
  return width
end function

function _tabButton(window, x, width, caption, fill, color, pad = 8)
  surface.roundRect(window, x, TAB_Y, width, TAB_H, 5, 0x313a49)
  surface.roundRect(window, x + 1, TAB_Y + 1, width - 2, TAB_H - 2, 4, fill)
  surface.textBox(window, x + pad, TAB_Y, width - pad, TAB_H, caption, color, 15, 500, true)
  return 0
end function

function render(state)
  window = state.window
  surface.clear(window, 0x14171c)
  surface.rect(window, 0, 0, state.width, HEADER_H, 0x171b21)
  surface.rect(window, 0, HEADER_H - 1, state.width, 1, 0x232a34)
  surface.rect(window, 16, 17, 3, 20, 0x3b82f6)
  surface.textBox(window, 28, 10, state.width - 40, 32, "MiniSecureSSHClient", 0xeef1f7, 20, 600)
  right = _right(state)
  left = 20
  if state.first > 0 then
    _tabButton(window, left, ARROW_W, "‹", 0x252d39, 0xeef1f7)
    left = left + ARROW_W + 4
  end if
  boxes = []
  index = state.first
  while index >= 0 and index < len(state.tabs)
    width = _tabWidth(state, index)
    endAt = right
    if index < len(state.tabs) - 1 then endAt = endAt - ARROW_W - 4 end if
    if left + width > endAt then
      if len(boxes) > 0 then break end if
      width = endAt - left
      if width < 28 then break end if
    end if
    fill = 0x171b21
    color = 0x98a1b0
    if index == state.active then
      fill = 0x232a36
      color = 0xf2f6fc
    end if
    pad = 0
    if index > 0 then pad = 16 end if
    if index == state.active or index == state.hover then
      if index != state.active then fill = 0x1b2028 end if
      _tabButton(window, left, width, state.tabs[index], fill, color, pad)
    else
      surface.textBox(window, left + pad, TAB_Y, width - pad, TAB_H, state.tabs[index], color, 15, 500, true)
    end if
    if index > 0 then
      dot = 0xf85149
      if state.states[index] == "connected" then dot = 0x2ea043 end if
      surface.ellipse(window, left + 10, TAB_Y + 12, 8, 8, dot)
    end if
    if index == state.active then surface.rect(window, left + 14, TAB_Y + TAB_H - 5, width - 28, 2, 0x3b82f6) end if
    boxes = boxes + [[index, left, left + width]]
    left = left + width + 8
    index = index + 1
  end while
  state.boxes = boxes
  state.more = index < len(state.tabs)
  if state.more then _tabButton(window, right - ARROW_W, ARROW_W, "›", 0x252d39, 0xeef1f7) end if
  if state.action then
    fill = 0x20262f
    if state.actionHover then fill = 0x2a1f23 end if
    _tabButton(window, state.width - 20 - ACTION_W, ACTION_W, i18n.t("chrome.disconnect"), fill, 0xff8b81, 0)
  end if

  y = state.height - STATUS_H
  surface.rect(window, 0, y, state.width, STATUS_H, 0x111419)
  dot = 0x5b6472
  if state.kind == "busy" then dot = 0x3b82f6 end if
  if state.kind == "ok" then dot = 0x2ea043 end if
  if state.kind == "error" then dot = 0xf85149 end if
  surface.rect(window, 0, y, state.width, 1, 0x1d232c)
  surface.rect(window, 18, y + STATUS_H div 2 - 4, 8, 8, dot)
  color = 0x8d95a3
  if state.kind == "error" then color = 0xffb4ab end if
  surface.textBox(window, 34, y, state.width - 50, STATUS_H, state.text, color, 12)
  state.dirty = false
  return 0
end function

function onEvent(state, event)
  if event.kind == "move" then
    hover = -1
    actionHover = false
    if event.y >= TAB_Y and event.y < TAB_Y + TAB_H then
      for each box in state.boxes
        if event.x >= box[1] and event.x < box[2] then hover = box[0] end if
      end for
      actionHover = state.action and event.x >= state.width - 20 - ACTION_W and event.x < state.width - 20
    end if
    if hover != state.hover or actionHover != state.actionHover then state.dirty = true end if
    state.hover = hover
    state.actionHover = actionHover
  end if
  if event.kind != "mouseup" or event.y < TAB_Y or event.y >= TAB_Y + TAB_H then return false end if
  if event.key == 1 then
    if state.action and event.x >= state.width - 20 - ACTION_W and event.x < state.width - 20 then
      state.click = -2
      return true
    end if
    if state.first > 0 and event.x >= 18 and event.x < 18 + ARROW_W then
      state.first = state.first - 1
      state.dirty = true
      return true
    end if
    right = _right(state)
    if state.more and event.x >= right - ARROW_W and event.x < right then
      state.first = state.first + 1
      state.dirty = true
      return true
    end if
  end if
  for each box in state.boxes
    if event.x >= box[1] and event.x < box[2] then
      if event.key == 1 then state.click = box[0] end if
      if event.key == 3 and box[0] > 0 then state.menu = box[0] end if
      return true
    end if
  end for
  return false
end function
