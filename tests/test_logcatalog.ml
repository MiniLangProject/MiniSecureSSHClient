// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
// Use a fresh directory. All data is synthetic.
import log.catalog as catalog
import log.sessionlog as sessionlog
import std.fs as fs
import std.io.file as file
import std.string as str
import storage.profiles as profiles
import vault.vault as vault

function expect(value, label)
  if not value then return error(1, label) end if
  print "[OK] " + label
end function

function make(v, dir, id, text)
  log = sessionlog.open(v, id, fs.joinPath(dir, id + ".mslog"))
  defer sessionlog.close(log)
  sessionlog.append(log, "event", text)
end function

function main(args)
  if len(args) != 1 then return error(1, "expected a new test directory") end if
  if fs.exists(args[0]) then return error(1, "test directory must be new") end if
  file.createDirectory(args[0])
  v = vault.create(fs.joinPath(args[0], "vault.db"), "synthetic log viewer test")
  dir = fs.joinPath(args[0], "logs")
  file.createDirectory(dir)
  expect(len(catalog.scan(v, dir)) == 0, "empty catalogue")
  first = profiles.create(v, "Build server", "192.0.2.9", 22, "build", "password")
  second = profiles.create(v, "Staging", "192.0.2.81", 22, "deploy", "password")
  latest = "2-1780149800123-f0abad3e13623410"
  log = sessionlog.open(v, latest, fs.joinPath(dir, latest + ".mslog"))
  sessionlog.append(log, "event", "connect deploy@192.0.2.81:22")
  sessionlog.append(log, "event", "auth publickey")
  command = "printf 'Grüße | staging\\n'\r\n"
  result = "Grüße | staging\nready"
  sessionlog.append(log, "ai: console.write (" + (len(command) - 1) + " bytes)", command)
  sessionlog.append(log, "ai: console.read (max_lines=5)", result)
  for i = 1 to catalog.PAGE_ENTRIES - 4
    sessionlog.append(log, "event", "ai: console.read (" + i + " lines)")
  end for
  sessionlog.append(log, "event", "disconnect")
  make(v, dir, "1-1780149800000-566ceac7a224f788", "connect build@192.0.2.9:22")
  make(v, dir, "8-1761238000100-196bae01563c353b", "older session")
  fs.writeAllText(fs.joinPath(dir, "pending.mslog.rekey"), "ignore")
  file.createDirectory(fs.joinPath(dir, "folder.mslog"))
  items = catalog.scan(v, dir)
  expect(len(items) == 3 and items[0].id == latest and items[2].profileId == 8, "sort by session milliseconds and include deleted profiles")
  expect(len(catalog.localTime(items[0].started, true)) == 19, "local display includes seconds")
  start = catalog.Cursor(0, 0)
  page = catalog.readPage(v, items[0], start)
  expect(len(page.entries) == catalog.PAGE_ENTRIES and page.following.offset > 0, "bounded first page")
  expect(page.entries[2].text == command and page.entries[3].text == result, "MCP write and read preserve newlines, pipes and UTF-8")
  expect(not str.contains(decode(fs.readAllBytes(items[0].path)), "Grüße | staging"), "MCP contents are encrypted on disk")
  expect(sessionlog.displayText("\x1b[31m\r\n" + decode(bytes(1)) + "end") == "␛[31m\n␀end", "escape and NUL render as text")
  sessionlog.append(log, "event", "append while viewing")
  sessionlog.close(log)
  next = catalog.readPage(v, items[0], page.following)
  expect(len(next.entries) == 2 and next.entries[1].text == "append while viewing" and next.following is void, "append and read next page")
  legacy = sessionlog.open(v, "session-1", fs.joinPath(dir, "session-1.mslog"))
  text = "a"
  while len(text) < catalog.PAGE_BYTES
    text = text + text
  end while
  text = str.substr(text, 0, len(text) - 1) + "🙂 Grüße"
  sessionlog.append(legacy, "output", text)
  sessionlog.append(legacy, "input", "whoami")
  sessionlog.close(legacy)
  items = catalog.scan(v, dir)
  old = void
  for each item in items
    if item.id == "session-1" then old = item end if
  end for
  expect(old.started > 1000000000000, "legacy log timestamp from its first entry")
  p1 = catalog.readPage(v, old, start)
  p2 = catalog.readPage(v, old, p1.following)
  expect(len(p1.entries[0].text) == catalog.PAGE_BYTES - 1 and p1.entries[0].text + p2.entries[0].text == text, "UTF-8 continuation preserves long output")
  expect(p2.entries[1].kind == "input" and p2.following is void, "legacy input after continuation")
  fs.writeAllBytes(fs.joinPath(dir, "3-1745421443000-broken.mslog"), bytes(3))
  items = catalog.scan(v, dir)
  expect(len(items) == 5 and typeof(try(catalog.readPage(v, items[4], start))) == "error", "damaged log is visible but rejected on open")
  bulk = fs.joinPath(args[0], "bulk")
  file.createDirectory(bulk)
  for n = 0 to 99
    stamp = 1780149800000 + ((37 * n) % 100)
    fs.writeAllBytes(fs.joinPath(bulk, "1-" + stamp + "-test.mslog"), bytes(0))
  end for
  sorted = catalog.scan(v, bulk)
  for n = 0 to 99
    if sorted[n].started != 1780149800099 - n then return error(1, "incorrect order") end if
  end for
  expect(len(sorted) == 100, "100 sessions ordered by millisecond")
  vault.lock(v)
  expect(typeof(try(catalog.readPage(v, old, start))) == "error" and typeof(try(catalog.scan(v, dir))) == "error", "locked vault refuses access")
  print "log catalogue: all checks passed"
  return 0
end function
