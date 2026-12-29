/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ui.stats

import MiniGuiLib.minigui as gui
import ssh.metrics as metrics
import ui.form as form
import i18n

const GRAPH_WIDTH = 328
const GRAPH_HEIGHT = 96
const GRID = "#2b3441"
const PING_COLOR = "#a9b5ff"
const TOTAL_COLOR = "#6b9fff"
const SFTP_COLOR = "#7addad"

struct Dashboard
  state,
  meter,
  pingText,
  pingGraph,
  uploadText,
  uploadGraph,
  downloadText,
  downloadGraph,
  totalsText,
  mcpText,
  displayedAt = -1
end struct

_dashboard = void
_toolCalls = 0
_requestBytes = 0
_responseBytes = 0

function recordToolCall(incoming, outgoing)
  global _toolCalls
  global _requestBytes
  global _responseBytes
  _toolCalls = _toolCalls + 1
  _requestBytes = _requestBytes + incoming
  _responseBytes = _responseBytes + outgoing
  return 0
end function

function volume(amount)
  unitSize = 1
  for each unit in ["B", "KiB", "MiB", "GiB", "TiB"]
    if amount < unitSize * 1024 or unit == "TiB" then
      return (amount div unitSize) + " " + unit
    end if
    unitSize = unitSize * 1024
  end for
  return ""
end function

function rate(amount)
  return volume(amount) + "/s"
end function

function _value(sample, series)
  if series == "ping" then return sample.ping end if
  if series == "up" then return sample.up end if
  if series == "down" then return sample.down end if
  if series == "sftpUp" then return sample.sftpUp end if
  return sample.sftpDown
end function

function _plot(graph, meter, series, limit, color)
  if meter.count == 0 then return 0 end if
  lastX = -1
  lastY = 0
  oldest = meter.sampledAt - metrics.HISTORY_MS
  for i = 0 to meter.count - 1
    sample = metrics.at(meter, i)
    value = _value(sample, series)
    if value is void or sample.timestamp < oldest then
      lastX = -1
      continue
    end if
    x = (sample.timestamp - oldest) * (GRAPH_WIDTH - 1) div metrics.HISTORY_MS
    y = GRAPH_HEIGHT - 3 - (value * (GRAPH_HEIGHT - 7) div limit)
    if lastX < 0 then
      gui.DrawingCanvas.fillRect(graph, x, y, 2, 2, color)
    else
      gui.DrawingCanvas.line(graph, lastX, lastY, x, y, color)
    end if
    lastX = x
    lastY = y
  end for
end function

function _graph(graph, meter, series, overlay, color, minimum)
  limit = minimum
  oldest = meter.sampledAt - metrics.HISTORY_MS
  index = 0
  while index < meter.count
    sample = metrics.at(meter, index)
    if sample.timestamp >= oldest then
      value = _value(sample, series)
      if typeof(value) == "int" and value > limit then limit = value end if
    end if
    index = index + 1
  end while
  gui.DrawingCanvas.clear(graph)
  gui.DrawingCanvas.fillRect(graph, 0, 0, GRAPH_WIDTH, GRAPH_HEIGHT, "#11151b")
  for each y in [3, GRAPH_HEIGHT div 2, GRAPH_HEIGHT - 2]
    gui.DrawingCanvas.line(graph, 0, y, GRAPH_WIDTH - 1, y, GRID)
  end for
  for each x in [0, (GRAPH_WIDTH - 1) div 2, GRAPH_WIDTH - 1]
    gui.DrawingCanvas.line(graph, x, 3, x, GRAPH_HEIGHT - 2, GRID)
  end for
  _plot(graph, meter, series, limit, color)
  if overlay != "" then _plot(graph, meter, overlay, limit, SFTP_COLOR) end if
  return limit
end function

function _update(view)
  meter = view.meter
  if view.displayedAt == meter.sampledAt then return 0 end if
  view.displayedAt = meter.sampledAt
  current = metrics.Sample(meter.sampledAt, void, 0, 0, 0, 0)
  if meter.count > 0 then current = metrics.at(meter, meter.count - 1) end if
  ping = i18n.t("stats.ping_waiting")
  if typeof(current.ping) == "int" then ping = current.ping + " ms" end if
  pingScale = _graph(view.pingGraph, meter, "ping", "", PING_COLOR, 20)
  uploadScale = _graph(view.uploadGraph, meter, "up", "sftpUp", TOTAL_COLOR, 1024)
  downloadScale = _graph(view.downloadGraph, meter, "down", "sftpDown", TOTAL_COLOR, 1024)
  form.setLabel(view.state, view.pingText, i18n.f2("stats.ping_value", ping, pingScale + " ms"))
  form.setLabel(view.state, view.uploadText, i18n.f3("stats.rate_value", rate(current.up), rate(current.sftpUp), rate(uploadScale)))
  form.setLabel(view.state, view.downloadText, i18n.f3("stats.rate_value", rate(current.down), rate(current.sftpDown), rate(downloadScale)))
  counts = meter.previous
  form.setLabel(view.state, view.totalsText, i18n.f4("stats.totals", volume(counts[0] + counts[2]), volume(counts[1] + counts[3]), volume(counts[2]), volume(counts[3])))
  form.setLabel(view.state, view.mcpText, i18n.f3("stats.mcp_usage", _toolCalls, volume(_requestBytes), volume(_responseBytes)))
  return 0
end function

function _create(owner, meter, subtitle)
  state = form.create(owner, i18n.t("stats.title"), subtitle, 728, 515)
  app = state.dialog.app
  win = form.window(state)
  form.label(state, i18n.t("stats.ping"), 24, 80, 330, 22, "head")
  ping = form.label(state, "", 24, 103, 328, 23, "note")
  pingGraph = gui.DrawingCanvas.create(app, win, "ping", "", 24, 128, GRAPH_WIDTH, GRAPH_HEIGHT)
  form.label(state, i18n.t("stats.history"), 370, 130, 328, 25, "note")
  totalKey = form.label(state, i18n.t("stats.legend_total"), 370, 160, 328, 22, "body")
  fileKey = form.label(state, i18n.t("stats.legend_sftp"), 370, 184, 328, 22, "body")
  gui.Control.setForeground(totalKey, TOTAL_COLOR)
  gui.Control.setForeground(fileKey, SFTP_COLOR)
  form.label(state, i18n.t("stats.upload"), 24, 235, 328, 22, "head")
  form.label(state, i18n.t("stats.download"), 376, 235, 328, 22, "head")
  upload = form.label(state, "", 24, 258, 328, 23, "note")
  download = form.label(state, "", 376, 258, 328, 23, "note")
  upGraph = gui.DrawingCanvas.create(app, win, "upload", "", 24, 283, GRAPH_WIDTH, GRAPH_HEIGHT)
  downGraph = gui.DrawingCanvas.create(app, win, "download", "", 376, 283, GRAPH_WIDTH, GRAPH_HEIGHT)
  totals = form.label(state, "", 24, 388, 680, 25, "note")
  mcp = form.label(state, "", 24, 418, 680, 25, "body")
  form.label(state, i18n.t("stats.tokens_unavailable"), 24, 448, 560, 24, "note")
  form.addButton(state, 604, 455, 100, 34, i18n.t("common.close"), "normal", "cancel")
  return Dashboard(state, meter, ping, pingGraph, upload, upGraph, download, downGraph, totals, mcp)
end function

function close()
  global _dashboard
  if _dashboard is void then return 0 end if
  view = _dashboard
  _dashboard = void
  gui.Dialog.disposeCustom(view.state.dialog)
  return 0
end function

function closeFor(meter)
  if _dashboard is not void and _dashboard.meter == meter then close() end if
  return 0
end function

function open(owner, meter, subtitle)
  global _dashboard
  if _dashboard is not void and _dashboard.meter == meter then
    gui.Window.centerOnScreen(form.window(_dashboard.state), owner)
    gui.Window.show(form.window(_dashboard.state))
    return 0
  end if
  close()
  view = _create(owner, meter, subtitle)
  result = try(_update(view))
  if typeof(result) == "error" then
    gui.Dialog.disposeCustom(view.state.dialog)
    return result
  end if
  _dashboard = view
  gui.Window.centerOnScreen(form.window(view.state), owner)
  gui.Window.show(form.window(view.state))
  return 0
end function

function tick()
  view = _dashboard
  if view is void then return 0 end if
  if view.state.pressed == "cancel" or not gui.Window.isOpen(form.window(view.state)) then return close() end if
  return _update(view)
end function

function _modalIdle(state)
  context = state.context
  idle = context[1]
  idle(context[2])
  return _update(context[0])
end function

function showDuringTransfer(owner, meter, subtitle, idle, context)
  close()
  view = _create(owner, meter, subtitle)
  view.state.context = [view, idle, context]
  _update(view)
  return form.ask(view.state.dialog.app, owner, view.state, void, _modalIdle)
end function
