/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the console scrollbar geometry. The bar must appear only
// when there is scrollback, span the whole track at the bottom for the live
// screen and reach the top for the oldest line. Usage: test_scrollbar.exe
import ui.terminal as term

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  noHistory = term.scrollbarGeometry(0, 24, 0, 480)
  expect(not noHistory[0], "no scrollback means no scrollbar")

  live = term.scrollbarGeometry(100, 24, 0, 480)
  expect(live[0], "scrollback shows the scrollbar")
  expect(live[1] + live[2] == 480, "live view puts the thumb at the bottom")
  expect(live[2] < 480 and live[2] >= 24, "thumb is proportional but still grabbable")

  oldest = term.scrollbarGeometry(100, 24, 100, 480)
  expect(oldest[1] == 0, "scrolled to the oldest line puts the thumb at the top")

  clamped = term.scrollbarGeometry(100, 24, 500, 480)
  expect(clamped[1] == 0, "an offset beyond the history is clamped")

  middle = term.scrollbarGeometry(100, 24, 50, 480)
  expect(middle[1] > 0 and middle[1] < live[1], "a middle offset moves the thumb between top and bottom")

  tiny = term.scrollbarGeometry(5, 24, 0, 10)
  expect(tiny[0] and tiny[2] <= 10 and tiny[1] == 0, "a very small track keeps the thumb inside")

  expect(not term.scrollbarGeometry(100, 0, 0, 480)[0], "a terminal without rows has no scrollbar")
  return 0
end function
