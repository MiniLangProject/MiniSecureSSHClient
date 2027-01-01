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

// Largest accepted agent protocol message in bytes.
const MAX_FRAME = 262144
// Maximum identity count accepted from the local agent.
const MAX_IDENTITIES = 512
// Agent opcode requesting available public identities.
const REQUEST_IDENTITIES = 11
// Reply opcode introducing an identity list.
const IDENTITIES_ANSWER = 12
// Agent opcode requesting a signature over an SSH authentication payload.
const SIGN_REQUEST = 13
// Reply opcode carrying the signature returned by the agent.
const SIGN_RESPONSE = 14

// Public identity advertised by a local SSH agent.
struct Identity
  // SSH algorithm name decoded from the public key.
  algorithm,
  // Complete public key in SSH wire format.
  blob,
  // Fingerprint used to find the same key on a later connection.
  fingerprint,
  // Descriptive label supplied by the agent.
  comment
end struct

// Create an error scoped to the local SSH agent protocol.
// @param message Diagnostic describing the failure.
function _error(message)
  return error(4521, "ssh.agent: " + message)
end function

// Read or write the entire buffer, allowing partial transfers.
// @param handle Open connection to the local SSH agent.
// @param buffer Complete message buffer to send or fill.
// @param writing True to send bytes, false to receive them.
function _all(handle, buffer, writing)
  offset = 0
  while offset < len(buffer)
    n = io.transfer(handle, buffer, offset, len(buffer) - offset, writing)
    if n <= 0 or n > len(buffer) - offset then return _error("incomplete agent response") end if
    offset = offset + n
  end while
  return buffer
end function

// Frame one request and read a bounded reply on an open agent connection.
// @param handle Open connection to the local SSH agent.
// @param payload Encoded agent request before adding its length prefix.
function _request(handle, payload)
  _all(handle, wire.u32(len(payload)) + payload, true)
  header = _all(handle, bytes(4), false)
  size = b.readU32BE(header, 0)
  if size < 1 or size > MAX_FRAME then return _error("agent frame size is invalid") end if
  return _all(handle, bytes(size), false)
end function

// Open a local agent connection for one request and close it afterwards.
// @param payload Encoded agent request before adding its length prefix.
function _exchange(payload)
  if len(payload) < 1 or len(payload) > MAX_FRAME then return _error("agent request is too large") end if
  handle = io.open()
  result = try(_request(handle, payload))
  io.close(handle)
  return result
end function

// Read the leading algorithm identifier from an SSH public key blob.
// @param blob SSH wire representation of an agent public key.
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

// Request and decode the public identities currently offered by the agent.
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

// Find the advertised key matching the stored fingerprint or report its absence.
// @param fingerprint Public key fingerprint selected in the profile.
function find(fingerprint)
  for each identity in identities()
    if identity.fingerprint == fingerprint then return identity end if
  end for
  return _error("selected public key is not available in the local agent")
end function

// Internal authentication path. No private key leaves the agent.
// @param identity Public identity whose matching private key is held by the agent.
// @param authRequest SSH authentication data to sign.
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
