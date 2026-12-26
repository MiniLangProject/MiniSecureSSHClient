/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Exercises the shared terminal viewport and event mapping on a MiniGui surface.
import MiniGuiLib.surface as surface
import MiniGuiLib.surface_types as events
import ui.terminal as term
import std.bytes as b

function expect(condition, label)
  if not condition then return error(1, label) end if
  print "[OK]   " + label
  return 0
end function

function main(args)
  window = surface.open("Terminal smoke", 640, 420)
  defer surface.close(window)
  st = term.create(window, 0, 0, 620, 400)
  term.show(st, true)
  term.write(st, bytes("WWWW\r\n\x1b[32mgreen\x1b[0m"))
  expect(term.visibleText(st, 100) == "WWWW\ngreen", "painted screen text matches the VT model")
  expect(surface.measureText(window, "MMMM", 16, false, "monospace") > 0, "native monospaced font is measurable")
  term.render(st)
  expect(surface.present(window), "terminal frame is presented")

  before = term.screen(st).cols
  expect(before > 10 and term.screen(st).rows > 5, "screen grid follows the client area")
  term.onEvent(st, events.event("key", "ä"))
  term.onEvent(st, events.event("key", "", 38))
  term.onEvent(st, events.event("key", "", 67, 0, 0, 0, 0, true))
  term.onEvent(st, events.event("key", "", 9, 0, 0, 0, 0, false, true))
  expect(b.toHex(term.takeInput(st)) == b.toHex(bytes("ä\x1b[A\x03\x1b[Z")), "Unicode and command events become VT input")
  expect(len(term.takeInput(st)) == 0, "input queue is cleared after reading")

  term.takeSizeDirty(st)
  term.move(st, 0, 0, 400, 280)
  expect(term.takeSizeDirty(st), "resizing the viewport reports a PTY size change")
  expect(term.screen(st).cols < before, "the terminal grid follows the smaller viewport")
  term.destroy(st)
  return 0
end function
