// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

package storage.publishfile

import std.bytes as b
import std.crypto as crypto
import std.io.file as file
import std.path as paths

#if TARGET_OS == "linux"
extern function _renameAt2(sourceDir as i32, source as cstr, destinationDir as i32, destination as cstr, flags as u32) from "libc.so.6" symbol "renameat2" returns i32
const AT_FDCWD = -100
const RENAME_NOREPLACE = 1
#endif

// Install a staged file from the same directory as the target. A no-replace
// commit must refuse files that appear after the caller inspected the path.
function install(staged, destination, replace)
#if TARGET_OS == "linux"
  if replace == false then
    if _renameAt2(AT_FDCWD, staged, AT_FDCWD, destination, RENAME_NOREPLACE) != 0 then
      return file._nativeFailure("install without replacement")
    end if
    return true
  end if
#endif
  return file.atomicMove(staged, destination, replace)
end function

function _createPrivate(path)
#if TARGET_OS == "linux"
  // Set owner-only permissions at creation, before writing any key material.
  handle = file._open(path, file.O_WRONLY | file.O_CREAT | file.O_EXCL | file.O_CLOEXEC, 0x180)
  if handle < 0 then return file._nativeFailure("create private file") end if
  return file.FileHandle(path, handle, false, true, false, false, 0)
#else
  return file.createNew(path)
#endif
end function

function _write(handle, contents)
  file.writeAt(handle, 0, contents, 0, len(contents))
  return file.flush(handle)
end function

// Stage private data beside the target so publication can use one rename.
function savePrivate(destination, contents, replace)
  if typeof(destination) != "string" or len(destination) == 0 then
    return error(4570, "Destination path required")
  end if
  directory = paths.directoryName(destination)
  name = ".msssh-" + b.toHex(crypto.secureRandom(12)) + ".part"
  staged = file.joinPath(directory, name)
  handle = _createPrivate(staged)
  written = try(_write(handle, contents))
  closed = try(file.close(handle))
  result = written
  if typeof(result) != "error" then result = closed end if
  if typeof(result) != "error" then result = try(install(staged, destination, replace)) end if
  if typeof(result) == "error" then try(file.deletePath(staged)) end if
  return result
end function
