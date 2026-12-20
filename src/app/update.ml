// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// Update path through GitHub Releases: one background check per launch, a
// download that is verified against the SHA-256 digest GitHub publishes for the
// asset, and a hand-off to the signed setup. The check never runs without the
// user's consent and never touches the vault.
package app.update

import std.bytes as b
import std.crypto as crypto
import std.fs as fs
import std.json as json
import std.net as net
import std.process as proc
import std.string as str
import std.threading as threading
import std.time as time
import std.tls as tls
import app.version as version

// Latest-release endpoint of the project repository.
const API_URL = "https://api.github.com/repos/" + version.REPOSITORY + "/releases/latest"
// Only an asset with this suffix is accepted as the Windows setup.
const ASSET_SUFFIX = "-win-x64-setup.exe"
// Release metadata is small; the setup is large but still buffered in memory.
const MAX_JSON_BYTES = 1048576
const MAX_SETUP_BYTES = 268435456
const MAX_REDIRECTS = 5
const READ_CHUNK = 65536
const CONNECT_TIMEOUT_MS = 20000
const DOWNLOAD_TIMEOUT_MS = 180000
const USER_AGENT = "MiniSecureSSHClient-Updater"

// @internal
extern function _createDirectory(path as wstr, security as ptr) from "kernel32.dll" symbol "CreateDirectoryW" returns bool
// @internal
extern function _shellExecute(owner as ptr, operation as wstr, file as wstr, parameters as wstr, directory as wstr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr

// The release fields the updater needs.
struct UpdateInfo
  // Version text without the leading "v" (for example "1.0.1").
  version,
  // File name of the setup asset.
  assetName,
  // Absolute https URL of the setup asset.
  assetUrl,
  // Lowercase SHA-256 hex digest of the setup asset.
  digest,
  // Browser URL of the release page, for messages.
  htmlUrl
end struct

// Shared state between the worker threads and the UI pump. Each binding is
// monitor-protected, so a reader on the UI thread never sees a half-written
// value; the worker only replaces whole values. The accessor functions below
// declare `global` for these names: without that declaration an assignment
// would create a function-local binding and the UI thread would never see it.
// "idle", "checking", "available", "downloading", "ready" or "failed".
synchronized _phase = "idle"
// Release details once a newer version is known, else void.
synchronized _info = void
// Local path of the verified setup once the download finished, else void.
synchronized _path = void
// Human readable failure text, empty otherwise.
synchronized _message = ""
// True once a check was started, so a restart cannot spawn a second worker.
synchronized _started = false

// @internal
function _setPhase(value, info = void, message = "")
  global _phase
  global _info
  global _message
  _phase = value
  if typeof(info) == "struct" then _info = info end if
  _message = message
  return 0
end function

// Reports the current phase without blocking the UI thread.
function phase()
  global _phase
  return _phase
end function

// Returns the release details of the offered update, or void.
function available()
  global _info
  return _info
end function

// Returns the failure text of the last attempt, or an empty string.
function failure()
  global _message
  return _message
end function

// Returns the local path of the verified setup, or void.
function setupPath()
  global _path
  return _path
end function

// ---------------------------------------------------------------------------
// Pure helpers (covered by tests/test_update.ml)
// ---------------------------------------------------------------------------

// Parses "v1.2.3" (or "1.2.3") into four numeric parts, or void on garbage.
function parseVersion(text)
  if typeof(text) != "string" then return void end if
  clean = str.trim(text)
  if str.startsWith(clean, "v") or str.startsWith(clean, "V") then
    clean = str.substr(clean, 1, len(clean) - 1)
  end if
  cut = str.indexOf(clean, "-", 0)
  plus = str.indexOf(clean, "+", 0)
  if cut < 0 or (plus >= 0 and plus < cut) then cut = plus end if
  if cut >= 0 then clean = str.substr(clean, 0, cut) end if
  parts = str.split(clean, ".")
  if len(parts) < 2 or len(parts) > 4 then return void end if
  numbers = [0, 0, 0, 0]
  i = 0
  while i < len(parts)
    piece = str.trim(parts[i])
    if len(piece) == 0 then return void end if
    raw = bytes(piece)
    value = 0
    j = 0
    while j < len(raw)
      code = raw[j]
      if code < 48 or code > 57 then return void end if
      value = value * 10 + (code - 48)
      j = j + 1
    end while
    numbers[i] = value
    i = i + 1
  end while
  return numbers
end function

// Compares two version texts; positive when `left` is newer. Garbage counts as
// 0.0.0 so a broken release tag never announces an update.
function compareVersions(left, right)
  a = parseVersion(left)
  c = parseVersion(right)
  if typeof(a) == "void" then a = [0, 0, 0, 0] end if
  if typeof(c) == "void" then c = [0, 0, 0, 0] end if
  i = 0
  while i < 4
    if a[i] != c[i] then return a[i] - c[i] end if
    i = i + 1
  end while
  return 0
end function

// Normalizes a GitHub asset digest ("sha256:ab..." or "ab...") to lowercase
// hex, or "" when the value is missing or malformed.
function normalizeDigest(text)
  if typeof(text) != "string" then return "" end if
  clean = str.toLowerAscii(str.trim(text))
  if str.startsWith(clean, "sha256:") then clean = str.substr(clean, 7, len(clean) - 7) end if
  clean = str.replaceAll(clean, "-", "")
  if len(clean) != 64 then return "" end if
  raw = bytes(clean)
  i = 0
  while i < len(raw)
    code = raw[i]
    digit = code >= 48 and code <= 57
    letter = code >= 97 and code <= 102
    if not digit and not letter then return "" end if
    i = i + 1
  end while
  return clean
end function

// True for the Windows setup asset of this project.
function isSetupAsset(name)
  if typeof(name) != "string" then return false end if
  return str.endsWith(str.toLowerAscii(name), ASSET_SUFFIX)
end function

// Extracts the fields the updater needs from the GitHub release JSON. Returns
// void when the tag or the setup asset is missing.
function parseRelease(text)
  if typeof(text) != "string" or len(text) == 0 then return void end if
  parsed = try(json.parse(text))
  if typeof(parsed) == "error" then return void end if
  tag = json.get(parsed, "tag_name")
  if typeof(tag) != "string" then return void end if
  numbers = parseVersion(tag)
  if typeof(numbers) == "void" then return void end if
  versionText = numbers[0] + "." + numbers[1] + "." + numbers[2]
  htmlUrl = json.get(parsed, "html_url")
  if typeof(htmlUrl) != "string" then htmlUrl = "" end if
  assets = json.get(parsed, "assets")
  if typeof(assets) != "array" then return void end if
  i = 0
  while i < len(assets)
    asset = assets[i]
    name = json.get(asset, "name")
    if isSetupAsset(name) then
      url = json.get(asset, "browser_download_url")
      if typeof(url) != "string" or not str.startsWith(url, "https://") then return void end if
      digest = normalizeDigest(json.get(asset, "digest"))
      return UpdateInfo(versionText, name, url, digest, htmlUrl)
    end if
    i = i + 1
  end while
  return void
end function

// Splits an https URL into host and request path. Only port 443 is supported.
function parseUrl(url)
  if typeof(url) != "string" or not str.startsWith(url, "https://") then return void end if
  rest = str.substr(url, 8, len(url) - 8)
  slash = str.indexOf(rest, "/", 0)
  host = rest
  path = "/"
  if slash >= 0 then
    host = str.substr(rest, 0, slash)
    path = str.substr(rest, slash, len(rest) - slash)
  end if
  if len(host) == 0 or str.contains(host, ":") or str.contains(host, "/") or str.contains(host, "@") then return void end if
  return [host, path]
end function

// @internal
function _hexValue(ch)
  if ch >= 48 and ch <= 57 then return ch - 48 end if
  if ch >= 97 and ch <= 102 then return ch - 87 end if
  if ch >= 65 and ch <= 70 then return ch - 55 end if
  return -1
end function

// Decodes a hexadecimal chunk-size line, ignoring chunk extensions.
function chunkSize(text)
  clean = str.trim(text)
  semicolon = str.indexOf(clean, ";", 0)
  if semicolon >= 0 then clean = str.substr(clean, 0, semicolon) end if
  if len(clean) == 0 then return -1 end if
  raw = bytes(clean)
  value = 0
  i = 0
  while i < len(raw)
    digit = _hexValue(raw[i])
    if digit < 0 then return -1 end if
    value = value * 16 + digit
    i = i + 1
  end while
  return value
end function

// Decodes a chunked HTTP body. Returns void when the framing is broken.
function decodeChunked(data)
  if typeof(data) != "bytes" then return void end if
  chunks = []
  i = 0
  while i < len(data)
    lineEnd = -1
    j = i
    while j + 1 < len(data)
      if data[j] == 13 and data[j + 1] == 10 then
        lineEnd = j
        break
      end if
      j = j + 1
    end while
    if lineEnd < 0 then return void end if
    size = chunkSize(b.decodeUtf8(slice(data, i, lineEnd - i)))
    if size < 0 then return void end if
    i = lineEnd + 2
    if size == 0 then break end if
    if i + size > len(data) then return void end if
    chunks = chunks + [slice(data, i, size)]
    i = i + size + 2
  end while
  result = bytes(0)
  for each piece in chunks
    result = result + piece
  end for
  return result
end function

// Header value by lower-case name, or "".
// @internal
function _header(headers, name)
  for each line in str.split(headers, "\r\n")
    colon = str.indexOf(line, ":", 0)
    if colon > 0 then
      key = str.toLowerAscii(str.trim(str.substr(line, 0, colon)))
      if key == name then return str.trim(str.substr(line, colon + 1, len(line) - colon - 1)) end if
    end if
  end for
  return ""
end function

// @internal
function _statusOf(headers)
  lines = str.split(headers, "\r\n")
  if len(lines) == 0 then return 0 end if
  parts = str.split(str.trim(lines[0]), " ")
  if len(parts) < 2 then return 0 end if
  text = parts[1]
  if len(text) == 0 then return 0 end if
  raw = bytes(text)
  value = 0
  i = 0
  while i < len(raw)
    code = raw[i]
    if code < 48 or code > 57 then return 0 end if
    value = value * 10 + (code - 48)
    i = i + 1
  end while
  return value
end function

// ---------------------------------------------------------------------------
// HTTP over TLS
// ---------------------------------------------------------------------------

// One HTTP response: status code, redirect target and the decoded body.
struct HttpResponse
  status,
  location,
  body
end struct

// @internal
function _splitResponse(raw, maxBytes)
  if typeof(raw) != "bytes" or len(raw) < 12 then return error(4901, "Leere Antwort von GitHub.") end if
  headerEnd = -1
  limit = len(raw)
  if limit > 16384 then limit = 16384 end if
  i = 0
  while i + 3 < limit
    if raw[i] == 13 and raw[i + 1] == 10 and raw[i + 2] == 13 and raw[i + 3] == 10 then
      headerEnd = i
      break
    end if
    i = i + 1
  end while
  if headerEnd < 0 then return error(4901, "GitHub-Antwort ohne Kopfzeilen.") end if
  headers = b.decodeUtf8(slice(raw, 0, headerEnd))
  status = _statusOf(headers)
  location = _header(headers, "location")
  body = slice(raw, headerEnd + 4, len(raw) - headerEnd - 4)
  if str.contains(str.toLowerAscii(_header(headers, "transfer-encoding")), "chunked") then
    decoded = decodeChunked(body)
    if typeof(decoded) == "void" then return error(4902, "GitHub-Antwort ist unvollständig.") end if
    body = decoded
  else
    lengthText = _header(headers, "content-length")
    if len(lengthText) > 0 then
      digits = bytes(lengthText)
      expected = 0
      k = 0
      valid = true
      while k < len(digits)
        code = digits[k]
        if code < 48 or code > 57 then
          valid = false
          break
        end if
        expected = expected * 10 + (code - 48)
        k = k + 1
      end while
      if valid and expected <= len(body) and expected <= maxBytes then body = slice(body, 0, expected) end if
    end if
  end if
  if len(body) > maxBytes then return error(4903, "GitHub-Antwort ist zu groß.") end if
  return HttpResponse(status, location, body)
end function

// @internal
function _httpGet(url, maxBytes, timeoutMs)
  target = parseUrl(url)
  if typeof(target) == "void" then return error(4904, "Ungültige Update-Adresse.") end if
  host = target[0]
  path = target[1]
  address = net.resolveIPv4(host)
  if typeof(address) == "error" then return error(4905, "GitHub ist nicht erreichbar.") end if
  socket = net.tcpConnect(net.formatIPv4(address), 443)
  if typeof(socket) == "error" then return error(4905, "GitHub ist nicht erreichbar.") end if
  try(net.setReceiveTimeout(socket, timeoutMs))
  try(net.setSendTimeout(socket, timeoutMs))
  options = tls.clientOptions(host)
  stream = tls.connect(socket, options)
  if typeof(stream) == "error" then
    net.close(socket)
    return error(4906, "TLS zu GitHub fehlgeschlagen: " + stream.message)
  end if
  request = "GET " + path + " HTTP/1.1\r\n" +
    "Host: " + host + "\r\n" +
    "User-Agent: " + USER_AGENT + "\r\n" +
    "Accept: application/vnd.github+json\r\n" +
    "Connection: close\r\n\r\n"
  sent = tls.sendAll(stream, bytes(request))
  if typeof(sent) == "error" then
    tls.close(stream)
    net.close(socket)
    return error(4906, "Anfrage an GitHub fehlgeschlagen: " + sent.message)
  end if
  chunks = []
  total = 0
  while true
    chunk = tls.receive(stream, READ_CHUNK)
    if typeof(chunk) == "error" then
      tls.close(stream)
      net.close(socket)
      return error(4907, "Antwort von GitHub abgebrochen: " + chunk.message)
    end if
    if len(chunk) == 0 then break end if
    total = total + len(chunk)
    if total > maxBytes + 1048576 then
      tls.close(stream)
      net.close(socket)
      return error(4903, "GitHub-Antwort ist zu groß.")
    end if
    chunks = chunks + [chunk]
  end while
  try(tls.shutdown(stream))
  try(tls.close(stream))
  net.close(socket)
  raw = bytes(0)
  for each piece in chunks
    raw = raw + piece
  end for
  return _splitResponse(raw, maxBytes)
end function

// Follows redirects and returns the final 200 response.
// @internal
function _fetch(url, maxBytes, timeoutMs)
  current = url
  hops = 0
  while hops <= MAX_REDIRECTS
    response = _httpGet(current, maxBytes, timeoutMs)
    if typeof(response) == "error" then return response end if
    if response.status == 200 then return response end if
    if response.status == 301 or response.status == 302 or response.status == 303 or response.status == 307 or response.status == 308 then
      next = response.location
      if typeof(next) != "string" or not str.startsWith(str.toLowerAscii(next), "https://") then
        return error(4908, "Weiterleitung ohne https-Ziel.")
      end if
      current = next
      hops = hops + 1
    else
      return error(4909, "GitHub antwortet mit HTTP " + response.status + ".")
    end if
  end while
  return error(4908, "Zu viele Weiterleitungen.")
end function

// Downloads and parses the latest release metadata synchronously.
function fetchLatest()
  response = _fetch(API_URL, MAX_JSON_BYTES, CONNECT_TIMEOUT_MS)
  if typeof(response) == "error" then return response end if
  info = parseRelease(b.decodeUtf8(response.body))
  if typeof(info) == "void" then return error(4910, "Release-Angaben sind unvollständig.") end if
  return info
end function

// ---------------------------------------------------------------------------
// Background check and download
// ---------------------------------------------------------------------------

// @internal
function _updateDirectory()
  temp = ""
  temp = proc.environment("TEMP")
  if typeof(temp) != "string" or len(temp) == 0 then
    temp = proc.environment("TMP")
  end if
  if typeof(temp) != "string" or len(temp) == 0 then temp = "." end if
  return temp + "\\MiniSecureSSHClient\\updates"
end function

// Starts the single startup check. Does nothing when a check already ran.
function startCheck(delayMs = 2500)
  global _started
  if _started then return 0 end if
  _started = true
  worker = Thread(_checkWorker, "update-check")
  if not worker.Start(delayMs) then
    _started = false
    return 0
  end if
  return 0
end function

// @internal
function _checkWorker(delayMs)
  if typeof(delayMs) != "int" or delayMs < 0 then delayMs = 0 end if
  time.sleep(delayMs)
  _setPhase("checking")
  result = try(fetchLatest())
  if typeof(result) == "error" then
    // Offline or rate-limited: stay quiet instead of nagging at every start.
    // The text stays available through `failure()` for a later manual check.
    _setPhase("idle", void, result.message)
    return 0
  end if
  if compareVersions(result.version, version.APP_VERSION) > 0 then
    _setPhase("available", result)
  else
    _setPhase("idle")
  end if
  return 0
end function

// Starts the download of the offered setup. Requires phase "available".
function startDownload()
  info = available()
  if typeof(info) != "struct" then return 0 end if
  if phase() != "available" then return 0 end if
  _setPhase("downloading")
  worker = Thread(_downloadWorker, "update-download")
  if not worker.Start(void) then
    _setPhase("failed", void, "Download konnte nicht gestartet werden.")
    return 0
  end if
  return 0
end function

// @internal
function _downloadWorker(_ignored)
  global _path
  info = available()
  if typeof(info) != "struct" then return 0 end if
  directory = _updateDirectory()
  base = proc.environment("TEMP")
  if typeof(base) == "string" and len(base) > 0 then try(_createDirectory(base + "\\MiniSecureSSHClient", void)) end if
  try(_createDirectory(directory, void))
  target = directory + "\\" + info.assetName
  temp = target + ".download"
  if fs.exists(temp) then try(fs.delete(temp)) end if
  response = try(_fetch(info.assetUrl, MAX_SETUP_BYTES, DOWNLOAD_TIMEOUT_MS))
  if typeof(response) == "error" then
    _setPhase("failed", void, response.message)
    return 0
  end if
  written = try(fs.writeAllBytes(temp, response.body))
  if typeof(written) == "error" then
    _setPhase("failed", void, "Download konnte nicht gespeichert werden.")
    return 0
  end if
  if len(info.digest) != 64 then
    try(fs.delete(temp))
    _setPhase("failed", void, "GitHub nennt keine Prüfsumme für das Setup.")
    return 0
  end if
  actual = b.toHex(crypto.sha256(response.body))
  if not str.equalsIgnoreCaseAscii(actual, info.digest) then
    try(fs.delete(temp))
    _setPhase("failed", void, "Prüfsumme des Setups stimmt nicht.")
    return 0
  end if
  if fs.exists(target) then try(fs.delete(target)) end if
  moved = try(fs.moveFile(temp, target, true))
  if typeof(moved) == "error" then
    _setPhase("failed", void, "Setup konnte nicht abgelegt werden.")
    return 0
  end if
  _path = target
  _setPhase("ready")
  return 0
end function

// Starts the verified setup. The installer closes the running application
// through the Restart Manager (`/CLOSEAPPLICATIONS`); when the user declines the
// elevation prompt nothing happens and the application keeps running.
function installSetup()
  path = setupPath()
  if typeof(path) != "string" or len(path) == 0 then return error(4911, "Kein Setup vorhanden.") end if
  if not fs.exists(path) then return error(4911, "Setup-Datei fehlt.") end if
  launched = _shellExecute(0, "runas", path, "/CLOSEAPPLICATIONS", "", 1)
  if launched == 0 then return error(4912, "Installer konnte nicht gestartet werden.") end if
  return 0
end function

// Clears an offered update so the dialog does not reappear this run.
function dismiss()
  _setPhase("idle")
  return 0
end function
