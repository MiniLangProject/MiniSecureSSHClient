// SSH-2 binary encoding (RFC 4251 section 5).
//
// Everything on the wire is big-endian: uint32, uint64, length-prefixed
// strings, mpints and name-lists. The helpers here are the only place that
// knows those layouts.
package ssh.wire

import std.bytes as b
import std.array as arr
import std.string as strings

const ERR = 430

struct Reader
  data,
  pos
end struct

function _error(message)
  return error(ERR, "ssh.wire: " + message)
end function
function _slice(data, start, count)
  if count <= 0 then return bytes(0) end if
  buf = bytes(count, 0)
  for i = 0 to count - 1
    buf[i] = data[start + i]
  end for
  return buf
end function

function u32(value)
  if typeof(value) != "int" or value < 0 or value > 0xFFFFFFFF then
    return _error("uint32 buf of range")
  end if
  buf = bytes(4, 0)
  b.writeU32BE(buf, 0, value)
  return buf
end function

function u64(value)
  buf = bytes(8, 0)
  low = value & 0xFFFFFFFF
  high = (value >> 32) & 0xFFFFFFFF
  b.writeU32BE(buf, 0, high)
  b.writeU32BE(buf, 4, low)
  return buf
end function

function byte(value)
  buf = bytes(1, 0)
  buf[0] = value & 0xFF
  return buf
end function

function bool(value)
  if value then return byte(1) end if
  return byte(0)
end function

// Length-prefixed byte string.
function string(data)
  if typeof(data) == "string" then data = bytes(data) end if
  if typeof(data) != "bytes" then return _error("string expects bytes or string") end if
  return u32(len(data)) + data
end function

function text(value)
  return string(bytes(value))
end function

function nameList(names)
  return text(strings.join(names, ","))
end function

// mpint: two's complement, minimal length, positive values only. A leading zero
// byte is added when the highest bit is set (RFC 4251 section 5).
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

function reader(data)
  if typeof(data) != "bytes" then return _error("reader expects bytes") end if
  return Reader(data, 0)
end function

function remaining(r)
  return len(r.data) - r.pos
end function

function _take(r, count)
  if typeof(count) != "int" or count < 0 or count > remaining(r) then
    return _error("truncated message")
  end if
  part = _slice(r.data, r.pos, count)
  r.pos = r.pos + count
  return part
end function

function readByte(r)
  if remaining(r) < 1 then return _error("truncated byte") end if
  value = r.data[r.pos]
  r.pos = r.pos + 1
  return value
end function

function readU32(r)
  if remaining(r) < 4 then return _error("truncated uint32") end if
  value = b.readU32BE(r.data, r.pos)
  r.pos = r.pos + 4
  return value
end function

function readU64(r)
  if remaining(r) < 8 then return _error("truncated uint64") end if
  value = b.readU64BE(r.data, r.pos)
  r.pos = r.pos + 8
  return value
end function

function readBool(r)
  return readByte(r) != 0
end function

function readString(r)
  length = readU32(r)
  if length > remaining(r) then return _error("truncated string") end if
  return _take(r, length)
end function

function readText(r)
  raw = readString(r)
  if typeof(raw) == "error" then return raw end if
  return b.decodeUtf8(raw)
end function

function readNameList(r)
  value = readText(r)
  if typeof(value) == "error" then return value end if
  if value == "" then return [] end if
  return strings.split(value, ",")
end function

function rest(r)
  return _take(r, remaining(r))
end function

// Decode a positive mpint into the minimal unsigned big-endian bytes. A zero
// value becomes an empty byte buffer, matching SSH's integer encoding.
function mpintBytes(r)
  raw = readString(r)
  if typeof(raw) == "error" then return raw end if
  start = 0
  while start < len(raw) and raw[start] == 0
    start = start + 1
  end while
  return _slice(raw, start, len(raw) - start)
end function
