/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for terminal key translation: control characters must reach
// the remote shell, and special keys must produce xterm sequences including
// their modifier codes. Usage: test_keymap.exe
import terminal.vt as vt
import ui.terminal as term
import std.bytes as b

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function sameBytes(actual, expected)
  if typeof(actual) != "bytes" or typeof(expected) != "bytes" then return false end if
  if len(actual) != len(expected) then return false end if
  i = 0
  while i < len(actual)
    if actual[i] != expected[i] then return false end if
    i = i + 1
  end while
  return true
end function

// Virtual-key codes (Win32).
function up()
  return 38
end function

function f10()
  return 121
end function

function main(args)
  screen = vt.new(80, 24)
  state = term.Term(void, screen, 0, 0, 640, 480, 8, 20, 16, 80, 24)
  expect(term.visibleText(state, 1) == "", "empty console has no visible text")
  vt.feed(screen, bytes("hello\r\nworld\r\n$ "))
  expect(term.visibleText(state, 3) == "hello\nworld\n$", "blank screen tail does not consume max_lines")
  expect(term.visibleText(state, 1) == "$", "one line returns the last prompt")
  expect(term.visibleText(state, 3, 12) is void, "oversize console text is rejected")
  expect(term.visibleText(state, 3, 13) == "hello\nworld\n$", "exact byte limit is accepted")
  // Control characters are input, not text. Dropping them made Ctrl+C unable
  // to stop htop and Escape unable to leave an editor mode.
  expect(sameBytes(vt.inputBytes(3), bytes("\x03")), "Ctrl+C is forwarded as 0x03")
  expect(sameBytes(vt.inputBytes(4), bytes("\x04")), "Ctrl+D is forwarded as 0x04")
  expect(sameBytes(vt.inputBytes(26), bytes("\x1a")), "Ctrl+Z is forwarded as 0x1a")
  expect(sameBytes(vt.inputBytes(27), bytes("\x1b")), "Escape is forwarded as 0x1b")
  expect(sameBytes(vt.inputBytes(8), bytes(1, 127)), "Backspace sends DEL")
  expect(sameBytes(vt.inputBytes(13), bytes("\r")), "Enter sends CR")
  expect(sameBytes(vt.inputBytes(9), bytes("\t")), "Tab is forwarded")
  expect(len(vt.inputBytes(0)) == 0, "NUL is not text")
  expect(sameBytes(vt.inputBytes(228), bytes("ä")), "AltGr characters become UTF-8")

  // Cursor keys and function keys keep their plain xterm sequences.
  expect(term.keyText(up(), false, false, false) == "\x1b[A", "Up is CSI A")
  expect(term.keyText(40, false, false, false) == "\x1b[B", "Down is CSI B")
  expect(term.keyText(39, false, false, false) == "\x1b[C", "Right is CSI C")
  expect(term.keyText(37, false, false, false) == "\x1b[D", "Left is CSI D")
  expect(term.keyText(36, false, false, false) == "\x1b[H", "Home is CSI H")
  expect(term.keyText(35, false, false, false) == "\x1b[F", "End is CSI F")
  expect(term.keyText(45, false, false, false) == "\x1b[2~", "Insert is CSI 2~")
  expect(term.keyText(46, false, false, false) == "\x1b[3~", "Delete is CSI 3~")
  expect(term.keyText(112, false, false, false) == "\x1bOP", "F1 is SS3 P")
  expect(term.keyText(f10(), false, false, false) == "\x1b[21~", "F10 is CSI 21~")

  // Modifiers use the xterm encoding used by ncurses applications such as
  // htop: CSI 1;<code><final> with Shift=2, Alt=3, Shift+Alt=4, Ctrl=5,
  // Shift+Ctrl=6, Alt+Ctrl=7, Shift+Alt+Ctrl=8.
  expect(term.keyText(up(), true, false, false) == "\x1b[1;2A", "Shift+Up is CSI 1;2A")
  expect(term.keyText(up(), false, false, true) == "\x1b[1;3A", "Alt+Up is CSI 1;3A")
  expect(term.keyText(up(), false, true, false) == "\x1b[1;5A", "Ctrl+Up is CSI 1;5A")
  expect(term.keyText(up(), true, true, false) == "\x1b[1;6A", "Ctrl+Shift+Up is CSI 1;6A")
  expect(term.keyText(46, true, false, false) == "\x1b[3;2~", "Shift+Delete is CSI 3;2~")
  expect(term.keyText(f10(), false, true, false) == "\x1b[21;5~", "Ctrl+F10 is CSI 21;5~")
  expect(term.keyText(112, false, false, true) == "\x1b[1;3P", "Alt+F1 is CSI 1;3P")

  // Ordinary keys must not produce a special sequence; WM_CHAR delivers them.
  expect(term.keyText(65, false, false, false) == "", "letter A is not a special key")
  expect(term.keyText(9, false, false, false) == "", "Tab is left to WM_CHAR")

  print "keymap: all checks passed"
  return 0
end function
