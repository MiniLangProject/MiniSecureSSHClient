// Copyright 2027 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
// Isolated loopback fixture for Ed25519 authentication and local forwarding.
import ssh.forward as forward
import ssh.transport as transport
import ssh.clientkey as keys
import ssh.auth as auth
import std.fs as fs
import std.time as time
import std.net as net
import std.bytes as b

function main(args)
#if TARGET_OS == "minux"
  host = "10.0.2.2"
  portText = fs.readAllText("/home/user/fixtures/port")
  fingerprint = fs.readAllText("/home/user/fixtures/pin")
#else
  host = "127.0.0.1"
  portText = args[0]
  fingerprint = args[2]
#endif
  port = 0
  for each digit in bytes(portText)
    port = port * 10 + digit - 48
  end for
  if forward.valid(65536, "localhost", 80) or forward.valid(1, "", 1) or forward.valid(1, "bad host", 50) or forward.valid(1, "localhost", 0) then return error(1, "Invalid destination accepted") end if
  pair = keys.generateEd("fixture")
#if TARGET_OS != "minux"
  dir = args[1]
  fs.writeAllText(fs.joinPath(dir, "identity.pub"), keys.openSshLine(pair))
#endif
  t = transport.connect(host, port)
  if t.hostKeyFingerprint != fingerprint then return error(1, "Fixture host key mismatch") end if
  login = try(auth.loginEd(t, "fixture", pair.privateKey, pair.publicBlob))
  keys.close(pair)
  if typeof(login) == "error" then return login end if
  if not login.success then return error(1, "Ed25519 login failed") end if
#if TARGET_OS == "minux"
  if not forward.loopbackAvailable() then
    denied = try(forward.start(t, 38216, "localhost", 4321))
    if typeof(denied) != "error" then
      try(forward.stop(denied))
      return error(1, "Listener created without loopback support")
    end if
    transport.close(t)
    print "PASS MinUX Ed25519 login and refusal without loopback"
    return 0
  end if
  tunnel = forward.start(t, 38216, "localhost", 4321)
  client = net.tcpConnect("127.0.0.1", tunnel.port)
  net.setReceiveTimeout(client, 5000)
  net.tcpSendAll(client, bytes("hello"))
  reply = bytes(0)
  while len(reply) < 5
    chunk = net.tcpRecv(client, 5 - len(reply))
    if len(chunk) == 0 then return error(1, "Early channel EOF") end if
    reply = reply + chunk
  end while
  if not b.equals(reply, bytes("hello")) then return error(1, "Unexpected echo") end if
  try(forward.stop(tunnel))
  net.close(client)
#else
  tunnel = forward.start(t, 0, "localhost", 4321)
  fs.writeAllText(fs.joinPath(dir, "ready"), "" + tunnel.port)
  while not fs.exists(fs.joinPath(dir, "stop"))
    if forward.ended(tunnel) then
      forward.stop(tunnel)
      return error(1, "Forward stopped early")
    end if
    time.sleep(10)
  end while
  refused = forward.takeRefusals(tunnel)
  try(forward.stop(tunnel))
  if refused != 1 then return error(1, "Unexpected refusal count " + refused) end if
#endif
  print "PASS Ed25519 authentication, forwarding and stop"
  return 0
end function
