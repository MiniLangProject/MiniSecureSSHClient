// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// Usage: test_sftp.exe <port> <fixture directory> <local temporary path prefix>
import ssh.auth as auth
import ssh.wire as wire
import ssh.sftp as sftp
import ssh.transport as transport
import std.fs as fs

function expect(condition, label)
  if not condition then return error(1, label) end if
  print "[OK]   " + label
end function

function _packet(id, code)
  return wire.string(wire.byte(sftp.STATUS) + wire.u32(id) + wire.u32(code))
end function

function checkWindow()
  pending = _packet(0, 7) + _packet(0xFFFFFFFF, 3)
  fake = sftp.Client(void, pending, 0, 1, false)
  replies = sftp._collect(fake, 0xFFFFFFFF, 2)
  expect(sftp._status(replies[0]) == 3 and sftp._status(replies[1]) == 7, "out-of-order replies map across request ID wrap")
  fake = sftp.Client(void, _packet(7, 0) + _packet(7, 0), 0, 9, false)
  expect(typeof(try(sftp._collect(fake, 7, 2))) == "error", "duplicate transfer IDs rejected")
end function

function run(client, directory, local)
  checkWindow()
  root = sftp.realPath(client, directory)
  input = local + "-upload.bin"
  downloaded = local + "-download.bin"
  remote = sftp.childPath(root, "fixture.bin")
  pattern = bytes(610001, 0xC5)
  for n = 0 to 17
    pattern[32768 * n] = n
  end for
  pattern[0] = 0
  pattern[len(pattern) - 1] = 0x3B
  fs.writeAllBytes(input, pattern)

  canceled = sftp.newTransfer()
  sftp.cancel(canceled)
  aborted = sftp.childPath(root, "canceled.bin")
  expect(typeof(try(sftp.prepareUpload(client, aborted, canceled))) == "error", "aborted preparation never advances")
  expect(typeof(try(sftp.upload(client, input, aborted, false, canceled))) == "error", "cancel before upload aborts")
  expect(sftp.stat(client, aborted) is void, "canceled upload leaves no destination")

  expect(sftp.upload(client, input, remote, false, sftp.newTransfer()), "upload streams multiple chunks")
  expect(typeof(try(sftp.upload(client, input, remote, false, sftp.newTransfer()))) == "error", "existing remote destination needs overwrite consent")
  expect(sftp.stat(client, remote).permissions == 0x180, "uploaded file is owner-only")
  entries = sftp.list(client, root, sftp.newTransfer())
  expect(len(entries) == 1 and entries[0].name == "fixture.bin", "directory contains only the completed transfer")
  expect(sftp.download(client, remote, downloaded, false, sftp.newTransfer()), "download streams multiple chunks")
  expect(fs.readAllBytes(downloaded) == pattern, "binary data round-trips exactly")
  expect(typeof(try(sftp.download(client, remote, downloaded, false, sftp.newTransfer()))) == "error", "existing local destination needs overwrite consent")
  expect(fs.readAllBytes(downloaded) == pattern, "refused replacement retains the original download")

  fs.writeAllBytes(input, bytes("replacement"))
  expect(sftp.upload(client, input, remote, true, sftp.newTransfer()), "authorized server replacement is atomic")
  expect(sftp.stat(client, remote).permissions == 0x180, "replacement does not broaden permissions")
  expect(sftp.download(client, remote, downloaded, true, sftp.newTransfer()), "authorized local replacement succeeds")
  expect(fs.readAllBytes(downloaded) == bytes("replacement"), "both replacements contain the intended bytes")
  return true
end function

function main(args)
  if len(args) != 3 then return error(1, "usage: test_sftp.exe <port> <remote fixture directory> <local prefix>") end if
  t = transport.connect("127.0.0.1", toNumber(args[0]))
  login = auth.password(t, "tester", bytes("testpass"))
  expect(login.success, "disposable loopback SSH login")
  client = sftp.open(t)
  result = try(run(client, args[1], args[2]))
  sftp.close(client)
  if typeof(result) == "error" then return result end if
  print "sftp: all checks passed"
  return 0
end function
