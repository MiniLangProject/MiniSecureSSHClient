// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

package app.update_linux

import std.bytes as b
import std.string as str

// Initialize libcurl before creating request handles.
// @param flags Facilities requested during curl initialization.
// @returns Zero on success or a curl error code.
extern function _curlInit(flags as i64) from "libcurl.so.4" symbol "curl_global_init" returns i32
// Allocate an easy handle for one release request.
// @returns An easy handle or a null pointer on failure.
extern function _easyInit() from "libcurl.so.4" symbol "curl_easy_init" returns ptr
// Release a libcurl easy handle and its connection resources.
// @param handle Curl easy handle for the current transfer.
extern function _easyCleanup(handle as ptr) from "libcurl.so.4" symbol "curl_easy_cleanup" returns void
// Set an integer option on the release request.
// @param handle Curl easy handle for the current transfer.
// @param option Native libcurl option or information selector.
// @param value Numeric value to pass to curl.
// @returns The libcurl status code.
extern function _setLong(handle as ptr, option as i32, value as i64) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
// Set a string option such as the release API URL.
// @param handle Curl easy handle for the current transfer.
// @param option Native libcurl option or information selector.
// @param value Text supplied for the configured option.
// @returns The libcurl status code.
extern function _setText(handle as ptr, option as i32, value as cstr) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
// Attach a native object such as the header list or output stream.
// @param handle Curl easy handle for the current transfer.
// @param option Native libcurl option or information selector.
// @param value Pointer retained for the duration of the request.
// @returns The libcurl status code.
extern function _setPointer(handle as ptr, option as i32, value as ptr) from "libcurl.so.4" symbol "curl_easy_setopt" returns i32
// Retrieve a numeric transfer property after the request finishes.
// @param handle Curl easy handle for the current transfer.
// @param option Native libcurl option or information selector.
// @param value Output storage for the numeric response property.
// @returns Zero when the requested information was available.
extern function _responseInfo(handle as ptr, option as i32, value as bytes) from "libcurl.so.4" symbol "curl_easy_getinfo" returns i32
// Perform the configured synchronous transfer on the update worker.
// @param handle Curl easy handle for the current transfer.
// @returns Zero on success or a transfer error code.
extern function _perform(handle as ptr) from "libcurl.so.4" symbol "curl_easy_perform" returns i32
// Append an HTTP header to a libcurl string list.
// @param list Native list of HTTP request headers.
// @param header Complete header line to append.
// @returns The updated list head or zero on allocation failure.
extern function _appendHeader(list as ptr, header as cstr) from "libcurl.so.4" symbol "curl_slist_append" returns ptr
// Release the header list after libcurl has finished reading it.
// @param list Native list of HTTP request headers.
extern function _freeHeaders(list as ptr) from "libcurl.so.4" symbol "curl_slist_free_all" returns void

// Open a fixed-capacity memory stream for the response body.
// @param buffer Backing storage for the response.
// @param capacity Maximum memory stream size in bytes.
// @param mode C stream access mode.
// @returns A stream pointer or zero on failure.
extern function _openMemory(buffer as ptr, capacity as u64, mode as cstr) from "libc.so.6" symbol "fmemopen" returns ptr
// Configure buffering for the response stream.
// @param stream Memory stream receiving the response body.
// @param buffer Optional buffering storage supplied to the C runtime.
// @param mode Stream buffering mode.
// @param size Buffer capacity in bytes.
// @returns Zero when the buffering mode was accepted.
extern function _setBuffer(stream as ptr, buffer as ptr, mode as i32, size as u64) from "libc.so.6" symbol "setvbuf" returns i32
// Inspect the current byte position in the response stream.
// @param stream Memory stream receiving the response body.
// @returns The byte offset or a negative error.
extern function _position(stream as ptr) from "libc.so.6" symbol "ftell" returns i64
// Close the stream associated with the response buffer.
// @param stream Memory stream receiving the response body.
// @returns Zero on success or an EOF error.
extern function _closeStream(stream as ptr) from "libc.so.6" symbol "fclose" returns i32
// Delegate a release URL to the default Linux desktop application.
// @param uri Release page URL to open.
// @param context Optional desktop launch context.
// @param detail Optional output pointer for a launch error.
// @returns True when the desktop accepted the URI.
extern function _launchUri(uri as cstr, context as ptr, detail as ptr) from "libgio-2.0.so.0" symbol "g_app_info_launch_default_for_uri" returns i32

// Default set of libcurl facilities to initialize.
const CURL_GLOBAL_DEFAULT = 3
// Option supplying the HTTPS endpoint.
const CURLOPT_URL = 10002
// Option assigning the response body stream.
const CURLOPT_WRITEDATA = 10001
// Option identifying the client to the release API.
const CURLOPT_USERAGENT = 10018
// Option binding the list of request headers.
const CURLOPT_HTTPHEADER = 10023
// Option controlling whether curl follows HTTP redirects.
const CURLOPT_FOLLOWLOCATION = 52
// Option disabling signal use in the background worker.
const CURLOPT_NOSIGNAL = 99
// Connection establishment timeout option in milliseconds.
const CURLOPT_CONNECTTIMEOUT_MS = 156
// Overall transfer timeout option in milliseconds.
const CURLOPT_TIMEOUT_MS = 155
// Information selector for the final HTTP response status.
const CURLINFO_RESPONSE_CODE = 0x200002
// C runtime mode for immediate writes to the memory stream.
const UNBUFFERED = 2
// Total time budget for a Linux release request in milliseconds.
const REQUEST_TIMEOUT_MS = 20000

// Whether the process has initialized the curl runtime.
synchronized _initialized = false

// Set up the curl runtime for the first update request.
function synchronized _initialize()
  global _initialized
  if not _initialized then
    if _curlInit(CURL_GLOBAL_DEFAULT) != 0 then return error(4905, "libcurl konnte nicht initialisiert werden.") end if
    _initialized = true
  end if
  return true
end function

// Convert a nonzero curl configuration status into an update error.
// @param result Return code from a curl configuration call.
function _requireOption(result)
  if result != 0 then return error(4904, "GitHub-Anfrage konnte nicht konfiguriert werden.") end if
  return true
end function

// Bind headers, response storage and network limits to an easy handle.
// @param handle Curl easy handle for the current transfer.
// @param url HTTPS endpoint for the release metadata.
// @param headers Curl list of HTTP request headers.
// @param stream Memory stream receiving the response body.
// @param connectTimeoutMs Connection establishment budget in milliseconds.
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
// @param url HTTPS endpoint for the release metadata.
// @param limit Maximum response body size in bytes.
// @param connectTimeoutMs Connection establishment budget in milliseconds.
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

// Launch the release page through the Linux desktop URI handler.
// @param url Validated GitHub release page address.
function openPage(url)
  if _launchUri(url, void, void) == 0 then return error(4912, "Release-Seite konnte nicht geöffnet werden.") end if
  return true
end function
