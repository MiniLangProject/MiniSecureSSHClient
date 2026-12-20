/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Smoke test for the native terminal control. Registers the window class,
// creates a child window inside a MiniGui window, paints, resizes and turns
// posted keystrokes into VT byte sequences. Runs as a real GUI briefly.
import MiniGuiLib.minigui as MiniGui
import ui.terminal as term
import std.time as time
import std.bytes as b

extern function GetDC(hwnd as ptr) from "user32.dll" returns ptr
extern function ReleaseDC(hwnd as ptr, hdc as ptr) from "user32.dll" returns int
extern function GetPixel(hdc as ptr, x as int, y as int) from "gdi32.dll" returns u32
extern function PostMessageW(hwnd as ptr, msg as u32, wParam as ptr, lParam as ptr) from "user32.dll" returns bool

const WM_KEYDOWN = 256
const WM_CHAR = 258
const VK_UP = 38

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
  return 0
end function

function pumpFor(app, ms)
  waited = 0
  while waited < ms
    keep = true
    while keep
      keep = MiniGui.Application.pump(app, false)
    end while
    time.sleep(20)
    waited = waited + 20
  end while
  return 0
end function

// True when at least one pixel in the rectangle is not pure black.
function hasInk(hdc, x0, y0, width, height)
  y = y0
  while y < y0 + height
    x = x0
    while x < x0 + width
      if GetPixel(hdc, x, y) != 0 then return true end if
      x = x + 1
    end while
    y = y + 1
  end while
  return false
end function

function main(args)
  app = MiniGui.Application.create()
  win = MiniGui.Window.create(app, "mainWindow", "Terminal smoke", 640, 420)
  MiniGui.Window.show(win)

  st = term.create(win.handle, 0, 0, 620, 400)
  if typeof(st) == "error" then return st end if
  expect(term.hwnd(st) != 0, "terminal child window is created")

  term.write(st, bytes("WWWW\r\n\x1b[32mgreen\x1b[0m"))
  pumpFor(app, 300)

  screen = term.screen(st)
  expect(screen.cols > 10 and screen.rows > 5, "screen grid follows the client area")
  colsBefore = screen.cols

  hdc = GetDC(term.hwnd(st))
  expect(hdc != 0, "terminal device context is available")
  expect(hasInk(hdc, 0, 0, 60, 18), "glyphs are painted into the window")
  expect(GetPixel(hdc, 600, 380) == 0, "unused area keeps the black background")
  ReleaseDC(term.hwnd(st), hdc)

  // Posted keystrokes become VT bytes; the queue is drained once.
  PostMessageW(term.hwnd(st), WM_CHAR, 65, 1)
  PostMessageW(term.hwnd(st), WM_KEYDOWN, VK_UP, 0)
  pumpFor(app, 200)
  typed = term.takeInput(st)
  expect(typed == bytes("A") + bytes("\x1b[A"), "typed keys become VT input bytes")
  expect(len(term.takeInput(st)) == 0, "input queue is cleared after reading")

  // A resize marks the size as dirty and updates the grid.
  term.takeSizeDirty(st)
  MiniGui.Application.resizeWindow(app, win, 420, 300)
  pumpFor(app, 200)
  term.move(st, 0, 0, 400, 280)
  pumpFor(app, 300)
  expect(term.takeSizeDirty(st), "resizing the control reports a size change")
  expect(term.screen(st).cols < colsBefore, "grid follows the smaller control")

  term.destroy(st)
  MiniGui.Application.dispose(app)
  print "terminal: all checks passed"
  return 0
end function
