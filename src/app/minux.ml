// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

package app.minux

import app.channel as channel
import ssh.auth as auth
import ssh.session as session
import ssh.sftp as sftp
import ssh.transport as transport
import std.bytes as b
import std.console as console
import std.crypto as crypto
import std.string as str

// Read or update the MinUX terminal settings through a device request.
// @param fd Local terminal file descriptor.
// @param request Terminal operation code.
// @param data Buffer containing the device settings to read or change.
// @returns The driver result, negative on failure.
extern function _ioctl(fd as i32, request as u64, data as bytes) from "libc.so.1" symbol "ioctl" returns i32
// Wait for activity on MinUX file descriptors.
// @param items Array of poll descriptors and their readiness flags.
// @param count Number of descriptors in the poll array.
// @param timeout Maximum poll wait in milliseconds.
// @returns The number of ready descriptors, zero on timeout or a negative error.
extern function _poll(items as bytes, count as u64, timeout as i32) from "libc.so.1" symbol "poll" returns i32
// Read a block of terminal input from a MinUX descriptor.
// @param fd Local terminal file descriptor.
// @param data Destination address for terminal input.
// @param count Maximum number of bytes to transfer.
// @returns Bytes read, zero at EOF or a negative error.
extern function _read(fd as i32, data as bytes, count as u64) from "libc.so.1" symbol "read" returns i64
// Write a block of terminal output to a MinUX descriptor.
// @param fd Local terminal file descriptor.
// @param data Address of the terminal output bytes.
// @param count Maximum number of bytes to transfer.
// @returns Bytes written or a negative error.
extern function _write(fd as i32, data as ptr, count as u64) from "libc.so.1" symbol "write" returns i64

// Query the local terminal size and fall back to a usable default.
function _dimensions()
  size = bytes(8)
  if _ioctl(0, 0x5413, size) == 0 then
    rows = b.readU16LE(size, 0)
    cols = b.readU16LE(size, 2)
    if rows > 0 and cols > 0 then return [cols, rows] end if
  end if
  return [80, 24]
end function

// Write remote output to the local terminal, handling partial writes.
// @param data Output bytes received from the SSH channel.
function _output(data)
  sent = 0
  while sent < len(data)
    n = _write(1, nativeBytesPtr(data) + sent, len(data) - sent)
    if n <= 0 then return error(4600, "Terminal write failed") end if
    sent = sent + n
  end while
  return true
end function

// Relay terminal input and SSH output while tracking size changes.
// @param sess Interactive SSH session shared by the reader and writer.
// @param size Current terminal dimensions used to detect a resize.
function _pump(sess, size)
  watch = bytes(8, 0)
  watch[4] = 1 // POLLIN on stdin
  data = bytes(4096)
  while channel.isOpen(sess) or channel.hasOutput(sess)
    _output(channel.feed(sess))
    if channel.isOpen(sess) then
      current = _dimensions()
      if size[0] != current[0] or size[1] != current[1] then
        channel.resize(sess, current[0], current[1])
        size = current
      end if
      delay = 15
      if channel.hasOutput(sess) then delay = 0 end if
      ready = _poll(watch, 1, delay)
      if ready < 0 then return error(4600, "Terminal poll failed") end if
      if ready > 0 then
        n = _read(0, data, len(data))
        if n < 0 then return error(4600, "Terminal read failed") end if
        if n == 0 then return 0 end if
        chunk = slice(data, 0, n)
        for each ch in chunk
          if ch == 29 then return 0 end if // Ctrl+] disconnects locally.
        end for
        channel.send(sess, chunk)
      end if
    end if
  end while
  if channel.state(sess) == "failed" then return error(4600, "SSH channel failed") end if
  return 0
end function

// Start an interactive shell and restore the local terminal mode on exit.
// @param t SSH transport for the connection.
function _shell(t)
  original = bytes(8)
  if _ioctl(0, 0x5401, original) != 0 then return error(4600, "Terminal required") end if
  size = _dimensions()
  ch = session.open(t)
  session.requestPty(ch, "xterm", size[0], size[1])
  session.requestShell(ch)
  raw = slice(original, 0, len(original))
  raw[0] = raw[0] & 0xF4 // Disable ISIG, ICANON and ECHO on MinUX.
  if _ioctl(0, 0x5402, raw) != 0 then return error(4600, "Cannot enter terminal mode") end if
  defer _ioctl(0, 0x5402, original)
  sess = channel.start(ch)
  result = try(_pump(sess, size))
  channel.close(sess)
  sess.reader.Join()
  channel.dispose(sess)
  return result
end function

// Prompt for the user's password and authenticate the MinUX session.
// @param t SSH transport for the connection.
// @param user Remote login name.
function _authenticate(t, user)
  secret = try(console.readPassword("Password: "))
  if typeof(secret) == "error" then return error(4603, "Password input failed") end if
  defer crypto.secureZero(secret)
  transport.setDeadline(t, 30000)
  attempt = auth.password(t, user, secret)
  if not attempt.success then return error(4601, "Authentication failed") end if
  return true
end function

// Connect to a pinned host and run the requested shell or file transfer.
// @param args Command arguments starting with host, port, user and pinned fingerprint.
// @param port Validated TCP port for the SSH server.
function _run(args, port)
  t = transport.connect(args[0], port)
  defer transport.close(t)
  if t.hostKeyFingerprint != args[3] then return error(4602, "Host key mismatch") end if
  _authenticate(t, args[2])
  if len(args) == 4 then return _shell(t) end if
  client = sftp.open(t)
  defer sftp.close(client)
  if args[4] == "get" then
    sftp.download(client, args[5], args[6], false, sftp.newTransfer())
  else
    sftp.upload(client, args[5], args[6], false, sftp.newTransfer())
  end if
  print "Transfer complete"
  return 0
end function

// Parse a decimal TCP port and return zero for invalid input.
// @param text Port argument supplied on the command line.
function _port(text)
  value = 0
  if len(text) > 5 then return 0 end if
  for each ch in bytes(text)
    if ch < 48 or ch > 57 then return 0 end if
    value = value * 10 + ch - 48
  end for
  if value > 65535 then return 0 end if
  return value
end function

// Print the accepted command forms and return the usage exit code.
function _usage()
  print "MiniSecureSSHClient for MinUX"
  print "msssh HOST PORT USER SHA256:PIN [get REMOTE LOCAL | put LOCAL REMOTE]"
  print "Verify the host fingerprint independently. Ctrl+] disconnects."
  print "Transfers refuse existing destinations."
  return 2
end function

// Validate MinUX console arguments and return the command exit status.
// @param args Command arguments starting with host, port, user and pinned fingerprint.
function run(args)
  if len(args) == 1 and args[0] == "--help" then
    _usage()
    return 0
  end if
  if len(args) != 4 and len(args) != 7 then return _usage() end if
  if len(args) == 7 and args[4] != "get" and args[4] != "put" then return _usage() end if
  port = _port(args[1])
  if port == 0 or args[0] == "" or args[2] == "" then return _usage() end if
  if len(args[3]) != 50 or not str.startsWith(args[3], "SHA256:") then return _usage() end if
  result = try(_run(args, port))
  if typeof(result) == "error" then
    // Do not display arbitrary messages supplied by the peer.
    if result.code == 4602 then
      print "Host key mismatch"
    else if result.code == 4603 then
      print "Cannot read password securely from terminal"
    else if result.code == 4601 then
      print "Authentication failed"
    else if result.code == 4343 or result.code == 200 then
      print "SSH connection failed"
    else
      print "SSH operation failed (" + result.code + ")"
    end if
    return 1
  end if
  return result
end function
