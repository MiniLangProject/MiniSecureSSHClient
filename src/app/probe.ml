/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Server identification for the overview table. The SSH banner and the text the
// server prints after login (the MOTD, which starts with "Welcome to ...") are
// free hints; both are parsed here. No extra exec channel is opened, because
// OpenSSH starts the PAM session - and prints the MOTD - only once per
// connection: a probe channel would swallow the banner the user wants to see.
package app.probe

import std.string as str

// @internal
function _strip(value)
  return str.trim(str.replaceAll(str.trim(value), "\"", ""))
end function

// Maps an os-release ID or uname string to the small set of badges the table
// knows. Unknown distributions stay "linux" so they still get a Tux-less badge.
// @internal
function canonical(raw)
  id = str.toLowerAscii(str.trim(raw))
  if str.contains(id, "ubuntu") then return "ubuntu" end if
  if str.contains(id, "debian") then return "debian" end if
  if str.contains(id, "fedora") then return "fedora" end if
  if str.contains(id, "alpine") then return "alpine" end if
  if str.contains(id, "arch") then return "arch" end if
  if str.contains(id, "suse") or str.contains(id, "sles") then return "suse" end if
  if str.contains(id, "rhel") or str.contains(id, "centos") or str.contains(id, "rocky") or str.contains(id, "almalinux") or str.contains(id, "red hat") then return "rhel" end if
  if str.contains(id, "freebsd") then return "freebsd" end if
  if str.contains(id, "windows") then return "windows" end if
  if str.contains(id, "linux") then return "linux" end if
  return ""
end function

// @internal
function _defaultName(id)
  if id == "ubuntu" then return "Ubuntu" end if
  if id == "debian" then return "Debian" end if
  if id == "fedora" then return "Fedora" end if
  if id == "alpine" then return "Alpine" end if
  if id == "arch" then return "Arch" end if
  if id == "suse" then return "openSUSE" end if
  if id == "rhel" then return "RHEL" end if
  if id == "freebsd" then return "FreeBSD" end if
  if id == "windows" then return "Windows" end if
  if id == "linux" then return "Linux" end if
  return ""
end function

// Parses /etc/os-release. Returns [id, displayName] or ["", ""] when the text
// is not a release file.
// @internal
function fromRelease(text)
  lines = str.split(text, "\n")
  rawId = ""
  like = ""
  pretty = ""
  for each line in lines
    trimmed = str.trim(line)
    if str.startsWith(trimmed, "ID=") then
      rawId = _strip(str.substr(trimmed, 3, len(trimmed) - 3))
    else if str.startsWith(trimmed, "ID_LIKE=") then
      like = _strip(str.substr(trimmed, 8, len(trimmed) - 8))
    else if str.startsWith(trimmed, "PRETTY_NAME=") then
      pretty = _strip(str.substr(trimmed, 12, len(trimmed) - 12))
    end if
  end for
  id = canonical(rawId)
  if id == "" then id = canonical(like) end if
  if id == "" then return ["", ""] end if
  name = pretty
  if name == "" then name = _defaultName(id) end if
  return [id, name]
end function

// Banner heuristic, e.g. "SSH-2.0-OpenSSH_9.6p1 Ubuntu-3ubuntu13".
// @param serverVersion The server version banner.
function fromBanner(serverVersion)
  banner = str.toLowerAscii(serverVersion)
  if banner == "" then return ["", ""] end if
  if str.contains(banner, "windows") or str.contains(banner, "win32") then return ["windows", "Windows"] end if
  if str.contains(banner, "ubuntu") then return ["ubuntu", "Ubuntu"] end if
  if str.contains(banner, "debian") then return ["debian", "Debian"] end if
  if str.contains(banner, "fedora") then return ["fedora", "Fedora"] end if
  if str.contains(banner, "alpine") then return ["alpine", "Alpine"] end if
  if str.contains(banner, "freebsd") then return ["freebsd", "FreeBSD"] end if
  if str.contains(banner, "suse") then return ["suse", "openSUSE"] end if
  if str.contains(banner, "openssh") or str.contains(banner, "dropbear") then return ["linux", "Linux"] end if
  return ["", ""]
end function

// @internal
function _hasDigit(text)
  digits = "0123456789"
  i = 0
  while i < len(digits)
    if str.indexOf(text, str.substr(digits, i, 1), 0) >= 0 then return true end if
    i = i + 1
  end while
  return false
end function

// Parses the first text a server prints after login. The MOTD of Ubuntu,
// Debian, Alpine and similar systems starts with "Welcome to <name> ..." and
// carries the exact release ("Ubuntu 24.04.5 LTS"). Only a name with a version
// digit is accepted, so a partially received line does not replace a better
// cached name; the SSH banner remains the fallback in the caller.
// @param text The text to display or inspect.
function fromLoginText(text)
  if typeof(text) != "string" or len(text) == 0 then return ["", ""] end if
  lines = str.split(text, "\n")
  for each line in lines
    trimmed = str.trim(str.replaceAll(line, "\r", ""))
    if str.startsWith(str.toLowerAscii(trimmed), "welcome to ") then
      name = str.trim(str.substr(trimmed, 11, len(trimmed) - 11))
      cut = str.indexOf(name, "(", 0)
      if cut >= 0 then name = str.trim(str.substr(name, 0, cut)) end if
      id = canonical(name)
      if id != "" and _hasDigit(name) then return [id, name] end if
    end if
  end for
  return ["", ""]
end function
