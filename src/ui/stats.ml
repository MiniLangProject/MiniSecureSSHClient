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

// Horizontal extent of a statistics plot in pixels.
const GRAPH_WIDTH = 328
// Vertical extent of a statistics plot in pixels.
const GRAPH_HEIGHT = 96
// Color used for graph reference lines.
const GRID = "#2b3441"
// Stroke color for round-trip latency samples.
const PING_COLOR = "#a9b5ff"
// Stroke color for aggregate traffic rates.
const TOTAL_COLOR = "#6b9fff"
// Overlay color distinguishing file transfers from total traffic.
const SFTP_COLOR = "#7addad"

// Controls and live data for one statistics window.
struct Dashboard
  // Form that owns the statistics labels and canvases.
  state,
  // Session meter supplying history and cumulative byte counts.
  meter,
  // Caption showing the latest SSH round-trip measurement.
  pingText,
  // Canvas for latency over time.
  pingGraph,
  // Label showing the current upload rate.
  uploadText,
  // Canvas comparing total and SFTP upload rates.
  uploadGraph,
  // Label showing the current download rate.
  downloadText,
  // Canvas comparing total and SFTP download rates.
  downloadGraph,
  // Label reporting accumulated terminal and SFTP traffic.
  totalsText,
  // Label reporting tool calls and request and response volumes.
  mcpText,
  // Sample time most recently rendered in the dashboard.
  displayedAt = -1
end struct

// Open modeless statistics window, if any.
_dashboard = void
// Number of MCP tool calls counted by this client process.
_toolCalls = 0
// Total incoming MCP request bytes counted for tool calls.
_requestBytes = 0
// Total outgoing MCP response bytes counted for tool calls.
_responseBytes = 0

// Accumulate the request and response byte counts for one tool call.
// @param incoming Size of the incoming tool request in bytes.
// @param outgoing Size of the tool response in bytes.
function recordToolCall(incoming, outgoing)
  global _toolCalls
  global _requestBytes
  global _responseBytes
  _toolCalls = _toolCalls + 1
  _requestBytes = _requestBytes + incoming
  _responseBytes = _responseBytes + outgoing
  return 0
end function

// Format a byte count with an appropriate size unit.
// @param amount Number of bytes to format.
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

// Format a byte rate as a volume per second.
// @param amount Transfer speed in bytes per second.
function rate(amount)
  return volume(amount) + "/s"
end function

// Select latency or one of the recorded rates from a sample.
// @param sample One historical measurement from the session meter.
// @param series Name of the latency or throughput metric to display.
function _value(sample, series)
  if series == "ping" then return sample.ping end if
  if series == "up" then return sample.up end if
  if series == "down" then return sample.down end if
  if series == "sftpUp" then return sample.sftpUp end if
  return sample.sftpDown
end function

// Plot one metric series against the chosen vertical scale.
// @param graph Plot canvas receiving the drawing commands.
// @param meter Session meter shared by the terminal and file transfers.
// @param series Name of the latency or throughput metric to display.
// @param limit Upper bound of the vertical axis.
// @param color Stroke color for the primary series.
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

// Draw the grid and scale a primary series and optional overlay together.
// @param graph Plot canvas receiving the drawing commands.
// @param meter Session meter shared by the terminal and file transfers.
// @param series Name of the latency or throughput metric to display.
// @param overlay Optional SFTP series to draw over aggregate throughput.
// @param color Stroke color for the primary series.
// @param minimum Lower bound for the graph's vertical scale.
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

// Refresh statistics labels and graphs for the current measurement.
// @param view Statistics dashboard to refresh.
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

// Build the three plots and their labels for a session.
// @param owner Window that owns the dialog.
// @param meter Session meter shared by the terminal and file transfers.
// @param subtitle Supporting text below the title.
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

// Dispose of the active modeless statistics window.
function close()
  global _dashboard
  if _dashboard is void then return 0 end if
  view = _dashboard
  _dashboard = void
  gui.Dialog.disposeCustom(view.state.dialog)
  return 0
end function

// Close the statistics view if it belongs to the specified session.
// @param meter Session meter shared by the terminal and file transfers.
function closeFor(meter)
  if _dashboard is not void and _dashboard.meter == meter then close() end if
  return 0
end function

// Show or reuse a statistics window on the session owner's monitor.
// @param owner Window that owns the dialog.
// @param meter Session meter shared by the terminal and file transfers.
// @param subtitle Supporting text below the title.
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

// Refresh the modeless dashboard while it remains open.
function tick()
  view = _dashboard
  if view is void then return 0 end if
  if view.state.pressed == "cancel" or not gui.Window.isOpen(form.window(view.state)) then return close() end if
  return _update(view)
end function

// Keep the transfer callback and statistics plots updating together.
// @param state Modal statistics form and transfer callback context.
function _modalIdle(state)
  context = state.context
  idle = context[1]
  idle(context[2])
  return _update(context[0])
end function

// Display statistics modally while allowing an SFTP job to progress.
// @param owner Window that owns the dialog.
// @param meter Session meter shared by the terminal and file transfers.
// @param subtitle Supporting text below the title.
// @param idle Transfer progress callback to run between redraws.
// @param context Browser state passed to the transfer callback.
function showDuringTransfer(owner, meter, subtitle, idle, context)
  close()
  view = _create(owner, meter, subtitle)
  view.state.context = [view, idle, context]
  _update(view)
  return form.ask(view.state.dialog.app, owner, view.state, void, _modalIdle)
end function
