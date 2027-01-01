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
// @returns Home directory reported by the MinUX desktop.
extern function _desktopHome() from "libminigui_minux.so" symbol "mgs_user_home" returns cstr

// Create a MinUX directory with the requested permission bits.
// @param path Directory path to create.
// @param mode Requested directory permissions before applying the process mask.
// @returns Zero on success or a negative error.
extern function _mkdir(path as cstr, mode as u32) from "libc.so.1" symbol "mkdir" returns i32
// Set the process file creation mask on MinUX.
// @param mask Permission bits to clear on newly created filesystem entries.
// @returns The previous permission mask.
extern function _umask(mask as u32) from "libc.so.1" symbol "umask" returns u32
#elif TARGET_OS == "linux"
// Create a directory using Linux filesystem permissions.
// @param path Directory path to create.
// @param mode Requested directory permissions before applying the process mask.
// @returns Zero on success or a negative error.
extern function _mkdir(path as cstr, mode as u32) from "libc.so.6" symbol "mkdir" returns i32
// Set the Linux process mask for newly created files.
// @param mask Permission bits to clear on newly created filesystem entries.
// @returns The previous file creation mask.
extern function _umask(mask as u32) from "libc.so.6" symbol "umask" returns u32
#endif

// Set before any workers start, including SQLite journal and log creation.
function privateDefaults()
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  _umask(0x3F)
#endif
  return true
end function

// Ensure the application's private directory exists and apply owner access where supported.
// @param directory Private application directory to prepare.
function privateDirectory(directory)
  ensureDirectory(directory)
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  publishfile.ownerMode(directory, true, true)
#endif
  return directory
end function

// Apply owner-only file permissions to an existing path on supported systems.
// @param path Existing application file to protect.
function protectExisting(path)
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  if fs.exists(path) then publishfile.ownerMode(path, false, true) end if
#endif
  return path
end function

// Do not change arbitrary parent directories or follow links. The private
// directory itself protects entries that cannot be tightened individually.
// @param directory Directory containing encrypted logs and pending replacements.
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

// Create a missing directory and report any failure to make it available.
// @param directory Directory to create along with missing parents.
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
