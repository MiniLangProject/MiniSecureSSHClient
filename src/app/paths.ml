// SPDX-License-Identifier: Apache-2.0
package app.paths

import std.fs as fs
import std.io.file as file
import std.path as path
import std.process as proc
import std.string as str
import storage.publishfile as publishfile

#if TARGET_OS == "minux"
// MinUX desktop launches supply display settings but may omit HOME.
extern function _desktopHome() from "libminigui_minux.so" symbol "mgs_user_home" returns cstr

extern function _mkdir(path as cstr, mode as u32) from "libc.so.1" symbol "mkdir" returns i32
extern function _umask(mask as u32) from "libc.so.1" symbol "umask" returns u32
#elif TARGET_OS == "linux"
extern function _mkdir(path as cstr, mode as u32) from "libc.so.6" symbol "mkdir" returns i32
extern function _umask(mask as u32) from "libc.so.6" symbol "umask" returns u32
#endif

// Set before any workers start, including SQLite journal and log creation.
function privateDefaults()
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  _umask(0x3F)
#endif
  return true
end function

function privateDirectory(directory)
  ensureDirectory(directory)
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  publishfile.ownerMode(directory, true, true)
#endif
  return directory
end function

function protectExisting(path)
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  if fs.exists(path) then publishfile.ownerMode(path, false, true) end if
#endif
  return path
end function

// Do not change arbitrary parent directories or follow links. The private
// directory itself protects entries that cannot be tightened individually.
function protectLogs(directory)
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  for each name in fs.listDir(directory)
    if str.endsWith(name, ".mslog") or str.endsWith(name, ".mslog.rekey") then
      try(publishfile.ownerMode(fs.joinPath(directory, name), false, true))
    end if
  end for
#endif
  return 0
end function

// This path is also used before the vault has been opened.
function dataDirectory()
#if TARGET_OS == "windows"
  base = proc.environment("APPDATA")
  if typeof(base) != "string" or base == "" then return "" end if
  return fs.joinPath(base, "MiniSecureSSHClient")
#else
  base = proc.environment("XDG_DATA_HOME")
  if typeof(base) != "string" or len(base) == 0 or base[0] != "/" then
#if TARGET_OS == "minux"
    home = proc.environment("HOME")
    if typeof(home) != "string" or home == "" then home = _desktopHome() end if
#else
    home = proc.environment("HOME")
#endif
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
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  if _mkdir(directory, 0x1C0) != 0 and not fs.isDir(directory) then return file._nativeFailure("create private directory") end if
#else
  created = try(file.createDirectory(directory))
  if typeof(created) == "error" and not fs.isDir(directory) then return created end if
#endif
  return directory
end function
