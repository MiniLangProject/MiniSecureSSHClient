/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Prints one encrypted session log. The session id is the log file's base name,
// because it is bound into the AEAD of every entry. The master password is read
// from the console so it never appears on the command line.
//
//   logdump <vault.db> <session>.mslog

import log.sessionlog as sessionlog
import std.console as console
import std.io.file as file
import storage.sqlite as sqlite
import std.string as str
import vault.vault as vault

// @internal
function _baseName(path)
  index = str.lastIndexOf(path, "\\")
  if index < 0 then index = str.lastIndexOf(path, "/") end if
  name = str.substr(path, index + 1, len(path) - index - 1)
  if str.endsWith(name, ".mslog") then
    name = str.substr(name, 0, len(name) - 6)
  end if
  return name
end function

// @internal
function main(args)
  if len(args) < 2 then
    print "usage: logdump <vault.db> <session>.mslog"
    return 1
  end if
  password = try(console.readPassword("Hauptpasswort: "))
  if typeof(password) == "error" then
    // Piped stdin (scripts, CI) has no console handle; fall back to a plain line.
    password = input("Hauptpasswort: ")
  end if
  if (typeof(password) != "bytes" and typeof(password) != "string") or len(password) == 0 then
    print "no password given"
    return 1
  end if
  v = try(vault.unlock(args[0], password))
  if typeof(password) == "bytes" then console.wipe(password) end if
  password = void
  if typeof(v) == "error" then
    print "unlock failed: " + v.message
    return 1
  end if
  sessionId = _baseName(args[1])
  pending = try(sqlite.queryRow(v.db, "select session_id from log_replacements where session_id = ?", [sessionId]))
  path = args[1]
  if typeof(pending) == "array" and file.fileExists(path + ".rekey") then path = path + ".rekey" end if
  reader = try(sessionlog.openReader(v, sessionId, path))
  if typeof(reader) == "error" then
    vault.lock(v)
    print "read failed: " + reader.message
    return 1
  end if
  count = 0
  entry = try(sessionlog.nextEntry(reader))
  while typeof(entry) == "struct"
    print "" + entry.atMillis + " " + entry.kind + " " + sessionlog.displayText(entry.text)
    count = count + 1
    entry = try(sessionlog.nextEntry(reader))
  end while
  try(sessionlog.closeReader(reader))
  vault.lock(v)
  if typeof(entry) == "error" then
    print "read failed: " + entry.message
    return 1
  end if
  print "entries: " + count
  return 0
end function
