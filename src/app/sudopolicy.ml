/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Pure sudo-delegation policy: mode/window mapping, command extraction from
// typed input, prompt detection and allowlist matching. No GUI, no vault, no
// secret handling - `ui.app` uses these helpers so the security-relevant
// decisions stay testable without a window.
package app.sudopolicy

import std.string as str

// Profile modes, in the order the profile dialog shows them.
// @param index Zero-based index.
function modeFromIndex(index)
  if index == 1 then return "assist" end if
  if index == 2 then return "nopasswd" end if
  return "manual"
end function

// Returns the combo-box index for a stored sudo mode.
// @param mode The sudo mode.
function modeIndex(mode)
  if mode == "assist" then return 1 end if
  if mode == "nopasswd" then return 2 end if
  return 0
end function

// @internal
function modeLabel(mode)
  if mode == "assist" then return "assist" end if
  if mode == "nopasswd" then return "nopasswd" end if
  return "manual"
end function

// Confirmation window options. 0 means "ask for every invocation"; a positive
// value allows later sudo prompts in the same session for that many seconds.
// @param index Zero-based index.
function windowSeconds(index)
  if index == 1 then return 300 end if
  if index == 2 then return 900 end if
  if index == 3 then return 3600 end if
  return 0
end function

// Returns the combo-box index for a stored approval window.
// @param seconds Window length in seconds.
function windowIndex(seconds)
  if typeof(seconds) != "int" or seconds <= 0 then return 0 end if
  if seconds <= 300 then return 1 end if
  if seconds <= 900 then return 2 end if
  return 3
end function

// @internal
function windowLabel(seconds)
  if typeof(seconds) != "int" or seconds <= 0 then return "Jedes Mal fragen" end if
  minutes = seconds div 60
  if minutes < 60 then return "" + minutes + " Minuten erlauben" end if
  return "" + (minutes div 60) + " Stunde(n) erlauben"
end function

// @internal
function _tokens(text)
  parts = str.split(text, " ")
  items = []
  for each part in parts
    if len(part) > 0 then items = items + [part] end if
  end for
  return items
end function

// Splits a locally typed command line into shell segments (`;`, `&&`, `||`,
// `|`, `&`, newline). Only a segment that starts with `sudo` counts, so a fake
// prompt printed by `echo sudo ...` can never arm the password injection.
// @internal
function _segments(text)
  normalized = str.replaceAll(text, "\r", " ; ")
  normalized = str.replaceAll(normalized, "\n", " ; ")
  normalized = str.replaceAll(normalized, "&&", " ; ")
  normalized = str.replaceAll(normalized, "||", " ; ")
  normalized = str.replaceAll(normalized, "|", " ; ")
  normalized = str.replaceAll(normalized, ";", " ; ")
  normalized = str.replaceAll(normalized, "&", " ; ")
  normalized = str.replaceAll(normalized, "\t", " ")
  return str.split(normalized, " ; ")
end function

// @internal
function _unquote(token)
  if len(token) >= 2 then
    first = str.substr(token, 0, 1)
    last = str.substr(token, len(token) - 1, 1)
    if (first == "\"" and last == "\"") or (first == "'" and last == "'") then
      return str.substr(token, 1, len(token) - 2)
    end if
  end if
  return token
end function

// @internal
function _isOptionWithArgument(token)
  if token == "-u" or token == "-g" or token == "-p" or token == "-C" then return true end if
  if token == "-h" or token == "-r" or token == "-t" or token == "-T" or token == "-U" then return true end if
  return false
end function

// Returns the command sudo would run, `shell` for `sudo -i`/`sudo -s`, and ""
// when the line is not a sudo invocation. Options are skipped; the first
// non-option token is the command.
// @internal
function _segmentTarget(segment)
  tokens = _tokens(str.trim(segment))
  if len(tokens) == 0 then return "" end if
  index = 0
  // Allow leading environment assignments and `command`/`exec` prefixes.
  while index < len(tokens)
    token = tokens[index]
    if str.contains(token, "=") or token == "command" or token == "exec" then
      index = index + 1
    else
      break
    end if
  end while
  if index >= len(tokens) then return "" end if
  if tokens[index] != "sudo" then return "" end if
  index = index + 1
  shell = false
  while index < len(tokens)
    token = tokens[index]
    if token == "--" then
      index = index + 1
      if index < len(tokens) then return _unquote(tokens[index]) end if
      return ""
    end if
    if str.startsWith(token, "-") then
      if token == "-i" or token == "--login" or token == "-s" or token == "--shell" then shell = true end if
      if _isOptionWithArgument(token) then
        index = index + 2
      else
        index = index + 1
      end if
    else
      return _unquote(token)
    end if
  end while
  if shell then return "shell" end if
  return ""
end function

// The sudo target of a typed line, e.g. `apt-get` for `sudo -n apt-get update`.
// Returns "" when no shell segment invokes sudo.
// @param line The input line or prompt text.
function sudoTarget(line)
  if typeof(line) != "string" or str.trim(line) == "" then return "" end if
  for each segment in _segments(line)
    target = _segmentTarget(segment)
    if target != "" then return target end if
  end for
  return ""
end function

// True when a segment invokes sudo without deciding what it runs (used for the
// expectation flag; `sudo -i` also qualifies).
// @internal
function isSudoCommand(line)
  return sudoTarget(line) != ""
end function

// Recognises the lines sudo/pam print before reading the password. Callers only
// test this after a locally typed sudo command armed the expectation, so a
// server-printed lookalike does not trigger an injection.
// @param text The text to display or inspect.
function isPromptLine(text)
  if typeof(text) != "string" then return false end if
  low = str.toLowerAscii(str.trim(text))
  if len(low) == 0 then return false end if
  if low == "password:" or low == "passwort:" then return true end if
  if not str.endsWith(low, ":") then return false end if
  if str.contains(low, "password for ") then return true end if
  if str.contains(low, "passwort für ") then return true end if
  if str.contains(low, "passwort fur ") then return true end if
  if str.contains(low, "sudo") and (str.contains(low, "password") or str.contains(low, "passwort")) then return true end if
  return false
end function

// True while a password prompt is waiting for input: a typed sudo line armed the
// expectation and the cursor sits on a prompt row. The session log uses this to
// keep a manually typed sudo password out of the transcript. The expectation is
// cleared by the next typed line, so this cannot hide input indefinitely.
// @param expectAt Time the prompt was expected, or 0.
// @param cursorLine Text of the cursor line.
function passwordPromptPending(expectAt, cursorLine)
  if typeof(expectAt) != "int" or expectAt <= 0 then return false end if
  return isPromptLine(cursorLine)
end function

// @internal
function _basename(path)
  index = str.lastIndexOf(path, "/")
  if index >= 0 then return str.substr(path, index + 1, len(path) - index - 1) end if
  return path
end function

// An empty allowlist allows every sudo command. Entries are command names or
// paths, separated by commas; `*` allows everything and `shell` covers
// `sudo -i`/`sudo -s`.
// @param allowlist Comma-separated command allowlist.
// @param command The command to check.
function allowed(allowlist, command)
  listText = str.trim(allowlist)
  if listText == "" then return true end if
  if command == "" then return false end if
  target = _basename(command)
  entries = str.split(listText, ",")
  for each raw in entries
    entry = str.trim(raw)
    if entry == "*" then return true end if
    if entry == command then return true end if
    if _basename(entry) == target then return true end if
  end for
  return false
end function

// Replaces a secret in text that is about to leave the application (console
// read for the AI). The password itself is never returned or logged.
// @param text The text to display or inspect.
// @param secret The secret bytes or text.
function mask(text, secret)
  if typeof(text) != "string" then return "" end if
  if typeof(secret) != "string" or len(secret) == 0 then return text end if
  return str.replaceAll(text, secret, "[maskiert]")
end function

// @internal
function _pad2(value)
  if value < 10 then return "0" + ("" + value) end if
  return "" + value
end function

// Remaining time of an approval window as "m:ss".
// @param now Current time in milliseconds.
// @param until Deadline in milliseconds.
function countdown(now, until)
  if typeof(now) != "int" or typeof(until) != "int" then return "0:00" end if
  remaining = (until - now) div 1000
  if remaining < 0 then remaining = 0 end if
  return "" + (remaining div 60) + ":" + _pad2(remaining % 60)
end function
