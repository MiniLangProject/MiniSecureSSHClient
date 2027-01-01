/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// VT100/xterm screen model: a fixed grid of cells plus the escape-sequence
// parser that updates it. Rendering and input live in ui.terminal; this module
// has no Win32 dependency so it can be tested headless.
package terminal.vt

import std.string as str

// Palette index that selects the default foreground colour.
const DEFAULT_FG = 256
// Palette index that selects the default background colour.
const DEFAULT_BG = 257
// @internal
const MAX_SCROLLBACK = 2000
// Maximum parameter count accepted for a terminal control sequence.
const MAX_CSI_PARAMS = 32
// Occupied by the preceding double-width glyph.
const WIDE_TAIL = 0

// Cell attribute bit for bold text.
const F_BOLD = 1
// Cell attribute bit for underlined text.
const F_UNDERLINE = 2
// Cell attribute bit for reverse video.
const F_REVERSE = 4
// Cell attribute bit for dimmed text.
const F_DIM = 8
// @internal
const F_ITALIC = 16

// One screen cell: code point, foreground, background and attribute flags.
struct Cell
  // Unicode code point shown in this cell.
  cp,
  // Foreground palette index, or DEFAULT_FG for the default colour.
  fg,
  // Background palette index, or DEFAULT_BG for the default colour.
  bg,
  // Bit mask of the F_BOLD, F_UNDERLINE and related attribute bits.
  flags
end struct

// Parser states.
const ST_TEXT = 0
// @internal
const ST_ESC = 1
// @internal
const ST_CSI = 2
// @internal
const ST_OSC = 3
// @internal
const ST_OSC_ESC = 4
// @internal
const ST_ESC_DESIGNATE = 5

// Terminal screen model: grid, cursor, pen, scrollback, alternate screen and parser state.
struct Screen
  // Width of the grid in character columns.
  cols,
  // Height of the grid in character rows.
  rows,
  // Row-major list of exactly cols * rows Cell values.
  cells,
  // Zero-based row index of the cursor.
  cursorRow,
  // Zero-based column index of the cursor.
  cursorCol,
  // Foreground palette index applied to newly written cells.
  penFg,
  // Background palette index applied to newly written cells.
  penBg,
  // Attribute flag mask applied to newly written cells.
  penFlags,
  // Cursor row saved by ESC 7 or CSI s.
  savedRow,
  // Cursor column saved by ESC 7 or CSI s.
  savedCol,
  // Foreground index saved by CSI s.
  savedFg,
  // Background index saved by CSI s.
  savedBg,
  // Attribute flags saved by CSI s.
  savedFlags,
  // Zero-based first row of the scrolling region.
  scrollTop,
  // Zero-based last row of the scrolling region.
  scrollBottom,
  // Set when the next printable character must wrap to a new line.
  wrapPending,
  // Current escape-sequence parser state, one of the ST_* constants.
  state,
  // Numeric parameters gathered for the running CSI sequence.
  csiParams,
  // Digits of the CSI parameter currently being accumulated.
  csiValue,
  // True when the running CSI sequence was introduced by a question mark.
  csiPrivate,
  // Number of UTF-8 continuation bytes still expected.
  utf8Need,
  // Unused scratch slot; UTF-8 state is kept in utf8Code instead.
  utf8Value,
  // Code point assembled so far from the current UTF-8 sequence.
  utf8Code,
  // Ring of rows pushed off the top. Each entry is a list of Cells.
  scrollback,
  // Ring index of the oldest retained scrollback row.
  historyStart,
  // Number of scrollback rows currently available.
  historySize,
  // Total rows pushed since creation, including rows evicted from the ring.
  rowsScrolled,
  // True while the alternate screen buffer is in use.
  altActive,
  // Main-buffer cells saved while the alternate screen is active.
  mainCells,
  // Main-buffer cursor row restored when the alternate screen is left.
  mainRow,
  // Main-buffer cursor column restored when the alternate screen is left.
  mainCol,
  // Pending line wrap saved when switching away from the main screen.
  mainWrap,
  // Cursor visibility set by DEC private mode 25.
  cursorVisible,
  // Automatic line wrap set by DEC private mode 7.
  autoWrap,
  // Active character set: 0 for ASCII, 1 for the VT100 graphics set.
  charset,
  // Escape byte kept while waiting for the charset designator byte.
  escByte,
  // Set when the grid changed since the renderer last cleared the flag.
  dirty
end struct

// Creates a blank screen with the given grid size.
// @param cols Number of columns.
// @param rows Number of rows.
function new(cols = 80, rows = 24)
  s = Screen(cols, rows, [], 0, 0, DEFAULT_FG, DEFAULT_BG, 0, 0, 0, DEFAULT_FG, DEFAULT_BG, 0,
    0, rows - 1, false, ST_TEXT, [], 0, false, 0, 0, 0, array(MAX_SCROLLBACK), 0, 0, 0, false, [], 0, 0, false, true, true, 0, 0, true)
  s.cells = _blankCells(s)
  return s
end function

// @internal
function _blankCell()
  return Cell(32, DEFAULT_FG, DEFAULT_BG, 0)
end function

// @internal
function _blankCells(s)
  return array(s.cols * s.rows, _blankCell())
end function

// @internal
function _index(s, row, col)
  return row * s.cols + col
end function

// @internal
function _cellAt(s, row, col)
  if row < 0 or row >= s.rows or col < 0 or col >= s.cols then return _blankCell() end if
  return s.cells[_index(s, row, col)]
end function

// @internal
function _setCell(s, row, col, cell)
  if row < 0 or row >= s.rows or col < 0 or col >= s.cols then return 0 end if
  s.cells[_index(s, row, col)] = cell
  s.dirty = true
  return 0
end function

// Marks the screen as not yet consumed by a renderer.
// @internal
function takeDirty(s)
  was = s.dirty
  s.dirty = false
  return was
end function

// @internal
function _blankSpan(s, row, start, count)
  col = start
  while col < start + count and col < s.cols
    _clearGlyph(s, row, col)
    _setCell(s, row, col, _blankCell())
    col = col + 1
  end while
  return 0
end function

// @internal
function _scrollUp(s, top, bottom, count)
  if top < 0 then top = 0 end if
  if bottom >= s.rows then bottom = s.rows - 1 end if
  if top >= bottom or count <= 0 then return 0 end if
  visible = bottom - top + 1
  if count > visible then count = visible end if
  if top == 0 and not s.altActive then
    for i = 0 to count - 1
      index = (s.historyStart + s.historySize) % MAX_SCROLLBACK
      s.scrollback[index] = _rowCells(s, i)
      if s.historySize == MAX_SCROLLBACK then
        s.historyStart = (s.historyStart + 1) % MAX_SCROLLBACK
      else
        s.historySize = s.historySize + 1
      end if
      s.rowsScrolled = s.rowsScrolled + 1
    end for
  end if
  row = top
  while row <= bottom - count
    col = 0
    while col < s.cols
      s.cells[_index(s, row, col)] = s.cells[_index(s, row + count, col)]
      col = col + 1
    end while
    row = row + 1
  end while
  row = bottom - count + 1
  while row <= bottom
    _blankSpan(s, row, 0, s.cols)
    row = row + 1
  end while
  s.dirty = true
  return 0
end function

// @internal
function _scrollDown(s, top, bottom, count)
  if top < 0 then top = 0 end if
  if bottom >= s.rows then bottom = s.rows - 1 end if
  if top >= bottom or count <= 0 then return 0 end if
  visible = bottom - top + 1
  if count > visible then count = visible end if
  row = bottom
  while row >= top + count
    col = 0
    while col < s.cols
      s.cells[_index(s, row, col)] = s.cells[_index(s, row - count, col)]
      col = col + 1
    end while
    row = row - 1
  end while
  row = top
  while row < top + count
    _blankSpan(s, row, 0, s.cols)
    row = row + 1
  end while
  s.dirty = true
  return 0
end function

// @internal
function _rowCells(s, row)
  cells = array(s.cols)
  for col = 0 to s.cols - 1
    cells[col] = s.cells[_index(s, row, col)]
  end for
  return cells
end function

// @internal
function _rowText(s, row)
  text = ""
  col = 0
  while col < s.cols
    cp = _cellAt(s, row, col).cp
    if cp != WIDE_TAIL then text = text + _utf8(cp) end if
    col = col + 1
  end while
  return _trimEnd(text)
end function

// @internal
function _trimEnd(text)
  n = len(text)
  while n > 0
    ch = str.substr(text, n - 1, 1)
    if ch != " " and ch != "\t" and ch != "\r" then break end if
    n = n - 1
  end while
  if n == len(text) then return text end if
  return str.substr(text, 0, n)
end function

// Plain text of the visible screen, one line per row.
// @internal
function dump(s)
  text = ""
  row = 0
  while row < s.rows
    text = text + _rowText(s, row)
    if row < s.rows - 1 then text = text + "\n" end if
    row = row + 1
  end while
  return text
end function

// Returns the text of one visible row.
// @param s The screen model.
// @param row The row index.
function line(s, row)
  return _rowText(s, row)
end function

// @internal
function _utf8(cp)
  if cp < 0 then cp = 63 end if
  if cp < 128 then
    buf = bytes(1, 0)
    buf[0] = cp
    return decode(buf)
  end if
  if cp < 2048 then
    buf = bytes(2, 0)
    buf[0] = 192 + (cp >> 6)
    buf[1] = 128 + (cp & 63)
    return decode(buf)
  end if
  if cp < 65536 then
    buf = bytes(3, 0)
    buf[0] = 224 + (cp >> 12)
    buf[1] = 128 + ((cp >> 6) & 63)
    buf[2] = 128 + (cp & 63)
    return decode(buf)
  end if
  buf = bytes(4, 0)
  buf[0] = 240 + (cp >> 18)
  buf[1] = 128 + ((cp >> 12) & 63)
  buf[2] = 128 + ((cp >> 6) & 63)
  buf[3] = 128 + (cp & 63)
  return decode(buf)
end function

// @internal
function _wide(cp)
  return (cp >= 0x1100 and cp <= 0x115F) or (cp >= 0x2E80 and cp <= 0xA4CF and cp != 0x303F) or
    (cp >= 0xAC00 and cp <= 0xD7A3) or (cp >= 0xF900 and cp <= 0xFAFF) or
    (cp >= 0xFE10 and cp <= 0xFE19) or (cp >= 0xFE30 and cp <= 0xFE6F) or
    (cp >= 0xFF01 and cp <= 0xFF60) or (cp >= 0xFFE0 and cp <= 0xFFE6) or
    (cp >= 0x20000 and cp <= 0x3FFFD)
end function

// Clear both cells of an overwritten wide glyph.
// @param s Terminal emulator state to update.
// @param row Row containing the glyph to clear.
// @param col Column occupied by either half of the glyph.
function _clearGlyph(s, row, col)
  if _cellAt(s, row, col).cp == WIDE_TAIL then
    _setCell(s, row, col - 1, _blankCell())
  end if
  if col + 1 < s.cols and _cellAt(s, row, col + 1).cp == WIDE_TAIL then
    _setCell(s, row, col + 1, _blankCell())
  end if
end function

// Write a Unicode code point at the cursor with the active rendition and wrapping rules.
// @param s Terminal emulator state to update.
// @param cp Unicode code point to place at the cursor.
function _putChar(s, cp)
  wide = _wide(cp)
  if s.autoWrap and (s.wrapPending or (wide and s.cursorCol == s.cols - 1)) then
    s.cursorCol = 0
    _lineFeed(s)
    s.wrapPending = false
  end if
  if s.cursorCol >= s.cols then s.cursorCol = s.cols - 1 end if
  _clearGlyph(s, s.cursorRow, s.cursorCol)
  if wide and s.cursorCol == s.cols - 1 then
    cp = 0xFFFD
    wide = false
  end if
  if wide then _clearGlyph(s, s.cursorRow, s.cursorCol + 1) end if
  _setCell(s, s.cursorRow, s.cursorCol, Cell(cp, s.penFg, s.penBg, s.penFlags))
  s.cursorCol = s.cursorCol + 1
  if wide then
    _setCell(s, s.cursorRow, s.cursorCol, Cell(WIDE_TAIL, s.penFg, s.penBg, s.penFlags))
    s.cursorCol = s.cursorCol + 1
  end if
  if s.cursorCol >= s.cols then
    s.cursorCol = s.cols - 1
    s.wrapPending = true
  end if
  return 0
end function

// @internal
function _lineFeed(s)
  if s.cursorRow == s.scrollBottom then
    _scrollUp(s, s.scrollTop, s.scrollBottom, 1)
  else
    if s.cursorRow < s.rows - 1 then s.cursorRow = s.cursorRow + 1 end if
  end if
  s.wrapPending = false
  s.dirty = true
  return 0
end function

// @internal
function _reverseIndex(s)
  if s.cursorRow == s.scrollTop then
    _scrollDown(s, s.scrollTop, s.scrollBottom, 1)
  else
    if s.cursorRow > 0 then s.cursorRow = s.cursorRow - 1 end if
  end if
  s.wrapPending = false
  return 0
end function

// @internal
function _param(s, index, fallback)
  if index >= len(s.csiParams) then return fallback end if
  value = s.csiParams[index]
  if value <= 0 then return fallback end if
  return value
end function

// @internal
function _eraseInLine(s, mode)
  if mode == 1 then
    _blankSpan(s, s.cursorRow, 0, s.cursorCol + 1)
  else if mode == 2 then
    _blankSpan(s, s.cursorRow, 0, s.cols)
  else
    _blankSpan(s, s.cursorRow, s.cursorCol, s.cols - s.cursorCol)
  end if
  return 0
end function

// @internal
function _eraseInDisplay(s, mode)
  if mode == 3 then
    if not s.altActive then
      s.scrollback = array(MAX_SCROLLBACK)
      s.historyStart = 0
      s.historySize = 0
    end if
    return 0
  end if
  if mode == 2 then
    row = 0
    while row < s.rows
      _blankSpan(s, row, 0, s.cols)
      row = row + 1
    end while
    return 0
  end if
  if mode == 1 then
    row = 0
    while row < s.cursorRow
      _blankSpan(s, row, 0, s.cols)
      row = row + 1
    end while
    _eraseInLine(s, 1)
    return 0
  end if
  _eraseInLine(s, 0)
  row = s.cursorRow + 1
  while row < s.rows
    _blankSpan(s, row, 0, s.cols)
    row = row + 1
  end while
  return 0
end function

// @internal
function _altEnter(s)
  if s.altActive then return 0 end if
  s.mainCells = s.cells
  s.mainRow = s.cursorRow
  s.mainCol = s.cursorCol
  s.mainWrap = s.wrapPending
  s.wrapPending = false
  s.altActive = true
  s.cells = _blankCells(s)
  s.cursorRow = 0
  s.cursorCol = 0
  s.dirty = true
  return 0
end function

// @internal
function _altLeave(s)
  if not s.altActive then return 0 end if
  s.cells = s.mainCells
  s.cursorRow = s.mainRow
  s.cursorCol = s.mainCol
  s.wrapPending = s.mainWrap
  s.mainCells = []
  s.altActive = false
  s.dirty = true
  return 0
end function

// @internal
function _sgr(s)
  if len(s.csiParams) == 0 then
    s.penFg = DEFAULT_FG
    s.penBg = DEFAULT_BG
    s.penFlags = 0
    return 0
  end if
  i = 0
  while i < len(s.csiParams)
    p = s.csiParams[i]
    if p == 0 then
      s.penFg = DEFAULT_FG
      s.penBg = DEFAULT_BG
      s.penFlags = 0
    else if p == 1 then s.penFlags = s.penFlags | F_BOLD
    else if p == 2 then s.penFlags = s.penFlags | F_DIM
    else if p == 3 then s.penFlags = s.penFlags | F_ITALIC
    else if p == 4 then s.penFlags = s.penFlags | F_UNDERLINE
    else if p == 7 then s.penFlags = s.penFlags | F_REVERSE
    else if p == 22 then s.penFlags = s.penFlags & (0 - 1 - F_BOLD) & (0 - 1 - F_DIM)
    else if p == 23 then s.penFlags = s.penFlags & (0 - 1 - F_ITALIC)
    else if p == 24 then s.penFlags = s.penFlags & (0 - 1 - F_UNDERLINE)
    else if p == 27 then s.penFlags = s.penFlags & (0 - 1 - F_REVERSE)
    else if p >= 30 and p <= 37 then s.penFg = p - 30
    else if p == 39 then s.penFg = DEFAULT_FG
    else if p >= 40 and p <= 47 then s.penBg = p - 40
    else if p == 49 then s.penBg = DEFAULT_BG
    else if p >= 90 and p <= 97 then s.penFg = p - 90 + 8
    else if p >= 100 and p <= 107 then s.penBg = p - 100 + 8
    else if p == 38 or p == 48 then
      // 38;5;n or 38;2;r;g;b
      if i + 1 < len(s.csiParams) then
        kind = s.csiParams[i + 1]
        if kind == 5 and i + 2 < len(s.csiParams) then
          value = s.csiParams[i + 2]
          if p == 38 then s.penFg = value else s.penBg = value end if
          i = i + 2
        else if kind == 2 and i + 4 < len(s.csiParams) then
          // Truecolor is reduced to the nearest xterm cube entry.
          r = s.csiParams[i + 2]
          g = s.csiParams[i + 3]
          bl = s.csiParams[i + 4]
          approx = 16 + 36 * _channel(r) + 6 * _channel(g) + _channel(bl)
          if p == 38 then s.penFg = approx else s.penBg = approx end if
          i = i + 4
        end if
      end if
    end if
    i = i + 1
  end while
  return 0
end function

// @internal
function _channel(value)
  if value < 0 then return 0 end if
  if value > 255 then return 5 end if
  if value < 48 then return 0 end if
  if value < 115 then return 1 end if
  return (value - 35) div 40
end function

// @internal
function _setScrollRegion(s, top, bottom)
  if top < 1 then top = 1 end if
  if bottom < 1 or bottom > s.rows then bottom = s.rows end if
  if top >= bottom then return 0 end if
  s.scrollTop = top - 1
  s.scrollBottom = bottom - 1
  s.cursorRow = s.scrollTop
  s.cursorCol = 0
  return 0
end function

// @internal
function _csiDispatch(s, code)
  c = code
  if c == 65 then
    // A: cursor up
    n = _param(s, 0, 1)
    s.cursorRow = s.cursorRow - n
    if s.cursorRow < s.scrollTop then s.cursorRow = s.scrollTop end if
  else if c == 66 then
    n = _param(s, 0, 1)
    s.cursorRow = s.cursorRow + n
    if s.cursorRow > s.scrollBottom then s.cursorRow = s.scrollBottom end if
  else if c == 67 then
    n = _param(s, 0, 1)
    s.cursorCol = s.cursorCol + n
    if s.cursorCol > s.cols - 1 then s.cursorCol = s.cols - 1 end if
  else if c == 68 then
    n = _param(s, 0, 1)
    s.cursorCol = s.cursorCol - n
    if s.cursorCol < 0 then s.cursorCol = 0 end if
  else if c == 69 then
    n = _param(s, 0, 1)
    s.cursorCol = 0
    i = 0
    while i < n
      _lineFeed(s)
      i = i + 1
    end while
  else if c == 70 then
    n = _param(s, 0, 1)
    s.cursorCol = 0
    i = 0
    while i < n
      _reverseIndex(s)
      i = i + 1
    end while
  else if c == 71 then
    n = _param(s, 0, 1)
    s.cursorCol = n - 1
    if s.cursorCol < 0 then s.cursorCol = 0 end if
    if s.cursorCol > s.cols - 1 then s.cursorCol = s.cols - 1 end if
  else if c == 72 or c == 102 then
    row = _param(s, 0, 1) - 1
    col = _param(s, 1, 1) - 1
    if row < 0 then row = 0 end if
    if row > s.rows - 1 then row = s.rows - 1 end if
    if col < 0 then col = 0 end if
    if col > s.cols - 1 then col = s.cols - 1 end if
    s.cursorRow = row
    s.cursorCol = col
  else if c == 74 then
    _eraseInDisplay(s, _param(s, 0, 0))
  else if c == 75 then
    _eraseInLine(s, _param(s, 0, 0))
  else if c == 76 then
    // L: insert lines
    n = _param(s, 0, 1)
    _scrollDown(s, s.cursorRow, s.scrollBottom, n)
  else if c == 77 then
    // M: delete lines
    n = _param(s, 0, 1)
    _scrollUp(s, s.cursorRow, s.scrollBottom, n)
  else if c == 80 then
    // P: delete characters
    n = _param(s, 0, 1)
    col = s.cursorCol
    while col < s.cols
      source = col + n
      if source < s.cols then
        s.cells[_index(s, s.cursorRow, col)] = s.cells[_index(s, s.cursorRow, source)]
      else
        _setCell(s, s.cursorRow, col, _blankCell())
      end if
      col = col + 1
    end while
    s.dirty = true
  else if c == 83 then
    _scrollUp(s, s.scrollTop, s.scrollBottom, _param(s, 0, 1))
  else if c == 84 then
    _scrollDown(s, s.scrollTop, s.scrollBottom, _param(s, 0, 1))
  else if c == 88 then
    _blankSpan(s, s.cursorRow, s.cursorCol, _param(s, 0, 1))
  else if c == 64 then
    // @: insert characters
    n = _param(s, 0, 1)
    col = s.cols - 1
    while col >= s.cursorCol
      source = col - n
      if source >= s.cursorCol then
        s.cells[_index(s, s.cursorRow, col)] = s.cells[_index(s, s.cursorRow, source)]
      else
        _setCell(s, s.cursorRow, col, _blankCell())
      end if
      col = col - 1
    end while
    s.dirty = true
  else if c == 100 then
    s.cursorRow = _param(s, 0, 1) - 1
    if s.cursorRow < 0 then s.cursorRow = 0 end if
    if s.cursorRow > s.rows - 1 then s.cursorRow = s.rows - 1 end if
  else if c == 109 then
    _sgr(s)
  else if c == 114 then
    _setScrollRegion(s, _param(s, 0, 1), _param(s, 1, s.rows))
  else if c == 104 then
    if s.csiPrivate then
      mode = _param(s, 0, 0)
      if mode == 25 then s.cursorVisible = true end if
      if mode == 7 then s.autoWrap = true end if
      if mode == 47 or mode == 1047 or mode == 1049 then _altEnter(s) end if
    end if
  else if c == 108 then
    if s.csiPrivate then
      mode = _param(s, 0, 0)
      if mode == 25 then s.cursorVisible = false end if
      if mode == 7 then s.autoWrap = false end if
      if mode == 47 or mode == 1047 or mode == 1049 then _altLeave(s) end if
    end if
  else if c == 115 then
    s.savedRow = s.cursorRow
    s.savedCol = s.cursorCol
    s.savedFg = s.penFg
    s.savedBg = s.penBg
    s.savedFlags = s.penFlags
  else if c == 117 then
    s.cursorRow = s.savedRow
    s.cursorCol = s.savedCol
    s.penFg = s.savedFg
    s.penBg = s.savedBg
    s.penFlags = s.savedFlags
  end if
  s.wrapPending = false
  s.dirty = true
  return 0
end function

// @internal
function _escDispatch(s, byte)
  if byte == 91 then
    // CSI
    s.state = ST_CSI
    s.csiParams = []
    s.csiValue = 0
    s.csiPrivate = false
    return 0
  end if
  if byte == 93 then
    s.state = ST_OSC
    return 0
  end if
  if byte >= 32 and byte <= 47 then
    // Designator such as ESC ( B (ASCII) or ESC ( 0 (line drawing). The next
    // byte selects the charset and must not be printed as text.
    s.state = ST_ESC_DESIGNATE
    s.escByte = byte
    return 0
  end if
  if byte == 68 then
    _lineFeed(s)
  else if byte == 69 then
    s.cursorCol = 0
    _lineFeed(s)
  else if byte == 77 then
    _reverseIndex(s)
  else if byte == 55 then
    s.savedRow = s.cursorRow
    s.savedCol = s.cursorCol
  else if byte == 56 then
    s.cursorRow = s.savedRow
    s.cursorCol = s.savedCol
  else if byte == 99 then
    // RIS: full reset
    s.cells = _blankCells(s)
    s.cursorRow = 0
    s.cursorCol = 0
    s.penFg = DEFAULT_FG
    s.penBg = DEFAULT_BG
    s.penFlags = 0
    s.scrollTop = 0
    s.scrollBottom = s.rows - 1
    s.altActive = false
    s.dirty = true
  end if
  s.state = ST_TEXT
  return 0
end function

// UTF-8 accumulation. Returns the codepoint once a sequence is complete, else -1.
// @internal
function _feedUtf8(s, byte)
  if s.utf8Need == 0 then
    if byte < 128 then return byte end if
    if byte >= 194 and byte < 224 then
      s.utf8Need = 1
      s.utf8Code = byte & 31
      return -1
    end if
    if byte >= 224 and byte < 240 then
      s.utf8Need = 2
      s.utf8Code = byte & 15
      return -1
    end if
    if byte >= 240 and byte < 245 then
      s.utf8Need = 3
      s.utf8Code = byte & 7
      return -1
    end if
    return 63
  end if
  if byte < 128 or byte > 191 then
    // Truncated sequence: emit a replacement and re-read the byte as text.
    s.utf8Need = 0
    return 63
  end if
  s.utf8Code = (s.utf8Code << 6) | (byte & 63)
  s.utf8Need = s.utf8Need - 1
  if s.utf8Need > 0 then return -1 end if
  code = s.utf8Code
  s.utf8Code = 0
  return code
end function

// Maps the VT100 graphics charset (selected with ESC ( 0) to Unicode. ncurses
// switches to it for box drawing, so apps such as htop and mc need it.
// @internal
function _acsCode(byte)
  if byte == 95 then return 32 end if
  if byte == 96 then return 9670 end if
  if byte == 97 then return 9618 end if
  if byte == 98 then return 9225 end if
  if byte == 99 then return 9228 end if
  if byte == 100 then return 9229 end if
  if byte == 101 then return 9226 end if
  if byte == 102 then return 176 end if
  if byte == 103 then return 177 end if
  if byte == 104 then return 9252 end if
  if byte == 105 then return 9227 end if
  if byte == 106 then return 9496 end if
  if byte == 107 then return 9488 end if
  if byte == 108 then return 9484 end if
  if byte == 109 then return 9492 end if
  if byte == 110 then return 9532 end if
  if byte == 111 then return 9146 end if
  if byte == 112 then return 9147 end if
  if byte == 113 then return 9472 end if
  if byte == 114 then return 9148 end if
  if byte == 115 then return 9149 end if
  if byte == 116 then return 9500 end if
  if byte == 117 then return 9508 end if
  if byte == 118 then return 9524 end if
  if byte == 119 then return 9516 end if
  if byte == 120 then return 9474 end if
  if byte == 121 then return 8804 end if
  if byte == 122 then return 8805 end if
  if byte == 123 then return 960 end if
  if byte == 124 then return 8800 end if
  if byte == 125 then return 163 end if
  if byte == 126 then return 183 end if
  return -1
end function

// Feeds raw bytes from the SSH channel into the screen.
// @param s The screen model.
// @param data The byte payload.
function feed(s, data)
  if typeof(data) == "string" then data = bytes(data) end if
  if typeof(data) != "bytes" then return 0 end if
  i = 0
  while i < len(data)
    byte = data[i]
    if s.state == ST_TEXT then
      if byte == 27 then
        s.state = ST_ESC
      else if byte == 13 then
        s.cursorCol = 0
        s.wrapPending = false
      else if byte == 10 then
        _lineFeed(s)
      else if byte == 8 then
        if s.cursorCol > 0 then s.cursorCol = s.cursorCol - 1 end if
        s.wrapPending = false
      else if byte == 9 then
        next = ((s.cursorCol div 8) + 1) * 8
        if next > s.cols - 1 then next = s.cols - 1 end if
        s.cursorCol = next
        s.wrapPending = false
      else if byte >= 32 then
        if s.charset == 1 and byte >= 95 then
          code = _acsCode(byte)
          if code >= 0 then _putChar(s, code) end if
        else
          code = _feedUtf8(s, byte)
          if code >= 0 then _putChar(s, code) end if
        end if
      end if
    else if s.state == ST_ESC then
      _escDispatch(s, byte)
    else if s.state == ST_ESC_DESIGNATE then
      // ESC ( 0 selects the graphics charset; ESC ( B returns to ASCII.
      if s.escByte == 40 then
        if byte == 48 then
          s.charset = 1
        else
          s.charset = 0
        end if
      end if
      s.state = ST_TEXT
    else if s.state == ST_CSI then
      if byte >= 48 and byte <= 57 then
        if s.csiValue < 1000000 then s.csiValue = s.csiValue * 10 + (byte - 48) end if
      else if byte == 59 then
        if len(s.csiParams) < MAX_CSI_PARAMS then s.csiParams = s.csiParams + [s.csiValue] end if
        s.csiValue = 0
      else if byte == 63 and len(s.csiParams) == 0 and s.csiValue == 0 then
        s.csiPrivate = true
      else if byte >= 64 and byte <= 126 then
        s.csiParams = s.csiParams + [s.csiValue]
        _csiDispatch(s, byte)
        s.state = ST_TEXT
      else
        // Intermediate byte (space, etc.): ignore, stay in CSI.
      end if
    else if s.state == ST_OSC then
      if byte == 7 then
        s.state = ST_TEXT
      else if byte == 27 then
        s.state = ST_OSC_ESC
      end if
    else if s.state == ST_OSC_ESC then
      s.state = ST_TEXT
    end if
    i = i + 1
  end while
  return 0
end function

// Resize a terminal cell grid, preserving the overlapping rectangle and filling blanks.
// @param cells Existing row-major terminal grid.
// @param oldCols Width of the old grid in cells.
// @param oldRows Height of the old grid in cells.
// @param cols New terminal grid width.
// @param rows New terminal grid height.
function _resizeCells(cells, oldCols, oldRows, cols, rows)
  resized = array(cols * rows, _blankCell())
  limitRows = oldRows
  if rows < limitRows then limitRows = rows end if
  limitCols = oldCols
  if cols < limitCols then limitCols = cols end if
  for row = 0 to limitRows - 1
    for col = 0 to limitCols - 1
      cell = cells[row * oldCols + col]
      if col == cols - 1 and _wide(cell.cp) then cell = _blankCell() end if
      resized[row * cols + col] = cell
    end for
  end for
  return resized
end function

// Resizes the grid, keeping the top-left content that still fits.
// @param s The screen model.
// @param cols Number of columns.
// @param rows Number of rows.
function resize(s, cols, rows)
  if cols < 2 or rows < 2 then return 0 end if
  if cols == s.cols and rows == s.rows then return 0 end if
  s.cells = _resizeCells(s.cells, s.cols, s.rows, cols, rows)
  if s.altActive then
    s.mainCells = _resizeCells(s.mainCells, s.cols, s.rows, cols, rows)
    if s.mainRow >= rows then s.mainRow = rows - 1 end if
    if s.mainCol >= cols then s.mainCol = cols - 1 end if
    s.mainWrap = false
  end if
  s.cols = cols
  s.rows = rows
  if s.cursorRow >= rows then s.cursorRow = rows - 1 end if
  if s.cursorCol >= cols then s.cursorCol = cols - 1 end if
  s.wrapPending = false
  s.scrollTop = 0
  s.scrollBottom = rows - 1
  s.dirty = true
  return 0
end function

// @internal
function historyCount(s)
  if s.altActive then return 0 end if
  return s.historySize
end function

// @internal
function historyLine(s, index)
  if index < 0 or index >= historyCount(s) then return "" end if
  cells = s.scrollback[(s.historyStart + index) % MAX_SCROLLBACK]
  text = ""
  col = 0
  while col < len(cells)
    if cells[col].cp != WIDE_TAIL then text = text + _utf8(cells[col].cp) end if
    col = col + 1
  end while
  return _trimEnd(text)
end function

// Returns one cell from the scrollback history.
// @param s The screen model.
// @param index Zero-based index.
// @param col The column index.
function historyCell(s, index, col)
  if index < 0 or index >= historyCount(s) then return _blankCell() end if
  cells = s.scrollback[(s.historyStart + index) % MAX_SCROLLBACK]
  if col < 0 or col >= len(cells) then return _blankCell() end if
  return cells[col]
end function

// Returns a blank cell with default attributes.
function blankCell()
  return _blankCell()
end function

// UTF-8 text of one cell, used by the GDI renderer.
// @param cp Unicode code point.
function glyphText(cp)
  return _utf8(cp)
end function

// UTF-8 bytes for one UTF-16 code unit as delivered by WM_CHAR/WM_SYSCHAR.
// @param code Numeric result or error code.
function inputBytes(code)
  if code == 13 then return bytes("\r") end if
  if code == 8 then
    buf = bytes(1, 127)
    return buf
  end if
  if code == 9 then return bytes("\t") end if
  // Control characters are input, not text. Ctrl+C (3), Ctrl+D (4), Ctrl+Z
  // (26), Escape (27) and the rest must reach the remote application instead
  // of being dropped, otherwise an interactive program cannot be interrupted
  // or left.
  if code == 0 then return bytes(0) end if
  if code >= 1 and code <= 31 then
    buf = bytes(1, code)
    return buf
  end if
  if code == 127 then
    buf = bytes(1, 127)
    return buf
  end if
  return bytes(_utf8(code))
end function
