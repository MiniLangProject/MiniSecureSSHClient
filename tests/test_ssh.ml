/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// SSH interop test against tests/interop/paramiko_server.py.
//
// Usage: test_ssh.exe <host> <port> password <user> <password>
//        test_ssh.exe <host> <port> exec <user> <password> <command>
//        test_ssh.exe <host> <port> key <user>
//        test_ssh.exe <host> <port> rsakey <user> <private key file>
//        test_ssh.exe <host> <port> login <user> <password>
//        test_ssh.exe <host> <port> fallback <user> <password>
import ssh.transport as transport
import ssh.auth as auth
import ssh.session as session
import ssh.clientkey as clientkey
import ssh.keyfile as keyfile
import ssh.keyimport as keyimport
import std.bytes as b
import std.fs as fs
import std.string as str
function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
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

function main(args)
  if len(args) < 3 then return error(1, "usage: test_ssh.exe <host> <port> <mode> ...") end if
  host = args[0]
  port = parsePort(args[1])
  mode = args[2]

  t = transport.connect(host, port)
  expect(typeof(t) != "error", "transport handshake")
  if typeof(t) == "error" then return t end if
  print "host key: " + t.hostKeyAlgorithm + " " + t.hostKeyFingerprint
  expect(t.hostKeyFingerprint != "", "host key fingerprint is available")

  if mode == "agent" then
    if len(args) < 5 then return error(1, "agent mode requires a public fingerprint") end if
    attempt = auth.agentLogin(t, args[3], args[4])
    expect(attempt.success and attempt.method == "publickey", "agent-backed publickey authentication")
    transport.close(t)
    print "ssh agent: all checks passed"
    return 0
  end if

  if mode == "password" then
    user = args[3]
    secret = args[4]
    attempt = auth.password(t, user, bytes(secret))
    expect(typeof(attempt) != "error", "password authentication did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(attempt.success, "password authentication succeeded")
    transport.close(t)
    print "ssh password: all checks passed"
    return 0
  end if

  if mode == "exec" then
    user = args[3]
    secret = args[4]
    command = args[5]
    attempt = auth.password(t, user, bytes(secret))
    expect(typeof(attempt) != "error", "password authentication did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(attempt.success, "password authentication succeeded")
    ch = session.open(t)
    expect(typeof(ch) != "error", "session channel opened")
    if typeof(ch) == "error" then return ch end if
    started = session.requestExec(ch, command)
    expect(typeof(started) != "error", "exec request accepted")
    output = bytes(0)
    errors = bytes(0)
    code = -2
    while true
      event = session.read(ch)
      if typeof(event) == "error" then return event end if
      if event.kind == "data" then output = output + event.data end if
      if event.kind == "stderr" then errors = errors + event.data end if
      if event.kind == "exit" then code = event.code end if
      if event.kind == "close" then break end if
    end while
    text = b.decodeUtf8(output)
    errText = b.decodeUtf8(errors)
    print "stdout: " + text
    print "stderr: " + errText
    expect(text == "exec:" + command + "\n", "exec stdout matches")
    expect(errText == "stderr:" + command + "\n", "exec stderr matches")
    expect(code == 0, "exit status is 0")
    session.close(ch)
    transport.close(t)
    print "ssh exec: all checks passed"
    return 0
  end if

  if mode == "key" then
    user = args[3]
    key = clientkey.generate("interop", "interop@test")
    expect(typeof(key) != "error", "client key generated")
    if typeof(key) == "error" then return key end if
    print "public: " + clientkey.openSshLine(key)
    point = clientkey.publicPoint(key.publicBlob)
    expect(typeof(point) == "bytes" and len(point) == 64, "public point is extracted")
    expect(point == key.publicKey, "public point matches the key")
    attempt = auth.publicKey(t, user, key.privateKey, key.publicKey)
    expect(typeof(attempt) != "error", "publickey authentication did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(attempt.success, "publickey authentication succeeded")
    clientkey.close(key)
    transport.close(t)
    print "ssh publickey: all checks passed"
    return 0
  end if

  if mode == "rsakey" then
    user = args[3]
    path = args[4]
    data = fs.readAllBytes(path)
    expect(typeof(data) != "error", "RSA key file read")
    if typeof(data) == "error" then return data end if
    key = try(keyimport.parse(data, ""))
    expect(typeof(key) != "error", "RSA key file imported")
    if typeof(key) == "error" then return key end if
    print "algorithm: " + key.algorithm
    attempt = try(auth.loginRsa(t, user, key.privateKey))
    expect(typeof(attempt) != "error", "RSA login did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(attempt.success, "RSA login succeeded")
    expect(attempt.method == "publickey", "RSA login reports the publickey method")
    keyfile.close(key)
    transport.close(t)
    print "ssh RSA login: all checks passed"
    return 0
  end if

  if mode == "login" then
    user = args[3]
    secret = args[4]
    key = clientkey.generate("interop", "interop@test")
    expect(typeof(key) != "error", "client key generated")
    if typeof(key) == "error" then return key end if
    attempt = auth.login(t, user, key.privateKey, key.publicKey)
    expect(typeof(attempt) != "error", "login did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(attempt.success, "login with the key succeeded")
    expect(attempt.method == "publickey", "login reports the publickey method")
    clientkey.close(key)
    transport.close(t)
    print "ssh key login: all checks passed"
    return 0
  end if

  if mode == "fallback" then
    user = args[3]
    secret = args[4]
    key = clientkey.generate("interop", "interop@test")
    expect(typeof(key) != "error", "client key generated")
    if typeof(key) == "error" then return key end if
    attempt = auth.login(t, user, key.privateKey, key.publicKey)
    expect(typeof(attempt) != "error", "key login did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(not attempt.success, "the unknown key is rejected")
    expect(auth.passwordOffered(attempt.methods), "the server still offers password authentication")
    fallback = auth.passwordOn(t, user, bytes(secret))
    expect(typeof(fallback) != "error", "password fallback did not error")
    if typeof(fallback) == "error" then return fallback end if
    expect(fallback.success, "the password fallback succeeded")
    clientkey.close(key)
    transport.close(t)
    print "ssh password fallback: all checks passed"
    return 0
  end if

  if mode == "shell" then
    user = args[3]
    secret = args[4]
    attempt = auth.password(t, user, bytes(secret))
    expect(typeof(attempt) != "error", "password authentication did not error")
    if typeof(attempt) == "error" then return attempt end if
    expect(attempt.success, "password authentication succeeded")
    ch = session.open(t)
    expect(typeof(ch) != "error", "session channel opened")
    if typeof(ch) == "error" then return ch end if
    pty = session.requestPty(ch, "xterm-256color", 80, 24)
    expect(typeof(pty) != "error", "pty request accepted")
    started = session.requestShell(ch)
    expect(typeof(started) != "error", "shell request accepted")

    transcript = bytes(0)
    sentEcho = false
    sentExit = false
    while true
      event = session.read(ch)
      if typeof(event) == "error" then return event end if
      if event.kind == "data" then
        transcript = transcript + event.data
        text = b.decodeUtf8(transcript)
        if not sentEcho and str.contains(text, "welcome") then
          written = session.write(ch, bytes("echo hi\n"))
          expect(typeof(written) != "error", "shell input accepted")
          sentEcho = true
        end if
        if sentEcho and not sentExit and str.contains(text, "echo:echo hi") then
          session.write(ch, bytes("exit\n"))
          sentExit = true
        end if
      end if
      if event.kind == "close" then break end if
    end while
    text = b.decodeUtf8(transcript)
    print "transcript: " + text
    expect(str.contains(text, "welcome"), "shell banner received")
    expect(str.contains(text, "echo:echo hi"), "shell echo received")
    expect(sentExit, "shell exit sent")
    session.close(ch)
    transport.close(t)
    print "ssh shell: all checks passed"
    return 0
  end if

  return error(1, "unknown mode " + mode)
end function
