// One SSH session channel: PTY request, shell or exec, data in both directions,
// stderr, window changes and exit status (RFC 4254).
package ssh.session

import std.bytes as b
import ssh.wire as wire
import ssh.transport as transport

const ERR = 436
const CHANNEL_WINDOW = 2 * 1024 * 1024
const MAX_PACKET = 32768

struct Channel
  transport,
  localId,
  remoteId,
  remoteWindow,
  remoteMaxPacket,
  closed,
  exitCode,
  exitSignal,
  pending,
  outgoing,
  eofSeen
end struct

struct Event
  kind,
  data,
  code
end struct

function _error(message)
  return error(ERR, "ssh.session: " + message)
end function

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
function _absorb(ch, packet)
  if len(packet) == 0 then return false end if
  kind = packet[0]
  if kind == 93 then
    r = wire.reader(_slice(packet, 1, len(packet) - 1))
    recipient = wire.readU32(r)
    amount = wire.readU32(r)
    if typeof(amount) != "int" then return _error("malformed window adjust") end if
    granted = _grantWindow(ch, amount)
    if typeof(granted) == "error" then return granted end if
    return true
  end if
  if kind == 94 or kind == 95 then
    _consumeData(ch, packet)
    return true
  end if
  if kind == 80 then
    _rejectGlobal(ch.transport, packet)
    return true
  end if
  return false
end function

function open(t)
  payload = wire.byte(90) + wire.text("session") + wire.u32(0) + wire.u32(CHANNEL_WINDOW) + wire.u32(MAX_PACKET)
  sent = transport.send(t, payload)
  if typeof(sent) == "error" then return sent end if

  // Credit granted before the confirmation itself has to be kept; OpenSSH
  // sends the channel window adjust right after the open confirmation.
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
      if typeof(sender) == "error" then return _error("malformed channel confirmation") end if
      // Some servers open the channel with a zero window and grant credit with
      // the first WINDOW_ADJUST. Keep the window as received and buffer writes
      // until credit arrives instead of failing them.
      if typeof(window) != "int" or window < 0 then window = 0 end if
      if typeof(packet) != "int" or packet < 1 or packet > 65535 then packet = MAX_PACKET end if
      return Channel(t, recipient, sender, window + extraWindow, packet, false, void, void, [], bytes(0), false)
    end if
    if kind == 93 then
      r = wire.reader(_slice(reply, 1, len(reply) - 1))
      recipient = wire.readU32(r)
      amount = wire.readU32(r)
      if typeof(amount) == "int" and amount > 0 then extraWindow = extraWindow + amount end if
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

function _request(ch, name)
  payload = wire.byte(98) + wire.u32(ch.remoteId) + wire.text(name) + wire.bool(true)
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
    if kind == 2 then return _error("server disconnected during " + name) end if
  end while
end function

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
    if kind == 2 then return _error("server disconnected during PTY setup") end if
  end while
end function

function requestShell(ch)
  return _request(ch, "shell")
end function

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
      _consumeData(ch, reply)
      continue
    end if
    if kind == 2 then return _error("server disconnected during exec") end if
  end while
end function

function _consumeData(ch, payload)
  r = wire.reader(_slice(payload, 1, len(payload) - 1))
  recipient = wire.readU32(r)
  stream = 0
  if payload[0] == 95 then stream = wire.readU32(r) end if
  data = wire.readString(r)
  if typeof(data) == "error" then return 0 end if
  kind = "data"
  if payload[0] == 95 then kind = "stderr" end if
  ch.pending = ch.pending + [Event(kind, data, stream)]
  adjust = wire.byte(93) + wire.u32(ch.remoteId) + wire.u32(len(data))
  transport.send(ch.transport, adjust)
  return len(data)
end function

function resize(ch, columns, rows)
  payload = wire.byte(98) + wire.u32(ch.remoteId) + wire.text("window-change") + wire.bool(true)
  payload = payload + wire.u32(columns) + wire.u32(rows) + wire.u32(0) + wire.u32(0)
  return transport.send(ch.transport, payload)
end function

// Sends buffered data while the server's window allows it. The server grants
// new credit with CHANNEL_WINDOW_ADJUST; the reader thread calls back into this
// function, so a write never fails just because the window is momentarily
// empty. Synchronized because the GUI thread writes while the reader thread
// receives.
function synchronized _flush(ch)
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

function synchronized _grantWindow(ch, amount)
  if typeof(amount) != "int" or amount <= 0 then return 0 end if
  ch.remoteWindow = ch.remoteWindow + amount
  return _flush(ch)
end function

// Queues terminal input. Small writes go out immediately; anything above the
// server's window stays queued and is sent as soon as the server grants credit.
// Synchronized because the reader thread also sends (window adjusts) on the same
// transport: two concurrent writers would interleave SSH packets.
function synchronized write(ch, data)
  if typeof(data) == "string" then data = bytes(data) end if
  if typeof(data) != "bytes" then return _error("write expects bytes") end if
  if len(data) == 0 then return 0 end if
  ch.outgoing = ch.outgoing + data
  sent = _flush(ch)
  if typeof(sent) == "error" then return sent end if
  return len(data)
end function

// Bytes still waiting for server credit. A value that never drops means the
// server never granted a window and nothing will ever reach it.
function pendingBytes(ch)
  if ch == void then return 0 end if
  return len(ch.outgoing)
end function

// Blocks until one channel event arrives. Kinds: "data", "stderr", "exit",
// "eof", "close". A "close" event is final.
function read(ch)
  if len(ch.pending) > 0 then
    event = ch.pending[0]
    rest = []
    index = 1
    while index < len(ch.pending)
      rest = rest + [ch.pending[index]]
      index = index + 1
    end while
    ch.pending = rest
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
      r = wire.reader(_slice(packet, 1, len(packet) - 1))
      recipient = wire.readU32(r)
      stream = 0
      if kind == 95 then stream = wire.readU32(r) end if
      data = wire.readString(r)
      if typeof(data) == "error" then return _error("malformed channel data") end if
      adjust = wire.byte(93) + wire.u32(ch.remoteId) + wire.u32(len(data))
      transport.send(ch.transport, adjust)
      if kind == 95 then return Event("stderr", data, stream) end if
      return Event("data", data, 0)
    end if

    if kind == 93 then
      r = wire.reader(_slice(packet, 1, len(packet) - 1))
      recipient = wire.readU32(r)
      amount = wire.readU32(r)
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

    // Transport-level messages are session-transparent and must be ignored
    // (RFC 4253 11.2 to 11.4). OpenSSH sends SSH_MSG_IGNORE chaff while a
    // password is typed in an interactive session; treating IGNORE as a close
    // ended the session right after a sudo prompt and dropped its output.
    if kind == 1 then return Event("close", bytes(0), ch.exitCode) end if
    // Types 2 (IGNORE), 3 (DEBUG) and 4 (UNIMPLEMENTED) fall through here.
  end while
end function

function close(ch)
  if ch == void or ch.closed then return 0 end if
  ch.closed = true
  payload = wire.byte(97) + wire.u32(ch.remoteId)
  // A close packet on a connection the server already dropped cannot be
  // delivered; that is not an application error.
  try(transport.send(ch.transport, payload))
  return 0
end function
