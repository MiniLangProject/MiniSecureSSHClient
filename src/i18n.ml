/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Translation catalogue for the desktop shell. Every user-visible string is a
// flat key in a JSON object; the catalogues live next to the executable in the
// `lang` directory (german.json, english.json, ...). A catalogue carries two
// metadata keys: "__code" (file name without extension) and "__name" (label in
// the language selector). Adding a language means dropping another JSON file
// into that directory; no source change is required.
//
// Lookup order: selected language, English, the key itself. A missing key is
// therefore visible as its identifier instead of an empty control. The module
// never touches the vault: the selected code is a non-secret preference in
// `%APPDATA%\MiniSecureSSHClient\language.txt`, so the unlock window already
// uses the last choice.
package i18n

import std.ds.hashmap as hm
import std.fs as fs
import app.paths as paths
import std.json as json
import std.process as proc
import std.string as str

// Language used when no catalogue was selected yet.
const DEFAULT_LANGUAGE = "de"
// Language consulted when the selected catalogue misses a key.
const FALLBACK_LANGUAGE = "en"
// Directory name that holds the catalogues next to the executable.
const DIRECTORY_NAME = "lang"

// Absolute path of the catalogue directory, "" until loaded.
_dir = ""
// Current language code, DEFAULT_LANGUAGE until a catalogue is selected.
_language = DEFAULT_LANGUAGE
// HashMap with the keys of the selected language, void until loaded.
_strings = void
// HashMap with the English keys used as fallback.
_fallback = void
// HashMap code -> HashMap catalogue, void until loaded.
_catalogues = void

// Byte-wise comparison of two strings, used to sort codes and keys. std.sort
// compares numerically, so strings get their own tiny comparator here.
// @internal
function _less(left, right)
  a = bytes(left)
  b = bytes(right)
  n = len(a)
  if len(b) < n then n = len(b) end if
  i = 0
  while i < n
    if a[i] != b[i] then return a[i] < b[i] end if
    i = i + 1
  end while
  return len(a) < len(b)
end function

// Stable insertion sort for short string arrays (language codes, keys).
// @internal
function _sortStrings(items)
  i = 1
  while i < len(items)
    current = items[i]
    j = i - 1
    while j >= 0 and _less(current, items[j])
      items[j + 1] = items[j]
      j = j - 1
    end while
    items[j + 1] = current
    i = i + 1
  end while
  return items
end function

// @internal
function _error(code, message)
  return error(code, message)
end function

// Directory part of a path, without the trailing separator.
// @internal
function _parent(path)
  cut = str.lastIndexOf(path, "\\")
  slash = str.lastIndexOf(path, "/")
  if slash > cut then cut = slash end if
  if cut <= 0 then return "" end if
  return str.substr(path, 0, cut)
end function

// Candidate catalogue directories, most specific first. A development build
// lives in `build\`, so the parent directory of the executable is the repository
// root and the second entry resolves `lang` there.
// @internal
function _candidates()
  items = []
#if TARGET_OS == "minux"
  items = ["/usr/share/msssh/lang"]
#endif
  exe = proc.executablePath()
  if typeof(exe) == "string" and exe != "" then
    base = _parent(exe)
    if base != "" then
      items = items + [fs.joinPath(base, DIRECTORY_NAME)]
      parent = _parent(base)
      if parent != "" then items = items + [fs.joinPath(parent, DIRECTORY_NAME)] end if
    end if
  end if
  cwd = proc.currentDirectory()
  if typeof(cwd) == "string" and cwd != "" then
    items = items + [fs.joinPath(cwd, DIRECTORY_NAME)]
    up = _parent(cwd)
    if up != "" then items = items + [fs.joinPath(up, DIRECTORY_NAME)] end if
  end if
  return items
end function

// First candidate that exists as a directory, "" when none does.
// @internal
function _resolveDirectory()
  for each candidate in _candidates()
    if fs.isDir(candidate) then return candidate end if
  end for
  return ""
end function

// Parsed catalogue of one file, error when the file is not a JSON object or
// lacks the two metadata keys. The file name is free (german.json); `__code` is
// the stable code stored in the preference file and `__name` is the label in the
// language selector.
// @internal
function _readCatalogue(path)
  text = try(fs.readAllText(path))
  if typeof(text) == "error" then return text end if
  parsed = try(json.parse(text))
  if typeof(parsed) == "error" then return parsed end if
  if typeof(parsed) != "struct" then return _error(7101, "catalogue is not a JSON object: " + path) end if
  name = parsed.get("__name")
  if typeof(name) != "string" or name == "" then
    return _error(7102, "catalogue has no __name: " + path)
  end if
  code = parsed.get("__code")
  if typeof(code) != "string" or code == "" then
    return _error(7107, "catalogue has no __code: " + path)
  end if
  return parsed
end function

// Loads every catalogue in `directory` (or the resolved `lang` directory).
// A missing directory or a broken catalogue is an error: packaging mistakes
// must fail the test run instead of showing keys at runtime.
// @param directory Optional explicit catalogue directory.
function load(directory = "")
  global _dir
  global _catalogues
  global _fallback
  dir = directory
  if dir == "" then dir = _resolveDirectory() end if
  if dir == "" or not fs.isDir(dir) then
    return _error(7100, "no language directory found (expected " + DIRECTORY_NAME + " next to the executable)")
  end if
  names = try(fs.listDir(dir))
  if typeof(names) == "error" then return names end if
  catalogues = hm.HashMap.new()
  for each name in names
    if not str.endsWith(name, ".json") then continue end if
    path = fs.joinPath(dir, name)
    parsed = try(_readCatalogue(path))
    if typeof(parsed) == "error" then return parsed end if
    code = parsed.get("__code")
    if catalogues.has(code) then
      return _error(7108, "duplicate language code " + code + " in " + path)
    end if
    catalogues.set(code, parsed)
  end for
  if catalogues.count() == 0 then
    return _error(7103, "no language catalogue in " + dir)
  end if
  fallback = void
  if catalogues.has(FALLBACK_LANGUAGE) then fallback = catalogues.get(FALLBACK_LANGUAGE) end if
  _dir = dir
  _catalogues = catalogues
  _fallback = fallback
  return 0
end function

// Selects a catalogue. The call fails for an unknown code and leaves the
// current selection untouched.
// @param code Language code, e.g. "de" or "en".
function setLanguage(code)
  global _language
  global _strings
  global _catalogues
  if _catalogues is void then return _error(7104, "language catalogues are not loaded") end if
  if typeof(code) != "string" or code == "" then return _error(7105, "invalid language code") end if
  if not _catalogues.has(code) then return _error(7106, "unknown language: " + code) end if
  _strings = _catalogues.get(code)
  _language = code
  return 0
end function

// Code of the selected catalogue.
function language()
  global _language
  return _language
end function

// Absolute catalogue directory, "" before `load`.
function directory()
  global _dir
  return _dir
end function

// True once a catalogue is selected.
function available()
  global _strings
  return _strings is not void
end function

// Sorted language codes of the loaded catalogues.
function languages()
  global _catalogues
  if _catalogues is void then return [] end if
  codes = _catalogues.keysArray()
  return _sortStrings(codes)
end function

// Display name of a catalogue, the code when the metadata key is missing.
// @param code Language identifier used by the translation catalog.
function languageName(code)
  global _catalogues
  if _catalogues is void or not _catalogues.has(code) then return code end if
  catalogue = _catalogues.get(code)
  name = catalogue.get("__name")
  if typeof(name) != "string" or name == "" then return code end if
  return name
end function

// Translation of `key` in the selected language. Falls back to English, then to
// the key itself, so a missing entry is obvious without breaking the window.
// @param key Translation key to look up.
function t(key)
  global _strings
  global _fallback
  if typeof(key) != "string" then return "" end if
  if _strings is not void and _strings.has(key) then
    value = _strings.get(key)
    if typeof(value) == "string" then return value end if
  end if
  if _fallback is not void and _fallback.has(key) then
    value = _fallback.get(key)
    if typeof(value) == "string" then return value end if
  end if
  return key
end function

// True when the selected catalogue or the fallback defines `key`.
// @param key Translation key to look up.
function has(key)
  global _strings
  global _fallback
  if _strings is not void and _strings.has(key) then return true end if
  if _fallback is not void and _fallback.has(key) then return true end if
  return false
end function

// Replaces `{0}`..`{9}` in `template` with the matching array entry.
// @param template Localized format string with numbered placeholders.
// @param values Substitutions in placeholder order.
function fill(template, values)
  text = template
  if typeof(values) != "array" then return text end if
  i = 0
  while i < len(values) and i < 10
    text = str.replaceAll(text, "{" + i + "}", "" + values[i])
    i = i + 1
  end while
  return text
end function

// Translation with one placeholder.
// @param key Translation key to look up.
// @param a First substitution.
function f1(key, a)
  return fill(t(key), [a])
end function

// Translation with two placeholders.
// @param key Translation key to look up.
// @param a First substitution.
// @param b Second substitution.
function f2(key, a, b)
  return fill(t(key), [a, b])
end function

// Translation with three placeholders.
// @param key Translation key to look up.
// @param a First substitution.
// @param b Second substitution.
// @param c Third substitution.
function f3(key, a, b, c)
  return fill(t(key), [a, b, c])
end function

// Translation with four placeholders, used by the host-key dialogs.
// @param key Translation key to look up.
// @param a First substitution.
// @param b Second substitution.
// @param c Third substitution.
// @param d Fourth substitution.
function f4(key, a, b, c, d)
  return fill(t(key), [a, b, c, d])
end function

// Sorted user keys of a loaded catalogue, without the "__" metadata entries.
// Used by the catalogue test to compare the languages.
// @param code Language identifier used by the translation catalog.
function keysOf(code)
  global _catalogues
  if _catalogues is void or not _catalogues.has(code) then return [] end if
  catalogue = _catalogues.get(code)
  all = catalogue.keysArray()
  keys = []
  for each key in all
    if str.startsWith(key, "__") then continue end if
    keys = keys + [key]
  end for
  return _sortStrings(keys)
end function

// Preference file with the last selected code. Non-secret on purpose: the
// unlock window runs before the vault is open.
// @internal
function _preferencePath()
  directory = paths.dataDirectory()
  if directory == "" then return "" end if
  return fs.joinPath(directory, "language.txt")
end function

// Language code stored by the last session, "" when none is stored.
function storedCode()
  path = _preferencePath()
  if path == "" or not fs.exists(path) then return "" end if
  text = try(fs.readAllText(path))
  if typeof(text) != "string" then return "" end if
  code = str.trim(text)
  if code == "" then return "" end if
  return code
end function

// Stores the selected code so the next start can use it before unlock.
// @param code Language identifier used by the translation catalog.
function saveCode(code)
  global _language
  path = _preferencePath()
  if path == "" then return 0 end if
  paths.ensureDirectory(paths.dataDirectory())
  written = try(fs.writeAllText(path, code + "\n"))
  if typeof(written) == "error" then return written end if
  _language = code
  return 0
end function

// Startup entry point: loads the catalogues and selects the stored language,
// falling back to DEFAULT_LANGUAGE, then to the first available catalogue.
// @param directory Optional language catalog directory, resolved automatically when empty.
function init(directory = "")
  loaded = try(load(directory))
  if typeof(loaded) == "error" then return loaded end if
  code = storedCode()
  if code == "" then code = DEFAULT_LANGUAGE end if
  selected = try(setLanguage(code))
  if typeof(selected) == "error" then
    codes = languages()
    if len(codes) == 0 then return selected end if
    selected = try(setLanguage(codes[0]))
    if typeof(selected) == "error" then return selected end if
  end if
  return 0
end function
