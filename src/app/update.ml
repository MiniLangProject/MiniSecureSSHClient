// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// Discover platform releases. Downloads and installation remain manual.
package app.update

import std.bytes as b
import std.json as json
import std.string as str
import std.threading as threading
import std.time as time
import app.version as version
#if TARGET_OS == "minux"
import std.net.http as http
#elif TARGET_OS == "linux"
import app.update_linux as linux
#endif

// Repository path used for the latest stable release request.
const API_PATH = "/repos/" + version.REPOSITORY + "/releases/latest"
// Absolute GitHub API endpoint for release discovery.
const API_URL = "https://api.github.com" + API_PATH
// Trusted base for constructing browser links to releases.
const RELEASE_ROOT = "https://github.com/" + version.REPOSITORY + "/releases"
// Largest release metadata response accepted in bytes.
const MAX_JSON_BYTES = 1048576
// Network timeout for the release check in milliseconds.
const TIMEOUT_MS = 8000
#if TARGET_OS == "minux"
// Archive name ending for the MinUX desktop package.
const ASSET_SUFFIX = "-minux-x64.tar.gz"
#elif TARGET_OS == "linux"
// Archive name ending for the Linux desktop package.
const ASSET_SUFFIX = "-linux-x64.tar.gz"
#elif TARGET_OS == "windows"
// Installer name ending for Windows x64.
const ASSET_SUFFIX = "-win-x64-setup.exe"
// WinHTTP access mode that selects the system proxy automatically.
const WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY = 4
// Request flag that enables HTTPS for the GitHub connection.
const WINHTTP_FLAG_SECURE = 0x00800000
// WinHTTP option used to disable redirects for release queries.
const WINHTTP_OPTION_REDIRECT_POLICY = 88
// Header query that retrieves the HTTP status as an integer.
const WINHTTP_QUERY_STATUS_CODE_NUMBER = 0x20000013

// Initialize a WinHTTP session for update discovery.
// @param agent HTTP user agent string for the update request.
// @param accessType WinHTTP proxy selection mode.
// @param proxy Explicit proxy server list when required by the access mode.
// @param bypass Addresses excluded from proxy use.
// @param flags WinHTTP session creation flags.
// @returns A session handle or zero on failure.
extern function WinHttpOpen(agent as wstr, accessType as u32, proxy as ptr, bypass as ptr, flags as u32) from "winhttp.dll" returns ptr
// Create a connection handle for the release API host.
// @param session Open WinHTTP session for the release check.
// @param name DNS name of the release API host.
// @param port HTTPS service port.
// @param reserved Reserved argument passed as zero.
// @returns A connection handle or zero on failure.
extern function WinHttpConnect(session as ptr, name as wstr, port as u32, reserved as u32) from "winhttp.dll" returns ptr
// Set separate deadlines for name resolution and network operations.
// @param handle WinHTTP object to configure or release.
// @param resolveMs Name resolution timeout in milliseconds.
// @param connectMs Connection timeout in milliseconds.
// @param sendMs Request send timeout in milliseconds.
// @param receiveMs Response receive timeout in milliseconds.
// @returns True when all timeouts were accepted.
extern function WinHttpSetTimeouts(handle as ptr, resolveMs as i32, connectMs as i32, sendMs as i32, receiveMs as i32) from "winhttp.dll" returns bool
// Prepare a WinHTTP request for a resource on the connected host.
// @param connectHandle WinHTTP connection associated with the API host.
// @param verb HTTP method for the request.
// @param objectName Resource path relative to the API host.
// @param versionText Optional HTTP version string.
// @param referrer Optional referring page address.
// @param acceptTypes Optional array of accepted media types.
// @param flags Request flags including secure transport.
// @returns A request handle or zero on failure.
extern function WinHttpOpenRequest(connectHandle as ptr, verb as wstr, objectName as wstr, versionText as ptr, referrer as ptr, acceptTypes as ptr, flags as u32) from "winhttp.dll" returns ptr
// Apply a binary option value to a WinHTTP handle.
// @param handle WinHTTP object to configure or release.
// @param option WinHTTP setting to change.
// @param buffer Encoded option value.
// @param length Size of the option value in bytes.
// @returns True when the option was applied.
extern function WinHttpSetOption(handle as ptr, option as u32, buffer as bytes, length as u32) from "winhttp.dll" returns bool
// Send request headers and any initial body bytes.
// @param request WinHTTP handle for the release metadata request.
// @param headers Additional HTTP header lines.
// @param headerLength Length of the additional header string in characters.
// @param optional Optional initial request body address.
// @param optionalLength Initial body size in bytes.
// @param totalLength Total request body size in bytes.
// @param context Caller-defined request context.
// @returns True when WinHTTP accepted the request.
extern function WinHttpSendRequest(request as ptr, headers as wstr, headerLength as u32, optional as ptr, optionalLength as u32, totalLength as u32, context as ptr) from "winhttp.dll" returns bool
// Wait until the server response headers are available.
// @param request WinHTTP handle for the release metadata request.
// @param reserved Reserved argument passed as zero.
// @returns True when the response can be queried.
extern function WinHttpReceiveResponse(request as ptr, reserved as ptr) from "winhttp.dll" returns bool
// Read a selected HTTP header into caller-owned storage.
// @param request WinHTTP handle for the release metadata request.
// @param level Header selector and output format flags.
// @param name Optional name for a custom header.
// @param buffer Destination for the requested header value.
// @param length In-out pointer to the byte capacity and returned length.
// @param index Optional position among repeated header values.
// @returns True when the query populated the buffer.
extern function WinHttpQueryHeaders(request as ptr, level as u32, name as ptr, buffer as bytes, length as bytes, index as ptr) from "winhttp.dll" returns bool
// Read the next response chunk and report its byte count.
// @param request WinHTTP handle for the release metadata request.
// @param buffer Storage for the next chunk of response data.
// @param count Maximum bytes to read into the buffer.
// @param readCount Address receiving the number of bytes read.
// @returns True for a successful read, including end of stream.
extern function WinHttpReadData(request as ptr, buffer as ptr, count as u32, readCount as bytes) from "winhttp.dll" returns bool
// Release a request, connection or session handle.
// @param handle WinHTTP object to configure or release.
// @returns True when WinHTTP closed the handle.
extern function WinHttpCloseHandle(handle as ptr) from "winhttp.dll" returns bool
// Read the Windows uptime clock for elapsed-time checks.
// @returns Milliseconds since system startup.
extern function GetTickCount64() from "kernel32.dll" returns u64
// Ask the Windows shell to open the release page.
// @param owner Optional window handle for shell UI.
// @param operation Shell verb used to open the release page.
// @param file Canonical release page URL.
// @param parameters Optional command arguments.
// @param directory Optional working directory for the shell handler.
// @param show Window display mode for the launched application.
// @returns A value above 32 on success or a shell error code.
extern function _shellExecute(owner as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr
#endif

// Release metadata and the asset selected for this platform.
struct UpdateInfo
  // Release version with the tag prefix removed.
  version,
  // Matching package filename, empty when no usable asset was found.
  assetName,
  // Normalized SHA-256 checksum of the selected package.
  digest,
  // Canonical release page built from the repository and validated tag.
  htmlUrl
end struct

// Newer release published by the background check, initially absent.
synchronized _info = void
// Whether this process has already scheduled the update worker.
synchronized _started = false

// Read the latest update notification without making a network request.
function available()
  global _info
  return _info
end function

// Parse a dotted release version into numbers or return void for invalid input.
// @param text Candidate release version, optionally prefixed with v.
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
    if len(piece) == 0 or len(piece) > 8 then return void end if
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
// @param left First dotted version string.
// @param right Second dotted version string.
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
// @param text Digest from the GitHub asset metadata.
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

// Read stable release metadata even when the current platform has no asset.
// @param text JSON body of the latest stable release response.
function _releaseInfo(text)
  if typeof(text) != "string" or len(text) == 0 then return void end if
  parsed = try(json.parse(text))
  if typeof(parsed) == "error" then return void end if
  if json.get(parsed, "prerelease") == true or json.get(parsed, "draft") == true then return void end if
  tag = json.get(parsed, "tag_name")
  numbers = parseVersion(tag)
  if typeof(numbers) == "void" then return void end if
  versionText = numbers[0] + "." + numbers[1] + "." + numbers[2]
  if tag != "v" + versionText and tag != versionText then return void end if
  htmlUrl = RELEASE_ROOT + "/tag/" + tag
  name = "MiniSecureSSHClient-" + versionText + ASSET_SUFFIX
  assets = json.get(parsed, "assets")
  if typeof(assets) != "array" then return void end if
  for each asset in assets
    if json.get(asset, "name") == name then
      digest = normalizeDigest(json.get(asset, "digest"))
      if digest != "" then return UpdateInfo(versionText, name, digest, htmlUrl) end if
    end if
  end for
  return UpdateInfo(versionText, "", "", htmlUrl)
end function

// Select a matching platform package with a usable digest from release JSON.
// @param text JSON body of the latest stable release response.
function parseRelease(text)
  info = _releaseInfo(text)
  if info is void or info.digest == "" then return void end if
  return info
end function

#if TARGET_OS == "windows"
// Send the Windows metadata query and enforce status, size and time limits.
// @param request WinHTTP handle for the release metadata request.
function _readRelease(request)
  // Stay on the fixed GitHub API origin.
  if not WinHttpSetOption(request, WINHTTP_OPTION_REDIRECT_POLICY, bytes(4), 4) then
    return error(4904, "Weiterleitungsregeln konnten nicht gesetzt werden.")
  end if
  headers = "Accept: application/vnd.github+json\r\n"
  if not WinHttpSendRequest(request, headers, len(headers), void, 0, 0, void) then
    return error(4905, "GitHub ist nicht erreichbar.")
  end if
  if not WinHttpReceiveResponse(request, void) then return error(4905, "GitHub hat nicht geantwortet.") end if
  status = bytes(4)
  sizeRaw = bytes(4)
  b.writeU32LE(sizeRaw, 0, 4)
  if not WinHttpQueryHeaders(request, WINHTTP_QUERY_STATUS_CODE_NUMBER, void, status, sizeRaw, void) then
    return error(4906, "GitHub-Antwort ohne HTTP-Status.")
  end if
  code = b.readU32LE(status, 0)
  if code != 200 then return error(4907, "GitHub antwortet mit HTTP " + code + ".") end if

  buffer = bytes(MAX_JSON_BYTES + 1)
  readCount = bytes(4)
  total = 0
  deadline = GetTickCount64() + 20000
  while total <= MAX_JSON_BYTES
    if GetTickCount64() >= deadline then return error(4908, "Zeitlimit für GitHub-Antwort erreicht.") end if
    count = len(buffer) - total
    if count > 16384 then count = 16384 end if
    if not WinHttpReadData(request, nativeBytesPtr(buffer) + total, count, readCount) then
      return error(4908, "GitHub-Antwort abgebrochen.")
    end if
    n = b.readU32LE(readCount, 0)
    if n == 0 then
      info = parseRelease(b.decodeUtf8(slice(buffer, 0, total)))
      if typeof(info) == "void" then return error(4910, "Release-Angaben sind unvollständig.") end if
      return info
    end if
    total = total + n
  end while
  return error(4909, "GitHub-Antwort ist zu groß.")
end function

// Create and close the WinHTTP connection for one release lookup.
// @param session Open WinHTTP session for the release check.
function _fetchRelease(session)
  if not WinHttpSetTimeouts(session, TIMEOUT_MS, TIMEOUT_MS, TIMEOUT_MS, TIMEOUT_MS) then
    return error(4905, "Zeitlimit konnte nicht gesetzt werden.")
  end if
  connection = WinHttpConnect(session, "api.github.com", 443, 0)
  if connection == 0 then return error(4905, "GitHub ist nicht erreichbar.") end if
  request = WinHttpOpenRequest(connection, "GET", API_PATH, void, void, void, WINHTTP_FLAG_SECURE)
  if request == 0 then
    WinHttpCloseHandle(connection)
    return error(4905, "GitHub-Anfrage konnte nicht erstellt werden.")
  end if
  result = try(_readRelease(request))
  WinHttpCloseHandle(request)
  WinHttpCloseHandle(connection)
  return result
end function

// Fetch stable release metadata using the Windows HTTP client.
function fetchLatest()
  session = WinHttpOpen("MiniSecureSSHClient-Updater", WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY, void, void, 0)
  if session == 0 then return error(4905, "WinHTTP ist nicht verfügbar.") end if
  result = try(_fetchRelease(session))
  WinHttpCloseHandle(session)
  return result
end function
#elif TARGET_OS == "linux" or TARGET_OS == "minux"
#if TARGET_OS == "minux"
// std.net.http makes one request with peer and hostname verification.
// Do not follow redirects or read an error response as a release.
// @param limit Upper bound on the response body in bytes.
function _minuxBody(limit)
  headers = [["User-Agent", "MiniSecureSSHClient-Updater"], ["Accept", "application/vnd.github+json"]]
  response = http.open("GET", API_URL, headers, void, TIMEOUT_MS)
  defer response.close()
  if response.status != 200 then return error(4907, "GitHub antwortet mit HTTP " + response.status + ".") end if
  return b.decodeUtf8(response.readAll(limit))
end function
#endif

// Query the release API via the native Linux or MinUX transport.
function fetchLatest()
#if TARGET_OS == "minux"
  text = _minuxBody(MAX_JSON_BYTES)
#else
  text = linux.fetchBody(API_URL, MAX_JSON_BYTES, TIMEOUT_MS)
#endif
  info = _releaseInfo(text)
  if info is void then return error(4910, "Release-Angaben sind unvollständig.") end if
  if info.digest == "" then return void end if
  return info
end function
#else
function fetchLatest()
  return void
end function
#endif

// Publish metadata only if the remote version is newer than the running client.
// @param delayMs Milliseconds to wait before contacting the release API.
function _checkWorker(delayMs)
  global _info
  time.sleep(delayMs)
  result = try(fetchLatest())
  if typeof(result) == "struct" and compareVersions(result.version, version.APP_VERSION) > 0 then
    _info = result
  end if
  return 0
end function

// Schedule the delayed release lookup once per application run.
// @param delayMs Milliseconds to wait before contacting the release API.
function startCheck(delayMs = 2500)
  global _started
  if _started then return 0 end if
  _started = true
  worker = Thread(_checkWorker, "update-check")
  if not worker.Start(delayMs) then _started = false end if
  return 0
end function

// Construct the canonical repository link for a validated release version.
// @param info Selected release and its source metadata.
function releaseUrl(info)
  numbers = parseVersion(info.version)
  if numbers is void then return error(4912, "Ungültige Release-Version.") end if
  clean = numbers[0] + "." + numbers[1] + "." + numbers[2]
  if info.version != clean then return error(4912, "Ungültige Release-Version.") end if
  tag = "v" + clean
  if info.htmlUrl == RELEASE_ROOT + "/tag/" + clean then tag = clean end if
  return RELEASE_ROOT + "/tag/" + tag
end function

// Open the canonical release page on desktops with an external URI handler.
// @param info Selected release and its source metadata.
function openRelease(info)
  url = releaseUrl(info)
#if TARGET_OS == "linux"
  return linux.openPage(url)
#elif TARGET_OS == "windows"
  result = _shellExecute(void, "open", url, void, void, 1)
  if result <= 32 then return error(4912, "Release-Seite konnte nicht geöffnet werden.") end if
  return true
#endif
end function
