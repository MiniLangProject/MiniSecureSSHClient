// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
// Exercises the Windows CNG one-shot GCM path with SSH-sized packet bodies.
import std.bytes as b
import std.crypto as crypto
import crypto.gcm as gcm
import std.concurrent.channel as ch

struct Job
  id,
  results
end struct

function worker(job)
  print "GCM worker " + job.id + " started"
  key = crypto.secureRandom(32)
  aad = bytes(4, 0)
  nonce = bytes(12, 0)
  for i = 1 to 200
    b.writeU32LE(nonce, 8, job.id * 2000 + i)
    length = 16 * (1 + (i % 12))
    plain = bytes(length, i % 256)
    sealed = gcm.seal(key, nonce, plain, aad, 16)
    if typeof(sealed) == "error" then
      job.results.send("GCM seal failed at packet " + i + ", length " + length)
      return 0
    end if
    opened = gcm.open(key, nonce, sealed, aad, 16)
    if typeof(opened) == "error" or not crypto.constantTimeEquals(opened, plain) then
      job.results.send("GCM open failed at packet " + i + ", length " + length)
      return 0
    end if
  end for
  job.results.send("OK")
  print "GCM worker " + job.id + " done"
  return 0
end function

function main(args)
  results = ch.Channel.new(4)
  workers = []
  for i = 1 to 2
    thread = Thread(worker, "gcm-test")
    if not thread.Start(Job(i, results)) then return error(1, "cannot start GCM thread") end if
    workers = workers + [thread]
  end for
  for i = 1 to 2
    result = results.receiveFor(10000)
    if not result.received then return error(1, "concurrent GCM worker timed out") end if
    if result.value != "OK" then return error(1, "concurrent " + result.value) end if
  end for
  for each thread in workers
    thread.Join()
    thread.Close()
  end for
  print "[OK] 400 concurrent SSH-sized AES-GCM encrypt/decrypt round trips"
  return 0
end function
