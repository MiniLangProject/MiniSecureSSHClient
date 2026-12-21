/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the VT screen model. Usage: test_vt.exe
import terminal.vt as vt
import std.bytes as b

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function feedText(s, text)
  return vt.feed(s, bytes(text))
end function

function main(args)
  s = vt.new(20, 5)
  feedText(s, "hello")
  expect(vt.line(s, 0) == "hello", "plain text is written")
  expect(s.cursorCol == 5, "cursor advances")

  feedText(s, "\r\nworld")
  expect(vt.line(s, 1) == "world", "CR LF moves to the next line")

  feedText(s, "\r\n")
  feedText(s, "0123456789012345678901234")
  expect(vt.line(s, 2) == "01234567890123456789", "long lines wrap")
  expect(vt.line(s, 3) == "01234", "wrapped remainder continues on the next row")

  // Colors.
  t = vt.new(10, 3)
  feedText(t, "\x1b[31mred")
  red = t.cells[0]
  defFg = vt.new(1, 1).penFg
  expect(red.fg == 1 and red.cp == 114, "SGR 31 sets the foreground color")
  feedText(t, "\x1b[0m")
  expect(t.penFg == defFg, "SGR 0 resets the pen")

  // Cursor addressing.
  u = vt.new(10, 4)
  feedText(u, "\x1b[3;4Hx")
  expect(vt.line(u, 2) == "   x", "CSI H addresses row and column")

  // Erase.
  feedText(u, "\x1b[2J")
  expect(vt.dump(u) == "\n\n\n", "CSI 2J clears the screen")

  // Scroll region.
  v = vt.new(10, 3)
  feedText(v, "a\r\nb\r\nc")
  feedText(v, "\x1b[1;2r")
  feedText(v, "\x1b[2;1H")
  feedText(v, "x\r\ny")
  expect(vt.line(v, 0) == "x" and vt.line(v, 1) == "y", "scrolling uses the scroll region")
  expect(vt.line(v, 2) == "c", "lines below the region stay put")

  // Alternate screen.
  w = vt.new(10, 3)
  feedText(w, "main")
  feedText(w, "\x1b[?1049h")
  feedText(w, "alt")
  expect(vt.line(w, 0) == "alt", "alternate screen is active")
  feedText(w, "\x1b[?1049l")
  expect(vt.line(w, 0) == "main", "main screen is restored")

  // UTF-8 input and output.
  x = vt.new(10, 2)
  vt.feed(x, fromHex("68c3a46c6c6f20e282ac"))
  expect(vt.line(x, 0) == "hällo €", "multi-byte UTF-8 is decoded")

  // Scrollback.
  y = vt.new(10, 2)
  feedText(y, "1\r\n2\r\n3\r\n4")
  expect(vt.historyCount(y) == 2, "scrolled lines are kept in history")
  expect(vt.historyLine(y, 0) == "1", "history keeps the first scrolled line")

  // Backspace and tab.
  z = vt.new(10, 2)
  vt.feed(z, fromHex("616263080858"))
  expect(vt.line(z, 0) == "aXc", "backspace moves the cursor left")
  vt.feed(z, bytes("\r\n\tY"))
  expect(vt.line(z, 1) == "        Y", "tab advances to the next tab stop")

  // Charset designation: ncurses uses ESC ( B and ESC ( 0 around box drawing.
  ch = vt.new(20, 2)
  feedText(ch, "\x1b(Babc")
  expect(vt.line(ch, 0) == "abc", "ESC ( B is consumed instead of printing B")
  feedText(ch, "\x1b(0q\x1b(B")
  expect(vt.line(ch, 0) == "abc─", "ESC ( 0 maps q to a box-drawing character")
  feedText(ch, "\x1b)0x")
  expect(vt.line(ch, 0) == "abc─x", "ESC ) 0 leaves the G0 charset alone")

  // Resize keeps the top-left content.
  r = vt.new(10, 3)
  feedText(r, "abcdefghij")
  vt.resize(r, 5, 2)
  expect(vt.line(r, 0) == "abcde", "resize keeps the visible prefix")

  alt = vt.new(6, 3)
  feedText(alt, "abcdef\r\nghijkl\r\nmnopqr")
  feedText(alt, "\x1b[?1049h")
  vt.resize(alt, 3, 3)
  feedText(alt, "\x1b[?1049l")
  expect(vt.line(alt, 0) == "abc" and vt.line(alt, 1) == "ghi" and vt.line(alt, 2) == "mno", "resize also updates the saved primary screen")
  expect(len(alt.cells) == 9 and alt.cursorCol == 2, "restored grid and cursor fit the resized screen")

  wide = vt.new(5, 2)
  vt.feed(wide, fromHex("e7958c58"))
  expect(wide.cursorCol == 3 and vt.line(wide, 0) == "界X", "double-width glyph uses two columns and copies once")

  ring = vt.new(4, 2)
  for i = 1 to 2005
    feedText(ring, "" + i + "\r\n")
  end for
  expect(vt.historyCount(ring) == 2000 and vt.historyLine(ring, 0) == "5", "ring keeps the newest 2000 rows in order")
  expect(vt.historyLine(ring, 1999) == "2004", "ring preserves the newest scrolled row")

  print "vt: all checks passed"
  return 0
end function
