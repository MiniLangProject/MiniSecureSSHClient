// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
package log.policy

import log.sessionlog as sessionlog
import std.fs as fs
import std.io.file as file
import std.string as str
import vault.vault as vault

// Preferences for console content, log size and automatic retention.
struct Settings
  // Whether to record the content of AI console reads and writes.
  full,
  // Per-session file size limit in bytes, zero for unlimited logging.
  maxBytes,
  // Retention period in days, zero to disable automatic deletion.
  days
end struct

// Return the supported per-session size caps in bytes.
function limits()
  return [0, 1048576, 16777216, 67108864, 268435456]
end function

// Return the available retention periods in days.
function ages()
  return [0, 7, 30, 90, 365]
end function

// Find the selected option index or return the default index zero.
// @param values Supported choices in menu order.
// @param number Stored value to locate in the option list.
function index(values, number)
  for i = 0 to len(values) - 1
    if values[i] == number then return i end if
  end for
  return 0
end function

// Load logging preferences and fall back to metadata-only logging for invalid settings.
// @param v Unlocked vault providing the database and session key material.
function load(v)
  raw = vault.getSetting(v, "logs.policy", "full,0,0")
  parts = str.split(raw, ",")
  if len(parts) != 3 or (parts[0] != "full" and parts[0] != "metadata") then return Settings(false, 0, 0) end if
  size = try(toNumber(parts[1]))
  days = try(toNumber(parts[2]))
  if typeof(size) != "int" or typeof(days) != "int" then return Settings(false, 0, 0) end if
  if limits()[index(limits(), size)] != size or ages()[index(ages(), days)] != days then return Settings(false, 0, 0) end if
  return Settings(parts[0] == "full", size, days)
end function

// Persist the logging policy and update the live settings object.
// @param v Unlocked vault providing the database and session key material.
// @param current In-memory policy to update after saving.
// @param full True to retain AI console contents, false for metadata only.
// @param maxBytes Limit in bytes per session, zero for no cap.
// @param days Retention period in days, zero to keep all logs.
function save(v, current, full, maxBytes, days)
  mode = "metadata"
  if full then mode = "full" end if
  vault.setSetting(v, "logs.policy", mode + "," + maxBytes + "," + days)
  current.full = full
  current.maxBytes = maxBytes
  current.days = days
  return true
end function

// Apply the console content policy and append the event within the size cap.
// @param settings Active content and size policy.
// @param log Open encrypted session log.
// @param kind Event name used to identify console operations.
// @param text Entry payload before applying the content policy.
function record(settings, log, kind, text)
  if not settings.full and str.startsWith(kind, "ai: console.") then
    text = "[metadata only]"
  end if
  return sessionlog.append(log, kind, text, settings.maxBytes)
end function

// Never expire by filename, modification time or just the first frame.
// Every frame must authenticate and the final one must close the session.
// @param v Unlocked vault providing the database and session key material.
// @param id Session identifier used to derive the log key.
// @param path Path to the encrypted session log.
// @param cutoff Oldest retained session timestamp in epoch milliseconds.
function _expired(v, id, path, cutoff)
  reader = sessionlog.openReader(v, id, path)
  defer sessionlog.closeReader(reader)
  closed = false
  while true
    entry = sessionlog.nextEntry(reader)
    if entry is void then break end if
    if entry.atMillis <= 0 or entry.atMillis >= cutoff then return false end if
    closed = entry.kind == "event" and (entry.text == "disconnect" or entry.text == sessionlog.LIMIT_EVENT)
  end while
  return closed and reader.offset == fs.fileSize(path)
end function

// Run after recovery at unlock, before this client can start a session.
// Ignore unreadable, incomplete, unrecognized and still staged files.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param days Retention period in days, zero to keep all logs.
// @param now Current UTC time in milliseconds since the Unix epoch.
function expire(v, directory, days, now)
  if days <= 0 or index(ages(), days) == 0 then return 0 end if
  cutoff = now - days * 86400000
  count = 0
  for each name in fs.listDir(directory)
    if len(name) <= 6 or not str.endsWith(name, ".mslog") then continue end if
    path = fs.joinPath(directory, name)
    if not fs.isFile(path) or fs.exists(path + ".rekey") then continue end if
    id = str.substr(name, 0, len(name) - 6)
    if try(_expired(v, id, path, cutoff)) == true then
      file.deletePath(path)
      count = count + 1
    end if
  end for
  return count
end function
