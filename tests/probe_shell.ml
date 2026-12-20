/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Manual probe against a real sshd (OpenSSH behaves differently from the
// paramiko peer in tests/interop). Opens a pty shell, types one line and
// reports whether the server echoed it.
//
// Usage: probe_shell.exe <host> <port> <user> <password> <line-to-type>
//
// Build:
//   mlc_win64.exe tests\probe_shell.ml build\probe_shell.exe -I src -I <compiler>
import ssh.transport as transport
import ssh.auth as auth
import ssh.session as session
import app.channel as channel
import std.bytes as b
import std.string as str
import std.time as time

function parsePort(text)
  raw = bytes(text)
  value = 0
  for each ch in raw
    if ch < 48 or ch > 57 then return error(1, "invalid port " + text) end if
    value = value * 10 + (ch - 48)
  end for
  if value < 1 or value > 65535 then return error(1, "invalid port " + text) end if
  return value
end function

function drain(sess, ms, label)
  start = time.ticks()
  data = bytes(0)
  while time.elapsed(start, time.ticks()) < ms
    chunk = channel.feed(sess)
    if len(chunk) > 0 then data = data + chunk end if
    for each item in channel.takeEvents(sess)
      print "[" + label + "] event " + item
    end for
    time.sleep(20)
  end while
  return data
end function

function main(args)
  if len(args) < 5 then return error(1, "usage: probe_shell.exe <host> <port> <user> <password> <line>") end if
  t = try(transport.connect(args[0], parsePort(args[1])))
  if typeof(t) == "error" then
    print "connect failed: " + t.message
    return t
  end if
  print "host key: " + t.hostKeyAlgorithm + " " + t.hostKeyFingerprint
  attempt = try(auth.password(t, args[2], bytes(args[3])))
  if typeof(attempt) == "error" or not attempt.success then
    print "authentication failed"
    return error(1, "authentication failed")
  end if
  ch = try(session.open(t))
  if typeof(ch) == "error" then
    print "channel failed: " + ch.message
    return ch
  end if
  pty = try(session.requestPty(ch, "xterm-256color", 80, 24))
  if typeof(pty) == "error" then print "pty-req failed: " + pty.message end if
  shell = try(session.requestShell(ch))
  if typeof(shell) == "error" then
    print "shell request failed: " + shell.message
    return shell
  end if
  sess = try(channel.start(ch))
  if typeof(sess) == "error" then
    print "reader failed: " + sess.message
    return sess
  end if

  banner = drain(sess, 1500, "banner")
  print "banner bytes: " + len(banner)
  print "send window after the requests: " + ch.remoteWindow

  line = args[4]
  written = try(channel.send(sess, bytes(line + "\r")))
  if typeof(written) == "error" then print "write failed: " + written.message end if
  reply = drain(sess, 2500, "reply")
  print "reply bytes: " + len(reply)
  print "reply raw: " + b.decodeUtf8(reply)
  if str.contains(b.decodeUtf8(reply), line) then
    print "RESULT: the server echoed the typed line"
  else
    print "RESULT: no echo of the typed line"
  end if
  channel.dispose(sess)
  return 0
end function
