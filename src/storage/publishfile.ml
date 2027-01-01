// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

package storage.publishfile

import std.bytes as b
import std.crypto as crypto
import std.io.file as file
import std.path as paths

#if TARGET_OS == "linux"
// Rename a staged Linux file relative to directory descriptors.
// @param sourceDir Directory descriptor for resolving the source path.
// @param source Existing staging path.
// @param destinationDir Directory descriptor for resolving the destination path.
// @param destination Final pathname for the published file.
// @param flags Linux rename flags controlling replacement.
// @returns Zero on success or a negative error.
extern function _renameAt2(sourceDir as i32, source as cstr, destinationDir as i32, destination as cstr, flags as u32) from "libc.so.6" symbol "renameat2" returns i32
// Publish a Linux file under an additional name without replacing an existing path.
// @param source Existing staging path.
// @param destination Final pathname for the published file.
// @returns Zero on success or a negative error.
extern function _linkFile(source as cstr, destination as cstr) from "libc.so.6" symbol "link" returns i32
// Set Linux file permissions through an already open descriptor.
// @param fd Open file or directory descriptor.
// @param mode File permission bits to apply.
// @returns Zero on success or a negative error.
extern function _fchmod(fd as i32, mode as u32) from "libc.so.6" symbol "fchmod" returns i32
// Read the Linux user ID for file ownership checks.
// @returns The numeric user ID.
extern function _userId() from "libc.so.6" symbol "geteuid" returns u32
// Directory descriptor sentinel for paths relative to the working directory.
const AT_FDCWD = -100
// Rename flag that requires the destination to be absent.
const RENAME_NOREPLACE = 1
// Byte offset of the mode field in the Linux x64 stat buffer.
const STAT_MODE = 24
// Byte offset of the owner ID in the Linux x64 stat buffer.
const STAT_UID = 28
// Byte offset of the link count in the Linux x64 stat buffer.
const STAT_LINKS = 16
#elif TARGET_OS == "minux"
// Create a MinUX hard link for exclusive publication of a staged file.
// @param source Existing staging path.
// @param destination Final pathname for the published file.
// @returns Zero on success or a negative error.
extern function _linkFile(source as cstr, destination as cstr) from "libc.so.1" symbol "link" returns i32
// Update MinUX permissions on a file already opened for inspection.
// @param fd Open file or directory descriptor.
// @param mode File permission bits to apply.
// @returns Zero on success or a negative error.
extern function _fchmod(fd as i32, mode as u32) from "libc.so.1" symbol "fchmod" returns i32
// Read the MinUX user ID for file ownership checks.
// @returns The numeric user ID.
extern function _userId() from "libc.so.1" symbol "geteuid" returns u32
// MinUX sdk/include/sys/stat.h
const STAT_MODE = 8
// Byte offset of the owner ID in the MinUX stat buffer.
const STAT_UID = 16
// Byte offset of the link count in the MinUX stat buffer.
const STAT_LINKS = 80
#endif
#if TARGET_OS == "linux" or TARGET_OS == "minux"
// Open flags for nonblocking inspection without following the final symlink.
const NOFOLLOW_NONBLOCK = 0x20000 | 0x800

// Never follow a symlink or change ownership. Only narrow modes of application-owned data.
// @param fd Open file or directory descriptor.
// @param directory True to require a directory, false to require a regular file.
// @param restrictAccess Whether to reduce permissions after checking ownership.
function _ownerMode(fd, directory, restrictAccess)
  info = bytes(256)
  if file._fstat(fd, info) != 0 then return file._nativeFailure("inspect permissions") end if
  kind = 0x8000
  if directory then kind = 0x4000 end if
  mode = b.readU32LE(info, STAT_MODE)
  if (mode & 0xF000) != kind or b.readU32LE(info, STAT_UID) != _userId() then
    return error(4571, "Expected a user-owned file or directory")
  end if
  if not directory and restrictAccess and b.readU64LE(info, STAT_LINKS) != 1 then
    return error(4571, "Cannot change permissions on a shared file")
  end if
  allowed = mode & 0x1C0
  if restrictAccess and not directory then allowed = allowed & 0x180 end if
  if restrictAccess and (mode & 0x1FF) != allowed then
    if _fchmod(fd, allowed) != 0 then return file._nativeFailure("restrict permissions") end if
  end if
  return allowed
end function

// Check ownership and file type before reading or restricting permission bits.
// @param path Local filesystem entry to inspect.
// @param directory True to require a directory, false to require a regular file.
// @param restrictAccess Whether to reduce permissions after checking ownership.
function ownerMode(path, directory, restrictAccess)
  fd = file._open(path, file.O_RDONLY | NOFOLLOW_NONBLOCK | file.O_CLOEXEC, 0)
  if fd < 0 then return file._nativeFailure("open owned path") end if
  result = try(_ownerMode(fd, directory, restrictAccess))
  file._close(fd)
  return result
end function
#else
// Convert a Windows security descriptor string into native storage.
// @param value Windows security descriptor in string form.
// @param revision Security descriptor revision number.
// @param output Address receiving the allocated native descriptor.
// @param size Optional output for the descriptor size in bytes.
// @returns True when Windows allocated the security descriptor.
extern function _descriptor(value as wstr, revision as u32, output as bytes, size as ptr) from "advapi32.dll" symbol "ConvertStringSecurityDescriptorToSecurityDescriptorW" returns bool
// Free storage returned by the Windows security descriptor converter.
// @param data Native allocation returned by the Windows API.
// @returns Zero on success or the original handle on failure.
extern function _localFree(data as ptr) from "kernel32.dll" symbol "LocalFree" returns ptr
// Replace a Windows file with a staged copy using ReplaceFileW.
// @param destination Final pathname for the published file.
// @param staged Completed temporary file ready for publication.
// @param backup Optional backup path for the replaced Windows file.
// @param flags Windows replacement flags.
// @param exclude Reserved exclusion argument passed as null.
// @param reserved Reserved argument passed as zero.
// @returns True when the replacement completed.
extern function _replaceFile(destination as wstr, staged as wstr, backup as ptr, flags as u32, exclude as ptr, reserved as ptr) from "kernel32.dll" symbol "ReplaceFileW" returns bool
#endif

// Install a staged file from the same directory as the target. A no-replace
// commit must refuse files that appear after the caller inspected the path.
// @param staged Completed temporary file ready for publication.
// @param destination Final pathname for the published file.
// @param replace Whether an existing destination may be replaced.
function install(staged, destination, replace)
#if TARGET_OS == "linux"
  if replace == false then
    if _renameAt2(AT_FDCWD, staged, AT_FDCWD, destination, RENAME_NOREPLACE) != 0 then
      code = file._nativeErrorCode()
      // Some mounts (notably WSL 9p) lack RENAME_NOREPLACE. link(2)
      // is also atomic and must fail if the destination already exists.
      if code != 22 and code != 38 and code != 95 then return file._nativeFailure("install without replacement") end if
      if _linkFile(staged, destination) != 0 then
        code = file._nativeErrorCode()
        if code == 17 then return error(4572, "Destination already exists") end if
        return error(4573, "Cannot safely create the file on this filesystem. Choose another directory (error " + code + ").")
      end if
      file.deletePath(staged)
    end if
    return true
  end if
  return file.atomicMove(staged, destination, true)
#elif TARGET_OS == "minux"
  if replace then return file.atomicMove(staged, destination, true) end if
  if _linkFile(staged, destination) != 0 then return file._nativeFailure("install without replacement") end if
  file.deletePath(staged)
  return true
#else
  if replace and file.fileExists(destination) then
    // Do not ignore DACL merge errors when replacing an existing target.
    if not _replaceFile(destination, staged, void, 0, void, void) then return file._nativeFailure("replace file") end if
    return true
  end if
  return file.atomicMove(staged, destination, false)
#endif
end function

// Create a new private file without opening an existing destination for writing.
// @param path Path for a new private staging file.
// @param permissions Requested owner permission bits on Unix targets.
function createPrivate(path, permissions = 0x180)
#if TARGET_OS == "linux" or TARGET_OS == "minux"
  // Set owner-only permissions at creation, before writing any key material.
  handle = file._open(path, file.O_WRONLY | file.O_CREAT | file.O_EXCL | file.O_CLOEXEC, permissions & 0x1C0)
  if handle < 0 then return file._nativeFailure("create private file") end if
  return file.FileHandle(path, handle, false, true, false, false, 0)
#else
  // The staged file must already be private while it is being written,
  // even when a shared destination directory has inheritable permissions.
  result = bytes(8)
  if not _descriptor("D:P(A;;FA;;;OW)", 1, result, void) then return file._nativeFailure("create private descriptor") end if
  descriptor = b.readU64LE(result, 0)
  defer _localFree(descriptor)
  security = bytes(24)
  b.writeU32LE(security, 0, 24)
  b.writeU64LE(security, 8, descriptor)
  native = file.CreateFileW(path, file.GENERIC_WRITE, 0, nativeBytesPtr(security), file.CREATE_NEW, file.FILE_ATTRIBUTE_NORMAL, 0)
  if native == -1 then return file._nativeFailure("create private file") end if
  return file.FileHandle(path, native, false, true, false, false, 0)
#endif
end function

// Write the complete content buffer to the staging handle.
// @param handle Open local file handle for writing.
// @param contents Bytes to store in the private file.
function _write(handle, contents)
  file.writeAt(handle, 0, contents, 0, len(contents))
  return file.flush(handle)
end function

// Stage private data beside the target so publication can use one rename.
// @param destination Final pathname for the published file.
// @param contents Bytes to store in the private file.
// @param replace Whether an existing destination may be replaced.
function savePrivate(destination, contents, replace)
  if typeof(destination) != "string" or len(destination) == 0 then
    return error(4570, "Destination path required")
  end if
  directory = paths.directoryName(destination)
  name = ".msssh-" + b.toHex(crypto.secureRandom(12)) + ".part"
  staged = file.joinPath(directory, name)
  handle = createPrivate(staged)
  written = try(_write(handle, contents))
  closed = try(file.close(handle))
  result = written
  if typeof(result) != "error" then result = closed end if
  if typeof(result) != "error" then result = try(install(staged, destination, replace)) end if
  if typeof(result) == "error" then try(file.deletePath(staged)) end if
  return result
end function
