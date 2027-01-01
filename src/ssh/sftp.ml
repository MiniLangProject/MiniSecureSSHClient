// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// SFTP v3 on a dedicated, authenticated SSH session channel.
// Outstanding transfer requests, chunks and remote directory results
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

// Client packet that begins SFTP version negotiation.
const INIT = 1
// Server packet carrying the protocol version and supported extensions.
const VERSION = 2
// Request to open a remote file with explicit access flags.
const OPEN = 3
// Request to release an open file or directory handle.
const CLOSE = 4
// Request to read a byte range at a remote file offset.
const READ = 5
// Request to write a block at a remote file offset.
const WRITE = 6
// Request for attributes of the named path without following its last symlink.
const LSTAT = 7
// Request to open a directory for enumeration.
const OPENDIR = 11
// Request for the next group of remote directory entries.
const READDIR = 12
// Request to unlink a remote file, including an abandoned upload.
const REMOVE = 13
// Request to resolve a path to its canonical remote spelling.
const REALPATH = 16
// Standard SFTP rename request used for new destinations.
const RENAME = 18
// Reply carrying a result code and optional error text.
const STATUS = 101
// Reply carrying an opaque file or directory handle.
const HANDLE = 102
// Reply containing bytes from a remote read.
const DATA = 103
// Reply containing one or more names and their attributes.
const NAME = 104
// Reply containing file attributes for a metadata request.
const ATTRS = 105
// Packet type for a named SFTP extension request.
const EXTENDED = 200
// Status marking the end of a read or directory enumeration.
const FX_EOF = 1
// Status indicating that the requested path does not exist.
const FX_NO_SUCH_FILE = 2
// File access flag used when opening a download source.
const READ_ONLY = 1
// Combined write, create and exclusive flags for a new staging file.
const CREATE_NEW = 2 | 8 | 32
// Maximum data bytes requested or sent in one transfer block.
const CHUNK = 32768
// Maximum number of requests in a transfer batch.
const WINDOW = 8
// Upper bound in bytes for an incoming SFTP packet.
const MAX_FRAME = 262144
// Maximum number of entries retained for a remote directory.
const MAX_LIST = 5000
// Transport deadline for SFTP operations in milliseconds.
const TIMEOUT = 15000
// OpenSSH extension name used for replacement by rename.
const POSIX_RENAME = "posix-rename@openssh.com"

// State of a negotiated SFTP subsystem on a single SSH channel.
struct Client
  // SSH session channel carrying the binary SFTP stream.
  channel,
  // Received channel bytes awaiting packet decoding.
  pending,
  // First unread byte in the pending input buffer.
  offset,
  // Request identifier to assign to the next outgoing operation.
  nextId,
  // Whether the server advertised the POSIX rename extension.
  posixRename
end struct

// Decoded response header with the payload still available for reading.
struct Reply
  // SFTP packet type identifying the reply format.
  kind,
  // Wire reader positioned after the response type and request ID.
  reader
end struct

// Subset of remote file metadata used when browsing or replacing files.
struct Attributes
  // File length in bytes, when supplied by the server.
  size,
  // File category inferred from the remote mode bits.
  kind,
  // Remote permission bits used for replacement checks.
  permissions,
  // Numeric owner ID from the attributes, when present.
  owner
end struct

// One remote directory row derived from an SFTP name record.
struct Entry
  // Filename returned by the server.
  name,
  // Reported byte length of the directory entry.
  size,
  // Category used to distinguish directories, files and other entries.
  kind
end struct

// Cancellation flag and progress counters shared with the transfer UI.
struct Transfer
  // Protects progress and cancellation across worker and UI threads.
  lock,
  // Whether the user has asked the operation to stop.
  canceled,
  // Number of payload bytes processed so far.
  transferred,
  // Expected payload size in bytes when known.
  total
end struct

// Build an error identifying the SFTP subsystem.
// @param message Diagnostic describing the failure.
function _error(message)
  return error(4540, "SFTP: " + message)
end function

// Allocate a fresh transfer with its own synchronization lock.
function newTransfer()
  return Transfer(threading.Lock.new(), false, 0, void)
end function

// Flag a transfer for cancellation at its next checkpoint.
// @param transfer Shared transfer counters and cancellation state.
function cancel(transfer)
  synchronized(transfer.lock)
    transfer.canceled = true
  end synchronized
  return 0
end function

// Snapshot the transferred and total byte counts under the transfer lock.
// @param transfer Shared transfer counters and cancellation state.
function progress(transfer)
  synchronized(transfer.lock)
    return [transfer.transferred, transfer.total]
  end synchronized
end function

// Advance progress by a byte count and refresh the expected size.
// @param transfer Shared transfer counters and cancellation state.
// @param count Bytes completed since the previous progress update.
// @param total Expected file length in bytes, or void if unknown.
function _increment(transfer, count, total)
  synchronized(transfer.lock)
    transfer.transferred = transfer.transferred + count
    transfer.total = total
  end synchronized
  return 0
end function

// Report a cancellation error when the user has requested a stop.
// @param transfer Shared transfer counters and cancellation state.
function _checkCancel(transfer)
  synchronized(transfer.lock)
    if transfer.canceled then return _error("transfer canceled") end if
  end synchronized
  return true
end function

// Return exactly the requested bytes while retaining any excess channel data.
// @param client SFTP client owning the channel and request sequence.
// @param size Exact byte count required by the packet decoder.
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
    copyBytes(result, copied, client.pending, client.offset, count)
    client.offset = client.offset + count
    copied = copied + count
  end while
  return result
end function

// Read and bound the length-prefixed payload of one SFTP packet.
// @param client SFTP client owning the channel and request sequence.
function _packet(client)
  size = b.readU32BE(_readExact(client, 4), 0)
  if size < 5 or size > MAX_FRAME then return _error("invalid packet length") end if
  return wire.reader(_readExact(client, size))
end function

// Write a framed SFTP payload to the subsystem channel.
// @param client SFTP client owning the channel and request sequence.
// @param payload Unframed SFTP packet bytes.
function _send(client, payload)
  transport.setDeadline(client.channel.transport, TIMEOUT)
  return session.write(client.channel, wire.string(payload))
end function

// Assign a request ID and send a single operation without waiting for its reply.
// @param client SFTP client owning the channel and request sequence.
// @param kind SFTP operation code for the request.
// @param body Encoded operation arguments after the request identifier.
function _issue(client, kind, body)
  id = client.nextId
  client.nextId = (id + 1) & 0xFFFFFFFF
  _send(client, wire.byte(kind) + wire.u32(id) + body)
  return id
end function

// Send one request and collect its corresponding response.
// @param client SFTP client owning the channel and request sequence.
// @param kind SFTP operation code for the request.
// @param body Encoded operation arguments after the request identifier.
function _request(client, kind, body)
  id = _issue(client, kind, body)
  response = _packet(client)
  kind = wire.readByte(response)
  if wire.readU32(response) != id then return _error("unexpected request identifier") end if
  return Reply(kind, response)
end function

// IDs are contiguous modulo 2^32 on this dedicated channel. Receive all
// replies before interpreting status or acting on cancel so CLOSE, cleanup
// and the next operation cannot consume a stale response.
// @param client SFTP client owning the channel and request sequence.
// @param first Identifier assigned to the first outstanding request.
// @param count Number of outstanding replies to collect.
function _collect(client, first, count)
  replies = array(count)
  for i = 1 to count
    packet = _packet(client)
    kind = wire.readByte(packet)
    slot = (wire.readU32(packet) - first) & 0xFFFFFFFF
    if slot >= count or replies[slot] is not void then return _error("unexpected transfer identifier") end if
    replies[slot] = Reply(kind, packet)
  end for
  return replies
end function

// Issue a bounded group of requests and collect the replies in request order.
// @param client SFTP client owning the channel and request sequence.
// @param kind SFTP operation code for the request.
// @param bodies Ordered list of encoded argument blocks, one per request.
// @param transfer Shared transfer counters and cancellation state.
function _batch(client, kind, bodies, transfer)
  if len(bodies) < 1 or len(bodies) > WINDOW then return _error("invalid request window") end if
  _checkCancel(transfer)
  first = client.nextId
  for each body in bodies
    _issue(client, kind, body)
  end for
  replies = _collect(client, first, len(bodies))
  _checkCancel(transfer)
  return replies
end function

// Start the SFTP subsystem and negotiate the protocol and extension list.
// @param t SSH transport for the connection.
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

// Close the SSH session channel used for file operations.
// @param client SFTP client owning the channel and request sequence.
function close(client)
  if client is void then return 0 end if
  try(transport.setDeadline(client.channel.transport, 1000))
  try(session.close(client.channel))
  return transport.close(client.channel.transport)
end function

// Extract a numeric result from a status response.
// @param reply SFTP response to validate and decode.
function _status(reply)
  if reply.kind != STATUS then return _error("unexpected response type " + reply.kind) end if
  return wire.readU32(reply.reader)
end function

// Require a success status and include the failed operation in any error.
// @param reply SFTP response to validate and decode.
// @param operation Operation name to include in a failure message.
function _requireOk(reply, operation)
  code = _status(reply)
  if code != 0 then return _error(operation + " failed (status " + code + ")") end if
  return true
end function

// Extract an opaque handle or report why the open request failed.
// @param reply SFTP response to validate and decode.
// @param operation Operation name to include in a failure message.
function _handle(reply, operation)
  if reply.kind != HANDLE then return _error(operation + " failed (status " + _status(reply) + ")") end if
  value = wire.readString(reply.reader)
  if len(value) == 0 or len(value) > 256 or wire.remaining(reply.reader) != 0 then return _error("invalid file handle") end if
  return value
end function

// Release a remote file or directory handle and check the response.
// @param client SFTP client owning the channel and request sequence.
// @param handle Remote file or directory handle to close.
function _closeHandle(client, handle)
  return _requireOk(_request(client, CLOSE, wire.string(handle)), "close")
end function

// Decode optional SFTP attributes and skip unneeded extension values.
// @param reader Wire reader positioned at the start of the SFTP record.
function _attributes(reader)
  flags = wire.readU32(reader)
  if (flags & 0x7FFFFFF0) != 0 then return _error("unknown file attributes") end if
  size = void
  kind = "unknown"
  permissions = void
  owner = void
  if (flags & 1) != 0 then size = wire.readU64(reader) end if
  if (flags & 2) != 0 then
    owner = wire.readU32(reader)
    wire.readU32(reader)
  end if
  if (flags & 4) != 0 then
    rawMode = wire.readU32(reader)
    permissions = rawMode & 0x1FF
    mode = rawMode & 0xF000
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
  return Attributes(size, kind, permissions, owner)
end function

// Read one directory entry, ignoring the server-specific long display name.
// @param reader Wire reader positioned at the start of the SFTP record.
function _name(reader)
  name = wire.readText(reader)
  wire.readString(reader) // v3 long name is display data of unspecified format.
  attrs = _attributes(reader)
  return Entry(name, attrs.size, attrs.kind)
end function

// Resolve a path through the remote server's REALPATH operation.
// @param client SFTP client owning the channel and request sequence.
// @param path Remote path to canonicalize.
function realPath(client, path)
  reply = _request(client, REALPATH, wire.text(path))
  if reply.kind != NAME then return _error("directory unavailable (status " + _status(reply) + ")") end if
  if wire.readU32(reply.reader) != 1 then return _error("invalid realpath response") end if
  entry = _name(reply.reader)
  if not str.startsWith(entry.name, "/") or wire.remaining(reply.reader) != 0 then return _error("invalid directory path") end if
  return entry.name
end function

// Join a remote directory and a single child name using SFTP separators.
// @param directory Remote directory path.
// @param name Single child filename.
function childPath(directory, name)
  if name == "" or name == "." or name == ".." or str.contains(name, "/") then return _error("invalid file name") end if
  for each byte in bytes(name)
    if byte == 0 then return _error("invalid file name") end if
  end for
  if str.endsWith(directory, "/") then return directory + name end if
  return directory + "/" + name
end function

// Inspect a remote path without following the last symlink, returning void if missing.
// @param client SFTP client owning the channel and request sequence.
// @param path Remote path whose attributes should be inspected.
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

// Read successive directory batches within the listing limit.
// @param client SFTP client owning the channel and request sequence.
// @param handle Open remote directory handle.
// @param transfer Shared transfer counters and cancellation state.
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

// Enumerate a remote directory and release its handle afterwards.
// @param client SFTP client owning the channel and request sequence.
// @param directory Remote directory path.
// @param transfer Shared transfer counters and cancellation state.
function list(client, directory, transfer)
  handle = _handle(_request(client, OPENDIR, wire.text(directory)), "open directory")
  result = try(_readDir(client, handle, transfer))
  closed = try(_closeHandle(client, handle))
  if typeof(result) == "error" then return result end if
  if typeof(closed) == "error" then return closed end if
  return result
end function

// Request a remote file handle with explicit creation and permission flags.
// @param client SFTP client owning the channel and request sequence.
// @param path Remote file to open or create.
// @param mode SFTP access and creation flags.
// @param permissions Permission bits requested for a new remote file.
function _openFile(client, path, mode, permissions = 0x180)
  attrs = wire.u32(0)
  if mode == CREATE_NEW then attrs = wire.u32(4) + wire.u32(permissions) end if
  return _handle(_request(client, OPEN, wire.text(path) + wire.u32(mode) + attrs), "open file")
end function

// Encode a file handle, starting offset and requested length for READ.
// @param handle Remote file handle opened for reading.
// @param offset Starting byte offset within the file.
// @param count Requested number of bytes for this read.
function _readBody(handle, offset, count)
  return wire.string(handle) + wire.u64(offset) + wire.u32(count)
end function

// Validate the size and type of a file read response before returning its bytes.
// @param reply SFTP response to validate and decode.
// @param count Requested number of bytes for this read.
function _readData(reply, count)
  if reply.kind == STATUS then
    code = _status(reply)
    if code == FX_EOF then return void end if
    return _error("read failed (status " + code + ")")
  end if
  if reply.kind != DATA then return _error("invalid file data response") end if
  data = wire.readString(reply.reader)
  if len(data) == 0 or len(data) > count or wire.remaining(reply.reader) != 0 then return _error("invalid file data length") end if
  return data
end function

// Stream a remote file to local storage and account for short reads.
// @param client SFTP client owning the channel and request sequence.
// @param handle Remote file handle opened for reading.
// @param local Open local staging file to receive downloaded bytes.
// @param transfer Shared transfer counters and cancellation state.
// @param total Expected file length in bytes, or void if unknown.
function _downloadBytes(client, handle, local, transfer, total)
  offset = 0
  _increment(transfer, 0, total)
  if typeof(total) == "int" then
    if total < 0 then return _error("invalid remote size") end if
    while offset < total
      bodies = []
      nextOffset = offset
      while nextOffset < total and len(bodies) < WINDOW
        count = total - nextOffset
        if count > CHUNK then count = CHUNK end if
        bodies = arr.append(bodies, _readBody(handle, nextOffset, count))
        nextOffset = nextOffset + count
      end while
      replies = _batch(client, READ, bodies, transfer)
      for each reply in replies
        remaining = total - offset
        if remaining > CHUNK then remaining = CHUNK end if
        // A short DATA response is legal. Fill the missing suffix before
        // consuming the following chunk at its original offset.
        while remaining > 0
          _checkCancel(transfer)
          data = _readData(reply, remaining)
          if data is void then return _error("remote file shrank during transfer") end if
          file.writeAt(local, offset, data, 0, len(data))
          offset = offset + len(data)
          remaining = remaining - len(data)
          _increment(transfer, len(data), total)
          if remaining > 0 then reply = _request(client, READ, _readBody(handle, offset, remaining)) end if
        end while
      end for
    end while
  end if
  // Probe for growth after a known length. Without a size, read up to EOF.
  while true
    _checkCancel(transfer)
    data = _readData(_request(client, READ, _readBody(handle, offset, CHUNK)), CHUNK)
    if data is void then return file.flush(local) end if
    if typeof(total) == "int" then return _error("remote file grew during transfer") end if
    file.writeAt(local, offset, data, 0, len(data))
    offset = offset + len(data)
    _increment(transfer, len(data), total)
  end while
end function

// Download into an exclusively created local staging file.
// @param client SFTP client owning the channel and request sequence.
// @param remote Remote source path.
// @param temporary Local staging path used until the download succeeds.
// @param transfer Shared transfer counters and cancellation state.
// @param total Expected file length in bytes, or void if unknown.
// @param permissions Local file mode selected for the completed download.
function _downloadOpened(client, remote, temporary, transfer, total, permissions)
  handle = _openFile(client, remote, READ_ONLY)
  local = try(publishfile.createPrivate(temporary, permissions))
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

// Stage the remote file locally before publishing it at the requested destination.
// @param client SFTP client owning the channel and request sequence.
// @param remote Remote source path.
// @param local Final local destination path.
// @param replace Whether replacing the local destination has been approved.
// @param transfer Shared transfer counters and cancellation state.
function download(client, remote, local, replace, transfer)
  info = stat(client, remote)
  if info is void or (info.kind != "file" and info.kind != "unknown") then return _error("select a regular remote file") end if
  temporary = local + ".msssh-" + b.toHex(crypto.secureRandom(8)) + ".part"
  permissions = 0x180
#if TARGET_OS == "linux"
  if replace and file.fileExists(local) then permissions = publishfile.ownerMode(local, false, false) end if
#endif
  _checkCancel(transfer)
  _downloadOpened(client, remote, temporary, transfer, info.size, permissions)
  result = try(_installDownload(transfer, temporary, local, replace, permissions))
  if typeof(result) == "error" then try(file.deletePath(temporary)) end if
  return result
end function

// Recheck cancellation and local permissions before installing a completed download.
// @param transfer Shared transfer counters and cancellation state.
// @param temporary Local staging path used until the download succeeds.
// @param local Final local destination path.
// @param replace Whether replacing the local destination has been approved.
// @param permissions Local file mode selected for the completed download.
function _installDownload(transfer, temporary, local, replace, permissions)
  _checkCancel(transfer)
#if TARGET_OS == "linux"
  if replace and file.fileExists(local) and publishfile.ownerMode(local, false, false) != permissions then
    return _error("local permissions changed during transfer")
  end if
#endif
  _checkCancel(transfer)
  return publishfile.install(temporary, local, replace)
end function

// Send local data in write batches and count acknowledged upload bytes.
// @param client SFTP client owning the channel and request sequence.
// @param local Open local file supplying the upload bytes.
// @param handle Remote staging file handle opened for writing.
// @param transfer Shared transfer counters and cancellation state.
function _uploadBytes(client, local, handle, transfer)
  total = file.size(local)
  _increment(transfer, 0, total)
  buffer = bytes(CHUNK)
  offset = 0
  while offset < total
    _checkCancel(transfer)
    bodies = []
    first = offset
    while offset < total and len(bodies) < WINDOW
      count = total - offset
      if count > CHUNK then count = CHUNK end if
      file.readExactAt(local, offset, buffer, 0, count)
      body = wire.string(handle) + wire.u64(offset) + wire.string(slice(buffer, 0, count))
      bodies = arr.append(bodies, body)
      offset = offset + count
    end while
    replies = _batch(client, WRITE, bodies, transfer)
    for each reply in replies
      _requireOk(reply, "write")
    end for
    _increment(transfer, offset - first, total)
  end while
  return true
end function

// Recheck the destination and choose the negotiated rename operation.
// @param client SFTP client owning the channel and request sequence.
// @param temporary Unique path of the remote staging file.
// @param remote Final remote destination path.
// @param original Destination attributes observed before upload, or void for a new file.
// @param transfer Shared transfer counters and cancellation state.
function _rename(client, temporary, remote, original, transfer)
  _checkCancel(transfer)
  paths = wire.text(temporary) + wire.text(remote)
  if original is not void then
    current = stat(client, remote)
    if current is void or current.kind != "file" or current.owner != original.owner or current.permissions != original.permissions then
      return _error("remote file or permissions changed during transfer")
    end if
    _checkCancel(transfer)
    return _requireOk(_request(client, EXTENDED, wire.text(POSIX_RENAME) + paths), "replace")
  end if
  return _requireOk(_request(client, RENAME, paths), "rename")
end function

// Write the upload and check its staging file before publication.
// @param client SFTP client owning the channel and request sequence.
// @param local Open local file supplying the upload bytes.
// @param temporary Unique path of the remote staging file.
// @param handle Remote staging file handle opened for writing.
// @param transfer Shared transfer counters and cancellation state.
// @param original Destination attributes observed before upload, or void for a new file.
// @param permissions Allowed mode bits for the remote staging file.
function _checkedUpload(client, local, temporary, handle, transfer, original, permissions)
  staged = stat(client, temporary)
  if staged is void or staged.kind != "file" or (staged.permissions & permissions) != staged.permissions then
    return _error("server did not enforce private file permissions")
  end if
  if original is not void and (original.owner is void or original.owner != staged.owner) then
    return _error("cannot safely preserve remote file ownership")
  end if
  return _uploadBytes(client, local, handle, transfer)
end function

// Create a remote staging file and publish it only after a successful transfer.
// @param client SFTP client owning the channel and request sequence.
// @param local Open local file supplying the upload bytes.
// @param temporary Unique path of the remote staging file.
// @param remote Final remote destination path.
// @param original Destination attributes observed before upload, or void for a new file.
// @param transfer Shared transfer counters and cancellation state.
function _uploadOpened(client, local, temporary, remote, original, transfer)
  permissions = 0x180
  if original is not void then permissions = original.permissions & 0x1C0 end if
  _checkCancel(transfer)
  handle = _openFile(client, temporary, CREATE_NEW, permissions)
  result = try(_checkedUpload(client, local, temporary, handle, transfer, original, permissions))
  closed = try(_closeHandle(client, handle))
  if result == true and closed == true then result = try(_rename(client, temporary, remote, original, transfer)) end if
  if typeof(result) == "error" or typeof(closed) == "error" then
    try(_requireOk(_request(client, REMOVE, wire.text(temporary)), "remove temporary file"))
    if typeof(result) == "error" then return result end if
    return closed
  end if
  return true
end function

// Inspect the upload destination between cancellation checks.
// @param client SFTP client owning the channel and request sequence.
// @param remote Final remote destination path.
// @param transfer Shared transfer counters and cancellation state.
function prepareUpload(client, remote, transfer)
  _checkCancel(transfer)
  info = stat(client, remote)
  _checkCancel(transfer)
  return info
end function

// Validate the replacement policy and upload through a temporary remote file.
// @param client SFTP client owning the channel and request sequence.
// @param local Path of the local source file.
// @param remote Final remote destination path.
// @param replace Whether the caller approved replacing an existing remote file.
// @param transfer Shared transfer counters and cancellation state.
function upload(client, local, remote, replace, transfer)
  info = prepareUpload(client, remote, transfer)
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
  result = try(_uploadOpened(client, input, temporary, remote, info, transfer))
  try(file.close(input))
  return result
end function
