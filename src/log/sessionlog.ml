/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// MiniSecureSSHClient - encrypted per-session log.
//
// Every session writes one append-only file. Each entry is sealed on its own so
// that a truncated or edited file is detected entry by entry instead of silently
// decrypting to garbage:
//
//   [u32 LE payload length][12 byte nonce][ciphertext + 16 byte tag]
//   payload length = 12 + len(ciphertext) + 16
//   plaintext      = "<unix millis>|<kind>|<text>"
//
// The key is a purpose subkey of the vault master key, so a log file is useless
// without the master password. The session id is bound in as additional
// authenticated data: a log cannot be moved to another session.
package log.sessionlog

import std.array as arr
import std.bytes as b
import std.crypto as crypto
import crypto.gcm as gcm
import std.fs as fs
import std.io.file as file
import std.string as str
import std.time as clock
import vault.vault as vault

// @internal
const NONCE_LENGTH = 12
// @internal
const TAG_LENGTH = 16
// @internal
const LENGTH_FIELD = 4
// @internal
const MAX_ENTRY_BYTES = 1048576
// Marker written when a session reaches its configured log limit.
const LIMIT_EVENT = "logging stopped at session size limit"
// Upper bound on a single encrypted entry from an older client.
const MAX_LEGACY_ENTRY_BYTES = 4 * MAX_ENTRY_BYTES

// Open session log: path, session id and the derived log key.
struct SessionLog
  // Filesystem path of the append-only log file.
  path,
  // Session identifier, bound into every entry as AAD.
  sessionId,
  // 32-byte HKDF subkey that seals the entries.
  key,
  // Number of bytes accounted for in the current log file.
  written = 0,
  // Whether further entries are suppressed by the size cap.
  limited = false
end struct

// One decrypted log entry: timestamp, event kind and text.
struct Entry
  // Entry time as Unix milliseconds UTC.
  atMillis,
  // Event, MCP console action with its limit/count, or legacy input/output.
  kind,
  // Logged text as it was shown on screen.
  text
end struct

// Keep the encrypted text intact. Render control bytes that could terminate
// a native text box or introduce an escape sequence in the console reader.
// @param text Decoded log text to prepare for display.
function displayText(text)
  value = str.replaceAll(text, decode(bytes(1)), "␀")
  value = str.replaceAll(value, "\x1b", "␛")
  value = str.replaceAll(value, "\r\n", "\n")
  return str.replaceAll(value, "\r", "\n")
end function

// @internal
function _error(code, message)
  return error(code, "sessionlog: " + message)
end function

// @internal
function _purpose(sessionId)
  return "session-log:" + sessionId
end function

// @internal
function _aad(sessionId)
  return "session-log:" + sessionId + ":entry"
end function

// Starts (or resumes) the log for one session. The caller owns the key and must
// call close() when the session ends.
// @param v The unlocked vault.
// @param sessionId The session identifier.
// @param path Filesystem path.
function open(v, sessionId, path)
  if typeof(sessionId) != "string" or len(sessionId) == 0 then
    return _error(4800, "session id must not be empty")
  end if
  if typeof(path) != "string" or len(path) == 0 then
    return _error(4801, "log path must not be empty")
  end if
  key = try(vault.subkey(v, _purpose(sessionId)))
  if typeof(key) == "error" then return key end if
  log = SessionLog(path, sessionId, key)
  if fs.isFile(path) then
    size = try(fs.fileSize(path))
    if typeof(size) == "error" then
      close(log)
      return size
    end if
    log.written = size
  end if
  return log
end function

// Appends one entry. Only the text field may contain arbitrary user content.
// @param log The open session log.
// @param kind The control, status or event kind.
// @param text The text to display or inspect.
// @param maxBytes Limit in bytes per session, zero for no cap.
function append(log, kind, text, maxBytes = 0)
  if log == void or log.key == void then return _error(4802, "log is closed") end if
  if log.limited then return false end if
  stamp = "" + clock.datetime.nowUnixMillisUtc()
  plaintext = stamp + "|" + kind + "|" + text
  data = bytes(plaintext)
  if len(data) > MAX_ENTRY_BYTES then return _error(4804, "entry exceeds the frame size limit") end if
  overhead = LENGTH_FIELD + NONCE_LENGTH + TAG_LENGTH
  // Leave room for an authenticated end marker. Never split a frame or
  // truncate an existing log if the user lowers the limit mid-session.
  if maxBytes > 0 and log.written + len(data) + overhead + 128 > maxBytes then
    log.limited = true
    data = bytes(stamp + "|event|" + LIMIT_EVENT)
    if log.written + len(data) + overhead > maxBytes then return false end if
  end if
  frame = _sealFrame(log.key, bytes(_aad(log.sessionId)), data)
  fs.appendAllBytes(log.path, frame)
  log.written = log.written + len(frame)
  return not log.limited
end function

// Encode one encrypted frame with its nonce and authentication data.
// @param key Derived session log key.
// @param aad Additional data authenticated with the payload.
// @param plaintext Plaintext bytes to protect.
function _sealFrame(key, aad, plaintext)
  nonce = crypto.secureRandom(NONCE_LENGTH)
  sealed = gcm.seal(key, nonce, plaintext, aad, TAG_LENGTH)
  header = bytes(LENGTH_FIELD)
  b.writeU32LE(header, 0, NONCE_LENGTH + len(sealed))
  return header + nonce + sealed
end function

// Sequential reader that authenticates encrypted session entries.
struct Reader
  // Open input stream for the session log.
  input,
  // Derived key for this session's encrypted frames.
  key,
  // Associated data binding each frame to the session identity.
  aad,
  // Byte offset of the next frame in the encrypted file.
  offset
end struct

// Open an encrypted session stream and derive the key for its identifier.
// @param v Unlocked vault providing the database and session key material.
// @param sessionId Identifier binding the log to its key and associated data.
// @param path Path to the existing encrypted session log.
function openReader(v, sessionId, path)
  if typeof(sessionId) != "string" or len(sessionId) == 0 then return _error(4800, "session id must not be empty") end if
  key = try(vault.subkey(v, _purpose(sessionId)))
  if typeof(key) == "error" then return key end if
  input = try(file.openRead(path))
  if typeof(input) == "error" then
    crypto.secureZero(key)
    return input
  end if
  return Reader(input, key, bytes(_aad(sessionId)), 0)
end function

// Read and authenticate one bounded frame or return void at clean EOF.
// @param reader Open encrypted reader at the current frame boundary.
function _readFrame(reader)
  header = bytes(LENGTH_FIELD)
  count = file.readAt(reader.input, reader.offset, header, 0, len(header))
  if count == 0 then return void end if
  if count != len(header) then return _error(4803, "truncated frame header at " + reader.offset) end if
  n = b.readU32LE(header, 0)
  if n < NONCE_LENGTH + TAG_LENGTH or n > MAX_LEGACY_ENTRY_BYTES + NONCE_LENGTH + TAG_LENGTH then
    return _error(4804, "invalid frame length at " + reader.offset)
  end if
  payload = bytes(n)
  read = try(file.readExactAt(reader.input, reader.offset + LENGTH_FIELD, payload, 0, n))
  if typeof(read) == "error" then return _error(4803, "truncated frame body at " + reader.offset) end if
  nonce = slice(payload, 0, NONCE_LENGTH)
  sealed = slice(payload, NONCE_LENGTH, n - NONCE_LENGTH)
  plaintext = try(gcm.open(reader.key, nonce, sealed, reader.aad, TAG_LENGTH))
  if typeof(plaintext) == "error" then return _error(4805, "invalid log entry at " + reader.offset) end if
  reader.offset = reader.offset + LENGTH_FIELD + n
  return plaintext
end function

// Decode the next authenticated entry and clear its temporary plaintext bytes.
// @param reader Open encrypted reader at the current frame boundary.
function nextEntry(reader)
  plaintext = _readFrame(reader)
  if plaintext is void then return void end if
  text = decode(plaintext)
  crypto.secureZero(plaintext)
  return _parseEntry(text)
end function

// Close the stream and clear the reader's session key.
// @param reader Open encrypted reader at the current frame boundary.
function closeReader(reader)
  crypto.secureZero(reader.key)
  return file.close(reader.input)
end function

// Re-encrypt frames sequentially under the replacement session key.
// @param reader Open encrypted reader at the current frame boundary.
// @param output Output stream for the replacement frames.
// @param newKey Replacement key derived for this session.
function _rewrite(reader, output, newKey)
  offset = 0
  while true
    plaintext = _readFrame(reader)
    if plaintext is void then break end if
    fresh = try(_sealFrame(newKey, reader.aad, plaintext))
    crypto.secureZero(plaintext)
    if typeof(fresh) == "error" then return fresh end if
    file.writeAt(output, offset, fresh, 0, len(fresh))
    offset = offset + len(fresh)
  end while
  return file.flush(output)
end function

// Stage a replacement alongside the old log. Keep the existing frame format.
// @param v Unlocked vault providing the database and session key material.
// @param sessionId Identifier binding the log to its key and associated data.
// @param path Path to the existing encrypted session log.
// @param outPath Staging path for the newly encrypted log.
// @param newMasterKey Replacement vault master key.
// @param newSalt Salt associated with the replacement vault key.
function rekey(v, sessionId, path, outPath, newMasterKey, newSalt)
  reader = try(openReader(v, sessionId, path))
  if typeof(reader) == "error" then return reader end if
  newKey = try(vault.subkeyWith(newMasterKey, newSalt, _purpose(sessionId)))
  if typeof(newKey) == "error" then
    closeReader(reader)
    return newKey
  end if
  output = try(file.create(outPath))
  if typeof(output) == "error" then
    closeReader(reader)
    crypto.secureZero(newKey)
    return output
  end if
  result = try(_rewrite(reader, output, newKey))
  try(closeReader(reader))
  closed = try(file.close(output))
  crypto.secureZero(newKey)
  if typeof(result) == "error" or typeof(closed) == "error" then
    try(file.deletePath(outPath))
    if typeof(result) == "error" then return result end if
    return closed
  end if
  return true
end function

// The logdump entry point uses nextEntry directly. This convenience API keeps
// the in-memory collection for callers that need it.
// @param v Unlocked vault providing the database and session key material.
// @param sessionId Identifier binding the log to its key and associated data.
// @param path Path to the existing encrypted session log.
function read(v, sessionId, path)
  reader = openReader(v, sessionId, path)
  entries = []
  while true
    entry = try(nextEntry(reader))
    if typeof(entry) == "error" then
      try(closeReader(reader))
      return entry
    end if
    if entry is void then break end if
    entries = arr.append(entries, entry)
  end while
  closeReader(reader)
  return entries
end function

// @internal
function _parseEntry(line)
  first = str.indexOf(line, "|", 0)
  if first < 0 then return _error(4806, "invalid entry fields") end if
  rest = str.substr(line, first + 1, len(line) - first - 1)
  second = str.indexOf(rest, "|", 0)
  if second < 0 then return _error(4806, "invalid entry fields") end if
  atMillis = toNumber(str.substr(line, 0, first))
  if typeof(atMillis) != "int" then return _error(4806, "invalid entry fields") end if
  kind = str.substr(rest, 0, second)
  text = str.substr(rest, second + 1, len(rest) - second - 1)
  return Entry(atMillis, kind, text)
end function

// Wipes the key. Safe to call twice.
// @param log The open session log.
function close(log)
  if log == void then return true end if
  if log.key != void then crypto.secureZero(log.key) end if
  log.key = void
  return true
end function



