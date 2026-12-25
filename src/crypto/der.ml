/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Minimal DER reader and writer for the key file formats: PKCS#1, SEC1,
// PKCS#8 and PBES2. Only definite lengths, constructed sequences, integers,
// octet strings, bit strings, object identifiers and context tags are needed;
// anything else is rejected instead of guessed.
package crypto.der

import std.string as strings

// @internal
const ERR = 2402
// @internal
const TAG_INTEGER = 0x02
// @internal
const TAG_BIT_STRING = 0x03
// @internal
const TAG_OCTET_STRING = 0x04
// @internal
const TAG_NULL = 0x05
// @internal
const TAG_OID = 0x06
// @internal
const TAG_SEQUENCE = 0x30

// Cursor over a DER buffer.
struct Reader
  // DER bytes.
  data,
  // Offset of the next unread byte.
  pos
end struct

// @internal
function _error(message)
  return error(ERR, "der: " + message)
end function

// @internal
function _slice(data, start, count)
  if start < 0 or count < 0 then return _error("negative slice") end if
  if count == 0 then return bytes(0) end if
  if start + count > len(data) then return _error("truncated content") end if
  output = bytes(count, 0)
  copyBytes(output, 0, data, start, count)
  return output
end function

// Wraps a DER buffer in a reader.
// @param data DER bytes.
function reader(data)
  if typeof(data) != "bytes" then return _error("reader expects bytes") end if
  return Reader(data, 0)
end function

// Remaining unread bytes.
// @param r DER reader.
function remaining(r)
  return len(r.data) - r.pos
end function

// @internal
function _readByte(r)
  if remaining(r) < 1 then return _error("truncated value") end if
  value = r.data[r.pos]
  r.pos = r.pos + 1
  return value
end function

// @internal
function _readLength(r)
  first = _readByte(r)
  if typeof(first) == "error" then return first end if
  if first < 0x80 then
    if first > remaining(r) then return _error("truncated content") end if
    return first
  end if
  if first == 0x80 then return _error("indefinite length is not DER") end if
  count = first & 0x7F
  if count > 4 then return _error("length field is too wide") end if
  value = 0
  for i = 1 to count
    octet = _readByte(r)
    if typeof(octet) == "error" then return octet end if
    value = (value << 8) | octet
  end for
  if value < 0 or value > remaining(r) then return _error("truncated content") end if
  return value
end function

// Reads the next TLV as [tag, content] and advances the cursor.
// @param r DER reader.
function read(r)
  tag = _readByte(r)
  if typeof(tag) == "error" then return tag end if
  length = _readLength(r)
  if typeof(length) == "error" then return length end if
  content = _slice(r.data, r.pos, length)
  r.pos = r.pos + length
  return [tag, content]
end function

// Returns the tag of the next TLV without consuming it.
// @param r DER reader.
function peekTag(r)
  if remaining(r) < 1 then return _error("truncated value") end if
  return r.data[r.pos]
end function

// Reads the next TLV and requires the given tag.
// @param r DER reader.
// @param tag Expected tag byte.
function expect(r, tag)
  entry = read(r)
  if typeof(entry) == "error" then return entry end if
  if entry[0] != tag then return _error("unexpected tag " + entry[0]) end if
  return entry[1]
end function

// Reads a SEQUENCE and returns a reader over its content.
// @param r DER reader.
function sequence(r)
  content = expect(r, TAG_SEQUENCE)
  if typeof(content) == "error" then return content end if
  return Reader(content, 0)
end function

// Reads an unsigned INTEGER as minimal big-endian bytes. A leading zero that
// only clears the sign bit is removed.
// @param r DER reader.
function integer(r)
  raw = expect(r, TAG_INTEGER)
  if typeof(raw) == "error" then return raw end if
  if len(raw) == 0 then return _error("empty integer") end if
  start = 0
  if raw[0] == 0 then
    if len(raw) == 1 then return bytes(0) end if
    start = 1
  else if (raw[0] & 0x80) != 0 then
    return _error("negative integer is not supported")
  end if
  return _slice(raw, start, len(raw) - start)
end function

// Reads an OCTET STRING.
// @param r DER reader.
function octetString(r)
  return expect(r, TAG_OCTET_STRING)
end function

// Reads a BIT STRING and returns its bytes. Unused bits are rejected.
// @param r DER reader.
function bitString(r)
  raw = expect(r, TAG_BIT_STRING)
  if typeof(raw) == "error" then return raw end if
  if len(raw) < 1 then return _error("empty bit string") end if
  if raw[0] != 0 then return _error("bit string with unused bits") end if
  return _slice(raw, 1, len(raw) - 1)
end function

// Skips a NULL value.
// @param r DER reader.
function nullValue(r)
  raw = expect(r, TAG_NULL)
  if typeof(raw) == "error" then return raw end if
  if len(raw) != 0 then return _error("NULL with content") end if
  return true
end function

// Reads a context-specific tag. Returns [constructed, content].
// @param r DER reader.
// @param number Context tag number (0-30).
function context(r, number)
  if typeof(number) != "int" or number < 0 or number > 30 then return _error("invalid context tag") end if
  tag = peekTag(r)
  if typeof(tag) == "error" then return tag end if
  if (tag & 0xC0) != 0x80 or (tag & 0x1F) != number then return _error("unexpected context tag") end if
  entry = read(r)
  if typeof(entry) == "error" then return entry end if
  return [(tag & 0x20) != 0, entry[1]]
end function

// @internal
function _parseInt(text)
  if typeof(text) != "string" or text == "" then return _error("invalid number") end if
  value = 0
  raw = bytes(text)
  for each octet in raw
    if octet < 48 or octet > 57 then return _error("invalid number") end if
    value = value * 10 + (octet - 48)
    if value > 0x7FFFFFFF then return _error("number is too large") end if
  end for
  return value
end function

// Reads an OBJECT IDENTIFIER as dotted decimal text.
// @param r DER reader.
function oid(r)
  raw = expect(r, TAG_OID)
  if typeof(raw) == "error" then return raw end if
  if len(raw) == 0 then return _error("empty object identifier") end if
  first = raw[0]
  a = first div 40
  b = first % 40
  if a > 2 then
    a = 2
    b = first - 80
  end if
  parts = [a, b]
  value = 0
  started = false
  for i = 1 to len(raw) - 1
    if len(raw) > 1 then
    octet = raw[i]
    value = (value << 7) | (octet & 0x7F)
    started = true
    if (octet & 0x80) == 0 then
      parts = parts + [value]
      value = 0
      started = false
    end if
    end if
  end for
  if started then return _error("truncated object identifier") end if
  text = ""
  for each part in parts
    if text != "" then text = text + "." end if
    text = text + part
  end for
  return text
end function

// @internal
function _oidChunk(value)
  chunk = []
  if value == 0 then return [0] end if
  while value > 0
    chunk = [value & 0x7F] + chunk
    value = value >> 7
  end while
  return chunk
end function

// @internal
function _appendOidPart(body, value)
  chunk = _oidChunk(value)
  for j = 0 to len(chunk) - 1
    octet = chunk[j]
    if j < len(chunk) - 1 then octet = octet | 0x80 end if
    body = body + [octet]
  end for
  return body
end function

// @internal
function _oidBody(parts)
  body = _appendOidPart([], parts[0] * 40 + parts[1])
  if len(parts) > 2 then
    for i = 2 to len(parts) - 1
      body = _appendOidPart(body, parts[i])
    end for
  end if
  output = bytes(len(body), 0)
  for i = 0 to len(body) - 1
    output[i] = body[i]
  end for
  return output
end function

// @internal
function _encodeLength(length)
  if length < 0x80 then
    output = bytes(1, 0)
    output[0] = length
    return output
  end if
  if length <= 0xFF then
    output = bytes(2, 0)
    output[0] = 0x81
    output[1] = length
    return output
  end if
  if length <= 0xFFFF then
    output = bytes(3, 0)
    output[0] = 0x82
    output[1] = (length >> 8) & 0xFF
    output[2] = length & 0xFF
    return output
  end if
  output = bytes(4, 0)
  output[0] = 0x83
  output[1] = (length >> 16) & 0xFF
  output[2] = (length >> 8) & 0xFF
  output[3] = length & 0xFF
  return output
end function

// @internal
function _singleByte(value)
  output = bytes(1, 0)
  output[0] = value & 0xFF
  return output
end function

// Encodes one TLV.
// @param tag DER tag byte.
// @param content Content bytes.
function writeTlv(tag, content)
  if typeof(tag) != "int" or tag < 0 or tag > 255 then return _error("invalid tag") end if
  if typeof(content) != "bytes" then return _error("TLV content must be bytes") end if
  return _singleByte(tag) + _encodeLength(len(content)) + content
end function

// Encodes a SEQUENCE.
// @param content Content bytes.
function writeSequence(content)
  return writeTlv(TAG_SEQUENCE, content)
end function

// Encodes an unsigned INTEGER from minimal big-endian bytes.
// @param raw Unsigned value.
function writeInteger(raw)
  if typeof(raw) != "bytes" then return _error("integer expects bytes") end if
  start = 0
  while start < len(raw) and raw[start] == 0
    start = start + 1
  end while
  body = _slice(raw, start, len(raw) - start)
  if len(body) == 0 then body = bytes(1, 0) end if
  if (body[0] & 0x80) != 0 then body = bytes(1, 0) + body end if
  return writeTlv(TAG_INTEGER, body)
end function

// Encodes an OCTET STRING.
// @param raw Payload.
function writeOctetString(raw)
  return writeTlv(TAG_OCTET_STRING, raw)
end function

// Encodes a NULL.
function writeNull()
  return writeTlv(TAG_NULL, bytes(0))
end function

// Encodes an OBJECT IDENTIFIER from dotted decimal text.
// @param text Dotted decimal OID.
function oidEncode(text)
  if typeof(text) != "string" then return _error("OID must be text") end if
  fields = strings.split(text, ".")
  if len(fields) < 2 then return _error("OID needs at least two components") end if
  parts = []
  for each field in fields
    parts = parts + [_parseInt(field)]
  end for
  if parts[0] > 2 or parts[1] > 39 and parts[0] < 2 then return _error("invalid OID prefix") end if
  return writeTlv(TAG_OID, _oidBody(parts))
end function

// Encodes a BIT STRING with no unused bits.
// @param raw Payload bytes.
function writeBitString(raw)
  return writeTlv(TAG_BIT_STRING, bytes(1, 0) + raw)
end function

// Encodes a context-specific constructed tag, e.g. [0] EXPLICIT.
// @param number Tag number.
// @param content Content bytes.
function writeContext(number, content)
  if typeof(number) != "int" or number < 0 or number > 30 then return _error("invalid context tag") end if
  return writeTlv(0xA0 | number, content)
end function

// Encodes a context-specific primitive tag, e.g. [0] IMPLICIT.
// @param number Tag number.
// @param content Content bytes.
function writeContextPrimitive(number, content)
  if typeof(number) != "int" or number < 0 or number > 30 then return _error("invalid context tag") end if
  return writeTlv(0x80 | number, content)
end function
