/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the MCP protocol glue and the tool catalogue. The
// catalogue is the security boundary: these checks fail if a secret-looking
// tool ever appears or if the JSON-RPC envelopes drift from the spec.
// Usage: test_mcp.exe
import app.version as version
import std.ds.hashmap as hm
import std.json as json
import std.string as str
import mcp.protocol as protocol

struct PromptTab
  closed,
  mcpChoice,
  mcpPrompt
end struct

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  // --- request parsing ------------------------------------------------------
  init = protocol.parse("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\",\"params\":{}}")
  expect(typeof(init) == "struct", "initialize request parses")
  expect(init.id == 1, "numeric id is kept")
  expect(init.method == "initialize", "method is kept")

  note = protocol.parse("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\"}")
  expect(typeof(note) == "struct", "notification parses")
  expect(typeof(note.id) == "void", "notification has no id")

  call = protocol.parse("{\"jsonrpc\":\"2.0\",\"id\":\"abc\",\"method\":\"tools/call\",\"params\":{\"name\":\"profiles.list\",\"arguments\":{}}}")
  expect(call.id == "abc", "string id is kept")
  expect(call.name == "profiles.list", "tool name is extracted")
  expect(typeof(call.arguments) == "struct", "tool arguments are extracted")

  expect(typeof(try(protocol.parse("not json"))) == "error", "invalid JSON is rejected")
  expect(typeof(try(protocol.parse("[]"))) == "error", "non-object request is rejected")
  expect(typeof(try(protocol.parse("{\"id\":1}"))) == "error", "request without method is rejected")
  expect(typeof(try(protocol.parse("{\"id\":1,\"method\":\"tools/call\"}"))) == "error", "tools/call without name is rejected")

  // --- catalogue ------------------------------------------------------------
  names = protocol.toolNames()
  expect(len(names) == 9, "catalogue has the nine planned tools")
  forbidden = ["password", "passphrase", "secret", "private", "credential", "master"]
  bad = ""
  for each name in names
    lower = name
    for each word in forbidden
      if str.contains(lower, word) then bad = lower end if
    end for
  end for
  expect(bad == "", "no tool name suggests a secret getter")
  expect(len(protocol.toolsResult().get("tools")) == 9, "tools/list returns every tool")

  schemaOk = true
  for each tool in protocol.tools()
    schema = tool.get("inputSchema")
    if typeof(schema) != "struct" then schemaOk = false end if
    if schema.get("type") != "object" then schemaOk = false end if
    if schema.get("additionalProperties") != false then schemaOk = false end if
    if typeof(schema.get("required")) != "array" then schemaOk = false end if
  end for
  expect(schemaOk, "every tool declares a closed object input schema")

  // The catalogue must survive the wire format the bridge uses.
  roundTrip = json.tryParse(json.stringify(protocol.toolsResult()))
  expect(typeof(roundTrip) == "struct", "tools/list result serializes to JSON")
  expect(len(roundTrip.get("tools")) == 9, "serialized catalogue keeps all tools")

  // --- response envelopes ---------------------------------------------------
  ok = json.tryParse(protocol.ok(7, protocol.textResult("hello", false)))
  expect(ok.get("jsonrpc") == "2.0", "response carries jsonrpc 2.0")
  expect(ok.get("id") == 7, "response echoes the id")
  content = ok.get("result").get("content")
  expect(len(content) == 1, "tool result has one content block")
  expect(content[0].get("type") == "text", "content block is text")
  expect(content[0].get("text") == "hello", "content text round trips")
  expect(ok.get("result").get("isError") == false, "isError is false for success")

  failure = json.tryParse(protocol.failure(8, protocol.METHOD_NOT_FOUND, "no such method"))
  expect(failure.get("error").get("code") == protocol.METHOD_NOT_FOUND, "failure carries the JSON-RPC code")
  expect(failure.get("error").get("message") == "no such method", "failure carries the message")
  expect(typeof(failure.get("result")) == "void", "failure has no result")

  initResult = protocol.initializeResult()
  expect(initResult.get("serverInfo").get("name") == protocol.SERVER_NAME, "initialize names the server")
  expect(initResult.get("serverInfo").get("version") == version.APP_VERSION, "initialize reports the app version")
  expect(typeof(initResult.get("capabilities").get("tools")) == "struct", "initialize advertises tools")

  // --- argument helpers -----------------------------------------------------
  args = hm.HashMap.new()
  args.set("id", 5)
  args.set("text", "uptime\n")
  call.arguments = args
  expect(protocol.argumentInt(call, "id", -1) == 5, "integer argument is read")
  expect(protocol.argumentInt(call, "missing", -1) == -1, "missing integer falls back")
  expect(protocol.argumentInt(call, "text", -1) == -1, "wrong-typed integer falls back")
  expect(protocol.argumentText(call, "text") == "uptime\n", "text argument is read")
  expect(protocol.argumentText(call, "id") == "", "wrong-typed text becomes empty")
  call.arguments = void
  expect(protocol.argumentInt(call, "id", -1) == -1, "void arguments fall back")

  expect(protocol.tabMode("disabled", "inherit") == "none", "inherited access starts disabled")
  expect(protocol.tabMode("allow-read", "inherit") == "read", "inherited tab follows read mode")
  expect(protocol.tabMode("allow-all", "inherit") == "write", "inherited tab follows write mode")
  expect(protocol.tabMode("ask-always", "inherit") == "write", "ask mode uses a write grant with confirmation")
  for each mode in ["disabled", "allow-read", "allow-all", "ask-always"]
    for each choice in ["none", "read", "write"]
      expect(protocol.tabMode(mode, choice) == choice, "explicit tab choice wins over " + mode)
    end for
  end for
  expect(protocol.tabMode("allow-all", "unknown") == "none", "invalid choice fails closed")
  expect(protocol.tabMode("unknown", "inherit") == "none", "invalid default fails closed")
  for each name in ["session.list", "session.close", "console.read", "console.write"]
    expect(protocol.tabTool(name), "tab tool with global default off: " + name)
  end for
  for each name in ["session.open", "profiles.list", "profile.get", "keys.list", "key.public.get", "unknown"]
    expect(not protocol.tabTool(name), "no general access via one tab: " + name)
  end for
  expect(not protocol.tabAllows("none", 7, 7, false), "tabs start with no MCP access")
  expect(protocol.tabAllows("read", 7, 7, false), "read grant reveals only the assigned tab")
  expect(not protocol.tabAllows("read", 7, 7, true), "read grant cannot write or close")
  expect(protocol.tabAllows("write", 7, 7, true), "write grant permits writing in the selected tab")
  expect(not protocol.tabAllows("write", 7, 8, true), "new MCP interval needs a new tab grant")
  expect(not protocol.tabAllows("write", 0, 0, true), "disabled MCP has no tab grant")

  // A small explicit exception must not approve access to the rest of the app.
  shared = PromptTab(false, "write", "auto")
  askTab = PromptTab(false, "read", "ask")
  follower = PromptTab(false, "inherit", "inherit")
  expect(not protocol.canAutoConnect("allow-all", "ask", [follower]), "default asks even with read/write access")
  expect(not protocol.canAutoConnect("disabled", "auto", [follower]), "automatic connections alone never enable access")
  expect(protocol.canAutoConnect("allow-read", "auto", []), "global auto permits initialization without an open tab")
  expect(protocol.canAutoConnect("disabled", "ask", [shared, askTab]), "an explicit automatic tab can connect on its own")
  expect(not protocol.canAutoConnect("disabled", "auto", [askTab]), "a tab can insist on approval against the global choice")
  expect(not protocol.canAutoConnect("disabled", "ask", [PromptTab(true, "read", "auto"), PromptTab(false, "none", "auto")]), "closed and denied exceptions are ignored")
  expect(not protocol.automaticConnection("unknown", "inherit") and not protocol.automaticConnection("auto", "unknown"), "unknown policies require approval")
  expect(protocol.connectionGrant("ask", "inherit", 8, false) == 0, "automatic tab does not approve inherited tabs or global tools")
  expect(protocol.connectionGrant("ask", "auto", 8, false) == 8, "explicit auto grants just the current generation")
  expect(protocol.connectionGrant("auto", "ask", 8, false) == 0, "explicit ask overrides global auto")
  expect(protocol.connectionGrant("auto", "inherit", 8, false) == 8, "inherited policy follows global auto")
  expect(protocol.connectionGrant("ask", "ask", 8, true) == 8, "manual connection consent grants the current generation")
  expect(not protocol.tabAllows("read", protocol.connectionGrant("auto", "inherit", 8, false), 8, true), "automatic read-only access cannot write")
  expect(not protocol.tabAllows("write", protocol.connectionGrant("ask", "ask", 8, true), 9, false), "manual approval is not reused by the next client")

  print "mcp: all checks passed"
  return 0
end function
