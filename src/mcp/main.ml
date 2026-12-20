/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Entry point of the stdio MCP bridge. The MCP client starts this process; it
// relays tool calls to the running GUI and never touches the vault itself.
import mcp.bridge as bridge

// @internal
function main(args)
  return bridge.serve()
end function
