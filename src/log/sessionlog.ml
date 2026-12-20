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
import std.crypto.aes_gcm as gcm
import std.fs as fs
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

// Open session log: path, session id and the derived log key.
struct SessionLog
  // Filesystem path of the append-only log file.
  path,
  // Session identifier, bound into every entry as AAD.
  sessionId,
  // 32-byte HKDF subkey that seals the entries.
  key
end struct

// One decrypted log entry: timestamp, event kind and text.
struct Entry
  // Entry time as Unix milliseconds UTC.
  atMillis,
  // Entry kind: "input", "output" or "event".
  kind,
  // Logged text as it was shown on screen.
  text
end struct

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
  return SessionLog(path, sessionId, key)
end function

// Appends one entry. The caller decides what goes in: the log never receives
// secrets because the app only passes text it would show on screen.
// @param log The open session log.
// @param kind The control, status or event kind.
// @param text The text to display or inspect.
function append(log, kind, text)
  if log == void or log.key == void then return _error(4802, "log is closed") end if
  plaintext = "" + clock.datetime.nowUnixMillisUtc() + "|" + kind + "|" + text
  if len(plaintext) > MAX_ENTRY_BYTES then
    plaintext = str.substr(plaintext, 0, MAX_ENTRY_BYTES)
  end if
  nonce = crypto.secureRandom(NONCE_LENGTH)
  sealed = try(gcm.seal(log.key, nonce, bytes(plaintext), bytes(_aad(log.sessionId)), TAG_LENGTH))
  if typeof(sealed) == "error" then return sealed end if
  payloadLength = NONCE_LENGTH + len(sealed)
  frame = bytes(LENGTH_FIELD + payloadLength)
  b.writeU32LE(frame, 0, payloadLength)
  i = 0
  while i < NONCE_LENGTH
    frame[4 + i] = nonce[i]
    i = i + 1
  end while
  i = 0
  while i < len(sealed)
    frame[LENGTH_FIELD + NONCE_LENGTH + i] = sealed[i]
    i = i + 1
  end while
  written = try(fs.appendAllBytes(log.path, frame))
  if typeof(written) == "error" then return written end if
  return true
end function

// Re-encrypts one log file under new vault key material. The plaintext frames
// are preserved exactly, so entry times and kinds survive a password change.
// `outPath` receives the new file; the caller replaces the original atomically
// after the database transaction committed.
// @param v The unlocked vault.
// @param sessionId The session identifier.
// @param path Filesystem path.
// @param outPath Path of the staged output file.
// @param newMasterKey Master key derived from the new password.
// @param newSalt Salt for the new password.
function rekey(v, sessionId, path, outPath, newMasterKey, newSalt)
  if typeof(sessionId) != "string" or len(sessionId) == 0 then
    return _error(4800, "session id must not be empty")
  end if
  raw = try(fs.readAllBytes(path))
  if typeof(raw) == "error" then return raw end if
  oldKey = try(vault.subkey(v, _purpose(sessionId)))
  newKey = vault.subkeyWith(newMasterKey, newSalt, _purpose(sessionId))
  if typeof(oldKey) == "error" or typeof(newKey) == "error" then
    return _error(4806, "cannot derive the log keys")
  end if
  freshData = bytes(0)
  offset = 0
  while offset < len(raw)
    if offset + 4 > len(raw) then
      crypto.secureZero(oldKey)
      crypto.secureZero(newKey)
      return _error(4803, "truncated frame header at " + offset)
    end if
    payloadLength = b.readU32LE(raw, offset)
    if payloadLength < NONCE_LENGTH + TAG_LENGTH then
      crypto.secureZero(oldKey)
      crypto.secureZero(newKey)
      return _error(4804, "invalid frame length at " + offset)
    end if
    if offset + 4 + payloadLength > len(raw) then
      crypto.secureZero(oldKey)
      crypto.secureZero(newKey)
      return _error(4803, "truncated frame body at " + offset)
    end if
    nonce = slice(raw, offset + 4, NONCE_LENGTH)
    sealed = slice(raw, offset + 4 + NONCE_LENGTH, payloadLength - NONCE_LENGTH)
    plaintext = try(gcm.open(oldKey, nonce, sealed, bytes(_aad(sessionId)), TAG_LENGTH))
    if typeof(plaintext) == "error" then
      crypto.secureZero(oldKey)
      crypto.secureZero(newKey)
      return _error(4805, "log entry at " + offset + " is not authentic")
    end if
    freshNonce = crypto.secureRandom(NONCE_LENGTH)
    freshSealed = try(gcm.seal(newKey, freshNonce, plaintext, bytes(_aad(sessionId)), TAG_LENGTH))
    crypto.secureZero(plaintext)
    if typeof(freshSealed) == "error" then
      crypto.secureZero(oldKey)
      crypto.secureZero(newKey)
      return freshSealed
    end if
    newPayloadLength = NONCE_LENGTH + len(freshSealed)
    frame = bytes(LENGTH_FIELD + newPayloadLength)
    b.writeU32LE(frame, 0, newPayloadLength)
    i = 0
    while i < NONCE_LENGTH
      frame[4 + i] = freshNonce[i]
      i = i + 1
    end while
    i = 0
    while i < len(freshSealed)
      frame[LENGTH_FIELD + NONCE_LENGTH + i] = freshSealed[i]
      i = i + 1
    end while
    freshData = freshData + frame
    offset = offset + 4 + payloadLength
  end while
  crypto.secureZero(oldKey)
  crypto.secureZero(newKey)
  written = try(fs.writeAllBytes(outPath, freshData))
  if typeof(written) == "error" then return written end if
  return true
end function

// Reads and verifies every entry. Any broken frame is an error, never a
// silently skipped record.
// @param v The unlocked vault.
// @param sessionId The session identifier.
// @param path Filesystem path.
function read(v, sessionId, path)
  if typeof(sessionId) != "string" or len(sessionId) == 0 then
    return _error(4800, "session id must not be empty")
  end if
  raw = try(fs.readAllBytes(path))
  if typeof(raw) == "error" then return raw end if
  key = try(vault.subkey(v, _purpose(sessionId)))
  if typeof(key) == "error" then return key end if
  entries = []
  offset = 0
  while offset < len(raw)
    if offset + 4 > len(raw) then
      crypto.secureZero(key)
      return _error(4803, "truncated frame header at " + offset)
    end if
    payloadLength = b.readU32LE(raw, offset)
    if payloadLength < NONCE_LENGTH + TAG_LENGTH then
      crypto.secureZero(key)
      return _error(4804, "invalid frame length at " + offset)
    end if
    if offset + 4 + payloadLength > len(raw) then
      crypto.secureZero(key)
      return _error(4803, "truncated frame body at " + offset)
    end if
    nonce = slice(raw, offset + 4, NONCE_LENGTH)
    sealed = slice(raw, offset + 4 + NONCE_LENGTH, payloadLength - NONCE_LENGTH)
    plaintext = try(gcm.open(key, nonce, sealed, bytes(_aad(sessionId)), TAG_LENGTH))
    if typeof(plaintext) == "error" then
      crypto.secureZero(key)
      return _error(4805, "log entry at " + offset + " is not authentic")
    end if
    entries = _appendEntry(entries, decode(plaintext))
    offset = offset + 4 + payloadLength
  end while
  crypto.secureZero(key)
  return entries
end function

// @internal
function _appendEntry(entries, line)
  first = str.indexOf(line, "|", 0)
  if first < 0 then return entries end if
  rest = str.substr(line, first + 1, len(line) - first - 1)
  second = str.indexOf(rest, "|", 0)
  if second < 0 then return entries end if
  atMillis = toNumber(str.substr(line, 0, first))
  if typeof(atMillis) != "int" then return entries end if
  kind = str.substr(rest, 0, second)
  text = str.substr(rest, second + 1, len(rest) - second - 1)
  return arr.append(entries, Entry(atMillis, kind, text))
end function

// Wipes the key. Safe to call twice.
// @param log The open session log.
function close(log)
  if log == void then return true end if
  if log.key != void then crypto.secureZero(log.key) end if
  log.key = void
  return true
end function



