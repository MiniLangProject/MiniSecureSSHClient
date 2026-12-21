/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// stdio MCP server: a thin process that speaks JSON-RPC 2.0 on stdin/stdout and
// forwards tool calls to the running GUI over the local named pipe. It holds no
// vault, no key and no password; it cannot answer a tool call while the GUI is
// closed or the vault is locked.
package mcp.bridge

import std.ds.hashmap as hm
import std.string as str
import mcp.pipe as pipe
import mcp.protocol as protocol

// @internal
const PIPE_NAME = protocol.PIPE_NAME
// @internal
const STD_INPUT_HANDLE = -10
// @internal
const STD_OUTPUT_HANDLE = -11
// @internal
const HINT = " Start MiniSecureSSHClient, unlock the vault and enable the KI toolbar mode."

// @internal
extern function GetStdHandle(which as int) from "kernel32.dll" returns ptr

// Connected pipe client, or void while the bridge has none.
_client = void
// Text of the last failed connection attempt.
_lastError = "MiniSecureSSHClient is not running or the vault is locked."

// MiniLang re-raises an error value that a function returns, so this helper
// reports failure by returning void and keeps the text in `_lastError`.
function _clientOrConnect()
  global _client
  global _lastError
  if typeof(_client) == "struct" then return _client end if
  connected = try(pipe.connect(PIPE_NAME))
  if typeof(connected) == "error" then
    _lastError = connected.message
    return void
  end if
  _client = connected
  return _client
end function

// Forwards the original request line so the GUI sees the exact JSON and can
// log it unchanged. A dead pipe is dropped so the next call reconnects.
// @internal
function _forward(line, id)
  global _client
  global _lastError
  client = _clientOrConnect()
  if client is void then
    return protocol.ok(id, protocol.textResult(_lastError + HINT, true))
  end if
  answer = try(pipe.exchange(client, line))
  if typeof(answer) == "error" then
    pipe.disconnect(client)
    _client = void
    _lastError = answer.message
    return protocol.ok(id, protocol.textResult(answer.message + HINT, true))
  end if
  return answer
end function

// @internal
function _handle(line)
  call = try(protocol.parse(line))
  if typeof(call) == "error" then
    return protocol.failure(void, protocol.PARSE_ERROR, call.message)
  end if
  if call.method == "initialize" then return protocol.ok(call.id, protocol.initializeResult()) end if
  if call.method == "tools/list" then return protocol.ok(call.id, protocol.toolsResult()) end if
  if call.method == "ping" then return protocol.ok(call.id, hm.HashMap.new()) end if
  if call.method == "tools/call" then return _forward(line, call.id) end if
  if typeof(call.id) == "void" then return "" end if
  return protocol.failure(call.id, protocol.METHOD_NOT_FOUND, "method not supported: " + call.method)
end function

// Runs the stdio JSON-RPC loop that forwards tool calls to the GUI.
function serve()
  global _client
  inputHandle = GetStdHandle(STD_INPUT_HANDLE)
  outputHandle = GetStdHandle(STD_OUTPUT_HANDLE)
  if inputHandle == 0 or outputHandle == 0 then return 1 end if
  input = pipe.reader(inputHandle)
  while true
    line = pipe.readLine(input)
    if typeof(line) == "void" then break end if
    trimmed = str.trim(line)
    if len(trimmed) > 0 then
      answer = try(_handle(trimmed))
      if typeof(answer) == "error" then
        answer = protocol.failure(void, protocol.INTERNAL_ERROR, answer.message)
      end if
      if len(answer) > 0 then pipe.writeLine(outputHandle, answer) end if
    end if
  end while
  if typeof(_client) == "struct" then pipe.disconnect(_client) end if
  _client = void
  return 0
end function
