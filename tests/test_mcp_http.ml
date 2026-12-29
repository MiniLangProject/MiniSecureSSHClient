/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

import mcp.http as http
import std.time as time

function main(args)
  server = try(http.start(42872))
  print "READY"
  deadline = time.ticks() + 60000
  served = 0
  while time.ticks() < deadline and served < 5
    request = http.take(server)
    if typeof(request) == "struct" then
      if served == 0 or served == 3 then http.authorize(server, request.generation) end if
      // The first ping is cancelled after dispatch but before we reply.
      if served == 1 then
        print "DISPATCHED"
        time.sleep(250)
      end if
      http.respond(request, "{\"jsonrpc\":\"2.0\",\"id\":1,\"result\":{}}")
      served = served + 1
    end if
    time.sleep(10)
  end while
  http.stop(server)
  if served != 5 then return error(1, "expected five authorized requests") end if
  // AI Off -> Read must also work when accept was blocked on an idle port.
  again = http.start(42872)
  http.stop(again)
  print "SERVED"
  return 0
end function
