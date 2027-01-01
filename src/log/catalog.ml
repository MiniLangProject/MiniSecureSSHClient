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

// Maximum number of entries returned on a log viewer page.
const PAGE_ENTRIES = 48
// Byte budget for the text shown on one page.
const PAGE_BYTES = 16384

// Metadata for a session log discovered in the log directory.
struct LogFile
  // Session identifier derived from the log filename.
  id,
  // Filesystem path to the encrypted log.
  path,
  // Profile number inferred from the name, zero if unknown.
  profileId,
  // Session start time in milliseconds since the Unix epoch.
  started,
  // Encrypted file length in bytes.
  size
end struct

// A position in the encrypted file plus an optional byte position within
// one large legacy entry. Never keep a decrypted page in the history.
struct Cursor
  // Byte position of the next encrypted frame to read.
  offset,
  // Bytes of an oversized entry already displayed on earlier pages.
  skip
end struct

// Decoded entries and the continuation for the log viewer.
struct Page
  // Entries displayed in file order.
  entries,
  // Cursor for the next page, or void at the end of the file.
  following
end struct

// Only trust the encrypted identity. Old logs can share a numeric ID with
// a later profile, so require a matching connection event for legacy names.
// @param v Unlocked vault providing the database and session key material.
// @param item Catalog record for the encrypted log.
// @param candidate Current profile with the identifier inferred from the log name, if any.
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

// Read the timestamp of the first encrypted entry or zero for an empty log.
// @param v Unlocked vault providing the database and session key material.
// @param id Session identifier used to derive the log key.
// @param path Path to the encrypted session log.
function _firstTime(v, id, path)
  reader = sessionlog.openReader(v, id, path)
  defer sessionlog.closeReader(reader)
  entry = sessionlog.nextEntry(reader)
  if entry is void then return 0 end if
  return entry.atMillis
end function

// Collect file metadata and infer the session start from the name or first entry.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param name Candidate log filename without the directory prefix.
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

// Order two log files by descending start time.
// @param a First log record to compare.
// @param b Second log record to compare.
function _newer(a, b)
  return a.started > b.started
end function

// Shared cancellation and result state for a background log scan.
struct ScanState
  // Guards cancellation and publication of the scan result.
  lock,
  // Whether the caller has abandoned this scan.
  cancelled = false,
  // Log rows prepared by the scan worker.
  rows = [],
  // Number of rows published so far for display while the scan continues.
  ready = 0
end struct

// Create an empty, cancellable log scan.
function newScan()
  return ScanState(threading.Lock.new())
end function

// Check for a cancellation request, treating an absent scan as active.
// @param state Shared scan state, optional for synchronous enumeration.
function cancelled(state)
  if state is void then return false end if
  synchronized(state.lock)
    return state.cancelled
  end synchronized
end function

// List session logs newest first, stopping early on cancellation.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param state Shared scan state, optional for synchronous enumeration.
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

// The first six integer fields of struct tm have the same order on all targets.
#if TARGET_OS == "windows"
// Convert a Unix timestamp to local calendar time using the Windows CRT.
// @param result Writable buffer for the local calendar fields.
// @param stamp Buffer containing a 64-bit Unix timestamp in seconds.
// @returns Zero on success or a C runtime error code.
extern function _localTime(result as bytes, stamp as bytes) from "ucrtbase.dll" symbol "_localtime64_s" returns i32
#elif TARGET_OS == "minux"
// Convert an instant to local time in a caller-owned MinUX calendar buffer.
// @param stamp Buffer containing a 64-bit Unix timestamp in seconds.
// @param result Writable buffer for the local calendar fields.
// @returns The populated time buffer or zero on MinUX conversion failure.
extern function _localTime(stamp as bytes, result as bytes) from "libc.so.1" symbol "localtime_r" returns ptr
#else
// Resolve local time for the supplied instant using the Linux C library.
// @param stamp Buffer containing a 64-bit Unix timestamp in seconds.
// @param result Writable buffer for the local calendar fields.
// @returns The populated time buffer or zero on Linux conversion failure.
extern function _localTime(stamp as bytes, result as bytes) from "libc.so.6" symbol "localtime_r" returns ptr
#endif

// Pad single-digit date and time components with a leading zero.
// @param n Numeric date or time component.
function _two(n)
  if n < 10 then return "0" + n end if
  return "" + n
end function

// Format an epoch timestamp in the local time zone for the selected language.
// @param millis UTC timestamp in milliseconds since the Unix epoch.
// @param german True for day-month-year order, false for year-month-day.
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

// Take a page-sized slice without splitting a UTF-8 character.
// @param text Decoded text of the oversized entry.
// @param skip Number of UTF-8 bytes already consumed.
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
// @param v Unlocked vault providing the database and session key material.
// @param item Catalog record for the encrypted log.
// @param cursor Starting frame and intra-entry offset, or void for the first page.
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
