/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

import ssh.metrics as metrics

function expect(ok, label)
  if not ok then return error(1, label) end if
  print "[OK]   " + label
end function

function main(args)
  meter = metrics.create(10000)
  expect(metrics.beginProbe(meter, 10010), "the first RTT probe starts")
  expect(not metrics.beginProbe(meter, 10015), "an outstanding request prevents an ambiguous second probe")
  metrics.receiveProbe(meter, 10034)
  metrics.record(meter, metrics.TERMINAL_UP, 400)
  metrics.record(meter, metrics.TERMINAL_DOWN, 600)
  metrics.record(meter, metrics.SFTP_UP, 2000)
  metrics.record(meter, metrics.SFTP_DOWN, 5000)
  expect(not metrics.sample(meter, 10500, true), "subinterval updates do not distort the rate")
  expect(metrics.sample(meter, 12000, true), "irregular sampling uses the actual interval")
  first = metrics.at(meter, 0)
  expect(first.up == 1200 and first.down == 2800, "total rates include both directions of terminal and SFTP payload")
  expect(first.sftpUp == 1000 and first.sftpDown == 2500, "SFTP rates are counted separately")
  expect(first.ping == 24, "SSH round-trip latency comes from the matching reply")
  expect(metrics.beginProbe(meter, 15500), "a new probe can start after a reply")
  metrics.sample(meter, 22000, true)
  next = metrics.at(meter, 1)
  expect(next.up == 0 and next.down == 0, "idle rates fall to zero")
  expect(next.ping is void, "an old RTT expires while the next reply is outstanding")
  expect(not metrics.beginProbe(meter, 26500), "a timed-out reply stays reserved until it arrives")
  metrics.receiveProbe(meter, 26500)
  metrics.sample(meter, 27000, true)
  expect(metrics.at(meter, 2).ping is void, "a late reply cannot appear as a fresh latency reading")
  expect(metrics.beginProbe(meter, 27001), "the late reply frees the probe slot")
  metrics.receiveProbe(meter, 27006)
  metrics.sample(meter, 28000, false)
  expect(metrics.at(meter, 3).ping is void, "disconnected sessions have no current RTT")
  for i = 1 to 200
    metrics.sample(meter, 28000 + i * 1000, false)
  end for
  expect(meter.count == metrics.HISTORY_SIZE, "history has a fixed capacity")
  expect(metrics.at(meter, 0).timestamp == meter.sampledAt - metrics.HISTORY_MS, "history retains the last two minutes in order")
  expect(meter.previous[2] == 2000 and meter.previous[3] == 5000, "history turnover retains session totals")
  return 0
end function
