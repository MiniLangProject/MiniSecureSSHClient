// Server identification for the overview table. The SSH banner is a free hint;
// once authenticated, `cat /etc/os-release` (or `uname`) gives the exact
// distribution. A failed probe never blocks the session: the banner wins.
package app.probe

import std.bytes as b
import std.string as str
import ssh.session as sshsess

function _strip(value)
  return str.trim(str.replaceAll(str.trim(value), "\"", ""))
end function

// Maps an os-release ID or uname string to the small set of badges the table
// knows. Unknown distributions stay "linux" so they still get a Tux-less badge.
function canonical(raw)
  id = str.toLowerAscii(str.trim(raw))
  if str.contains(id, "ubuntu") then return "ubuntu" end if
  if str.contains(id, "debian") then return "debian" end if
  if str.contains(id, "fedora") then return "fedora" end if
  if str.contains(id, "alpine") then return "alpine" end if
  if str.contains(id, "arch") then return "arch" end if
  if str.contains(id, "suse") or str.contains(id, "sles") then return "suse" end if
  if str.contains(id, "rhel") or str.contains(id, "centos") or str.contains(id, "rocky") or str.contains(id, "almalinux") then return "rhel" end if
  if str.contains(id, "freebsd") then return "freebsd" end if
  if str.contains(id, "windows") then return "windows" end if
  if str.contains(id, "linux") then return "linux" end if
  return ""
end function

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

// Runs the probe on an authenticated transport. Never returns an error: an
// unreachable probe simply leaves the banner guess in place.
function describe(t)
  fallback = fromBanner(t.serverVersion)
  channel = try(sshsess.open(t))
  if typeof(channel) == "error" then return fallback end if
  started = try(sshsess.requestExec(channel, "cat /etc/os-release 2>/dev/null || uname -sr 2>/dev/null"))
  if typeof(started) == "error" then
    sshsess.close(channel)
    return fallback
  end if
  output = bytes(0)
  guard = 0
  while guard < 4096
    guard = guard + 1
    event = try(sshsess.read(channel))
    if typeof(event) == "error" then break end if
    if event.kind == "data" then output = output + event.data end if
    if event.kind == "close" then break end if
  end while
  sshsess.close(channel)
  text = b.decodeUtf8(output)
  release = fromRelease(text)
  if release[0] != "" then return release end if
  id = canonical(text)
  if id != "" then return [id, _defaultName(id)] end if
  return fallback
end function
