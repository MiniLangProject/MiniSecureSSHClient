/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// One SSH session channel: PTY request, shell or exec, data in both directions,
// stderr, window changes and exit status (RFC 4254).
package ssh.session

import std.bytes as b
import std.threading as threading
import ssh.wire as wire
import ssh.transport as transport
import ssh.metrics as metrics

// @internal
const ERR = 436
// @internal
const CHANNEL_WINDOW = 262144
// Maximum unsent channel payload buffered locally in bytes.
const MAX_OUTGOING = 1048576
// @internal
const MAX_PACKET = 32768

// State of one session channel: transport, ids, window credits, buffers and exit status.
struct Channel
  // Transport that carries this channel's packets.
  transport,
  // Client-side channel number the server addresses in its replies.
  localId,
  // Server-side channel number used in every packet we send.
  remoteId,
  // Bytes the server currently allows us to send before it grants more.
  remoteWindow,
  // Largest channel data packet the server accepts.
  remoteMaxPacket,
  // True once the channel was closed locally or by the server.
  closed,
  // Exit status reported by the server, void until it arrives.
  exitCode,
  // Signal name when the remote process died from a signal, else void.
  exitSignal,
  // Events read while a request reply was still outstanding.
  pending,
  // Bytes queued until the server grants more window credit.
  outgoing,
  // True after the server sent CHANNEL_EOF.
  eofSeen,
  // Remaining receive window advertised to the peer.
  localWindow,
  // Guards shared window credit and pending channel data.
  flowLock,
  // Orders concurrent sends on this SSH channel.
  sendLock,
  // Session statistics shared by the shell and file transfers.
  meter = void
end struct

// Event read from a channel: kind, payload and optional exit code.
struct Event
  // Event type: "data", "stderr", "exit", "eof" or "close".
  kind,
  // Payload bytes of a data or stderr event, empty otherwise.
  data,
  // Exit status, extended-data stream number or -1, per event kind.
  code
end struct

// @internal
function _error(message)
  return error(ERR, "ssh.session: " + message)
end function

// @internal
function _slice(data, start, count)
  if count <= 0 then return bytes(0) end if
  buf = bytes(count, 0)
  for i = 0 to count - 1
    buf[i] = data[start + i]
  end for
  return buf
end function

// Answers a global request (type 80) with a failure. Servers such as OpenSSH
// send `hostkeys-00@openssh.com` after authentication; a request marked
// want_reply keeps the connection waiting until it is answered.
// @internal
function _rejectGlobal(t, packet)
  r = wire.reader(_slice(packet, 1, len(packet) - 1))
  name = wire.readText(r)
  wantReply = wire.readBool(r)
  if wantReply == true then try(transport.send(t, wire.byte(82))) end if
  return 0
end function

// Channel-wide messages that can arrive at any time, including while we wait
// for a request reply. WINDOW_ADJUST is the important one: OpenSSH confirms a
// session channel with an initial window of 0 and grants credit right after
// the pty/shell request. Dropping that adjust leaves the remote window at 0,
// so every later write is queued forever and the console looks dead.
// @internal
function _absorb(ch, packet)
  if len(packet) == 0 then return false end if
  kind = packet[0]
  if kind == 93 then
    r = wire.reader(_slice(packet, 1, len(packet) - 1))
    recipient = wire.readU32(r)
    amount = wire.readU32(r)
    if recipient != ch.localId or typeof(amount) != "int" then return _error("malformed window adjust") end if
    granted = _grantWindow(ch, amount)
    if typeof(granted) == "error" then return granted end if
    return true
  end if
  if kind == 94 or kind == 95 then
    if len(ch.pending) >= 512 then return _error("too many pending channel messages") end if
    ch.pending = ch.pending + [_dataEvent(ch, packet)]
    return true
  end if
  if kind == 80 then
    _rejectGlobal(ch.transport, packet)
    return true
  end if
  return false
end function

// Opens a session channel and waits for the server confirmation.
// @param t The SSH transport.
function open(t)
  payload = wire.byte(90) + wire.text("session") + wire.u32(0) + wire.u32(CHANNEL_WINDOW) + wire.u32(MAX_PACKET)
  sent = transport.send(t, payload)
  if typeof(sent) == "error" then return sent end if

  // Credit granted before the confirmation itself has to be kept; OpenSSH
  // sends the channel window adjust right after the open confirmation.
  flowLock = threading.Lock.new()
  sendLock = threading.Lock.new()
  extraWindow = 0
  while true
    reply = transport.receive(t)
    if typeof(reply) == "error" then return reply end if
    if len(reply) == 0 then return _error("empty channel reply") end if
    kind = reply[0]
    if kind == 91 then
      r = wire.reader(_slice(reply, 1, len(reply) - 1))
      recipient = wire.readU32(r)
      sender = wire.readU32(r)
      window = wire.readU32(r)
      packet = wire.readU32(r)
      if recipient != 0 or typeof(sender) != "int" then return _error("malformed channel confirmation") end if
      // Some servers open the channel with a zero window and grant credit with
      // the first WINDOW_ADJUST. Keep the window as received and buffer writes
      // until credit arrives instead of failing them.
      if typeof(window) != "int" or window < 0 then window = 0 end if
      if typeof(packet) != "int" or packet < 1 then return _error("invalid peer packet limit") end if
      if packet > MAX_PACKET then packet = MAX_PACKET end if
      if window + extraWindow > 0xFFFFFFFF then return _error("invalid peer window") end if
      return Channel(t, recipient, sender, window + extraWindow, packet, false, void, void, [], bytes(0), false, CHANNEL_WINDOW, flowLock, sendLock)
    end if
    if kind == 93 then
      r = wire.reader(_slice(reply, 1, len(reply) - 1))
      recipient = wire.readU32(r)
      amount = wire.readU32(r)
      if recipient != 0 or typeof(amount) != "int" or extraWindow + amount > 0xFFFFFFFF then return _error("invalid window adjustment") end if
      extraWindow = extraWindow + amount
      continue
    end if
    if kind == 80 then
      _rejectGlobal(t, reply)
      continue
    end if
    if kind == 92 then
      r = wire.reader(_slice(reply, 1, len(reply) - 1))
      recipient = wire.readU32(r)
      code = wire.readU32(r)
      text = wire.readText(r)
      return _error("server refused the session channel (" + code + " " + text + ")")
    end if
    if kind == 1 then return _error("server disconnected during channel open") end if
    if kind == 20 then return _error("key exchange requested during channel open") end if
    // IGNORE, DEBUG and UNIMPLEMENTED are transport-level chatter (RFC 4253
    // 11.2 to 11.4) and are skipped while waiting for the confirmation.
  end while
end function

// @internal
function _request(ch, name, extra = void)
  payload = wire.byte(98) + wire.u32(ch.remoteId) + wire.text(name) + wire.bool(true)
  if typeof(extra) == "bytes" then payload = payload + extra end if
  sent = transport.send(ch.transport, payload)
  if typeof(sent) == "error" then return sent end if
  while true
    reply = transport.receive(ch.transport)
    if typeof(reply) == "error" then return reply end if
    if len(reply) == 0 then return _error("empty channel request reply") end if
    kind = reply[0]
    if kind == 99 then return true end if
    if kind == 100 then return _error("server rejected channel request " + name) end if
    absorbed = _absorb(ch, reply)
    if typeof(absorbed) == "error" then return absorbed end if
    if absorbed == true then continue end if
    if kind == 1 then return _error("server disconnected during " + name) end if
  end while
end function

// Requests a PTY with the given terminal type and window size.
// @param ch The session channel.
// @param term The terminal type name.
// @param columns Terminal width in columns.
// @param rows Number of rows.
function requestPty(ch, term, columns, rows)
  payload = wire.byte(98) + wire.u32(ch.remoteId) + wire.text("pty-req") + wire.bool(true)
  payload = payload + wire.text(term) + wire.u32(columns) + wire.u32(rows) + wire.u32(0) + wire.u32(0)
  payload = payload + wire.string(bytes(0))
  sent = transport.send(ch.transport, payload)
  if typeof(sent) == "error" then return sent end if
  while true
    reply = transport.receive(ch.transport)
    if typeof(reply) == "error" then return reply end if
    if len(reply) == 0 then return _error("empty pty reply") end if
    kind = reply[0]
    if kind == 99 then return true end if
    if kind == 100 then return _error("server rejected the PTY request") end if
    absorbed = _absorb(ch, reply)
    if typeof(absorbed) == "error" then return absorbed end if
    if absorbed == true then continue end if
    if kind == 1 then return _error("server disconnected during PTY setup") end if
  end while
end function

// Starts the remote login shell on the channel.
// @param ch The session channel.
function requestShell(ch)
  return _request(ch, "shell")
end function

// Request a named SSH subsystem on the open channel.
// @param ch Open SSH session channel.
// @param name Server subsystem name, such as sftp.
function requestSubsystem(ch, name)
  return _request(ch, "subsystem", wire.text(name))
end function

// @internal
function requestExec(ch, command)
  payload = wire.byte(98) + wire.u32(ch.remoteId) + wire.text("exec") + wire.bool(true) + wire.text(command)
  sent = transport.send(ch.transport, payload)
  if typeof(sent) == "error" then return sent end if
  while true
    reply = transport.receive(ch.transport)
    if typeof(reply) == "error" then return reply end if
    if len(reply) == 0 then return _error("empty exec reply") end if
    kind = reply[0]
    if kind == 99 then return true end if
    if kind == 100 then return _error("server rejected exec") end if
    if kind == 94 or kind == 95 then
      if len(ch.pending) >= 512 then return _error("too many pending channel messages") end if
      ch.pending = ch.pending + [_dataEvent(ch, reply)]
      continue
    end if
    if kind == 1 then return _error("server disconnected during exec") end if
  end while
end function

// @internal
function _dataEvent(ch, payload)
  r = wire.reader(_slice(payload, 1, len(payload) - 1))
  recipient = wire.readU32(r)
  stream = 0
  if payload[0] == 95 then stream = wire.readU32(r) end if
  data = wire.readString(r)
  if recipient != ch.localId or typeof(data) != "bytes" or len(data) > MAX_PACKET then
    return _error("malformed channel data")
  end if
  available = 0
  synchronized(ch.flowLock)
    available = ch.localWindow
    if len(data) <= available then ch.localWindow = available - len(data) end if
  end synchronized
  if len(data) > available then return _error("peer exceeded the receive window") end if
  if payload[0] == 95 then return Event("stderr", data, stream) end if
  return Event("data", data, 0)
end function

// Grant back only the bytes the consumer has processed.
// @param ch Open SSH session channel.
// @param count Number of bytes consumed by the application.
function consume(ch, count)
  if count <= 0 or ch.closed then return 0 end if
  updated = 0
  synchronized(ch.flowLock)
    updated = ch.localWindow + count
    if updated <= CHANNEL_WINDOW then ch.localWindow = updated end if
  end synchronized
  if updated > CHANNEL_WINDOW then return _error("invalid receive credit") end if
  return transport.send(ch.transport, wire.byte(93) + wire.u32(ch.remoteId) + wire.u32(count))
end function

// Sends a window-change request for the channel PTY.
// @param ch The session channel.
// @param columns Terminal width in columns.
// @param rows Number of rows.
function resize(ch, columns, rows)
  payload = wire.byte(98) + wire.u32(ch.remoteId) + wire.text("window-change") + wire.bool(false)
  payload = payload + wire.u32(columns) + wire.u32(rows) + wire.u32(0) + wire.u32(0)
  return transport.send(ch.transport, payload)
end function

// Sends buffered data while the server's window allows it. The server grants
// new credit with CHANNEL_WINDOW_ADJUST; the reader thread calls back into this
// function, so a write never fails just because the window is momentarily
// empty. Synchronized because the GUI thread writes while the reader thread
// receives.
// @internal
function _flush(ch)
  while len(ch.outgoing) > 0
    limit = ch.remoteMaxPacket
    if limit < 1 then limit = MAX_PACKET end if
    if len(ch.outgoing) < limit then limit = len(ch.outgoing) end if
    if ch.remoteWindow < limit then limit = ch.remoteWindow end if
    if limit <= 0 then return 0 end if
    part = _slice(ch.outgoing, 0, limit)
    payload = wire.byte(94) + wire.u32(ch.remoteId) + wire.string(part)
    sent = transport.send(ch.transport, payload)
    if typeof(sent) == "error" then return sent end if
    metrics.record(ch.meter, metrics.TERMINAL_UP, limit)
    ch.remoteWindow = ch.remoteWindow - limit
    rest = len(ch.outgoing) - limit
    if rest <= 0 then
      ch.outgoing = bytes(0)
    else
      ch.outgoing = _slice(ch.outgoing, limit, rest)
    end if
  end while
  return 0
end function

// @internal
function _grantWindow(ch, amount)
  if typeof(amount) != "int" or amount <= 0 then return 0 end if
  synchronized(ch.sendLock)
    if ch.remoteWindow + amount > 0xFFFFFFFF then return _error("peer window overflow") end if
    ch.remoteWindow = ch.remoteWindow + amount
    return _flush(ch)
  end synchronized
end function

// Queue terminal input until the peer grants enough window credit.
// @param ch Open SSH session channel.
// @param data Application payload to queue for the remote channel.
function write(ch, data)
  if typeof(data) == "string" then data = bytes(data) end if
  if typeof(data) != "bytes" then return _error("write expects bytes") end if
  if len(data) == 0 then return 0 end if
  synchronized(ch.sendLock)
    if ch.closed then return _error("channel is closed") end if
    if len(ch.outgoing) + len(data) > MAX_OUTGOING then return _error("send queue is full") end if
    ch.outgoing = ch.outgoing + data
    flushed = _flush(ch)
    if typeof(flushed) == "error" then return flushed end if
  end synchronized
  return len(data)
end function

// Bytes still waiting for server credit. A value that never drops means the
// server never granted a window and nothing will ever reach it.
// @param ch The session channel.
function pendingBytes(ch)
  if ch == void then return 0 end if
  return len(ch.outgoing)
end function

// Ask for a reply on the established SSH transport without running a command.
// @param ch Open SSH session channel.
function sendProbe(ch)
  return transport.send(ch.transport, wire.byte(80) + wire.text("keepalive@openssh.com") + wire.bool(true))
end function

// Blocks until one channel event arrives. A "close" event is final. A caller
// that sends global RTT probes can opt in to observing their replies.
// @param ch Open SSH session channel.
// @param autoCredit Whether to replenish the channel receive window automatically.
// @param observeProbe Whether to expose latency probe replies as channel events.
function read(ch, autoCredit = true, observeProbe = false)
  if len(ch.pending) > 0 then
    event = ch.pending[0]
    rest = []
    index = 1
    while index < len(ch.pending)
      rest = rest + [ch.pending[index]]
      index = index + 1
    end while
    ch.pending = rest
    if autoCredit and len(event.data) > 0 then consume(ch, len(event.data)) end if
    return event
  end if
  while true
    packet = transport.receive(ch.transport)
    if typeof(packet) == "error" then
      // A server that closed the channel may reset the connection before we
      // read the CHANNEL_CLOSE packet; after EOF or close that is a normal end.
      if ch.eofSeen or ch.closed then
        ch.closed = true
        return Event("close", bytes(0), ch.exitCode)
      end if
      return packet
    end if
    if len(packet) == 0 then return _error("empty packet") end if
    kind = packet[0]

    if kind == 94 or kind == 95 then
      event = _dataEvent(ch, packet)
      if autoCredit then consume(ch, len(event.data)) end if
      return event
    end if

    if kind == 93 then
      r = wire.reader(_slice(packet, 1, len(packet) - 1))
      recipient = wire.readU32(r)
      amount = wire.readU32(r)
      if recipient != ch.localId or typeof(amount) != "int" then return _error("malformed window adjust") end if
      granted = _grantWindow(ch, amount)
      if typeof(granted) == "error" then return granted end if
      continue
    end if

    if kind == 96 then
      ch.eofSeen = true
      return Event("eof", bytes(0), 0)
    end if

    if kind == 97 then
      ch.closed = true
      return Event("close", bytes(0), ch.exitCode)
    end if

    if kind == 98 then
      r = wire.reader(_slice(packet, 1, len(packet) - 1))
      recipient = wire.readU32(r)
      request = wire.readText(r)
      wantReply = wire.readBool(r)
      if request == "exit-status" then
        code = wire.readU32(r)
        ch.exitCode = code
        return Event("exit", bytes(0), code)
      end if
      if request == "exit-signal" then
        signal = wire.readText(r)
        ch.exitSignal = signal
        return Event("exit", bytes(0), -1)
      end if
      if wantReply then
        transport.send(ch.transport, wire.byte(100) + wire.u32(ch.remoteId))
      end if
      continue
    end if

    if kind == 80 then
      _rejectGlobal(ch.transport, packet)
      continue
    end if

    if observeProbe and (kind == 81 or kind == 82) then return Event("probe", bytes(0), 0) end if

    // Transport-level messages are session-transparent and must be ignored
    // (RFC 4253 11.2 to 11.4). OpenSSH sends SSH_MSG_IGNORE chaff while a
    // password is typed in an interactive session; treating IGNORE as a close
    // ended the session right after a sudo prompt and dropped its output.
    if kind == 1 then return Event("close", bytes(0), ch.exitCode) end if
    // Types 2 (IGNORE), 3 (DEBUG) and 4 (UNIMPLEMENTED) fall through here.
  end while
end function

// Sends a channel close packet once and marks the channel closed.
// @param ch The session channel.
function close(ch)
  if ch == void or ch.closed then return 0 end if
  ch.closed = true
  payload = wire.byte(97) + wire.u32(ch.remoteId)
  // A close packet on a connection the server already dropped cannot be
  // delivered; that is not an application error.
  try(transport.send(ch.transport, payload))
  return 0
end function
