/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Platform-independent VT view and input mapping, drawn on a MiniGui surface.
package ui.terminal

import MiniGuiLib.surface as surface
import std.bytes as b
import std.string_builder as sb
import terminal.vt as vt

// Key code for tab completion and reverse tab navigation.
const VK_TAB = 9
// Key code for moving the cursor up.
const VK_UP = 38
// Key code for moving the cursor down.
const VK_DOWN = 40
// Key code for moving the cursor left.
const VK_LEFT = 37
// Key code for moving the cursor right.
const VK_RIGHT = 39
// Key code for the Home navigation key.
const VK_HOME = 36
// Key code for the End navigation key.
const VK_END = 35
// Key code for Page Up.
const VK_PRIOR = 33
// Key code for Page Down.
const VK_NEXT = 34
// Key code for inserting at the cursor.
const VK_INSERT = 45
// Key code for deleting at the cursor.
const VK_DELETE = 46
// Base key code for translating the function key range.
const VK_F1 = 112
// Width of the terminal scrollback strip in pixels.
const SCROLLBAR_W = 10
// Minimum height of the draggable scrollback thumb in pixels.
const SCROLLBAR_MIN_THUMB = 24

// Terminal viewport, keyboard queue and selection state of a session tab.
struct Term
  // MiniGui drawing surface shared with the host window.
  window,
  // Virtual terminal model containing the screen, cursor and scrollback.
  vt,
  // Horizontal origin of the terminal area in surface pixels.
  x,
  // Vertical origin of the terminal area in surface pixels.
  y,
  // Width of the terminal area including its scrollbar.
  width,
  // Pixel height available for displaying terminal rows.
  height,
  // Measured advance of one monospaced character in pixels.
  cellW,
  // Vertical pitch of a terminal row in pixels.
  cellH,
  // DPI-adjusted font size used to paint terminal glyphs.
  glyphSize,
  // Number of character columns that fit the current viewport.
  cols,
  // Number of full lines that fit the current viewport.
  rows,
  // Queued byte sequences awaiting delivery to the SSH channel.
  input = [],
  // Lines scrolled back from the live display, zero at the bottom.
  scrollOffset = 0,
  // Whether the remote terminal size needs to be updated.
  sizeDirty = true,
  // Whether the terminal surface needs repainting.
  dirty = true,
  // Whether this terminal can receive input and be painted.
  visible = false,
  // Whether a text range is selected.
  selActive = false,
  // Absolute line where the current selection began.
  selAnchorLine = 0,
  // Character column where the current selection began.
  selAnchorCol = 0,
  // Absolute line at the moving end of the selection.
  selLine = 0,
  // Character column at the moving end of the selection.
  selCol = 0,
  // Whether pointer motion currently extends a text selection.
  dragging = false,
  // Whether the pointer is dragging the scrollback thumb.
  sbDragging = false,
  // Offset of the pointer within the grabbed scrollback thumb.
  sbGrab = 0,
  // Configured font height before display scaling.
  fontHeight = 16,
  // Selected terminal typeface.
  face = "monospace"
end struct

// Pack three color channels into a single RGB value.
// @param r Red intensity from 0 to 255.
// @param g Green intensity from 0 to 255.
// @param bl Blue intensity from 0 to 255.
function _colorRef(r, g, bl)
  return (r << 16) | (g << 8) | bl
end function

// Resolve a standard terminal palette entry to its display color.
// @param index Standard terminal color index.
function _palette(index)
  if index == 0 then return _colorRef(0, 0, 0) end if
  if index == 1 then return _colorRef(205, 0, 0) end if
  if index == 2 then return _colorRef(0, 205, 0) end if
  if index == 3 then return _colorRef(205, 205, 0) end if
  if index == 4 then return _colorRef(0, 0, 238) end if
  if index == 5 then return _colorRef(205, 0, 205) end if
  if index == 6 then return _colorRef(0, 205, 205) end if
  if index == 7 then return _colorRef(229, 229, 229) end if
  if index == 8 then return _colorRef(127, 127, 127) end if
  if index == 9 then return _colorRef(255, 0, 0) end if
  if index == 10 then return _colorRef(0, 255, 0) end if
  if index == 11 then return _colorRef(255, 255, 0) end if
  if index == 12 then return _colorRef(92, 92, 255) end if
  if index == 13 then return _colorRef(255, 0, 255) end if
  if index == 14 then return _colorRef(0, 255, 255) end if
  return _colorRef(255, 255, 255)
end function

// Map a six-level color cube component to an intensity.
// @param n Component index in the six-level color cube.
function _level(n)
  if n <= 0 then return 0 end if
  if n >= 5 then return 255 end if
  return 55 + n * 40
end function

// Resolve a 256-color terminal index including the cube and grayscale ramp.
// @param index Terminal palette index from 0 to 255.
function _indexedColor(index)
  if index < 16 then return _palette(index) end if
  if index < 232 then
    n = index - 16
    return _colorRef(_level(n div 36), _level((n % 36) div 6), _level(n % 6))
  end if
  if index < 256 then
    grey = 8 + (index - 232) * 10
    return _colorRef(grey, grey, grey)
  end if
  return _colorRef(229, 229, 229)
end function

// Choose the foreground color for the cell's current rendition.
// @param cell Terminal cell carrying color and rendition attributes.
function _fgColor(cell)
  fg = cell.fg
  if (cell.flags & vt.F_BOLD) != 0 and fg < 8 then fg = fg + 8 end if
  if fg == vt.DEFAULT_FG then
    if (cell.flags & vt.F_BOLD) != 0 then return _colorRef(255, 255, 255) end if
    return _colorRef(229, 229, 229)
  end if
  color = _indexedColor(fg)
  if (cell.flags & vt.F_DIM) != 0 then
    r = ((color >> 16) & 255) div 2
    g = ((color >> 8) & 255) div 2
    bl = (color & 255) div 2
    return _colorRef(r, g, bl)
  end if
  return color
end function

// Choose the background color for the cell's current rendition.
// @param cell Terminal cell carrying color and rendition attributes.
function _bgColor(cell)
  if cell.bg == vt.DEFAULT_BG then return _colorRef(0, 0, 0) end if
  return _indexedColor(cell.bg)
end function

// Append a nonempty byte sequence to the pending keyboard input.
// @param state Terminal view and its emulator state.
// @param data Byte sequence generated by the input handler.
function _appendInput(state, data)
  if typeof(data) != "bytes" or len(data) == 0 then return 0 end if
  state.input = state.input + [data]
  return 0
end function

// Encode Shift, Control and Alt as a terminal modifier parameter.
// @param shift Whether Shift is held.
// @param ctrl Whether Control is held.
// @param alt Whether Alt is held.
function _modifier(shift, ctrl, alt)
  code = 1
  if shift then code = code + 1 end if
  if alt then code = code + 2 end if
  if ctrl then code = code + 4 end if
  return code
end function

// Translate a special key and modifiers into the corresponding terminal sequence.
// @param key Virtual key code supplied by the surface.
// @param shift Whether Shift is held.
// @param ctrl Whether Control is held.
// @param alt Whether Alt is held.
function keyText(key, shift, ctrl, alt)
  m = _modifier(shift, ctrl, alt)
  if m == 1 then
    if key == VK_UP then return "\x1b[A" end if
    if key == VK_DOWN then return "\x1b[B" end if
    if key == VK_RIGHT then return "\x1b[C" end if
    if key == VK_LEFT then return "\x1b[D" end if
    if key == VK_HOME then return "\x1b[H" end if
    if key == VK_END then return "\x1b[F" end if
    if key == VK_INSERT then return "\x1b[2~" end if
    if key == VK_DELETE then return "\x1b[3~" end if
    if key == VK_PRIOR then return "\x1b[5~" end if
    if key == VK_NEXT then return "\x1b[6~" end if
    if key == VK_F1 then return "\x1bOP" end if
    if key == VK_F1 + 1 then return "\x1bOQ" end if
    if key == VK_F1 + 2 then return "\x1bOR" end if
    if key == VK_F1 + 3 then return "\x1bOS" end if
    if key == VK_F1 + 4 then return "\x1b[15~" end if
    if key == VK_F1 + 5 then return "\x1b[17~" end if
    if key == VK_F1 + 6 then return "\x1b[18~" end if
    if key == VK_F1 + 7 then return "\x1b[19~" end if
    if key == VK_F1 + 8 then return "\x1b[20~" end if
    if key == VK_F1 + 9 then return "\x1b[21~" end if
    if key == VK_F1 + 10 then return "\x1b[23~" end if
    if key == VK_F1 + 11 then return "\x1b[24~" end if
    return ""
  end if
  if key == VK_UP then return "\x1b[1;" + m + "A" end if
  if key == VK_DOWN then return "\x1b[1;" + m + "B" end if
  if key == VK_RIGHT then return "\x1b[1;" + m + "C" end if
  if key == VK_LEFT then return "\x1b[1;" + m + "D" end if
  if key == VK_HOME then return "\x1b[1;" + m + "H" end if
  if key == VK_END then return "\x1b[1;" + m + "F" end if
  if key == VK_INSERT then return "\x1b[2;" + m + "~" end if
  if key == VK_DELETE then return "\x1b[3;" + m + "~" end if
  if key == VK_PRIOR then return "\x1b[5;" + m + "~" end if
  if key == VK_NEXT then return "\x1b[6;" + m + "~" end if
  if key == VK_F1 then return "\x1b[1;" + m + "P" end if
  if key == VK_F1 + 1 then return "\x1b[1;" + m + "Q" end if
  if key == VK_F1 + 2 then return "\x1b[1;" + m + "R" end if
  if key == VK_F1 + 3 then return "\x1b[1;" + m + "S" end if
  if key == VK_F1 + 4 then return "\x1b[15;" + m + "~" end if
  if key == VK_F1 + 5 then return "\x1b[17;" + m + "~" end if
  if key == VK_F1 + 6 then return "\x1b[18;" + m + "~" end if
  if key == VK_F1 + 7 then return "\x1b[19;" + m + "~" end if
  if key == VK_F1 + 8 then return "\x1b[20;" + m + "~" end if
  if key == VK_F1 + 9 then return "\x1b[21;" + m + "~" end if
  if key == VK_F1 + 10 then return "\x1b[23;" + m + "~" end if
  if key == VK_F1 + 11 then return "\x1b[24;" + m + "~" end if
  return ""
end function

// Calculate the scrollback thumb size and position relative to the live screen.
// @param history Number of retained lines above the live screen.
// @param rows Visible height of the terminal in rows.
// @param offset Lines scrolled back from the live display.
// @param trackHeight Usable scrollbar track height in pixels.
function scrollbarGeometry(history, rows, offset, trackHeight)
  if history <= 0 or rows <= 0 or trackHeight <= 0 then return [false, 0, 0] end if
  back = offset
  if back < 0 then back = 0 end if
  if back > history then back = history end if
  total = history + rows
  thumb = (trackHeight * rows) div total
  if thumb < SCROLLBAR_MIN_THUMB then thumb = SCROLLBAR_MIN_THUMB end if
  if thumb > trackHeight then thumb = trackHeight end if
  span = trackHeight - thumb
  top = (span * (history - back)) div history
  return [true, top, thumb]
end function

// Resolve a visible cell across saved history and the current screen.
// @param screen Virtual terminal screen with its scrollback history.
// @param back Number of lines above the live viewport.
// @param row Zero-based viewport row.
// @param col Zero-based cell column.
function _cellFor(screen, back, row, col)
  history = vt.historyCount(screen)
  line = history + row - back
  if line < 0 then return vt.blankCell() end if
  if line >= history then
    live = line - history
    if live >= screen.rows then return vt.blankCell() end if
    return screen.cells[live * screen.cols + col]
  end if
  return vt.historyCell(screen, line, col)
end function

// Map a viewport row to an absolute line in the combined terminal history.
// @param state Terminal view and its emulator state.
// @param row Zero-based viewport row.
function _lineAt(state, row)
  return vt.historyCount(state.vt) + row - state.scrollOffset
end function

// Read a character cell by absolute line and column across both buffers.
// @param screen Virtual terminal screen with its scrollback history.
// @param line Absolute line index counting from the oldest retained row.
// @param col Zero-based cell column.
function _absCell(screen, line, col)
  history = vt.historyCount(screen)
  if line < 0 then return vt.blankCell() end if
  if line < history then return vt.historyCell(screen, line, col) end if
  live = line - history
  if live >= screen.rows then return vt.blankCell() end if
  return screen.cells[live * screen.cols + col]
end function

// Classify a code point for double-click word selection.
// @param cp Unicode code point under consideration.
function _cellClass(cp)
  if cp <= 32 then return 0 end if
  if cp >= 128 then return 1 end if
  if cp >= 48 and cp <= 57 then return 1 end if
  if cp >= 65 and cp <= 90 then return 1 end if
  if cp >= 97 and cp <= 122 then return 1 end if
  if cp == 95 then return 1 end if
  return 2
end function

// Find the contiguous word or punctuation span containing a selected cell.
// @param state Terminal view and its emulator state.
// @param line Absolute line index counting from the oldest retained row.
// @param col Zero-based cell column.
function _wordBounds(state, line, col)
  klass = _cellClass(_absCell(state.vt, line, col).cp)
  if klass == 0 then return [-1, -1] end if
  first = col
  while first > 0 and _cellClass(_absCell(state.vt, line, first - 1).cp) == klass
    first = first - 1
  end while
  last = col
  while last < state.cols - 1 and _cellClass(_absCell(state.vt, line, last + 1).cp) == klass
    last = last + 1
  end while
  return [first, last]
end function

// Order the selection endpoints independently of the drag direction.
// @param state Terminal view and its emulator state.
function _selBounds(state)
  firstLine = state.selAnchorLine
  firstCol = state.selAnchorCol
  lastLine = state.selLine
  lastCol = state.selCol
  if lastLine < firstLine or (lastLine == firstLine and lastCol < firstCol) then
    firstLine = state.selLine
    firstCol = state.selCol
    lastLine = state.selAnchorLine
    lastCol = state.selAnchorCol
  end if
  return [firstLine, firstCol, lastLine, lastCol]
end function

// Determine the selected column range on one absolute line.
// @param state Terminal view and its emulator state.
// @param line Absolute line index counting from the oldest retained row.
function _selectionColumns(state, line)
  if not state.selActive then return [-1, -1] end if
  bounds = _selBounds(state)
  if line < bounds[0] or line > bounds[2] then return [-1, -1] end if
  colFrom = 0
  colTo = state.cols
  if line == bounds[0] then colFrom = bounds[1] end if
  if line == bounds[2] then colTo = bounds[3] + 1 end if
  if colTo > state.cols then colTo = state.cols end if
  if colTo <= colFrom then return [-1, -1] end if
  return [colFrom, colTo]
end function

// Collect the selected terminal text as bytes for clipboard export.
// @param state Terminal view and its emulator state.
function _selectionText(state)
  if not state.selActive then return bytes(0) end if
  bounds = _selBounds(state)
  firstLine = bounds[0]
  firstCol = bounds[1]
  lastLine = bounds[2]
  lastCol = bounds[3]
  buffer = bytes(0)
  line = firstLine
  while line <= lastLine
    colFrom = 0
    colTo = state.cols
    if line == firstLine then colFrom = firstCol end if
    if line == lastLine then colTo = lastCol + 1 end if
    if colTo > state.cols then colTo = state.cols end if
    text = bytes(0)
    col = colFrom
    while col < colTo
      cell = _absCell(state.vt, line, col)
      if cell.cp > 32 then
        text = text + bytes(vt.glyphText(cell.cp))
      else if cell.cp != vt.WIDE_TAIL then
        text = text + bytes(1, 32)
      end if
      col = col + 1
    end while
    trim = len(text)
    while trim > 0 and text[trim - 1] == 32
      trim = trim - 1
    end while
    i = 0
    while i < trim
      buffer = buffer + bytes(1, text[i])
      i = i + 1
    end while
    if line < lastLine then
      buffer = buffer + bytes(1, 13)
      buffer = buffer + bytes(1, 10)
    end if
    line = line + 1
  end while
  return buffer
end function

// Normalize clipboard line endings for terminal input.
// @param text Clipboard text before newline conversion.
function _pasteText(text)
  data = bytes(text)
  buffer = bytes(0)
  i = 0
  while i < len(data)
    byte = data[i]
    if byte == 10 then
      previous = 0
      if i > 0 then previous = data[i - 1] end if
      if previous != 13 then buffer = buffer + bytes(1, 13) end if
    else if byte == 13 then
      buffer = buffer + bytes(1, 13)
    else
      buffer = buffer + bytes(1, byte)
    end if
    i = i + 1
  end while
  return buffer
end function

// Return the virtual terminal model or void for an absent view.
// @param state Terminal view and its emulator state.
function screen(state)
  if state is void then return void end if
  return state.vt
end function

// Read the current cursor line for prompt detection.
// @param state Terminal view and its emulator state.
function promptLine(state)
  if state is void then return "" end if
  screen = state.vt
  if screen.rows <= 0 then return "" end if
  row = screen.cursorRow
  if row < 0 or row >= screen.rows then return "" end if
  return vt.line(screen, row)
end function

// Find the column immediately after the last nonblank character.
// @param screen Virtual terminal screen with its scrollback history.
// @param line Absolute line index counting from the oldest retained row.
function _rowEnd(screen, line)
  endCol = screen.cols
  while endCol > 0
    if _absCell(screen, line, endCol - 1).cp > 32 then break end if
    endCol = endCol - 1
  end while
  return endCol
end function

// Select the last occupied rows. A void result means the UTF-8 byte budget
// was exhausted, never a successful truncated read.
// @param state Terminal view and its emulator state.
// @param maxLines Upper bound on the number of terminal lines to return.
// @param maxBytes Maximum encoded size of the terminal excerpt.
function visibleText(state, maxLines, maxBytes = 0)
  if state is void then return "" end if
  if typeof(maxLines) != "int" or maxLines <= 0 then maxLines = 200 end if
  if maxLines > 2000 then maxLines = 2000 end if
  screen = state.vt
  total = vt.historyCount(screen) + screen.rows
  while total > 0 and _rowEnd(screen, total - 1) == 0
    total = total - 1
  end while
  first = total - maxLines
  if first < 0 then first = 0 end if
  text = sb.StringBuilder.withCapacity(1024)
  line = first
  while line < total
    if line > first then text.appendString("\n") end if
    endCol = _rowEnd(screen, line)
    col = 0
    while col < endCol
      cp = _absCell(screen, line, col).cp
      if cp > 32 then
        text.appendString(vt.glyphText(cp))
      else if cp != vt.WIDE_TAIL then
        text.appendString(" ")
      end if
      col = col + 1
    end while
    if maxBytes > 0 and text.len() > maxBytes then return void end if
    line = line + 1
  end while
  return text.toString()
end function

// Feed remote output to the virtual terminal while maintaining the scrollback view.
// @param state Terminal view and its emulator state.
// @param data Output bytes received from the remote shell.
function write(state, data)
  if state is void then return 0 end if
  before = vt.historyCount(state.vt)
  scrolled = state.vt.rowsScrolled
  wasAlt = state.vt.altActive
  vt.feed(state.vt, data)
  history = vt.historyCount(state.vt)
  moved = state.vt.rowsScrolled - scrolled
  if wasAlt != state.vt.altActive then
    state.scrollOffset = 0
    state.selActive = false
  else
    if state.scrollOffset > 0 then
      state.scrollOffset = state.scrollOffset + moved
      if state.scrollOffset > history then state.scrollOffset = history end if
    end if
    dropped = before + moved - history
    if state.selActive and dropped > 0 then
      state.selAnchorLine = state.selAnchorLine - dropped
      state.selLine = state.selLine - dropped
      if state.selAnchorLine < 0 or state.selLine < 0 then state.selActive = false end if
    end if
  end if
  state.dirty = true
  return 0
end function

// Drain pending keyboard and paste input for the session writer.
// @param state Terminal view and its emulator state.
function takeInput(state)
  if state is void then return bytes(0) end if
  if len(state.input) == 0 then return bytes(0) end if
  result = bytes(0)
  i = 0
  while i < len(state.input)
    result = result + state.input[i]
    i = i + 1
  end while
  state.input = []
  return result
end function

// Read and reset the pending terminal size change flag.
// @param state Terminal view and its emulator state.
function takeSizeDirty(state)
  if state is void then return false end if
  was = state.sizeDirty
  state.sizeDirty = false
  return was
end function


// Limit a numeric value to the inclusive interval.
// @param value Numeric input to constrain.
// @param first Inclusive lower bound.
// @param last Inclusive upper bound.
function _clamp(value, first, last)
  if value < first then return first end if
  if value > last then return last end if
  return value
end function

// Recompute the cell grid from the viewport and current font measurements.
// @param state Terminal view and its emulator state.
function _layout(state)
  cols = _clamp((state.width - SCROLLBAR_W) div state.cellW, 1, 512)
  rows = _clamp(state.height div state.cellH, 1, 256)
  if cols != state.cols or rows != state.rows then
    vt.resize(state.vt, cols, rows)
    state.cols = cols
    state.rows = rows
    state.selActive = false
    state.dragging = false
    state.sbDragging = false
    state.scrollOffset = _clamp(state.scrollOffset, 0, vt.historyCount(state.vt))
    state.sizeDirty = true
  end if
  state.dirty = true
  return 0
end function

// Create a terminal view and initialize its grid on the shared surface.
// @param window MiniGui presentation surface used for drawing.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
// @param width Available width in pixels.
// @param height Available height in pixels.
function create(window, x, y, width, height)
  state = Term(window, vt.new(80, 24), x, y, width, height, 8, 18, 16, 80, 24)
  setFont(state, "", 16)
  return state
end function

// Change the configured terminal font and recalculate cell dimensions.
// @param state Terminal view and its emulator state.
// @param face Monospaced font family requested by the user.
// @param size Font height at the reference display scale.
function setFont(state, face, size)
  if state is void then return 0 end if
  if face == "" then face = "monospace" end if
  // Backends map the generic family to their default fixed-width typeface.
  if face == "Consolas" then face = "monospace" end if
  state.face = face
  state.fontHeight = _clamp(size, 8, 32)
  return updateDpi(state)
end function

// Remeasure the selected font at the surface's current display scale.
// @param state Terminal view and its emulator state.
function updateDpi(state)
  state.glyphSize = _clamp((state.fontHeight * surface.dpi(state.window) + 48) div 96, 8, 96)
  state.cellW = _clamp(surface.measureText(state.window, "M", state.glyphSize, false, state.face), 1, 96)
  state.cellH = (state.glyphSize * 5 + 2) div 4
  return _layout(state)
end function

// Move and resize the terminal viewport and update its grid.
// @param state Terminal view and its emulator state.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
// @param width Available width in pixels.
// @param height Available height in pixels.
function move(state, x, y, width, height)
  if state is void then return 0 end if
  if state.x == x and state.y == y and state.width == width and state.height == height then return 0 end if
  state.x = x
  state.y = y
  state.width = width
  state.height = height
  return _layout(state)
end function

// Direct keyboard input to the terminal's drawing surface.
// @param state Terminal view and its emulator state.
function focus(state)
  if state is void then return 0 end if
  surface.focus(state.window)
  state.dirty = true
  return 0
end function

// Update terminal visibility and schedule the next repaint.
// @param state Terminal view and its emulator state.
// @param visible True to display the control and false to hide it.
function show(state, visible)
  if state is void then return 0 end if
  if state.visible == visible then return 0 end if
  state.visible = visible
  state.dragging = false
  state.sbDragging = false
  state.dirty = true
  return 0
end function

// Hide the terminal and discard queued input when the session is disposed.
// @param state Terminal view and its emulator state.
function destroy(state)
  if state is void then return 0 end if
  state.visible = false
  state.input = []
  state.vt = void
  return 0
end function

// Convert a surface pointer position to a terminal row and column.
// @param state Terminal view and its emulator state.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
function _cellFromPoint(state, x, y)
  col = _clamp((x - state.x) div state.cellW, 0, state.cols - 1)
  row = _clamp((y - state.y) div state.cellH, 0, state.rows - 1)
  if _cellFor(state.vt, state.scrollOffset, row, col).cp == vt.WIDE_TAIL and col > 0 then col = col - 1 end if
  return [_lineAt(state, row), col]
end function

// Copy the current text selection to the system clipboard.
// @param state Terminal view and its emulator state.
function _copy(state)
  data = _selectionText(state)
  if len(data) > 0 then surface.setClipboardText(state.window, b.decodeUtf8(data)) end if
  return 0
end function

// Return to live output and enqueue the supplied input bytes.
// @param state Terminal view and its emulator state.
// @param data Nonempty terminal input to add to the send queue.
function _queue(state, data)
  if len(data) == 0 then return 0 end if
  if state.scrollOffset != 0 then
    state.scrollOffset = 0
    state.dirty = true
  end if
  return _appendInput(state, data)
end function

// Read the clipboard and enqueue normalized terminal input.
// @param state Terminal view and its emulator state.
function _paste(state)
  text = try(surface.getClipboardText(state.window))
  if typeof(text) != "string" or text == "" then return 0 end if
  return _queue(state, _pasteText(text))
end function

// Set the scrollback position within the retained history.
// @param state Terminal view and its emulator state.
// @param offset Requested number of lines above the live viewport.
function _scroll(state, offset)
  next = _clamp(offset, 0, vt.historyCount(state.vt))
  if state.scrollOffset == next then return 0 end if
  state.scrollOffset = next
  state.dirty = true
  return 0
end function

// Handle local shortcuts and translate navigation keys for the remote terminal.
// @param state Terminal view and its emulator state.
// @param event Keyboard event with key and modifier state.
function _key(state, event)
  key = event.key
  if event.text != "" then return _queue(state, bytes(event.text)) end if
  if event.alt and (key == 115 or key == 32) then return 0 end if
  if event.shift and not event.alt then
    if key == VK_INSERT or (event.ctrl and key == 86) then return _paste(state) end if
    if event.ctrl and key == 67 then return _copy(state) end if
    if key == VK_TAB then return _queue(state, bytes("\x1b[Z")) end if
  end if
  special = keyText(key, event.shift, event.ctrl, event.alt)
  if special != "" then return _queue(state, bytes(special)) end if
  prefix = bytes(0)
  if event.alt then prefix = bytes(1, 27) end if
  if event.ctrl then
    if key >= 65 and key <= 90 then return _queue(state, prefix + bytes(1, key - 64)) end if
    if key == 32 or key == 50 then return _queue(state, prefix + bytes(1, 0)) end if
    if key == 219 or key == 91 then key = 27
    else if key == 220 or key == 92 then key = 28
    else if key == 221 or key == 93 then key = 29
    else if key == 54 then key = 30
    else if key == 189 or key == 45 then key = 31 end if
  end if
  if key == 3 then return _queue(state, bytes(1, 3)) end if
  if key == 8 or key == 9 or key == 13 or (key >= 27 and key <= 31) then
    return _queue(state, prefix + vt.inputBytes(key))
  end if
  if event.alt and key >= 65 and key <= 90 then
    if not event.shift then key = key + 32 end if
    return _queue(state, prefix + bytes(1, key))
  end if
  return 0
end function

// Test whether a surface coordinate lies inside the visible terminal.
// @param state Terminal view and its emulator state.
// @param x Horizontal position in parent pixels.
// @param y Vertical position in parent pixels.
function contains(state, x, y)
  return state is void == false and state.visible and x >= state.x and y >= state.y and x < state.x + state.width and y < state.y + state.height
end function

// Process terminal keyboard, text input, selection and scrolling events.
// @param state Terminal view and its emulator state.
// @param event Desktop input event routed to this terminal.
function onEvent(state, event)
  if state is void or not state.visible then return 0 end if
  if event.kind == "key" then return _key(state, event) end if
  if event.kind == "captureLost" then
    state.dragging = false
    state.sbDragging = false
    return 0
  end if
  inside = contains(state, event.x, event.y)
  if event.kind == "wheel" and inside then return _scroll(state, state.scrollOffset + event.key * 3) end if
  if event.kind == "mouseup" and event.key == 3 and inside then return _paste(state) end if
  if event.kind == "mouse" and event.key == 1 and inside then
    if event.x >= state.x + state.width - SCROLLBAR_W then
      geometry = scrollbarGeometry(vt.historyCount(state.vt), state.rows, state.scrollOffset, state.height)
      if not geometry[0] then return 0 end if
      y = event.y - state.y
      if y < geometry[1] then return _scroll(state, state.scrollOffset + state.rows) end if
      if y >= geometry[1] + geometry[2] then return _scroll(state, state.scrollOffset - state.rows) end if
      state.sbDragging = true
      state.sbGrab = y - geometry[1]
      return 0
    end if
    point = _cellFromPoint(state, event.x, event.y)
    state.selAnchorLine = point[0]
    state.selAnchorCol = point[1]
    state.selLine = point[0]
    state.selCol = point[1]
    state.selActive = false
    state.dragging = event.clickCount < 2
    if event.clickCount >= 2 then
      bounds = _wordBounds(state, point[0], point[1])
      if bounds[0] >= 0 then
        state.selAnchorCol = bounds[0]
        state.selCol = bounds[1]
        state.selActive = true
        _copy(state)
      end if
    end if
    state.dirty = true
    return 0
  end if
  if event.kind == "move" then
    if state.sbDragging then
      history = vt.historyCount(state.vt)
      geometry = scrollbarGeometry(history, state.rows, state.scrollOffset, state.height)
      span = state.height - geometry[2]
      if span > 0 then
        target = _clamp(event.y - state.y - state.sbGrab, 0, span)
        return _scroll(state, (history * (span - target)) div span)
      end if
    else if state.dragging then
      point = _cellFromPoint(state, event.x, event.y)
      state.selLine = point[0]
      state.selCol = point[1]
      state.selActive = point[0] != state.selAnchorLine or point[1] != state.selAnchorCol
      state.dirty = true
    end if
  end if
  if event.kind == "mouseup" and event.key == 1 then
    if state.dragging then _copy(state) end if
    state.dragging = false
    state.sbDragging = false
  end if
  return 0
end function

// Resolve a cell's color pair and apply reverse video when enabled.
// @param cell Terminal cell carrying color and rendition attributes.
function _colors(cell)
  foreground = _fgColor(cell)
  background = _bgColor(cell)
  if (cell.flags & vt.F_REVERSE) != 0 then return [background, foreground] end if
  return [foreground, background]
end function

// Paint the visible terminal grid, selection, cursor and scrollback indicator.
// @param state Terminal view and its emulator state.
function render(state)
  if state is void or not state.visible then return 0 end if
  window = state.window
  surface.clip(window, state.x, state.y, state.width, state.height)
  surface.rect(window, state.x, state.y, state.width, state.height, 0)
  for row = 0 to state.rows - 1
    y = state.y + row * state.cellH
    selected = _selectionColumns(state, _lineAt(state, row))
    run = ""
    runX = 0
    runColor = 0
    for col = 0 to state.cols - 1
      cell = _cellFor(state.vt, state.scrollOffset, row, col)
      colors = _colors(cell)
      foreground = colors[0]
      background = colors[1]
      x = state.x + col * state.cellW
      if selected[0] >= 0 and col >= selected[0] and col < selected[1] then background = 0x264f78 end if
      if background != 0 then surface.rect(window, x, y, state.cellW, state.cellH, background) end if
      if (cell.flags & vt.F_UNDERLINE) != 0 then surface.rect(window, x, y + state.cellH - 2, state.cellW, 1, foreground) end if
      if cell.cp <= 32 or cell.cp >= 127 or foreground != runColor then
        if run != "" then surface.textFont(window, runX, y, run, runColor, state.glyphSize, false, state.face) end if
        run = ""
      end if
      if cell.cp > 32 then
        glyph = vt.glyphText(cell.cp)
        if cell.cp < 127 then
          if run == "" then
            runX = x
            runColor = foreground
          end if
          run = run + glyph
        else
          surface.textFont(window, x, y, glyph, foreground, state.glyphSize, false, state.face)
        end if
      end if
    end for
    if run != "" then surface.textFont(window, runX, y, run, runColor, state.glyphSize, false, state.face) end if
  end for
  if state.vt.cursorVisible and state.scrollOffset == 0 then
    x = state.x + state.vt.cursorCol * state.cellW
    y = state.y + state.vt.cursorRow * state.cellH
    surface.rect(window, x, y, state.cellW, state.cellH, 0xe5e5e5)
    cursor = state.vt.cells[state.vt.cursorRow * state.cols + state.vt.cursorCol]
    if cursor.cp > 32 then
      surface.textFont(window, x, y, vt.glyphText(cursor.cp), 0, state.glyphSize, false, state.face)
    end if
  end if
  geometry = scrollbarGeometry(vt.historyCount(state.vt), state.rows, state.scrollOffset, state.height)
  if geometry[0] then
    x = state.x + state.width - SCROLLBAR_W
    surface.rect(window, x, state.y, SCROLLBAR_W, state.height, 0x161b22)
    surface.rect(window, x + 2, state.y + geometry[1], SCROLLBAR_W - 4, geometry[2], 0x57616f)
  end if
  surface.resetClip(window)
  state.dirty = false
  return 0
end function
