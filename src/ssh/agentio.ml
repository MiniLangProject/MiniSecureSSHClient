// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package ssh.agentio

import std.bytes as b
#if TARGET_OS == "windows"
import std.string as str
#elif TARGET_OS == "linux"
import std.net as net
#endif
import std.process as proc

const IO_TIMEOUT = 15000

function _error(message)
  return error(4520, "ssh.agent: " + message)
end function

#if TARGET_OS == "windows"
extern function _pipeOpen(path as wstr, access as u32, share as u32, security as ptr, mode as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
extern function _waitPipe(path as wstr, milliseconds as u32) from "kernel32.dll" symbol "WaitNamedPipeW" returns bool
extern function _createEvent(security as ptr, manualReset as bool, signaled as bool, name as ptr) from "kernel32.dll" symbol "CreateEventW" returns ptr
extern function _closeHandle(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool
extern function _lastError() from "kernel32.dll" symbol "GetLastError" returns u32
extern function _read(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "ReadFile" returns bool
extern function _write(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "WriteFile" returns bool
extern function _wait(handle as ptr, milliseconds as u32) from "kernel32.dll" symbol "WaitForSingleObject" returns u32
extern function _cancel(handle as ptr, overlapped as bytes) from "kernel32.dll" symbol "CancelIoEx" returns bool
extern function _result(handle as ptr, overlapped as bytes, count as bytes, wait as bool) from "kernel32.dll" symbol "GetOverlappedResult" returns bool

const PIPE_PREFIX = "\\\\.\\pipe\\"
const OPENSSH_PIPE = PIPE_PREFIX + "openssh-ssh-agent"
const PIPE_ACCESS = 0xC0000000
// FILE_FLAG_OVERLAPPED | SECURITY_SQOS_PRESENT | SECURITY_IDENTIFICATION.
const PIPE_FLAGS = 0x40110000
const ERROR_PIPE_BUSY = 231
const ERROR_IO_PENDING = 997

function open()
  path = proc.environment("SSH_AUTH_SOCK")
  if typeof(path) != "string" or path == "" then path = OPENSSH_PIPE end if
  if not str.startsWith(path, PIPE_PREFIX) then return _error("SSH_AUTH_SOCK must name a local Windows pipe") end if
  handle = _pipeOpen(path, PIPE_ACCESS, 0, void, 3, PIPE_FLAGS, void)
  if handle == -1 and _lastError() == ERROR_PIPE_BUSY and _waitPipe(path, 1000) then
    handle = _pipeOpen(path, PIPE_ACCESS, 0, void, 3, PIPE_FLAGS, void)
  end if
  if handle == -1 or handle == 0 then return _error("local agent pipe unavailable") end if
  return handle
end function

function transfer(handle, data, offset, length, writing)
  event = _createEvent(void, true, false, void)
  if event == 0 then return _error("cannot create agent I/O event") end if
  overlapped = bytes(32)
  b.writeU64LE(overlapped, 24, event)
  buffer = nativeBytesPtr(data) + offset
  started = false
  if writing then
    started = _write(handle, buffer, length, void, overlapped)
  else
    started = _read(handle, buffer, length, void, overlapped)
  end if
  if not started then
    code = _lastError()
    if code != ERROR_IO_PENDING then
      _closeHandle(event)
      return _error("agent I/O could not start (Windows error " + code + ")")
    end if
  end if
  count = bytes(4)
  if not started and _wait(event, IO_TIMEOUT) != 0 then
    // Keep the managed buffer rooted until the canceled operation completes.
    _cancel(handle, overlapped)
    _result(handle, overlapped, count, true)
    _closeHandle(event)
    return _error("agent I/O timed out")
  end if
  ok = _result(handle, overlapped, count, false)
  _closeHandle(event)
  if not ok then return _error("agent I/O failed") end if
  return b.readU32LE(count, 0)
end function

function close(handle)
  _closeHandle(handle)
  return 0
end function

#elif TARGET_OS == "linux"
extern function _unixSocket(domain as i32, kind as i32, protocol as i32) from "libc.so.6" symbol "socket" returns i32
extern function _unixConnect(handle as i32, address as bytes, size as i32) from "libc.so.6" symbol "connect" returns i32
extern function _unixRecv(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "recv" returns i64
extern function _unixSend(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "send" returns i64

function _connectUnix(handle, address, length)
  net.setNonBlocking(handle, true)
  if _unixConnect(handle, address, length) != 0 then return _error("cannot connect to SSH_AUTH_SOCK") end if
  net.setNonBlocking(handle, false)
  net.setReceiveTimeout(handle, IO_TIMEOUT)
  net.setSendTimeout(handle, IO_TIMEOUT)
  return true
end function

function open()
  path = proc.environment("SSH_AUTH_SOCK")
  if typeof(path) != "string" or len(path) == 0 then return _error("SSH_AUTH_SOCK is not set") end if
  raw = bytes(path)
  if len(raw) >= 108 or raw[0] != 47 then return _error("SSH_AUTH_SOCK must be an absolute Unix socket path") end if
  address = bytes(110)
  address[0] = 1 // AF_UNIX
  for i = 0 to len(raw) - 1
    if raw[i] == 0 then return _error("invalid Unix socket path") end if
    address[2 + i] = raw[i]
  end for
  handle = _unixSocket(1, 0x80001, 0) // SOCK_STREAM | SOCK_CLOEXEC
  if handle < 0 then return _error("cannot create a Unix socket") end if
  connected = try(_connectUnix(handle, address, len(raw) + 3))
  if typeof(connected) == "error" then
    net.close(handle)
    return connected
  end if
  return handle
end function

function transfer(handle, data, offset, length, writing)
  buffer = nativeBytesPtr(data) + offset
  if writing then return _unixSend(handle, buffer, length, 0x4000) end if // MSG_NOSIGNAL
  return _unixRecv(handle, buffer, length, 0)
end function

function close(handle)
  return net.close(handle)
end function

#else
function open()
  return _error("no local agent transport for this target")
end function

function transfer(handle, data, offset, length, writing)
  return _error("no local agent transport for this target")
end function

function close(handle)
  return 0
end function
#endif
