// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
import mcp.pipe as pipe
import std.bytes as b
import std.crypto as crypto
import std.string as str
import std.time as time

function expect(condition, message)
  if not condition then return error(1, message) end if
  print "[OK]   " + message
  return true
end function

function client(name)
  connection = pipe.connect(name)
  messages = ["ping", str.repeat("fixture", 4000)]
  for each message in messages
    result = try(pipe.exchange(connection, message))
    if typeof(result) == "error" or result != message then
      pipe.disconnect(connection)
      return error(1, "wrong named pipe response")
    end if
    // The test server uses a short partial-line timeout. Waiting longer here
    // must not expire a healthy but idle MCP connection.
    if message == "ping" then time.sleep(500) end if
  end for
  pipe.disconnect(connection)
  return true
end function

function main(args)
  name = "MiniSecureSSHClient.test." + b.toHex(crypto.secureRandom(8))
  server = pipe.start(name, 200)
  for generation = 1 to 2
    worker = Thread(client, "pipe-test-client")
    expect(worker.Start(name), "client starts")
    take = 0
    deadline = time.ticks() + 5000
    while take < 2 and time.ticks() < deadline
      request = pipe.take(server)
      if typeof(request) == "struct" then
        expect(request.generation == generation, "same connection retains its generation")
        expect(str.startsWith(request.client, "PID "), "pipe reports local process identity")
        expect(pipe.active(server, request.generation), "request belongs to the current connection")
        pipe.respond(request, request.line)
        take = take + 1
      else
        time.sleep(10)
      end if
    end while
    expect(take == 2, "short and multi-buffer lines reached the server")
    expect(worker.Join(2500), "client received responses")
    expect(worker.Result() == true, "responses retain exact framing")
    worker.Close()
  end for
  pipe.stop(server)
  print "mcp pipe: all checks passed"
  return 0
end function
