// Copyright 2027 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
// Local forwarding on a dedicated, already authenticated SSH transport.
// One worker owns all its channels and loopback sockets. No vault references
// or terminal buffers are passed to it.
package ssh.forward

import std.bytes as b
import std.net as net
import std.time as time
import std.threading as threading
import ssh.wire as wire
import ssh.transport as transport

// @internal
const MAX_PEERS = 16
// @internal
const MAX_PACKET = 32768
// @internal
const CREDIT = 131072

// A loopback listener tied to the lifetime of one terminal tab.
struct Tunnel
  // Local TCP listener owned by the worker.
  listener,
  // Local TCP port selected by the user or assigned by the operating system.
  port,
  // Host name or address resolved by the SSH server.
  host,
  // Destination TCP port reached from the server.
  target,
  // Dedicated authenticated transport carrying direct-tcpip channels.
  connection,
  // Guards the stop request and refusal count.
  lock,
  // Worker that services the listener and all local clients.
  worker,
  // True after the owner has requested cancellation.
  stopping = false,
  // Count of channel requests declined by the SSH server.
  refused = 0,
  // Active or opening direct TCP channels.
  peers = [],
  // Next client channel identifier, never reused on this transport.
  serial = 0
end struct

// @internal
struct Peer
  socket, id, deadline, remote = -1, window = 0, packet = 0,
  pending = void, sentEof = false, gotEof = false, shutdown = false,
  closing = false, closed = false
end struct

#if TARGET_OS == "minux"
// Check whether this MinUX kernel accepts an IPv4 loopback listener.
// A failed bind must never cause a retry on another network interface.
function loopbackAvailable()
  listener = try(net.tcpListenAddress("127.0.0.1", 0, 1))
  if typeof(listener) == "error" then return false end if
  net.close(listener)
  return true
end function
#endif

// Check a single destination and both TCP ports before opening a listener.
// @param port Local port, zero to allocate a free loopback port.
// @param host Destination host as a name or an unbracketed IP address.
// @param target Destination port in the range 1 through 65535.
function valid(port, host, target)
  if typeof(port) != "int" or port < 0 or port > 65535 then return false end if
  if typeof(target) != "int" or target < 1 or target > 65535 then return false end if
  if typeof(host) != "string" or len(host) == 0 or len(host) > 253 then return false end if
  for each c in bytes(host)
    if c < 33 or c > 126 or c == 47 or c == 92 then return false end if
  end for
  return true
end function

// @internal
function _failure()
  return error(4850, "Invalid SSH forwarding channel message")
end function

// @internal
function _accept(t)
  peer = try(net.tcpAcceptPeer(t.listener))
  if typeof(peer) != "array" then return 0 end if
  if peer[1] != "127.0.0.1" or len(t.peers) >= MAX_PEERS or t.serial > 0xFFFFFFFF then
    net.close(peer[0])
    return 0
  end if
  p = Peer(peer[0], t.serial, time.ticks() + 30000)
  p.pending = bytes(0)
  t.serial = t.serial + 1
  t.peers = t.peers + [p]
  net.setNonBlocking(p.socket, true)
  payload = wire.byte(90) + wire.text("direct-tcpip") + wire.u32(p.id) + wire.u32(CREDIT) + wire.u32(MAX_PACKET) +
    wire.text(t.host) + wire.u32(t.target) + wire.text(peer[1]) + wire.u32(peer[2])
  return transport.send(t.connection, payload)
end function

// @internal
function _reply(t, p, kind)
  return transport.send(t.connection, wire.byte(kind) + wire.u32(p.remote))
end function

// @internal
function _closePeer(t, p)
  if not p.closing then
    p.closing = true
    p.deadline = time.ticks() + 10000
    _reply(t, p, 97)
  end if
  return 0
end function

// @internal
function _packet(t)
  packet = transport.receive(t.connection)
  r = wire.reader(packet)
  kind = wire.readByte(r)
  if kind == 1 then return error(4851, "SSH forwarding connection ended") end if
  if kind == 80 then
    wire.readString(r)
    if wire.readBool(r) then transport.send(t.connection, wire.byte(82)) end if
    return 0
  end if
  // Never accept server-initiated channels on this connection.
  if kind == 90 then
    wire.readString(r)
    sender = wire.readU32(r)
    return transport.send(t.connection, wire.byte(92) + wire.u32(sender) + wire.u32(1) + wire.text("Denied") + wire.text(""))
  end if
  if kind < 91 or kind > 100 then return 0 end if
  id = wire.readU32(r)
  p = void
  for each item in t.peers
    if item.id == id then p = item end if
  end for
  if p is void or p.closed then return _failure() end if
  if kind == 92 and p.remote < 0 then
    p.closed = true
    synchronized(t.lock)
      t.refused = t.refused + 1
    end synchronized
    return 0
  end if
  if kind == 91 and p.remote < 0 then
    remote = wire.readU32(r)
    for each other in t.peers
      if other.remote == remote and not other.closed then return _failure() end if
    end for
    p.remote = remote
    p.window = wire.readU32(r)
    p.packet = wire.readU32(r)
    p.deadline = 0
    if p.packet < 1 then return _failure() end if
    return 0
  end if
  if p.remote < 0 then return _failure() end if
  if kind == 97 then
    p.closed = true
    p.gotEof = true
    return _closePeer(t, p)
  end if
  if p.closing then return 0 end if
  if kind == 93 then
    p.window = p.window + wire.readU32(r)
    if p.window > 0xFFFFFFFF then return _failure() end if
  else if kind == 94 then
    data = wire.readString(r)
    if p.gotEof or len(data) > MAX_PACKET or len(data) + len(p.pending) > CREDIT then return _failure() end if
    p.pending = p.pending + data
  else if kind == 96 then
    p.gotEof = true
  else if kind == 98 then
    wire.readString(r)
    if wire.readBool(r) then _reply(t, p, 100) end if
  else
    return _failure()
  end if
  return 0
end function

// @internal
function _wouldBlock()
  code = net.lastError()
  return code == 10035 or code == 11 or code == 4 or code == 10004
end function

// @internal
function _drain(t, p)
  if len(p.pending) == 0 then return false end if
  flags = 0
#if TARGET_OS == "linux"
  flags = 0x4000
#endif
  n = net.send(p.socket, p.pending, len(p.pending), flags)
  if (n < 0 or n > len(p.pending)) and _wouldBlock() then return false end if
  if n <= 0 or n > len(p.pending) then
    p.pending = bytes(0)
    _closePeer(t, p)
    return true
  end if
  p.pending = b.sub(p.pending, n, len(p.pending) - n)
  // Replenish receive credit only after delivery to the local application.
  if not p.closing then transport.send(t.connection, wire.byte(93) + wire.u32(p.remote) + wire.u32(n)) end if
  return true
end function

// @internal
function _upload(t, p)
  limit = MAX_PACKET
  if p.window < limit then limit = p.window end if
  if p.packet < limit then limit = p.packet end if
  if limit < 1 then return false end if
  data = bytes(limit)
  count = net.recv(p.socket, data, limit, 0)
  if count < 0 or count > limit then
    if _wouldBlock() then return false end if
    _closePeer(t, p)
    return true
  end if
  if count == 0 then
    p.sentEof = true
    _reply(t, p, 96)
  else
    if count < limit then data = b.sub(data, 0, count) end if
    p.window = p.window - count
    transport.send(t.connection, wire.byte(94) + wire.u32(p.remote) + wire.string(data))
  end if
  return true
end function

// @internal
function _running(t)
  synchronized(t.lock)
    return not t.stopping
  end synchronized
end function

// @internal
function _loop(t)
  while _running(t)
    handles = [t.listener, t.connection.sock]
    for each p in t.peers
      handles = handles + [p.socket]
    end for
    events = net.poll(handles, 0)
    if typeof(events) != "array" or events[0][3] then return error(4852, "Forwarding listener failed") end if
    changed = false
    if events[1][1] or events[1][3] then
      _packet(t)
      changed = true
    end if
    kept = []
    i = 2
    for each p in t.peers
      ready = events[i]
      i = i + 1
      if p.deadline > 0 and time.ticks() >= p.deadline then return error(4853, "Forwarding channel timed out") end if
      if ready[2] or ready[3] then
        if _drain(t, p) then changed = true end if
      end if
      if p.gotEof and not p.shutdown and len(p.pending) == 0 then
        net.tcpShutdown(p.socket, net.SD_SEND)
        p.shutdown = true
      end if
      if p.remote >= 0 and not p.closing and not p.sentEof and (ready[1] or ready[3]) then
        if _upload(t, p) then changed = true end if
      end if
      if p.sentEof and p.shutdown then _closePeer(t, p) end if
      if p.closed and len(p.pending) == 0 then
        net.close(p.socket)
        p.socket = void
      else
        kept = kept + [p]
      end if
    end for
    t.peers = kept
    if events[0][1] then
      _accept(t)
      changed = true
    end if
    if not changed then time.sleep(8) end if
  end while
  return 0
end function

// @internal
function forwardLoop(t)
  result = try(_loop(t))
  for each p in t.peers
    if p.socket is not void then net.close(p.socket) end if
  end for
  net.close(t.listener)
  return result
end function

// Start one loopback forward on a dedicated, authenticated SSH connection.
// Ownership of the transport transfers to the worker only on success.
// Returns the tunnel handle to monitor and stop.
// @param connection Verified transport without any open channels.
// @param port Local port or zero to choose an available port.
// @param host Destination resolved by the SSH server.
// @param target Destination TCP port.
function start(connection, port, host, target)
  if not valid(port, host, target) then return error(4854, "Invalid TCP forward") end if
  listener = net.tcpListenAddress("127.0.0.1", port, MAX_PEERS)
  configured = try(net.setNonBlocking(listener, true))
  actual = try(net.localPort(listener))
  if configured != true or typeof(actual) != "int" or actual < 1 then
    net.close(listener)
    return error(4855, "Cannot configure loopback listener")
  end if
  transport.setDeadline(connection, 0)
  worker = Thread(forwardLoop, "local-forward")
  t = Tunnel(listener, actual, host, target, connection, threading.Lock.new(), worker)
  if not worker.Start(t) then
    worker.Close()
    net.close(listener)
    return error(4856, "Cannot start forwarding worker")
  end if
  return t
end function

// Return the number of connection requests refused by the server since the last check.
// @param t Running local TCP forward.
function takeRefusals(t)
  synchronized(t.lock)
    count = t.refused
    t.refused = 0
    return count
  end synchronized
end function

// Check whether the background worker has ended without blocking the GUI.
// @param t Local forward owned by a tab.
function ended(t)
  return t.worker.Join(0)
end function

// Stop forwarding, wake any SSH read and erase the connection keys after the worker exits.
// Returns the worker result, including any connection error.
// @param t The tunnel being removed.
function stop(t)
  if t is void then return 0 end if
  synchronized(t.lock)
    t.stopping = true
  end synchronized
  transport.interrupt(t.connection)
  t.worker.Join()
  result = try(t.worker.Result())
  t.worker.Close()
  transport.close(t.connection)
  return result
end function
