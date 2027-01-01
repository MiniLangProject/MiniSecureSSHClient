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

// Maximum bytes delivered to the terminal in one feed call.
const FEED_BYTES = 16384
// Capacity in bytes of the outgoing terminal queue.
const QUEUE_LIMIT = 1048576

#if TARGET_OS == "windows"
// Move a contiguous slice between the Windows ring buffer and a byte array.
// @param dest Destination address with room for the requested byte count.
// @param source Address of the first byte to copy.
// @param count Number of bytes to copy.
extern function _copy(dest as ptr, source as ptr, count as i64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
#elif TARGET_OS == "linux"
// Copy a possibly overlapping span of bytes with the Linux C library.
// @param dest Destination address with room for the requested byte count.
// @param source Address of the first byte to copy.
// @param count Number of bytes to copy.
// @returns The destination address.
extern function _copy(dest as ptr, source as ptr, count as i64) from "libc.so.6" symbol "memmove" returns ptr
#elif TARGET_OS == "minux"
// Move a contiguous ring segment using the MinUX C library.
// @param dest Destination address with room for the requested byte count.
// @param source Address of the first byte to copy.
// @param count Number of bytes to copy.
// @returns The destination address.
extern function _copy(dest as ptr, source as ptr, count as i64) from "libc.so.1" symbol "memmove" returns ptr
#endif

// Fixed-capacity FIFO with wraparound reads and writes.
struct ByteRing
  // Backing storage whose length determines the capacity.
  data,
  // Offset of the first unread byte.
  start,
  // Number of queued bytes, including any wrapped segment.
  used
end struct

// Worker threads and shared queues for one interactive SSH tab.
struct SshSession
  // SSH channel carrying the pseudo-terminal traffic.
  channel,
  // Serializes access to buffers, state and pending control messages.
  lock,
  // Signals the writer when data or control work becomes available.
  wake,
  // Server output waiting for the terminal to drain it.
  incoming,
  // Local input waiting for the writer to send it.
  outgoing,
  // Pending exit status and end-of-stream notifications.
  events,
  // Lifecycle state shared by the reader, writer and UI.
  state,
  // Diagnostic recorded when a worker fails.
  errorText,
  // Thread that receives and dispatches remote channel events.
  reader,
  // Thread that sends queued input and window updates.
  writer,
  // Most recently requested terminal width in cells.
  columns,
  // Most recently requested terminal height in cells.
  rows,
  // Whether the writer still needs to send a window change.
  resizePending,
  // Consumed receive bytes awaiting a window credit update.
  credit,
  // Whether an exit or EOF event has already been queued.
  sawEnd
end struct

// Build a session error with the channel subsystem prefix.
// @param message Diagnostic describing the failure.
function _error(message)
  return error(470, "app.session: " + message)
end function

// Append the entire byte slice or return false without modifying the queue.
// @param ring Circular queue whose read or write cursor will advance.
// @param data Bytes to append as a single unit.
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

// Remove up to the requested byte count in FIFO order.
// @param ring Circular queue whose read or write cursor will advance.
// @param limit Maximum bytes to remove from the ring.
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

// Receive channel events and buffer terminal data until the peer closes.
// @param sess Interactive SSH session shared by the reader and writer.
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

// Run the receive worker and report termination to the tab.
// @param sess Interactive SSH session shared by the reader and writer.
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

// Drain pending input, resize requests and receive credits on the transport.
// @param sess Interactive SSH session shared by the reader and writer.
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

// Run the send worker and propagate failures to the session.
// @param sess Interactive SSH session shared by the reader and writer.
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

// Wrap an open SSH channel in bounded queues and start both workers.
// @param channel Open SSH session channel to manage.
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

// Drain a batch of server output and optionally restore receive credit.
// @param sess Interactive SSH session shared by the reader and writer.
// @param autoCredit Whether to replenish the channel receive window automatically.
function feed(sess, autoCredit = true)
  if sess is void then return bytes(0) end if
  data = bytes(0)
  synchronized(sess.lock)
    data = _ringTake(sess.incoming, FEED_BYTES)
  end synchronized
  if autoCredit then consume(sess, len(data)) end if
  return data
end function

// Schedule a receive window adjustment after processing buffered bytes.
// @param sess Interactive SSH session shared by the reader and writer.
// @param count Number of bytes consumed by the application.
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

// Check whether the terminal has unread server output.
// @param sess Interactive SSH session shared by the reader and writer.
function hasOutput(sess)
  if sess is void then return false end if
  synchronized(sess.lock)
    return sess.incoming.used > 0
  end synchronized
end function

// Return the queued status events and clear the session event list.
// @param sess Interactive SSH session shared by the reader and writer.
function takeEvents(sess)
  if sess is void then return [] end if
  events = []
  synchronized(sess.lock)
    events = sess.events
    sess.events = []
  end synchronized
  return events
end function

// Read the synchronized lifecycle state, treating an absent session as closed.
// @param sess Interactive SSH session shared by the reader and writer.
function state(sess)
  if sess is void then return "closed" end if
  synchronized(sess.lock)
    return sess.state
  end synchronized
end function

// Return the last worker diagnostic or an empty string.
// @param sess Interactive SSH session shared by the reader and writer.
function errorMessage(sess)
  if sess is void then return "" end if
  synchronized(sess.lock)
    return sess.errorText
  end synchronized
end function

// Test whether the tab still accepts terminal input.
// @param sess Interactive SSH session shared by the reader and writer.
function isOpen(sess)
  return state(sess) == "open"
end function

// Return the requested column and row counts as a pair.
// @param sess Interactive SSH session shared by the reader and writer.
function dimensions(sess)
  if sess is void then return [0, 0] end if
  synchronized(sess.lock)
    return [sess.columns, sess.rows]
  end synchronized
end function

// Enqueue terminal input and return the number of bytes accepted.
// @param sess Interactive SSH session shared by the reader and writer.
// @param data UTF-8 input or raw terminal bytes for the remote shell.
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

// Count unsent bytes in both the local queue and the SSH channel.
// @param sess Interactive SSH session shared by the reader and writer.
function pending(sess)
  if sess is void then return 0 end if
  synchronized(sess.lock)
    return sess.outgoing.used + sshsess.pendingBytes(sess.channel)
  end synchronized
end function

// Coalesce a terminal size change for the send worker.
// @param sess Interactive SSH session shared by the reader and writer.
// @param columns New terminal width in cells.
// @param rows New terminal height in cells.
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

// Request shutdown, interrupt transport I/O and wake the writer.
// @param sess Interactive SSH session shared by the reader and writer.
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

// Request closure and release the reader thread handle.
// @param sess Interactive SSH session shared by the reader and writer.
function dispose(sess)
  if sess is void then return 0 end if
  close(sess)
  sess.reader.Close()
  return 0
end function
