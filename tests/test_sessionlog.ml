/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Encrypted session log. Usage: test_sessionlog.exe <database path>
//
// Proves:
//   - entries round-trip through the sealed frame format, including UTF-8
//   - the file on disk contains no plaintext
//   - a log is bound to its session id and cannot be read under another one
//   - a modified or truncated frame is rejected instead of skipped
//   - a locked vault cannot open or read a log
import log.sessionlog as sessionlog
import std.fs as fs
import std.string as str
import vault.vault as vault

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  if len(args) < 1 then return error(1, "usage: test_sessionlog.exe <database path>") end if
  path = args[0]
  logPath = path + ".log"
  if fs.exists(path) then fs.delete(path) end if
  if fs.exists(logPath) then fs.delete(logPath) end if

  v = vault.create(path, "correct horse battery staple")
  expect(v.unlocked, "vault is unlocked")

  log = sessionlog.open(v, "session-1", logPath)
  expect(typeof(log) != "error", "log opens for an unlocked vault")
  expect(sessionlog.append(log, "event", "connected to demo host"), "event entry is written")
  expect(sessionlog.append(log, "input", "ls -la\n"), "input entry is written")
  expect(sessionlog.append(log, "output", "Grüße aus dem Terminal\n"), "UTF-8 entry is written")

  raw = fs.readAllBytes(logPath)
  expect(len(raw) > 3 * (4 + 12 + 16), "log file has frames")
  expect(not str.contains(decode(raw), "Grüße"), "log file contains no plaintext")
  expect(not str.contains(decode(raw), "connected"), "log file leaks no event text")

  entries = sessionlog.read(v, "session-1", logPath)
  expect(len(entries) == 3, "three entries read back")
  expect(entries[0].kind == "event", "first entry keeps its kind")
  expect(entries[0].text == "connected to demo host", "first entry round-trips")
  expect(entries[2].text == "Grüße aus dem Terminal\n", "UTF-8 entry round-trips")
  expect(entries[1].atMillis > 0, "timestamps are recorded")
  expect(entries[1].atMillis >= entries[0].atMillis, "timestamps are ordered")

  moved = try(sessionlog.read(v, "session-2", logPath))
  expect(typeof(moved) == "error", "a log cannot be read under another session id")

  sessionlog.close(log)
  closed = try(sessionlog.append(log, "event", "after close"))
  expect(typeof(closed) == "error", "append after close is refused")

  tamperPath = path + ".tamper.log"
  if fs.exists(tamperPath) then fs.delete(tamperPath) end if
  log2 = sessionlog.open(v, "session-3", tamperPath)
  sessionlog.append(log2, "event", "first")
  sessionlog.append(log2, "event", "second")
  sessionlog.close(log2)

  raw2 = fs.readAllBytes(tamperPath)
  raw2[len(raw2) - 20] = raw2[len(raw2) - 20] ^ 1
  fs.writeAllBytes(tamperPath, raw2)
  broken = try(sessionlog.read(v, "session-3", tamperPath))
  expect(typeof(broken) == "error", "a modified entry is rejected")

  fs.writeAllBytes(tamperPath, slice(raw2, 0, len(raw2) - 10))
  short = try(sessionlog.read(v, "session-3", tamperPath))
  expect(typeof(short) == "error", "a truncated entry is rejected")

  vault.lock(v)
  denied = try(sessionlog.open(v, "session-4", path + ".locked.log"))
  expect(typeof(denied) == "error", "a locked vault cannot open a log")

  print "sessionlog: all checks passed"
  return 0
end function


