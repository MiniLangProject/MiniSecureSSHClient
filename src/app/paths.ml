// SPDX-License-Identifier: Apache-2.0
package app.paths

import std.fs as fs
import std.io.file as file
import std.path as path
import std.process as proc

// This path is also used before the vault has been opened.
function dataDirectory()
#if TARGET_OS == "windows"
  base = proc.environment("APPDATA")
  if typeof(base) != "string" or base == "" then return "" end if
  return fs.joinPath(base, "MiniSecureSSHClient")
#else
  base = proc.environment("XDG_DATA_HOME")
  if typeof(base) != "string" or len(base) == 0 or base[0] != "/" then
    home = proc.environment("HOME")
    if typeof(home) != "string" or home == "" then return "" end if
    base = fs.joinPath(home, ".local/share")
  end if
  return fs.joinPath(base, "MiniSecureSSHClient")
#endif
end function

function ensureDirectory(directory)
  if fs.isDir(directory) then return directory end if
  parent = path.directoryName(directory)
  if parent != "" and parent != directory and not fs.isDir(parent) then
    prepared = try(ensureDirectory(parent))
    if typeof(prepared) == "error" then return prepared end if
  end if
  created = try(file.createDirectory(directory))
  if typeof(created) == "error" and not fs.isDir(directory) then return created end if
  return directory
end function
