// Application-level SSH session: a channel plus a background reader thread, so
// the GUI thread never blocks on the network. The reader only stores data; the
// GUI drains it with `feed`, and all writes are serialized by the transport.
package app.channel

import std.bytes as b
import std.string as str
import std.threading as threading
import ssh.session as sshsess
import ssh.transport as transport

const ERR = 470

struct SshSession
  channel,
  lock,
  incoming,
  events,
  state,
  errorText,
  reader,
  columns,
  rows,
  sawEnd
end struct

function _error(message)
  return error(ERR, "app.session: " + message)
end function

// Reader thread entry point. Runs until the channel closes or the transport
// fails; both are reported through `state` and `events`.

function readerLoop(sess)
  while true
    event = try(sshsess.read(sess.channel))
    if typeof(event) == "error" then
      synchronized(sess.lock)
        // A reset or abort means the peer is gone. For an interactive shell that
        // is the normal way some servers end the connection, so it is reported
        // as a close (with the Winsock code) instead of a session failure.
        dropped = str.contains(event.message, "10053") or str.contains(event.message, "10054")
        if sess.state == "closing" or sess.state == "closed" or sess.sawEnd then
          sess.state = "closed"
          sess.events = sess.events + ["close:0"]
        else if dropped then
          sess.state = "closed"
          sess.events = sess.events + ["close:reset"]
        else
          sess.state = "failed"
          sess.errorText = event.message
          sess.events = sess.events + ["error:" + event.message]
        end if
      end synchronized
      return 0
    end if

    synchronized(sess.lock)
      if event.kind == "data" or event.kind == "stderr" then
        sess.incoming = sess.incoming + [event.data]
      else if event.kind == "exit" then
        sess.sawEnd = true
        sess.events = sess.events + ["exit:" + event.code]
      else if event.kind == "eof" then
        sess.sawEnd = true
        sess.events = sess.events + ["eof"]
      else if event.kind == "close" then
        sess.sawEnd = true
        sess.events = sess.events + ["close:" + event.code]
        sess.state = "closed"
      end if
    end synchronized

    if event.kind == "close" then return 0 end if
  end while
end function

function start(channel)
  if channel == void then return _error("start needs an open channel") end if
  // This function must never be inlined into another module: the compiler
  // resolves `Thread` entry points per module, and an inlined copy would lose
  // the top-level `readerLoop` binding. A loop marks it as non-inlinable.
  guard = 0
  while guard < 1
    guard = guard + 1
  end while
  lock = try(threading.Lock.new())
  if typeof(lock) == "error" then return lock end if
  sess = SshSession(channel, lock, [], [], "open", "", void, 0, 0, false)
  reader = Thread(readerLoop, "ssh-reader")
  if typeof(reader) == "error" then return reader end if
  sess.reader = reader
  if not reader.Start(sess) then return _error("cannot start the reader thread") end if
  return sess
end function

// Concatenates and clears the received bytes. Safe on the GUI thread.
function feed(sess)
  if sess is void then return bytes(0) end if
  data = bytes(0)
  synchronized(sess.lock)
    for each chunk in sess.incoming
      data = data + chunk
    end for
    sess.incoming = []
  end synchronized
  return data
end function

// Returns queued status events ("exit:0", "close:0", "error:...") and clears
// the queue.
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
  return sess.state
end function

function errorMessage(sess)
  if sess is void then return "" end if
  return sess.errorText
end function

function isOpen(sess)
  if sess is void then return false end if
  return sess.state == "open"
end function

// Remote terminal size in columns and rows, from the last resize.
function dimensions(sess)
  if sess is void then return [0, 0] end if
  return [sess.columns, sess.rows]
end function

function send(sess, data)
  if not isOpen(sess) then return _error("session is not open") end if
  if typeof(data) == "string" then data = bytes(data) end if
  written = try(sshsess.write(sess.channel, data))
  if typeof(written) == "error" then return written end if
  return written
end function

// Bytes written locally that the server has not accepted yet (its window is
// exhausted). Zero for normal interactive input.
function pending(sess)
  if sess is void then return 0 end if
  return sshsess.pendingBytes(sess.channel)
end function

function resize(sess, columns, rows)
  if not isOpen(sess) then return 0 end if
  sess.columns = columns
  sess.rows = rows
  sent = try(sshsess.resize(sess.channel, columns, rows))
  if typeof(sent) == "error" then return sent end if
  return 0
end function

// Closes the channel and the socket. The reader thread ends on its own when
// the socket goes away; it is not joined so the GUI never blocks.
function close(sess)
  if sess is void then return 0 end if
  synchronized(sess.lock)
    if sess.state == "open" then sess.state = "closing" end if
  end synchronized
  sshsess.close(sess.channel)
  transport.close(sess.channel.transport)
  synchronized(sess.lock)
    sess.state = "closed"
  end synchronized
  return 0
end function

function dispose(sess)
  if sess is void then return 0 end if
  close(sess)
  if sess.reader is void then return 0 end if
  sess.reader.Close()
  return 0
end function
