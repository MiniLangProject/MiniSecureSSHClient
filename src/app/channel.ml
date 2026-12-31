/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Network and buffer ownership for an interactive tab. The reader and writer
// wait on the network. The GUI only enqueues and drains bounded byte rings.
package app.channel

import std.crypto as crypto
import std.string as str
import std.threading as threading
import std.time as time
import ssh.metrics as metrics
import ssh.session as sshsess
import ssh.transport as transport

const FEED_BYTES = 16384
const QUEUE_LIMIT = 1048576

#if TARGET_OS == "windows"
extern function _copy(dest as ptr, source as ptr, count as i64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
#elif TARGET_OS == "linux"
extern function _copy(dest as ptr, source as ptr, count as i64) from "libc.so.6" symbol "memmove" returns ptr
#elif TARGET_OS == "minux"
extern function _copy(dest as ptr, source as ptr, count as i64) from "libc.so.1" symbol "memmove" returns ptr
#endif

struct ByteRing
  data,
  start,
  used
end struct

struct SshSession
  channel,
  lock,
  wake,
  incoming,
  outgoing,
  events,
  state,
  errorText,
  reader,
  writer,
  columns,
  rows,
  resizePending,
  credit,
  sawEnd
end struct

function _error(message)
  return error(470, "app.session: " + message)
end function

function _ringWrite(ring, data)
  if len(data) > len(ring.data) - ring.used then return false end if
  position = (ring.start + ring.used) % len(ring.data)
  first = len(ring.data) - position
  if first > len(data) then first = len(data) end if
  if first > 0 then _copy(nativeBytesPtr(ring.data) + position, nativeBytesPtr(data), first) end if
  rest = len(data) - first
  if rest > 0 then _copy(nativeBytesPtr(ring.data), nativeBytesPtr(data) + first, rest) end if
  ring.used = ring.used + len(data)
  return true
end function

function _ringTake(ring, limit)
  n = ring.used
  if n > limit then n = limit end if
  if n == 0 then return bytes(0) end if
  data = bytes(n)
  first = len(ring.data) - ring.start
  if first > n then first = n end if
  _copy(nativeBytesPtr(data), nativeBytesPtr(ring.data) + ring.start, first)
  if n > first then _copy(nativeBytesPtr(data) + first, nativeBytesPtr(ring.data), n - first) end if
  ring.start = (ring.start + n) % len(ring.data)
  ring.used = ring.used - n
  return data
end function

function _readLoop(sess)
  while true
    event = sshsess.read(sess.channel, false, true)
    synchronized(sess.lock)
      if event.kind == "data" or event.kind == "stderr" then
        accepted = _ringWrite(sess.incoming, event.data)
        if not accepted then return _error("receive queue is full") end if
        metrics.record(sess.channel.meter, metrics.TERMINAL_DOWN, len(event.data))
      else if event.kind == "probe" then
        metrics.receiveProbe(sess.channel.meter, time.ticks())
      else if event.kind == "exit" and not sess.sawEnd then
        sess.events = sess.events + ["exit:" + event.code]
        sess.sawEnd = true
      else if event.kind == "eof" and not sess.sawEnd then
        sess.events = sess.events + ["eof"]
        sess.sawEnd = true
      else if event.kind == "close" then
        if typeof(event.code) == "int" then return event.code end if
        return 0
      end if
    end synchronized
    sess.wake.Set()
  end while
end function

function readerLoop(sess)
  result = try(_readLoop(sess))
  synchronized(sess.lock)
    if typeof(result) == "error" then
#if TARGET_OS == "linux"
      dropped = str.endsWith(result.message, "recv failed (103)") or str.endsWith(result.message, "recv failed (104)")
#elif TARGET_OS == "minux"
      dropped = false
#else
      dropped = str.contains(result.message, "10053") or str.contains(result.message, "10054")
#endif
      if sess.errorText != "" or (sess.state == "open" and not sess.sawEnd and not dropped) then
        sess.state = "failed"
        if sess.errorText == "" then sess.errorText = result.message end if
        sess.events = sess.events + ["error:" + sess.errorText]
      else
        sess.state = "closed"
        if dropped and not sess.sawEnd then
          sess.errorText = result.message
          sess.events = sess.events + ["close:reset"]
        else
          sess.events = sess.events + ["close:0"]
        end if
      end if
    else
      sess.state = "closed"
      sess.events = sess.events + ["close:" + result]
    end if
  end synchronized
  transport.interrupt(sess.channel.transport)
  sess.wake.Set()
  sess.writer.Join()
  sess.writer.Close()
  transport.close(sess.channel.transport)
  crypto.secureZero(sess.outgoing.data)
  sess.wake.Close()
  return 0
end function

function _writeLoop(sess)
  nextProbe = time.ticks()
  while true
    data = bytes(0)
    credit = 0
    resized = false
    columns = 0
    rows = 0
    synchronized(sess.lock)
      if sess.state != "open" then return 0 end if
      credit = sess.credit
      sess.credit = 0
      resized = sess.resizePending
      sess.resizePending = false
      columns = sess.columns
      rows = sess.rows
      if sshsess.pendingBytes(sess.channel) <= sshsess.MAX_OUTGOING - FEED_BYTES then
        data = _ringTake(sess.outgoing, FEED_BYTES)
      end if
    end synchronized
    now = time.ticks()
    if now >= nextProbe then
      nextProbe = now + metrics.PROBE_INTERVAL_MS
      if metrics.beginProbe(sess.channel.meter, now) then sshsess.sendProbe(sess.channel) end if
    end if
    if credit > 0 then sshsess.consume(sess.channel, credit) end if
    if resized then sshsess.resize(sess.channel, columns, rows) end if
    if len(data) > 0 then
      sent = try(sshsess.write(sess.channel, data))
      crypto.secureZero(data)
      if typeof(sent) == "error" then return sent end if
    else
      sess.wake.WaitFor(25)
    end if
  end while
end function

function writerLoop(sess)
  result = try(_writeLoop(sess))
  if typeof(result) == "error" then
    synchronized(sess.lock)
      if sess.state == "open" then sess.errorText = result.message end if
    end synchronized
    transport.interrupt(sess.channel.transport)
  end if
  return 0
end function

function start(channel)
  if channel is void then return _error("start needs an open channel") end if
  // Keep the thread constructors in this module so their entry names resolve.
  guard = 0
  while guard < 1
    guard = guard + 1
  end while
  transport.setDeadline(channel.transport, 0)
  channel.meter = metrics.create(time.ticks())
  lock = threading.Lock.new()
  wake = threading.Event.new(false, false)
  input = ByteRing(bytes(sshsess.CHANNEL_WINDOW), 0, 0)
  output = ByteRing(bytes(QUEUE_LIMIT), 0, 0)
  reader = Thread(readerLoop, "ssh-reader")
  writer = Thread(writerLoop, "ssh-writer")
  sess = SshSession(channel, lock, wake, input, output, [], "open", "", reader, writer, 0, 0, false, 0, false)
  if not writer.Start(sess) then
    wake.Close()
    writer.Close()
    reader.Close()
    return _error("cannot start the writer thread")
  end if
  if not reader.Start(sess) then
    close(sess)
    writer.Join()
    wake.Close()
    writer.Close()
    reader.Close()
    return _error("cannot start the reader thread")
  end if
  return sess
end function

function feed(sess, autoCredit = true)
  if sess is void then return bytes(0) end if
  data = bytes(0)
  synchronized(sess.lock)
    data = _ringTake(sess.incoming, FEED_BYTES)
  end synchronized
  if autoCredit then consume(sess, len(data)) end if
  return data
end function

function consume(sess, count)
  if sess is void or count <= 0 then return 0 end if
  synchronized(sess.lock)
    if sess.state == "open" then
      sess.credit = sess.credit + count
      sess.wake.Set()
    end if
  end synchronized
  return 0
end function

function hasOutput(sess)
  if sess is void then return false end if
  synchronized(sess.lock)
    return sess.incoming.used > 0
  end synchronized
end function

function takeEvents(sess)
  if sess is void then return [] end if
  events = []
  synchronized(sess.lock)
    events = sess.events
    sess.events = []
  end synchronized
  return events
end function

function state(sess)
  if sess is void then return "closed" end if
  synchronized(sess.lock)
    return sess.state
  end synchronized
end function

function errorMessage(sess)
  if sess is void then return "" end if
  synchronized(sess.lock)
    return sess.errorText
  end synchronized
end function

function isOpen(sess)
  return state(sess) == "open"
end function

function dimensions(sess)
  if sess is void then return [0, 0] end if
  synchronized(sess.lock)
    return [sess.columns, sess.rows]
  end synchronized
end function

function send(sess, data)
  if sess is void then return _error("session is not open") end if
  if typeof(data) == "string" then data = bytes(data) end if
  if typeof(data) != "bytes" then return _error("send expects bytes") end if
  synchronized(sess.lock)
    if sess.state != "open" then return _error("session is not open") end if
    if not _ringWrite(sess.outgoing, data) then return _error("send queue is full") end if
    sess.wake.Set()
  end synchronized
  return len(data)
end function

function pending(sess)
  if sess is void then return 0 end if
  synchronized(sess.lock)
    return sess.outgoing.used + sshsess.pendingBytes(sess.channel)
  end synchronized
end function

function resize(sess, columns, rows)
  if sess is void then return 0 end if
  synchronized(sess.lock)
    if sess.state != "open" then return 0 end if
    sess.columns = columns
    sess.rows = rows
    sess.resizePending = true
    sess.wake.Set()
  end synchronized
  return 0
end function

function close(sess)
  if sess is void then return 0 end if
  synchronized(sess.lock)
    if sess.state == "open" then
      sess.state = "closing"
      transport.interrupt(sess.channel.transport)
      sess.wake.Set()
    end if
  end synchronized
  return 0
end function

function dispose(sess)
  if sess is void then return 0 end if
  close(sess)
  sess.reader.Close()
  return 0
end function
