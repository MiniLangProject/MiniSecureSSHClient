/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ssh.metrics

import std.threading as threading

const TERMINAL_UP = 0
const TERMINAL_DOWN = 1
const SFTP_UP = 2
const SFTP_DOWN = 3
const INTERVAL_MS = 1000
const HISTORY_MS = 120000
const HISTORY_SIZE = HISTORY_MS div INTERVAL_MS + 1
const PROBE_INTERVAL_MS = 4000
const PROBE_TIMEOUT_MS = 10000

struct Sample
  timestamp,
  ping,
  up,
  down,
  sftpUp,
  sftpDown
end struct

struct Meter
  lock,
  totals,
  previous,
  sampledAt,
  history,
  next = 0,
  count = 0,
  probeAt = -1,
  replyAt = -1,
  rtt = void
end struct

function create(now)
  return Meter(threading.Lock.new(), [0, 0, 0, 0], [0, 0, 0, 0], now, array(HISTORY_SIZE))
end function

// Counters record successfully sent terminal bytes, received terminal
// bytes and SFTP file contents in each direction without retaining data.
function record(meter, index, amount)
  if meter is void or amount <= 0 then return 0 end if
  synchronized(meter.lock)
    meter.totals[index] = meter.totals[index] + amount
  end synchronized
  return 0
end function

function beginProbe(meter, now)
  synchronized(meter.lock)
    // SSH global replies are ordered and untagged. Never send another
    // request while an earlier reply can still arrive.
    if meter.probeAt >= 0 then return false end if
    meter.probeAt = now
    return true
  end synchronized
end function

function receiveProbe(meter, now)
  synchronized(meter.lock)
    if meter.probeAt < 0 then return 0 end if
    elapsed = now - meter.probeAt
    meter.probeAt = -1
    if elapsed <= PROBE_TIMEOUT_MS then
      meter.replyAt = now
      meter.rtt = elapsed
    end if
  end synchronized
  return 0
end function

// The UI thread owns sampling and history. Lock only to copy counters
// and the latest RTT, and never hold this lock across I/O or drawing.
function sample(meter, now, connected)
  elapsed = now - meter.sampledAt
  if elapsed < INTERVAL_MS then return false end if
  totals = []
  ping = void
  synchronized(meter.lock)
    totals = [meter.totals[0], meter.totals[1], meter.totals[2], meter.totals[3]]
    if connected and meter.replyAt >= 0 and now - meter.replyAt <= PROBE_TIMEOUT_MS then ping = meter.rtt end if
  end synchronized
  up = (totals[0] - meter.previous[0]) * 1000 div elapsed
  down = (totals[1] - meter.previous[1]) * 1000 div elapsed
  fileUp = (totals[2] - meter.previous[2]) * 1000 div elapsed
  fileDown = (totals[3] - meter.previous[3]) * 1000 div elapsed
  meter.previous = totals
  meter.sampledAt = now
  meter.history[meter.next] = Sample(now, ping, up + fileUp, down + fileDown, fileUp, fileDown)
  meter.next = (meter.next + 1) % HISTORY_SIZE
  if meter.count < HISTORY_SIZE then meter.count = meter.count + 1 end if
  return true
end function

function at(meter, position)
  return meter.history[(meter.next + HISTORY_SIZE - meter.count + position) % HISTORY_SIZE]
end function
