// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package log.catalog

import log.sessionlog as sessionlog
import std.array as arr
import std.bytes as b
import std.fs as fs
import std.io.file as file
import std.sort as sort
import std.string as str
import std.threading as threading

const PAGE_ENTRIES = 48
const PAGE_BYTES = 16384

struct LogFile
  id,
  path,
  profileId,
  started,
  size
end struct

// A position in the encrypted file plus an optional byte position within
// one large legacy entry. Never keep a decrypted page in the history.
struct Cursor
  offset,
  skip
end struct

struct Page
  entries,
  following
end struct

// Only trust the encrypted identity. Old logs can share a numeric ID with
// a later profile, so require a matching connection event for legacy names.
function profileName(v, item, candidate)
  reader = sessionlog.openReader(v, item.id, item.path)
  defer sessionlog.closeReader(reader)
  first = sessionlog.nextEntry(reader)
  if first is void or first.kind != "event" or not str.startsWith(first.text, "connect ") then return void end if
  second = sessionlog.nextEntry(reader)
  if second is not void and second.kind == "profile" and second.text != "" then return second.text end if
  if candidate is void or candidate.id != item.profileId then return void end if
  expected = "connect " + candidate.username + "@" + candidate.host + ":" + candidate.port
  if first.text != expected then return void end if
  if typeof(candidate.createdAt) == "int" and candidate.createdAt > first.atMillis then return void end if
  return candidate.name
end function

function _firstTime(v, id, path)
  reader = sessionlog.openReader(v, id, path)
  defer sessionlog.closeReader(reader)
  entry = sessionlog.nextEntry(reader)
  if entry is void then return 0 end if
  return entry.atMillis
end function

function _describe(v, directory, name)
  path = fs.joinPath(directory, name)
  if not fs.isFile(path) then return void end if
  id = str.substr(name, 0, len(name) - 6)
  parts = str.split(id, "-")
  profile = 0
  started = 0
  if len(parts) >= 2 then
    number = try(toNumber(parts[0]))
    stamp = try(toNumber(parts[1]))
    if typeof(number) == "int" and number > 0 then profile = number end if
    if typeof(stamp) == "int" and stamp >= 1000000000000 and stamp < 253402300800000 then started = stamp end if
  end if
  // Older identifiers may lack the start time. Never use mtime: rekeying
  // rewrites the files, and an active session keeps appending to its log.
  if started == 0 then
    first = try(_firstTime(v, id, path))
    if typeof(first) == "int" then started = first end if
  end if
  size = try(fs.fileSize(path))
  if typeof(size) != "int" then size = -1 end if
  return LogFile(id, path, profile, started, size)
end function

function _newer(a, b)
  return a.started > b.started
end function

struct ScanState
  lock,
  cancelled = false,
  rows = [],
  ready = 0
end struct

function newScan()
  return ScanState(threading.Lock.new())
end function

function cancelled(state)
  if state is void then return false end if
  synchronized(state.lock)
    return state.cancelled
  end synchronized
end function

function scan(v, directory, state = void)
  if v is void or not v.unlocked then return error(4860, "Vault is locked") end if
  names = fs.listDir(directory)
  items = array(len(names))
  count = 0
  for each name in names
    if cancelled(state) then return [] end if
    if len(name) <= 6 or not str.endsWith(name, ".mslog") then continue end if
    item = _describe(v, directory, name)
    if item is void then continue end if
    items[count] = item
    count = count + 1
  end for
  return sort.sortBy(arr.slice(items, 0, count), _newer)
end function

// Convert the actual instant, including its historical daylight-saving
// offset. Both x64 runtimes start struct tm with the same six integers.
#if TARGET_OS == "windows"
extern function _localTime(result as bytes, stamp as bytes) from "ucrtbase.dll" symbol "_localtime64_s" returns i32
#elif TARGET_OS == "minux"
extern function _localTime(stamp as bytes, result as bytes) from "libc.so.1" symbol "localtime_r" returns ptr
#else
extern function _localTime(stamp as bytes, result as bytes) from "libc.so.6" symbol "localtime_r" returns ptr
#endif

function _two(n)
  if n < 10 then return "0" + n end if
  return "" + n
end function

function localTime(millis, german)
  if typeof(millis) != "int" or millis <= 0 or millis >= 253402300800000 then return "—" end if
  stamp = bytes(8)
  b.writeU64LE(stamp, 0, millis div 1000)
  tm = bytes(64)
#if TARGET_OS == "windows"
  if _localTime(tm, stamp) != 0 then return "—" end if
#else
  if _localTime(stamp, tm) == 0 then return "—" end if
#endif
  year = 1900 + b.readU32LE(tm, 20)
  month = _two(1 + b.readU32LE(tm, 16))
  day = _two(b.readU32LE(tm, 12))
  date = "" + year + "-" + month + "-" + day
  if german then date = day + "." + month + "." + year end if
  return date + " " + _two(b.readU32LE(tm, 8)) + ":" + _two(b.readU32LE(tm, 4)) + ":" + _two(b.readU32LE(tm, 0))
end function

function _piece(text, skip)
  if skip == 0 and len(text) <= PAGE_BYTES then return text end if
  endAt = skip + PAGE_BYTES
  if endAt > len(text) then endAt = len(text) end if
  if endAt < len(text) then
    data = bytes(text)
    while endAt > skip and (data[endAt] & 192) == 128
      endAt = endAt - 1
    end while
  end if
  if endAt <= skip then return error(4861, "Invalid log continuation") end if
  return str.substr(text, skip, endAt - skip)
end function

// The file is open only for this page. In particular it must never prevent
// a concurrent session from appending events or a later password change.
function readPage(v, item, cursor)
  reader = sessionlog.openReader(v, item.id, item.path)
  defer sessionlog.closeReader(reader)
  size = file.size(reader.input)
  reader.offset = cursor.offset
  skip = cursor.skip
  entries = []
  used = 0
  while reader.offset < size and len(entries) < PAGE_ENTRIES
    offset = reader.offset
    entry = sessionlog.nextEntry(reader)
    if entry is void then return error(4861, "Log changed while reading") end if
    if used > 0 and used + len(entry.text) > PAGE_BYTES then
      return Page(entries, Cursor(offset, 0))
    end if
    piece = _piece(entry.text, skip)
    entries = arr.append(entries, sessionlog.Entry(entry.atMillis, entry.kind, piece))
    if skip + len(piece) < len(entry.text) then
      return Page(entries, Cursor(offset, skip + len(piece)))
    end if
    used = used + len(piece)
    skip = 0
  end while
  if reader.offset < size then return Page(entries, Cursor(reader.offset, 0)) end if
  return Page(entries, void)
end function
