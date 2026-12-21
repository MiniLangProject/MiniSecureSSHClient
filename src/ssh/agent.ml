// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// SSH agent client (RFC 9987). The application selects one public identity
// and asks the local agent to sign one SSH user-authentication request.
package ssh.agent

import std.array as arr
import std.bytes as b
import ssh.agentio as io
import ssh.clientkey as keys
import ssh.wire as wire

const MAX_FRAME = 262144
const MAX_IDENTITIES = 512
const REQUEST_IDENTITIES = 11
const IDENTITIES_ANSWER = 12
const SIGN_REQUEST = 13
const SIGN_RESPONSE = 14

struct Identity
  algorithm,
  blob,
  fingerprint,
  comment
end struct

function _error(message)
  return error(4521, "ssh.agent: " + message)
end function

function _all(handle, buffer, writing)
  offset = 0
  while offset < len(buffer)
    n = io.transfer(handle, buffer, offset, len(buffer) - offset, writing)
    if n <= 0 or n > len(buffer) - offset then return _error("incomplete agent response") end if
    offset = offset + n
  end while
  return buffer
end function

function _request(handle, payload)
  _all(handle, wire.u32(len(payload)) + payload, true)
  header = _all(handle, bytes(4), false)
  size = b.readU32BE(header, 0)
  if size < 1 or size > MAX_FRAME then return _error("agent frame size is invalid") end if
  return _all(handle, bytes(size), false)
end function

function _exchange(payload)
  if len(payload) < 1 or len(payload) > MAX_FRAME then return _error("agent request is too large") end if
  handle = io.open()
  result = try(_request(handle, payload))
  io.close(handle)
  return result
end function

function _algorithm(blob)
  reader = wire.reader(blob)
  algorithm = wire.readText(reader)
  if algorithm == "ssh-ed25519" then
    publicKey = wire.readString(reader)
    if len(publicKey) == 32 and wire.remaining(reader) == 0 then return algorithm end if
  else if algorithm == "ecdsa-sha2-nistp256" then
    curve = wire.readText(reader)
    point = wire.readString(reader)
    if curve == "nistp256" and len(point) == 65 and point[0] == 4 and wire.remaining(reader) == 0 then return algorithm end if
  end if
  return ""
end function

function identities()
  response = wire.reader(_exchange(wire.byte(REQUEST_IDENTITIES)))
  if wire.readByte(response) != IDENTITIES_ANSWER then return _error("agent refused to list identities") end if
  count = wire.readU32(response)
  if count > MAX_IDENTITIES then return _error("agent returned too many keys") end if
  result = []
  for i = 1 to count
    blob = wire.readString(response)
    comment = wire.readText(response)
    algorithm = try(_algorithm(blob))
    if typeof(algorithm) == "string" and algorithm != "" then
      result = arr.append(result, Identity(algorithm, blob, keys.fingerprint(blob), comment))
    end if
  end for
  if wire.remaining(response) != 0 then return _error("invalid identities response") end if
  return result
end function

function find(fingerprint)
  for each identity in identities()
    if identity.fingerprint == fingerprint then return identity end if
  end for
  return _error("selected public key is not available in the local agent")
end function

// Internal authentication path. No private key leaves the agent.
function sign(identity, authRequest)
  payload = wire.byte(SIGN_REQUEST) + wire.string(identity.blob) + wire.string(authRequest) + wire.u32(0)
  response = wire.reader(_exchange(payload))
  if wire.readByte(response) != SIGN_RESPONSE then return _error("agent refused to sign") end if
  signatureBlob = wire.readString(response)
  signature = wire.reader(signatureBlob)
  algorithm = wire.readText(signature)
  encoded = wire.readString(signature)
  if algorithm != identity.algorithm or wire.remaining(response) != 0 or wire.remaining(signature) != 0 then
    return _error("unexpected agent signature format")
  end if
  if algorithm == "ssh-ed25519" and len(encoded) != 64 then return _error("invalid Ed25519 signature length") end if
  return signatureBlob
end function
