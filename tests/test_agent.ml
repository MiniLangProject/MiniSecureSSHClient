// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// Uses one isolated, generated Ed25519 test identity in SSH_AUTH_SOCK.
import std.crypto.ed25519 as ed
import ssh.agent as agent
import ssh.wire as wire

function expect(condition, label)
  if not condition then return error(1, label) end if
  print "[OK]   " + label
end function

function main(args)
  keys = agent.identities()
  expect(len(keys) == 1, "agent has one test key")
  expected = keys[0]
  expect(expected.algorithm == "ssh-ed25519", "agent exposes an Ed25519 public key")
  chosen = agent.find(expected.fingerprint)
  expect(chosen.blob == expected.blob, "selection resolves the exact public key")
  expect(typeof(try(agent.find("SHA256:missing"))) == "error", "an absent fingerprint is rejected")
  challenge = bytes("MiniSecureSSHClient disposable agent fixture")
  signature = wire.reader(agent.sign(chosen, challenge))
  expect(wire.readText(signature) == "ssh-ed25519", "agent returns the selected signature type")
  publicBlob = wire.reader(chosen.blob)
  wire.readText(publicBlob)
  expect(ed.verify(wire.readString(publicBlob), challenge, wire.readString(signature)), "agent signature verifies with the selected public key")
  return 0
end function
