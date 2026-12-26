// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// SFTP v3 on a dedicated, authenticated SSH session channel. Each operation
// has one outstanding request. Transfer chunks and remote directory results
// are bounded, and file replacement is explicit.
package ssh.sftp

import std.array as arr
import std.bytes as b
import std.crypto as crypto
import std.io.file as file
import std.string as str
import std.threading as threading
import ssh.session as session
import ssh.transport as transport
import ssh.wire as wire
import storage.publishfile as publishfile

const INIT = 1
const VERSION = 2
const OPEN = 3
const CLOSE = 4
const READ = 5
const WRITE = 6
const LSTAT = 7
const OPENDIR = 11
const READDIR = 12
const REMOVE = 13
const REALPATH = 16
const RENAME = 18
const STATUS = 101
const HANDLE = 102
const DATA = 103
const NAME = 104
const ATTRS = 105
const EXTENDED = 200
const FX_EOF = 1
const FX_NO_SUCH_FILE = 2
const READ_ONLY = 1
const CREATE_NEW = 2 | 8 | 32
const CHUNK = 32768
const MAX_FRAME = 262144
const MAX_LIST = 5000
const TIMEOUT = 15000
const POSIX_RENAME = "posix-rename@openssh.com"

struct Client
  channel,
  pending,
  offset,
  nextId,
  posixRename
end struct

struct Reply
  kind,
  reader
end struct

struct Attributes
  size,
  kind
end struct

struct Entry
  name,
  size,
  kind
end struct

struct Transfer
  lock,
  canceled,
  transferred,
  total
end struct

function _error(message)
  return error(4540, "SFTP: " + message)
end function

function newTransfer()
  return Transfer(threading.Lock.new(), false, 0, void)
end function

function cancel(transfer)
  synchronized(transfer.lock)
    transfer.canceled = true
  end synchronized
  return 0
end function

function progress(transfer)
  synchronized(transfer.lock)
    return [transfer.transferred, transfer.total]
  end synchronized
end function

function _increment(transfer, count, total)
  synchronized(transfer.lock)
    transfer.transferred = transfer.transferred + count
    transfer.total = total
  end synchronized
  return 0
end function

function _checkCancel(transfer)
  synchronized(transfer.lock)
    if transfer.canceled then return _error("transfer canceled") end if
  end synchronized
  return true
end function

function _readExact(client, size)
  result = bytes(size)
  copied = 0
  while copied < size
    if client.offset == len(client.pending) then
      event = session.read(client.channel)
      if event.kind == "stderr" then continue end if
      if event.kind != "data" then return _error("the SFTP channel closed") end if
      client.pending = event.data
      client.offset = 0
    end if
    available = len(client.pending) - client.offset
    count = size - copied
    if count > available then count = available end if
    for i = 0 to count - 1
      result[copied + i] = client.pending[client.offset + i]
    end for
    client.offset = client.offset + count
    copied = copied + count
  end while
  return result
end function

function _packet(client)
  size = b.readU32BE(_readExact(client, 4), 0)
  if size < 5 or size > MAX_FRAME then return _error("invalid packet length") end if
  return wire.reader(_readExact(client, size))
end function

function _send(client, payload)
  transport.setDeadline(client.channel.transport, TIMEOUT)
  return session.write(client.channel, wire.string(payload))
end function

function _request(client, kind, body)
  id = client.nextId
  client.nextId = (id + 1) & 0xFFFFFFFF
  _send(client, wire.byte(kind) + wire.u32(id) + body)
  response = _packet(client)
  kind = wire.readByte(response)
  if wire.readU32(response) != id then return _error("unexpected request identifier") end if
  return Reply(kind, response)
end function

function open(t)
  transport.setDeadline(t, TIMEOUT)
  channel = session.open(t)
  session.requestSubsystem(channel, "sftp")
  client = Client(channel, bytes(0), 0, 1, false)
  _send(client, wire.byte(INIT) + wire.u32(3))
  reply = _packet(client)
  if wire.readByte(reply) != VERSION or wire.readU32(reply) != 3 then return _error("server did not negotiate SFTP v3") end if
  while wire.remaining(reply) > 0
    name = wire.readText(reply)
    version = wire.readText(reply)
    if name == POSIX_RENAME and version == "1" then client.posixRename = true end if
  end while
  return client
end function

function close(client)
  if client is void then return 0 end if
  try(transport.setDeadline(client.channel.transport, 1000))
  try(session.close(client.channel))
  return transport.close(client.channel.transport)
end function

function _status(reply)
  if reply.kind != STATUS then return _error("unexpected response type " + reply.kind) end if
  return wire.readU32(reply.reader)
end function

function _requireOk(reply, operation)
  code = _status(reply)
  if code != 0 then return _error(operation + " failed (status " + code + ")") end if
  return true
end function

function _handle(reply, operation)
  if reply.kind != HANDLE then return _error(operation + " failed (status " + _status(reply) + ")") end if
  value = wire.readString(reply.reader)
  if len(value) == 0 or len(value) > 256 or wire.remaining(reply.reader) != 0 then return _error("invalid file handle") end if
  return value
end function

function _closeHandle(client, handle)
  return _requireOk(_request(client, CLOSE, wire.string(handle)), "close")
end function

function _attributes(reader)
  flags = wire.readU32(reader)
  if (flags & 0x7FFFFFF0) != 0 then return _error("unknown file attributes") end if
  size = void
  kind = "unknown"
  if (flags & 1) != 0 then size = wire.readU64(reader) end if
  if (flags & 2) != 0 then
    wire.readU32(reader)
    wire.readU32(reader)
  end if
  if (flags & 4) != 0 then
    mode = wire.readU32(reader) & 0xF000
    if mode == 0x4000 then
      kind = "directory"
    else if mode == 0x8000 then
      kind = "file"
    else if mode == 0xA000 then
      kind = "link"
    else if mode != 0 then
      kind = "special"
    end if
  end if
  if (flags & 8) != 0 then
    wire.readU32(reader)
    wire.readU32(reader)
  end if
  if (flags & 0x80000000) != 0 then
    count = wire.readU32(reader)
    if count > 64 then return _error("too many extended file attributes") end if
    for i = 1 to count
      wire.readString(reader)
      wire.readString(reader)
    end for
  end if
  return Attributes(size, kind)
end function

function _name(reader)
  name = wire.readText(reader)
  wire.readString(reader) // v3 long name is display data of unspecified format.
  attrs = _attributes(reader)
  return Entry(name, attrs.size, attrs.kind)
end function

function realPath(client, path)
  reply = _request(client, REALPATH, wire.text(path))
  if reply.kind != NAME then return _error("directory unavailable (status " + _status(reply) + ")") end if
  if wire.readU32(reply.reader) != 1 then return _error("invalid realpath response") end if
  entry = _name(reply.reader)
  if not str.startsWith(entry.name, "/") or wire.remaining(reply.reader) != 0 then return _error("invalid directory path") end if
  return entry.name
end function

function childPath(directory, name)
  if name == "" or name == "." or name == ".." or str.contains(name, "/") then return _error("invalid file name") end if
  for each byte in bytes(name)
    if byte == 0 then return _error("invalid file name") end if
  end for
  if str.endsWith(directory, "/") then return directory + name end if
  return directory + "/" + name
end function

function stat(client, path)
  reply = _request(client, LSTAT, wire.text(path))
  if reply.kind == STATUS then
    code = _status(reply)
    if code == FX_NO_SUCH_FILE then return void end if
    return _error("file status unavailable (status " + code + ")")
  end if
  if reply.kind != ATTRS then return _error("invalid stat response") end if
  return _attributes(reply.reader)
end function

function _readDir(client, handle, transfer)
  entries = []
  scanned = 0
  while true
    _checkCancel(transfer)
    reply = _request(client, READDIR, wire.string(handle))
    if reply.kind == STATUS then
      code = _status(reply)
      if code == FX_EOF then return entries end if
      return _error("directory listing failed (status " + code + ")")
    end if
    if reply.kind != NAME then return _error("invalid directory response") end if
    count = wire.readU32(reply.reader)
    scanned = scanned + count
    if count == 0 or scanned > MAX_LIST then return _error("directory listing exceeds the display limit") end if
    for i = 1 to count
      entry = _name(reply.reader)
      if entry.name != "." and entry.name != ".." then entries = arr.append(entries, entry) end if
    end for
    if wire.remaining(reply.reader) != 0 then return _error("invalid directory entries") end if
  end while
end function

function list(client, directory, transfer)
  handle = _handle(_request(client, OPENDIR, wire.text(directory)), "open directory")
  result = try(_readDir(client, handle, transfer))
  closed = try(_closeHandle(client, handle))
  if typeof(result) == "error" then return result end if
  if typeof(closed) == "error" then return closed end if
  return result
end function

function _openFile(client, path, mode)
  return _handle(_request(client, OPEN, wire.text(path) + wire.u32(mode) + wire.u32(0)), "open file")
end function

function _downloadBytes(client, handle, local, transfer, total)
  offset = 0
  _increment(transfer, 0, total)
  while true
    _checkCancel(transfer)
    reply = _request(client, READ, wire.string(handle) + wire.u64(offset) + wire.u32(CHUNK))
    if reply.kind == STATUS then
      code = _status(reply)
      if code == FX_EOF then
        if typeof(total) == "int" and offset != total then return _error("remote file size changed during transfer") end if
        return file.flush(local)
      end if
      return _error("read failed (status " + code + ")")
    end if
    if reply.kind != DATA then return _error("invalid file data response") end if
    data = wire.readString(reply.reader)
    if len(data) == 0 or len(data) > CHUNK or wire.remaining(reply.reader) != 0 then return _error("invalid file data length") end if
    if typeof(total) == "int" and offset + len(data) > total then return _error("remote file grew during transfer") end if
    file.writeAt(local, offset, data, 0, len(data))
    offset = offset + len(data)
    _increment(transfer, len(data), total)
  end while
end function

function _downloadOpened(client, remote, temporary, transfer, total)
  handle = _openFile(client, remote, READ_ONLY)
  local = try(file.createNew(temporary))
  if typeof(local) == "error" then
    try(_closeHandle(client, handle))
    return local
  end if
  copied = try(_downloadBytes(client, handle, local, transfer, total))
  localClosed = try(file.close(local))
  remoteClosed = try(_closeHandle(client, handle))
  if typeof(copied) == "error" or typeof(localClosed) == "error" or typeof(remoteClosed) == "error" then
    try(file.deletePath(temporary))
    if typeof(copied) == "error" then return copied end if
    if typeof(localClosed) == "error" then return localClosed end if
    return remoteClosed
  end if
  return true
end function

function download(client, remote, local, replace, transfer)
  info = stat(client, remote)
  if info is void or (info.kind != "file" and info.kind != "unknown") then return _error("select a regular remote file") end if
  temporary = local + ".msssh-" + b.toHex(crypto.secureRandom(8)) + ".part"
  _downloadOpened(client, remote, temporary, transfer, info.size)
  result = try(_installDownload(transfer, temporary, local, replace))
  if typeof(result) == "error" then try(file.deletePath(temporary)) end if
  return result
end function

function _installDownload(transfer, temporary, local, replace)
  _checkCancel(transfer)
  return publishfile.install(temporary, local, replace)
end function

function _uploadBytes(client, local, handle, transfer)
  total = file.size(local)
  _increment(transfer, 0, total)
  buffer = bytes(CHUNK)
  offset = 0
  while offset < total
    _checkCancel(transfer)
    count = total - offset
    if count > CHUNK then count = CHUNK end if
    file.readExactAt(local, offset, buffer, 0, count)
    body = wire.string(handle) + wire.u64(offset) + wire.string(slice(buffer, 0, count))
    _requireOk(_request(client, WRITE, body), "write")
    offset = offset + count
    _increment(transfer, count, total)
  end while
  return true
end function

function _rename(client, temporary, remote, replace, transfer)
  _checkCancel(transfer)
  paths = wire.text(temporary) + wire.text(remote)
  if replace then
    return _requireOk(_request(client, EXTENDED, wire.text(POSIX_RENAME) + paths), "replace")
  end if
  return _requireOk(_request(client, RENAME, paths), "rename")
end function

function _uploadOpened(client, local, temporary, remote, replace, transfer)
  handle = _openFile(client, temporary, CREATE_NEW)
  result = try(_uploadBytes(client, local, handle, transfer))
  closed = try(_closeHandle(client, handle))
  if result == true and closed == true then result = try(_rename(client, temporary, remote, replace, transfer)) end if
  if typeof(result) == "error" or typeof(closed) == "error" then
    try(_requireOk(_request(client, REMOVE, wire.text(temporary)), "remove temporary file"))
    if typeof(result) == "error" then return result end if
    return closed
  end if
  return true
end function

function upload(client, local, remote, replace, transfer)
  info = stat(client, remote)
  if info is not void then
    if not replace then return _error("remote file already exists") end if
    if info.kind != "file" then return _error("only a regular remote file can be replaced") end if
  end if
  if replace and not client.posixRename then return _error("server does not support atomic replacement") end if
  index = str.lastIndexOf(remote, "/")
  if index < 0 then return _error("absolute remote file path required") end if
  directory = str.substr(remote, 0, index + 1)
  temporary = childPath(directory, ".msssh-" + b.toHex(crypto.secureRandom(8)) + ".part")
  input = file.openRead(local)
  result = try(_uploadOpened(client, input, temporary, remote, replace, transfer))
  try(file.close(input))
  return result
end function
