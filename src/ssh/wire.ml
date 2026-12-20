/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH-2 binary encoding (RFC 4251 section 5).
//
// Everything on the wire is big-endian: uint32, uint64, length-prefixed
// strings, mpints and name-lists. The helpers here are the only place that
// knows those layouts.
package ssh.wire

import std.bytes as b
import std.array as arr
import std.string as strings

// @internal
const ERR = 430

// Cursor over an SSH packet buffer.
struct Reader
  // Byte buffer the reader consumes.
  data,
  // Offset of the next unread byte inside data.
  pos
end struct

// @internal
function _error(message)
  return error(ERR, "ssh.wire: " + message)
end function
// @internal
function _slice(data, start, count)
  if count <= 0 then return bytes(0) end if
  buf = bytes(count, 0)
  for i = 0 to count - 1
    buf[i] = data[start + i]
  end for
  return buf
end function

// Encodes a 32-bit integer in network byte order.
// @param value The value to store or encode.
function u32(value)
  if typeof(value) != "int" or value < 0 or value > 0xFFFFFFFF then
    return _error("uint32 buf of range")
  end if
  buf = bytes(4, 0)
  b.writeU32BE(buf, 0, value)
  return buf
end function

// @internal
function u64(value)
  buf = bytes(8, 0)
  low = value & 0xFFFFFFFF
  high = (value >> 32) & 0xFFFFFFFF
  b.writeU32BE(buf, 0, high)
  b.writeU32BE(buf, 4, low)
  return buf
end function

// Encodes a single byte.
// @param value The value to store or encode.
function byte(value)
  buf = bytes(1, 0)
  buf[0] = value & 0xFF
  return buf
end function

// Encodes a boolean as one SSH byte.
// @param value The value to store or encode.
function bool(value)
  if value then return byte(1) end if
  return byte(0)
end function

// Length-prefixed byte string.
// @param data The byte payload.
function string(data)
  if typeof(data) == "string" then data = bytes(data) end if
  if typeof(data) != "bytes" then return _error("string expects bytes or string") end if
  return u32(len(data)) + data
end function

// Encodes a UTF-8 string as an SSH string.
// @param value The value to store or encode.
function text(value)
  return string(bytes(value))
end function

// Encodes a list of names as a comma-separated name-list.
// @param names The names to join.
function nameList(names)
  return text(strings.join(names, ","))
end function

// mpint: two's complement, minimal length, positive values only. A leading zero
// byte is added when the highest bit is set (RFC 4251 section 5).
// @param raw The raw byte string.
function mpint(raw)
  if typeof(raw) != "bytes" then return _error("mpint expects bytes") end if
  start = 0
  while start < len(raw) and raw[start] == 0
    start = start + 1
  end while
  body = _slice(raw, start, len(raw) - start)
  if len(body) == 0 then return u32(0) end if
  if (body[0] & 0x80) != 0 then body = byte(0) + body end if
  return u32(len(body)) + body
end function

// Creates a wire reader over the given buffer.
// @param data The byte payload.
function reader(data)
  if typeof(data) != "bytes" then return _error("reader expects bytes") end if
  return Reader(data, 0)
end function

// Returns the number of unread bytes.
// @param r The wire reader cursor.
function remaining(r)
  return len(r.data) - r.pos
end function

// @internal
function _take(r, count)
  if typeof(count) != "int" or count < 0 or count > remaining(r) then
    return _error("truncated message")
  end if
  part = _slice(r.data, r.pos, count)
  r.pos = r.pos + count
  return part
end function

// Reads one byte and advances the cursor.
// @param r The wire reader cursor.
function readByte(r)
  if remaining(r) < 1 then return _error("truncated byte") end if
  value = r.data[r.pos]
  r.pos = r.pos + 1
  return value
end function

// Reads a 32-bit integer and advances the cursor.
// @param r The wire reader cursor.
function readU32(r)
  if remaining(r) < 4 then return _error("truncated uint32") end if
  value = b.readU32BE(r.data, r.pos)
  r.pos = r.pos + 4
  return value
end function

// @internal
function readU64(r)
  if remaining(r) < 8 then return _error("truncated uint64") end if
  value = b.readU64BE(r.data, r.pos)
  r.pos = r.pos + 8
  return value
end function

// Reads a boolean byte.
// @param r The wire reader cursor.
function readBool(r)
  return readByte(r) != 0
end function

// Reads a length-prefixed byte string.
// @param r The wire reader cursor.
function readString(r)
  length = readU32(r)
  if length > remaining(r) then return _error("truncated string") end if
  return _take(r, length)
end function

// Reads a length-prefixed UTF-8 string.
// @param r The wire reader cursor.
function readText(r)
  raw = readString(r)
  if typeof(raw) == "error" then return raw end if
  return b.decodeUtf8(raw)
end function

// Reads a comma-separated name-list into a list.
// @param r The wire reader cursor.
function readNameList(r)
  value = readText(r)
  if typeof(value) == "error" then return value end if
  if value == "" then return [] end if
  return strings.split(value, ",")
end function

// @internal
function rest(r)
  return _take(r, remaining(r))
end function

// Decode a positive mpint into the minimal unsigned big-endian bytes. A zero
// value becomes an empty byte buffer, matching SSH's integer encoding.
// @param r The wire reader cursor.
function mpintBytes(r)
  raw = readString(r)
  if typeof(raw) == "error" then return raw end if
  start = 0
  while start < len(raw) and raw[start] == 0
    start = start + 1
  end while
  return _slice(raw, start, len(raw) - start)
end function
