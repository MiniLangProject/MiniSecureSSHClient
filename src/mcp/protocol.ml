/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// JSON-RPC 2.0 glue for the direct local MCP endpoint: request parsing,
// response envelopes and the fixed tool catalogue, tested headlessly.
//
// The catalogue is the security boundary: it is a fixed allowlist of tools that
// operate on metadata, public keys and console text. No tool returns a password,
// a passphrase, a private key, a key file or the master password.
package mcp.protocol

import app.version as version
import std.ds.hashmap as hm
import std.json as json
import std.string as str

// @internal
const PROTOCOL_VERSION = "2025-11-25"
// @internal
const SERVER_NAME = "MiniSecureSSHClient"

// JSON-RPC error code for a request body that is not valid JSON.
const PARSE_ERROR = -32700
// @internal
const INVALID_REQUEST = -32600
// JSON-RPC error code for a method the server does not implement.
const METHOD_NOT_FOUND = -32601
// @internal
const INVALID_PARAMS = -32602
// JSON-RPC error code for a tool call that failed inside the application.
const INTERNAL_ERROR = -32603

// Parsed JSON-RPC request with id, method, tool name and arguments.
struct Call
  // JSON-RPC id of the request; void for notifications.
  id,
  // Method name such as "initialize" or "tools/call".
  method,
  // Tool name from params.name, void for non-tool methods.
  name,
  // Raw parsed params.arguments object, or void.
  arguments
end struct

// The UI can configure tabs before any client connects. Only an explicit
// inheritance choice follows subsequent changes of the global default.
// @param globalMode Application-wide default console access.
// @param choice Explicit tab setting or the inheritance option.
function tabMode(globalMode, choice)
  if choice == "read" or choice == "write" then return choice end if
  if choice != "inherit" then return "none" end if
  if globalMode == "allow-read" then return "read" end if
  if globalMode == "allow-all" or globalMode == "ask-always" then return "write" end if
  return "none"
end function

// Resolve connection approval separately from the permission to use a tool.
// Only an explicit automatic choice can skip the prompt.
// @param defaultPrompt Global connection policy, ask or auto.
// @param choice Tab policy, inherit, ask or auto.
function automaticConnection(defaultPrompt, choice)
  return choice == "auto" or (choice == "inherit" and defaultPrompt == "auto")
end function

// Decide whether initialization can succeed with limited access. No tab is
// specified at this stage, so each grant must still be checked separately.
// @param globalMode Application-wide default console access.
// @param defaultPrompt Global connection policy, ask or auto.
// @param tabs Terminal tabs with access and connection choices.
function canAutoConnect(globalMode, defaultPrompt, tabs)
  if defaultPrompt == "auto" and tabMode(globalMode, "inherit") != "none" then return true end if
  for each tab in tabs
    if not tab.closed and tabMode(globalMode, tab.mcpChoice) != "none" and automaticConnection(defaultPrompt, tab.mcpPrompt) then return true end if
  end for
  return false
end function

// Bind a scope to the new client only after manual or automatic approval.
// @param defaultPrompt Global connection policy, ask or auto.
// @param choice Use inherit for global tools, otherwise the tab's policy.
// @param generation Current token generation.
// @param confirmed Whether the operator approved this scope.
function connectionGrant(defaultPrompt, choice, generation, confirmed)
  if confirmed or automaticConnection(defaultPrompt, choice) then return generation end if
  return 0
end function

// An exception with the default off shares only that terminal. Each of
// these tools additionally checks the grant for the requested session.
// @param name MCP tool name to classify.
function tabTool(name)
  return name == "session.list" or name == "console.read" or name == "console.write" or name == "session.close"
end function

// A grant belongs to one approved connection generation and one live tab.
// @param mode Effective console access after resolving inheritance.
// @param grantGeneration Generation associated with the tab's authorization.
// @param activeGeneration Generation of the currently approved AI client.
// @param writing True if the requested operation changes console input.
function tabAllows(mode, grantGeneration, activeGeneration, writing)
  if typeof(activeGeneration) != "int" or activeGeneration <= 0 or grantGeneration != activeGeneration then return false end if
  if mode == "write" then return true end if
  return mode == "read" and not writing
end function

// @internal
function _error(message)
  return error(490, "mcp.protocol: " + message)
end function

// Parses one newline-delimited JSON-RPC message. Notifications (no id) parse as
// well; the transport decides whether a response is sent.
// @param line The input line or prompt text.
function parse(line)
  if typeof(line) != "string" then return _error("request is not text") end if
  value = try(json.parse(line))
  if typeof(value) == "error" then return _error("invalid JSON") end if
  if typeof(value) != "struct" then return _error("request is not a JSON object") end if
  method = value.get("method")
  if typeof(method) != "string" then return _error("request has no method") end if
  id = value.get("id")
  name = void
  arguments = void
  if method == "tools/call" then
    params = value.get("params")
    if typeof(params) == "struct" then
      name = params.get("name")
      arguments = params.get("arguments")
    end if
    if typeof(name) != "string" then return _error("tools/call needs a tool name") end if
  end if
  return Call(id, method, name, arguments)
end function

// @internal
function _envelope(id)
  m = hm.HashMap.new()
  m.set("jsonrpc", "2.0")
  if typeof(id) == "void" then
    m.set("id", void)
  else
    m.set("id", id)
  end if
  return m
end function

// Builds a JSON-RPC success response for one id.
// @param id The record or request identifier.
// @param result The JSON result value.
function ok(id, result)
  m = _envelope(id)
  m.set("result", result)
  return json.stringify(m)
end function

// Builds a JSON-RPC error response with code and message.
// @param id The record or request identifier.
// @param code Numeric result or error code.
// @param message The human-readable message.
function failure(id, code, message)
  m = _envelope(id)
  e = hm.HashMap.new()
  e.set("code", code)
  e.set("message", message)
  m.set("error", e)
  return json.stringify(m)
end function

// Returns the initialize result with protocol version, server info and tool capability.
function initializeResult()
  m = hm.HashMap.new()
  m.set("protocolVersion", PROTOCOL_VERSION)
  capabilities = hm.HashMap.new()
  capabilities.set("tools", hm.HashMap.new())
  m.set("capabilities", capabilities)
  info = hm.HashMap.new()
  info.set("name", SERVER_NAME)
  info.set("version", version.APP_VERSION)
  m.set("serverInfo", info)
  return m
end function

// @internal
function _prop(kind, description)
  p = hm.HashMap.new()
  p.set("type", kind)
  p.set("description", description)
  return p
end function

// @internal
function _tool(name, description, properties, required)
  t = hm.HashMap.new()
  t.set("name", name)
  t.set("description", description)
  schema = hm.HashMap.new()
  schema.set("type", "object")
  schema.set("properties", properties)
  schema.set("required", required)
  schema.set("additionalProperties", false)
  t.set("inputSchema", schema)
  return t
end function


// The fixed catalogue. Adding a tool means adding it here and in the UI
// dispatcher; the negative test asserts that no name suggests a secret.
function tools()
  noProperties = hm.HashMap.new()

  profilesProperties = hm.HashMap.new()
  profilesList = _tool("profiles.list", "List stored server profiles: id, name, host, port, username, auth method, last connection time, detected system and verified host-key fingerprint. Never returns credentials or private keys.", noProperties, [])

  profileProperties = hm.HashMap.new()
  profileProperties.set("id", _prop("integer", "Profile id from profiles.list."))
  profileGet = _tool("profile.get", "Read one profile summary by id. Never returns credentials or private keys.", profileProperties, ["id"])

  sessionList = _tool("session.list", "List console tabs granted to this connection: session id, profile id, title, access and connection status.", noProperties, [])

  openProperties = hm.HashMap.new()
  openProperties.set("profile_id", _prop("integer", "Profile id from profiles.list."))
  sessionOpen = _tool("session.open", "Open a connection to a stored profile using its vaulted credential. The session appears as a new tab and inherits the global KI permission. The KI: Alles mode permits opening it without another confirmation.", openProperties, ["profile_id"])

  closeProperties = hm.HashMap.new()
  closeProperties.set("session_id", _prop("integer", "Granted session id from session.list."))
  sessionClose = _tool("session.close", "Close a session tab with a write grant. Needs user confirmation unless the AI mode allows all actions.", closeProperties, ["session_id"])

  readProperties = hm.HashMap.new()
  readProperties.set("session_id", _prop("integer", "Granted session id from session.list."))
  readProperties.set("max_lines", _prop("integer", "Maximum number of trailing lines to return (default 200, at most 2000)."))
  consoleRead = _tool("console.read", "Return the last max_lines of visible console text. The returned text is recorded in the encrypted session log.", readProperties, ["session_id"])

  writeProperties = hm.HashMap.new()
  writeProperties.set("session_id", _prop("integer", "Granted session id from session.list."))
  writeProperties.set("text", _prop("string", "Bytes to send to the remote shell, as if typed. A trailing newline runs the command."))
  consoleWrite = _tool("console.write", "Type text into a session console and send it to the server. Requires a write grant. The accepted text and sent byte count are recorded in the encrypted session log. Needs user confirmation unless the AI mode allows all actions.", writeProperties, ["session_id", "text"])

  keysList = _tool("keys.list", "List stored SSH keys: id, label, algorithm, fingerprint and the public key in OpenSSH format. Private keys never leave the vault.", noProperties, [])

  publicProperties = hm.HashMap.new()
  publicProperties.set("key_id", _prop("integer", "Key id from keys.list."))
  keyPublicGet = _tool("key.public.get", "Return one public key in OpenSSH format. There is no tool that returns a private key.", publicProperties, ["key_id"])

  return [profilesList, profileGet, sessionList, sessionOpen, sessionClose, consoleRead, consoleWrite, keysList, keyPublicGet]
end function

// @internal
function toolNames()
  names = []
  for each tool in tools()
    names = names + [tool.get("name")]
  end for
  return names
end function

// Wraps the tool catalogue in its MCP result envelope.
function toolsResult()
  m = hm.HashMap.new()
  m.set("tools", tools())
  return m
end function

// MCP tools return content blocks; structured data travels as a JSON string in
// one text block so every client can display it.
// @param text The text to display or inspect.
// @param isError True for a tool error result.
function textResult(text, isError)
  m = hm.HashMap.new()
  item = hm.HashMap.new()
  item.set("type", "text")
  item.set("text", text)
  m.set("content", [item])
  m.set("isError", isError)
  return m
end function

// Argument access helpers shared by the UI dispatcher.
// @internal
function argument(call, key)
  if typeof(call.arguments) != "struct" then return void end if
  return call.arguments.get(key)
end function

// Reads an integer tool argument, or the fallback when it is absent.
// @param call The parsed tool call.
// @param key The setting name or key material.
// @param fallback Value used when the argument is absent.
function argumentInt(call, key, fallback)
  value = argument(call, key)
  if typeof(value) != "int" then return fallback end if
  return value
end function

// Reads a string tool argument, or an empty string when it is absent.
// @param call The parsed tool call.
// @param key The setting name or key material.
function argumentText(call, key)
  value = argument(call, key)
  if typeof(value) != "string" then return "" end if
  return value
end function
