// Entry point of the stdio MCP bridge. The MCP client starts this process; it
// relays tool calls to the running GUI and never touches the vault itself.
import mcp.bridge as bridge

function main(args)
  return bridge.serve()
end function
