// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

import storage.publishfile as publishfile
import std.io.file as file
import std.fs as fs

#if TARGET_OS == "windows"
extern function _openLocked(path as wstr, access as u32, share as u32, security as ptr, mode as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
extern function _unlock(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool
#endif

function expect(value, label)
  if not value then return error(1, label) end if
  print "[OK] " + label
end function

function main(args)
  if len(args) != 1 then return error(1, "usage: test_publishfile <disposable directory>") end if
  directory = args[0]
  path = file.joinPath(directory, "export.key")
  original = bytes("original test data")
  replacement = bytes("updated test data")
  expect(publishfile.savePrivate(path, original, false), "new export is published")
  expect(fs.readAllBytes(path) == original, "published file contains the complete data")

  refused = try(publishfile.savePrivate(path, replacement, false))
  expect(typeof(refused) == "error", "existing destination is refused without consent")
  expect(fs.readAllBytes(path) == original, "refusal leaves the existing file intact")

#if TARGET_OS == "windows"
  // A read handle with no delete sharing blocks a rename over this file.
  handle = _openLocked(path, 0x80000000, 1, void, 3, 0x80, void)
  expect(handle != -1, "existing file opened with no delete sharing")
  failed = try(publishfile.savePrivate(path, replacement, true))
  _unlock(handle)
  expect(typeof(failed) == "error", "a failed replacement is reported")
  expect(fs.readAllBytes(path) == original, "a failed replacement preserves the existing file")
#endif

  expect(publishfile.savePrivate(path, replacement, true), "confirmed replacement is published")
  expect(fs.readAllBytes(path) == replacement, "replacement contains the complete data")
  expect(len(fs.listDir(directory)) == 1, "no temporary file remains after success or failure")
  return 0
end function
