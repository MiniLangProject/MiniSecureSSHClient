/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

package ssh.metrics

import std.threading as threading

// Counter index for bytes sent to the interactive shell.
const TERMINAL_UP = 0
// Counter index for bytes received from the interactive shell.
const TERMINAL_DOWN = 1
// Counter index for uploaded SFTP data.
const SFTP_UP = 2
// Counter index for downloaded SFTP data.
const SFTP_DOWN = 3
// Minimum elapsed time between rate samples in milliseconds.
const INTERVAL_MS = 1000
// Duration represented by the rolling graphs in milliseconds.
const HISTORY_MS = 120000
// Number of sample slots in the circular history.
const HISTORY_SIZE = HISTORY_MS div INTERVAL_MS + 1
// Desired spacing between SSH round-trip requests in milliseconds.
const PROBE_INTERVAL_MS = 4000
// Maximum reply latency retained as a valid ping sample.
const PROBE_TIMEOUT_MS = 10000

// Point in time containing latency and transfer rates for one tab.
struct Sample
  // Monotonic sample time in milliseconds.
  timestamp,
  // Round-trip measurement in milliseconds, or void if no recent reply is available.
  ping,
  // Combined terminal and SFTP upload rate in bytes per second.
  up,
  // Combined terminal and SFTP download rate in bytes per second.
  down,
  // Upload rate attributable to SFTP, in bytes per second.
  sftpUp,
  // Download rate attributable to SFTP, in bytes per second.
  sftpDown
end struct

// Per-session transfer counters, sample history and latency state.
struct Meter
  // Protects worker updates to byte counters and pending probes.
  lock,
  // Cumulative bytes for each terminal and SFTP direction.
  totals,
  // Counter values used as the baseline for the next sample.
  previous,
  // Monotonic timestamp of the last accepted sample.
  sampledAt,
  // Fixed-size ring of recent throughput and latency samples.
  history,
  // Slot that will receive the next measurement.
  next = 0,
  // Number of valid history slots, capped at the ring capacity.
  count = 0,
  // Send time of the outstanding SSH probe, negative when idle.
  probeAt = -1,
  // Time of the most recent usable probe reply.
  replyAt = -1,
  // Latest valid round-trip duration in milliseconds.
  rtt = void
end struct

// Initialize a session meter with a zero baseline at the supplied time.
// @param now Monotonic timestamp in milliseconds.
function create(now)
  return Meter(threading.Lock.new(), [0, 0, 0, 0], [0, 0, 0, 0], now, array(HISTORY_SIZE))
end function

// Counters record successfully sent terminal bytes, received terminal
// bytes and SFTP file contents in each direction without retaining data.
// @param meter Session meter shared by the terminal and file transfers.
// @param index Traffic counter identifying the source and direction.
// @param amount Number of additional payload bytes.
function record(meter, index, amount)
  if meter is void or amount <= 0 then return 0 end if
  synchronized(meter.lock)
    meter.totals[index] = meter.totals[index] + amount
  end synchronized
  return 0
end function

// Reserve the next untagged SSH reply slot if no probe is pending.
// @param meter Session meter shared by the terminal and file transfers.
// @param now Monotonic timestamp in milliseconds.
function beginProbe(meter, now)
  synchronized(meter.lock)
    // SSH global replies are ordered and untagged. Never send another
    // request while an earlier reply can still arrive.
    if meter.probeAt >= 0 then return false end if
    meter.probeAt = now
    return true
  end synchronized
end function

// Match the pending probe reply and discard measurements past the timeout.
// @param meter Session meter shared by the terminal and file transfers.
// @param now Monotonic timestamp in milliseconds.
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
// @param meter Session meter shared by the terminal and file transfers.
// @param now Monotonic timestamp in milliseconds.
// @param connected Whether this tab still has a live SSH connection.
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

// Return a retained sample by zero-based position from oldest to newest.
// @param meter Session meter shared by the terminal and file transfers.
// @param position Zero-based sample position in chronological order.
function at(meter, position)
  return meter.history[(meter.next + HISTORY_SIZE - meter.count + position) % HISTORY_SIZE]
end function
