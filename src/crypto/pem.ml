/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// PEM armor: the "-----BEGIN label-----" wrapper used by PKCS#1, SEC1,
// PKCS#8 and OpenSSH private keys. RFC 7468 headers (Proc-Type, DEK-Info) are
// preserved so the caller can refuse legacy encrypted PEM explicitly.
package crypto.pem

import std.encoding.base64 as base64
import std.string as strings

// @internal
const ERR = 2403

// One PEM block.
struct Block
  // Label between BEGIN and END, e.g. "PRIVATE KEY".
  label,
  // Header pairs as [name, value].
  headers,
  // Decoded body bytes.
  body
end struct

// @internal
function _error(message)
  return error(ERR, "pem: " + message)
end function

// @internal
function _labelOf(line)
  prefix = "-----BEGIN "
  if not strings.startsWith(line, prefix) then return "" end if
  rest = strings.substr(line, len(prefix), len(line) - len(prefix))
  if not strings.endsWith(rest, "-----") then return "" end if
  return strings.substr(rest, 0, len(rest) - 5)
end function

// Parses the first PEM block in the text.
// @param text PEM text.
function parse(text)
  if typeof(text) != "string" then return _error("parse expects text") end if
  lines = strings.split(text, "\n")
  start = -1
  label = ""
  for i = 0 to len(lines) - 1
    line = strings.trim(lines[i])
    candidate = _labelOf(line)
    if candidate != "" then
      start = i
      label = candidate
      break
    end if
  end for
  if start < 0 then return _error("no PEM block found") end if
  endMarker = "-----END " + label + "-----"
  headers = []
  encoded = ""
  closed = false
  for i = start + 1 to len(lines) - 1
    line = strings.trim(lines[i])
    if line == endMarker then
      closed = true
      break
    end if
    if line == "" then continue end if
    if encoded == "" and strings.contains(line, ":") then
      colon = strings.indexOf(line, ":", 0)
      name = strings.trim(strings.substr(line, 0, colon))
      value = strings.trim(strings.substr(line, colon + 1, len(line) - colon - 1))
      headers = headers + [[name, value]]
    else
      encoded = encoded + line
    end if
  end for
  if not closed then return _error("PEM block is not terminated") end if
  body = base64.fromBase64(encoded)
  if typeof(body) != "bytes" then return _error("PEM body is not valid base64") end if
  return Block(label, headers, body)
end function

// True when a PEM header carries the legacy OpenSSL encryption marker.
// @param block PEM block.
function legacyEncrypted(block)
  for each header in block.headers
    if header[0] == "Proc-Type" and strings.contains(header[1], "ENCRYPTED") then return true end if
  end for
  return false
end function

// Renders a PEM block with 64-character base64 lines and LF endings.
// @param label PEM label.
// @param body Body bytes.
function render(label, body)
  if typeof(label) != "string" or label == "" then return _error("PEM label is empty") end if
  if typeof(body) != "bytes" then return _error("PEM body must be bytes") end if
  encoded = base64.toBase64(body)
  if typeof(encoded) != "string" then return _error("PEM encoding failed") end if
  text = "-----BEGIN " + label + "-----\n"
  offset = 0
  while offset < len(encoded)
    count = 64
    if offset + count > len(encoded) then count = len(encoded) - offset end if
    text = text + strings.substr(encoded, offset, count) + "\n"
    offset = offset + 64
  end while
  return text + "-----END " + label + "-----\n"
end function
