/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless test for the threaded SSH session wrapper: connects to the local
// paramiko peer, drives a shell through the reader thread and checks state.
import ssh.transport as transport
import ssh.auth as auth
import ssh.session as sshsess
import app.channel as session
import std.bytes as b
import std.string as str
import std.time as time

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
  return 0
end function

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

// Polls the session until the accumulated text contains `needle`.
function waitFor(sess, needle, timeoutMs)
  collected = bytes(0)
  waited = 0
  while waited < timeoutMs
    chunk = session.feed(sess)
    if len(chunk) > 0 then collected = collected + chunk end if
    text = b.decodeUtf8(collected)
    if str.contains(text, needle) then return text end if
    time.sleep(20)
    waited = waited + 20
  end while
  return b.decodeUtf8(collected)
end function

// Opens a transport, authenticates and starts a PTY shell channel.
function openShell(host, port, user, secret)
  t = transport.connect(host, port)
  if typeof(t) == "error" then return t end if
  attempt = auth.password(t, user, bytes(secret))
  if typeof(attempt) == "error" then return attempt end if
  if not attempt.success then return error(1, "password rejected") end if
  ch = sshsess.open(t)
  if typeof(ch) == "error" then return ch end if
  pty = sshsess.requestPty(ch, "xterm-256color", 80, 24)
  if typeof(pty) == "error" then return pty end if
  shell = sshsess.requestShell(ch)
  if typeof(shell) == "error" then return shell end if
  return ch
end function

function main(args)
  if len(args) < 4 then return error(1, "usage: test_session_thread.exe <host> <port> <user> <password>") end if
  host = args[0]
  port = parsePort(args[1])
  user = args[2]
  secret = args[3]

  t = transport.connect(host, port)
  expect(typeof(t) != "error", "transport handshake")
  if typeof(t) == "error" then return t end if

  attempt = auth.password(t, user, bytes(secret))
  expect(typeof(attempt) != "error", "password authentication did not error")
  if typeof(attempt) == "error" then return attempt end if
  expect(attempt.success, "password authentication succeeded")

  ch = sshsess.open(t)
  expect(typeof(ch) != "error", "session channel opened")
  if typeof(ch) == "error" then return ch end if
  pty = sshsess.requestPty(ch, "xterm-256color", 80, 24)
  expect(typeof(pty) != "error", "PTY request accepted")
  if typeof(pty) == "error" then return pty end if
  shell = sshsess.requestShell(ch)
  expect(typeof(shell) != "error", "shell request accepted")
  if typeof(shell) == "error" then return shell end if

  sess = session.start(ch)
  expect(typeof(sess) != "error", "reader thread started")
  if typeof(sess) == "error" then return sess end if
  expect(session.state(sess) == "open", "session state is open")

  banner = waitFor(sess, "welcome", 5000)
  expect(str.contains(banner, "welcome"), "reader thread delivers the banner")
  expect(str.contains(banner, "$ "), "prompt is delivered")

  written = session.send(sess, bytes("ping\r\n"))
  expect(typeof(written) != "error", "typing into the session succeeds")
  answer = waitFor(sess, "echo:ping", 5000)
  expect(str.contains(answer, "echo:ping"), "reader thread delivers the command answer")

  moved = session.resize(sess, 100, 40)
  expect(typeof(moved) != "error", "window change is sent")

  session.send(sess, bytes("exit\r\n"))
  closing = waitFor(sess, "bye", 5000)
  expect(str.contains(closing, "bye"), "exit command is answered")

  waited = 0
  while waited < 5000
    if session.state(sess) != "open" then break end if
    session.feed(sess)
    time.sleep(20)
    waited = waited + 20
  end while
  expect(session.state(sess) == "closed", "session reports the closed state")

  events = session.takeEvents(sess)
  found = false
  for each event in events
    if str.startsWith(event, "close:") then found = true end if
  end for
  expect(found, "close event is queued for the UI")

  session.dispose(sess)

  // A write larger than the server's initial window must be queued and drained
  // as credit arrives instead of failing with "remote window exhausted".
  ch2 = openShell(host, port, user, secret)
  expect(typeof(ch2) != "error", "second session opens for the burst test")
  if typeof(ch2) == "error" then return ch2 end if
  sess2 = session.start(ch2)
  expect(typeof(sess2) != "error", "reader thread for the burst session started")
  if typeof(sess2) == "error" then return sess2 end if
  waitFor(sess2, "welcome", 5000)

  expect(typeof(try(session.send(sess2, bytes(session.QUEUE_LIMIT + 1)))) == "error", "oversized input is refused by the bounded queue")
  burst = bytes(300000, 120) // 300000 'x' - above one server window
  sent = session.send(sess2, burst)
  expect(typeof(sent) != "error", "a burst above one window is accepted")
  if typeof(sent) != "error" then
    expect(sent == len(burst), "the burst is queued completely")
  end if
  session.send(sess2, bytes("end-of-burst\r\n"))
  flushed = waitFor(sess2, "end-of-burst", 20000)
  expect(str.contains(flushed, "echo:xxx") and str.contains(flushed, "end-of-burst"), "the full burst crosses both windows as the consumer returns credit")

  session.dispose(sess2)
  expect(session.state(sess2) != "open", "burst session is closed after dispose")

  print "app.channel: all checks passed"
  return 0
end function
