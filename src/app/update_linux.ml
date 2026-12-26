// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

package app.update_linux

import std.bytes as b
import std.string as str

extern function _curlInit(flags as i64) from "libcurl.so.4" symbol "curl_global_init" returns i32
extern function _easyInit() from "libcurl.so.4" symbol "curl_easy_init" returns ptr
extern function _easyCleanup(handle as ptr) from "libcurl.so.4" symbol "curl_easy_cleanup" returns void
extern function _setLong(handle as ptr, option as i32, value as i64) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
extern function _setText(handle as ptr, option as i32, value as cstr) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
extern function _setPointer(handle as ptr, option as i32, value as ptr) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
extern function _responseInfo(handle as ptr, option as i32, value as bytes) from "libcurl.so.4" symbol "curl_easy_getinfo" returns i32
extern function _perform(handle as ptr) from "libcurl.so.4" symbol "curl_easy_perform" returns i32
extern function _appendHeader(list as ptr, header as cstr) from "libcurl.so.4" symbol "curl_slist_append" returns ptr
extern function _freeHeaders(list as ptr) from "libcurl.so.4" symbol "curl_slist_free_all" returns void

extern function _openMemory(buffer as ptr, capacity as u64, mode as cstr) from "libc.so.6" symbol "fmemopen" returns ptr
extern function _setBuffer(stream as ptr, buffer as ptr, mode as i32, size as u64) from "libc.so.6" symbol "setvbuf" returns i32
extern function _position(stream as ptr) from "libc.so.6" symbol "ftell" returns i64
extern function _closeStream(stream as ptr) from "libc.so.6" symbol "fclose" returns i32
extern function _launchUri(uri as cstr, context as ptr, detail as ptr) from "libgio-2.0.so.0" symbol "g_app_info_launch_default_for_uri" returns i32

const CURL_GLOBAL_DEFAULT = 3
const CURLOPT_URL = 10002
const CURLOPT_WRITEDATA = 10001
const CURLOPT_USERAGENT = 10018
const CURLOPT_HTTPHEADER = 10023
const CURLOPT_FOLLOWLOCATION = 52
const CURLOPT_NOSIGNAL = 99
const CURLOPT_CONNECTTIMEOUT_MS = 156
const CURLOPT_TIMEOUT_MS = 155
const CURLINFO_RESPONSE_CODE = 0x200002
const UNBUFFERED = 2
const REQUEST_TIMEOUT_MS = 20000

synchronized _initialized = false

function synchronized _initialize()
  global _initialized
  if not _initialized then
    if _curlInit(CURL_GLOBAL_DEFAULT) != 0 then return error(4905, "libcurl konnte nicht initialisiert werden.") end if
    _initialized = true
  end if
  return true
end function

function _requireOption(result)
  if result != 0 then return error(4904, "GitHub-Anfrage konnte nicht konfiguriert werden.") end if
  return true
end function

function _configure(handle, url, headers, stream, connectTimeoutMs)
  _requireOption(_setText(handle, CURLOPT_URL, url))
  _requireOption(_setText(handle, CURLOPT_USERAGENT, "MiniSecureSSHClient-Updater"))
  _requireOption(_setPointer(handle, CURLOPT_HTTPHEADER, headers))
  _requireOption(_setPointer(handle, CURLOPT_WRITEDATA, stream))
  _requireOption(_setLong(handle, CURLOPT_FOLLOWLOCATION, 0))
  _requireOption(_setLong(handle, CURLOPT_NOSIGNAL, 1))
  _requireOption(_setLong(handle, CURLOPT_CONNECTTIMEOUT_MS, connectTimeoutMs))
  _requireOption(_setLong(handle, CURLOPT_TIMEOUT_MS, REQUEST_TIMEOUT_MS))
  return true
end function

// libcurl uses its default TLS verification and the system trust store.
// Its default writer writes into a bounded unbuffered stream over our bytes.
function fetchBody(url, limit, connectTimeoutMs)
  if not str.startsWith(url, "https://") then return error(4904, "HTTPS ist für Updates erforderlich.") end if
  _initialize()

  buffer = bytes(limit + 2)
  stream = _openMemory(nativeBytesPtr(buffer), len(buffer), "w")
  if stream == 0 then return error(4905, "Antwortpuffer konnte nicht geöffnet werden.") end if
  defer _closeStream(stream)
  if _setBuffer(stream, void, UNBUFFERED, 0) != 0 then return error(4905, "Antwortpuffer konnte nicht konfiguriert werden.") end if

  headers = _appendHeader(void, "Accept: application/vnd.github+json")
  if headers == 0 then return error(4905, "GitHub-Anfrage konnte nicht erstellt werden.") end if
  defer _freeHeaders(headers)
  handle = _easyInit()
  if handle == 0 then return error(4905, "libcurl ist nicht verfügbar.") end if
  defer _easyCleanup(handle)
  _configure(handle, url, headers, stream, connectTimeoutMs)

  result = _perform(handle)
  size = _position(stream)
  if size > limit then return error(4909, "GitHub-Antwort ist zu groß.") end if
  if result != 0 or size < 0 then return error(4908, "GitHub-Antwort abgebrochen (libcurl " + result + ").") end if

  status = bytes(8)
  if _responseInfo(handle, CURLINFO_RESPONSE_CODE, status) != 0 then
    return error(4906, "GitHub-Antwort ohne HTTP-Status.")
  end if
  code = b.readU64LE(status, 0)
  if code != 200 then return error(4907, "GitHub antwortet mit HTTP " + code + ".") end if
  return b.decodeUtf8(slice(buffer, 0, size))
end function

function openPage(url)
  if _launchUri(url, void, void) == 0 then return error(4912, "Release-Seite konnte nicht geöffnet werden.") end if
  return true
end function
