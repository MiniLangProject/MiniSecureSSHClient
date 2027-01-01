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

// Maximum wait for a local agent I/O operation in milliseconds.
const IO_TIMEOUT = 15000

// Report an error from the platform's agent transport.
// @param message Diagnostic describing the failure.
function _error(message)
  return error(4520, "ssh.agent: " + message)
end function

#if TARGET_OS == "windows"
// Open a local named pipe for overlapped agent I/O.
// @param path Local Windows agent pipe name.
// @param access Desired access mask for the pipe.
// @param share Sharing flags passed to CreateFileW.
// @param security Optional security attributes for the native handle.
// @param mode Creation disposition for opening the existing pipe.
// @param flags File attributes and overlapped operation flags.
// @param template Optional template handle.
// @returns A pipe handle or the invalid handle value on failure.
extern function _pipeOpen(path as wstr, access as u32, share as u32, security as ptr, mode as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
// Wait for a busy Windows agent pipe to become available.
// @param path Local Windows agent pipe name.
// @param milliseconds Maximum time to wait for an available pipe instance.
// @returns True when a pipe instance can be opened.
extern function _waitPipe(path as wstr, milliseconds as u32) from "kernel32.dll" symbol "WaitNamedPipeW" returns bool
// Create the completion event for an overlapped pipe transfer.
// @param security Optional security attributes for the native handle.
// @param manualReset Whether the caller must explicitly reset the event.
// @param signaled Initial event state.
// @param name Optional event name.
// @returns An event handle or zero on failure.
extern function _createEvent(security as ptr, manualReset as bool, signaled as bool, name as ptr) from "kernel32.dll" symbol "CreateEventW" returns ptr
// Release a Windows event or pipe handle.
// @param handle Native event or pipe handle to release.
// @returns True when the handle was closed.
extern function _closeHandle(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool
// Read the calling thread's last Windows error.
// @returns The numeric Win32 error code.
extern function _lastError() from "kernel32.dll" symbol "GetLastError" returns u32
// Start an overlapped read from the agent pipe.
// @param handle Open Windows agent pipe.
// @param buffer Destination for bytes read from the agent.
// @param length Number of bytes requested for this operation.
// @param count Storage receiving the number of bytes transferred.
// @param overlapped Native state for this asynchronous I/O operation.
// @returns True for immediate completion, otherwise inspect the last error.
extern function _read(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "ReadFile" returns bool
// Start an overlapped write to the agent pipe.
// @param handle Open Windows agent pipe.
// @param buffer Source of bytes to send to the agent.
// @param length Number of bytes requested for this operation.
// @param count Storage receiving the number of bytes transferred.
// @param overlapped Native state for this asynchronous I/O operation.
// @returns True for immediate completion, otherwise inspect the last error.
extern function _write(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "WriteFile" returns bool
// Wait for the completion event of an agent transfer.
// @param handle Completion event to wait on.
// @param milliseconds Maximum wait for the pending transfer.
// @returns The Windows wait status, including timeout or failure.
extern function _wait(handle as ptr, milliseconds as u32) from "kernel32.dll" symbol "WaitForSingleObject" returns u32
// Request cancellation of the specified pending pipe operation.
// @param handle Pipe on which the operation was started.
// @param overlapped Native state for this asynchronous I/O operation.
// @returns True if Windows accepted the cancellation request.
extern function _cancel(handle as ptr, overlapped as bytes) from "kernel32.dll" symbol "CancelIoEx" returns bool
// Retrieve the result of an overlapped agent operation.
// @param handle Pipe on which the operation was started.
// @param overlapped Native state for this asynchronous I/O operation.
// @param count Storage receiving the number of bytes transferred.
// @param wait Whether to wait for completion before returning.
// @returns True when the transfer completed successfully.
extern function _result(handle as ptr, overlapped as bytes, count as bytes, wait as bool) from "kernel32.dll" symbol "GetOverlappedResult" returns bool

// Local Windows named pipe namespace accepted for the agent.
const PIPE_PREFIX = "\\\\.\\pipe\\"
// Default OpenSSH agent endpoint when SSH_AUTH_SOCK is unset.
const OPENSSH_PIPE = PIPE_PREFIX + "openssh-ssh-agent"
// Combined read and write access mask for the named pipe.
const PIPE_ACCESS = 0xC0000000
// FILE_FLAG_OVERLAPPED | SECURITY_SQOS_PRESENT | SECURITY_IDENTIFICATION.
const PIPE_FLAGS = 0x40110000
// Windows error indicating that every pipe instance is busy.
const ERROR_PIPE_BUSY = 231
// Windows status indicating that overlapped I/O is still pending.
const ERROR_IO_PENDING = 997

// Open the configured local Windows pipe, retrying a busy instance once.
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

// Transfer a byte range through the Windows agent pipe with a bounded wait.
// @param handle Windows agent pipe handle.
// @param data Agent message buffer containing the selected byte range.
// @param offset Zero-based offset of the first byte to transfer.
// @param length Length of the requested byte range.
// @param writing True to send bytes, false to receive them.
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

// Release the open Windows agent pipe.
// @param handle Windows agent pipe handle.
function close(handle)
  _closeHandle(handle)
  return 0
end function

#elif TARGET_OS == "linux"
// Allocate a Linux socket for local agent communication.
// @param domain Socket address family for local IPC.
// @param kind Socket type requested from the Linux runtime.
// @param protocol Protocol number, zero for the default.
// @returns A socket descriptor or a negative error.
extern function _unixSocket(domain as i32, kind as i32, protocol as i32) from "libc.so.6" symbol "socket" returns i32
// Connect a Linux socket to the agent's Unix address.
// @param handle Unix domain socket connected or being connected to the agent.
// @param address Encoded Unix socket address including the local path.
// @param size Length of the socket address in bytes.
// @returns Zero on success or a negative error.
extern function _unixConnect(handle as i32, address as bytes, size as i32) from "libc.so.6" symbol "connect" returns i32
// Receive agent reply bytes from a connected Unix socket.
// @param handle Unix domain socket connected or being connected to the agent.
// @param data Address of writable space in the receive buffer.
// @param size Byte count for this socket operation.
// @param flags Native socket transfer flags.
// @returns Bytes received, zero on peer closure or a negative error.
extern function _unixRecv(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "recv" returns i64
// Send agent request bytes on a connected Unix socket.
// @param handle Unix domain socket connected or being connected to the agent.
// @param data Address of the first message byte to send.
// @param size Byte count for this socket operation.
// @param flags Native socket transfer flags.
// @returns Bytes sent or a negative error.
extern function _unixSend(handle as i32, data as ptr, size as u64, flags as i32) from "libc.so.6" symbol "send" returns i64

// Connect the local socket and install receive and send deadlines.
// @param handle Unix domain socket connected or being connected to the agent.
// @param address Encoded Unix socket address including the local path.
// @param length Encoded address length in bytes.
function _connectUnix(handle, address, length)
  net.setNonBlocking(handle, true)
  if _unixConnect(handle, address, length) != 0 then return _error("cannot connect to SSH_AUTH_SOCK") end if
  net.setNonBlocking(handle, false)
  net.setReceiveTimeout(handle, IO_TIMEOUT)
  net.setSendTimeout(handle, IO_TIMEOUT)
  return true
end function

// Validate the absolute SSH_AUTH_SOCK path and open a Unix socket.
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

// Read or write part of the agent buffer through a Unix socket.
// @param handle Unix domain socket connected or being connected to the agent.
// @param data Agent message buffer containing the selected byte range.
// @param offset Zero-based offset of the first byte to transfer.
// @param length Length of the requested byte range.
// @param writing True to send bytes, false to receive them.
function transfer(handle, data, offset, length, writing)
  buffer = nativeBytesPtr(data) + offset
  if writing then return _unixSend(handle, buffer, length, 0x4000) end if // MSG_NOSIGNAL
  return _unixRecv(handle, buffer, length, 0)
end function

// Close the Linux agent socket descriptor.
// @param handle Unix domain socket connected or being connected to the agent.
function close(handle)
  return net.close(handle)
end function

#else
// Report that this target has no local SSH agent transport.
function open()
  return _error("no local agent transport for this target")
end function

// Reject agent transfers on platforms without a transport backend.
// @param handle Agent handle supplied to the platform-independent interface.
// @param data Agent message buffer containing the selected byte range.
// @param offset Zero-based offset of the first byte to transfer.
// @param length Length of the requested byte range.
// @param writing True to send bytes, false to receive them.
function transfer(handle, data, offset, length, writing)
  return _error("no local agent transport for this target")
end function

// Finish cleanup when no native agent handle exists.
// @param handle Agent handle supplied to the platform-independent interface.
function close(handle)
  return 0
end function
#endif
