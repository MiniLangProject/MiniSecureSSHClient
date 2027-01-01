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

const API_PATH = "/repos/" + version.REPOSITORY + "/releases/latest"
const API_URL = "https://api.github.com" + API_PATH
const RELEASE_ROOT = "https://github.com/" + version.REPOSITORY + "/releases"
const MAX_JSON_BYTES = 1048576
const TIMEOUT_MS = 8000
#if TARGET_OS == "minux"
const ASSET_SUFFIX = "-minux-x64.tar.gz"
#elif TARGET_OS == "linux"
const ASSET_SUFFIX = "-linux-x64.tar.gz"
#elif TARGET_OS == "windows"
const ASSET_SUFFIX = "-win-x64-setup.exe"
const WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY = 4
const WINHTTP_FLAG_SECURE = 0x00800000
const WINHTTP_OPTION_REDIRECT_POLICY = 88
const WINHTTP_QUERY_STATUS_CODE_NUMBER = 0x20000013

extern function WinHttpOpen(agent as wstr, accessType as u32, proxy as ptr, bypass as ptr, flags as u32) from "winhttp.dll" returns ptr
extern function WinHttpConnect(session as ptr, name as wstr, port as u32, reserved as u32) from "winhttp.dll" returns ptr
extern function WinHttpSetTimeouts(handle as ptr, resolveMs as i32, connectMs as i32, sendMs as i32, receiveMs as i32) from "winhttp.dll" returns bool
extern function WinHttpOpenRequest(connectHandle as ptr, verb as wstr, objectName as wstr, versionText as ptr, referrer as ptr, acceptTypes as ptr, flags as u32) from "winhttp.dll" returns ptr
extern function WinHttpSetOption(handle as ptr, option as u32, buffer as bytes, length as u32) from "winhttp.dll" returns bool
extern function WinHttpSendRequest(request as ptr, headers as wstr, headerLength as u32, optional as ptr, optionalLength as u32, totalLength as u32, context as ptr) from "winhttp.dll" returns bool
extern function WinHttpReceiveResponse(request as ptr, reserved as ptr) from "winhttp.dll" returns bool
extern function WinHttpQueryHeaders(request as ptr, level as u32, name as ptr, buffer as bytes, length as bytes, index as ptr) from "winhttp.dll" returns bool
extern function WinHttpReadData(request as ptr, buffer as ptr, count as u32, readCount as bytes) from "winhttp.dll" returns bool
extern function WinHttpCloseHandle(handle as ptr) from "winhttp.dll" returns bool
extern function GetTickCount64() from "kernel32.dll" returns u64
extern function _shellExecute(owner as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr
#endif

struct UpdateInfo
  version,
  assetName,
  digest,
  htmlUrl
end struct

synchronized _info = void
synchronized _started = false

function available()
  global _info
  return _info
end function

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

// Read stable release metadata even when the current platform has no asset.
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

function parseRelease(text)
  info = _releaseInfo(text)
  if info is void or info.digest == "" then return void end if
  return info
end function

#if TARGET_OS == "windows"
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
function _minuxBody(limit)
  headers = [["User-Agent", "MiniSecureSSHClient-Updater"], ["Accept", "application/vnd.github+json"]]
  response = http.open("GET", API_URL, headers, void, TIMEOUT_MS)
  defer response.close()
  if response.status != 200 then return error(4907, "GitHub antwortet mit HTTP " + response.status + ".") end if
  return b.decodeUtf8(response.readAll(limit))
end function
#endif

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

function _checkWorker(delayMs)
  global _info
  time.sleep(delayMs)
  result = try(fetchLatest())
  if typeof(result) == "struct" and compareVersions(result.version, version.APP_VERSION) > 0 then
    _info = result
  end if
  return 0
end function

function startCheck(delayMs = 2500)
  global _started
  if _started then return 0 end if
  _started = true
  worker = Thread(_checkWorker, "update-check")
  if not worker.Start(delayMs) then _started = false end if
  return 0
end function

function releaseUrl(info)
  numbers = parseVersion(info.version)
  if numbers is void then return error(4912, "Ungültige Release-Version.") end if
  clean = numbers[0] + "." + numbers[1] + "." + numbers[2]
  if info.version != clean then return error(4912, "Ungültige Release-Version.") end if
  tag = "v" + clean
  if info.htmlUrl == RELEASE_ROOT + "/tag/" + clean then tag = clean end if
  return RELEASE_ROOT + "/tag/" + tag
end function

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
