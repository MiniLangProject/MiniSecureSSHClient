/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the translation catalogue. The shipped catalogues must
// stay in sync: a key that exists in one language but not in another is a
// packaging bug that shows up as a raw identifier in the UI. The fallback chain
// is verified against throw-away directories so the shipped files cannot hide a
// broken lookup.
// Usage: test_i18n.exe
import i18n
import std.fs as fs
import std.io.file as file
import std.process as proc
import std.string as str

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

// Keys of `left` that are missing in `right`.
function missingFrom(left, right)
  missing = []
  for each key in left
    found = false
    for each other in right
      if key == other then found = true end if
    end for
    if not found then missing = missing + [key] end if
  end for
  return missing
end function

// @internal
function _tempDirectory(name)
  tmp = proc.environment("TEMP")
  if typeof(tmp) != "string" or tmp == "" then tmp = proc.environment("TMPDIR") end if
  if typeof(tmp) != "string" or tmp == "" then
#if TARGET_OS == "linux"
    tmp = "/tmp"
#else
    tmp = "."
#endif
  end if
  path = fs.joinPath(tmp, "msssh-i18n-" + name)
  file.createDirectory(path)
  return path
end function

// @internal
function _writeCatalogue(directory, name, body)
  return fs.writeAllText(fs.joinPath(directory, name + ".json"), body)
end function

function main(args)
  // --- shipped catalogues ---------------------------------------------------
  loaded = try(i18n.load())
  expect(typeof(loaded) != "error", "shipped catalogues load")
  expect(len(i18n.languages()) >= 2, "both shipped languages are listed")
  expect(typeof(try(i18n.init())) != "error", "init selects a language")
  expect(i18n.available(), "a language is selected after init")

  german = i18n.keysOf("de")
  english = i18n.keysOf("en")
  expect(len(german) > 200, "German catalogue has the UI keys")
  expect(len(english) > 200, "English catalogue has the UI keys")

  missingGerman = missingFrom(english, german)
  missingEnglish = missingFrom(german, english)
  expect(len(missingGerman) == 0, "every English key exists in German: " + str.join(missingGerman, ", "))
  expect(len(missingEnglish) == 0, "every German key exists in English: " + str.join(missingEnglish, ", "))

  expect(typeof(try(i18n.setLanguage("de"))) != "error", "German can be selected")
  expect(i18n.language() == "de", "selection is remembered")
  expect(i18n.languageName("de") == "Deutsch", "German name comes from __name")
  expect(i18n.languageName("en") == "English", "English name comes from __name")
  expect(i18n.t("common.cancel") == "Abbrechen", "German text is returned")

  expect(typeof(try(i18n.setLanguage("en"))) != "error", "English can be selected")
  expect(i18n.t("common.cancel") == "Cancel", "English text is returned")
  expect(i18n.t("does.not.exist") == "does.not.exist", "unknown key falls back to the key")

  expect(typeof(try(i18n.setLanguage("xx"))) == "error", "unknown language is rejected")
  expect(i18n.language() == "en", "rejected selection leaves the language untouched")

  // --- placeholders ---------------------------------------------------------
  expect(i18n.f1("common.cancel", "x") == "Cancel", "f1 keeps text without placeholders")
  expect(i18n.fill("{0} und {1}", ["a", "b"]) == "a und b", "fill replaces two placeholders")
  expect(i18n.f2("status.connecting", "host", "22") == "Connecting to host:22 …", "f2 fills two values")
  detail = i18n.f4("ai.confirm.detail.open", "Prod", "alice", "srv", "22")
  expect(str.contains(detail, "Prod") and str.contains(detail, "alice@srv:22") and str.contains(detail, "(alice@srv:22)"), "f4 fills four values")
  expect(not str.contains(detail, "{"), "f4 leaves no placeholder behind")
  expect(i18n.f4("common.cancel", "a", "b", "c", "d") == "Cancel", "f4 keeps text without placeholders")
  expect(i18n.fill("{0}{1}{2}{3}", [1, 2, 3, 4]) == "1234", "fill converts non-strings")

  // Every formatted key must have the same placeholders in both languages,
  // otherwise a translated sentence can silently drop a value.
  defects = []
  for each key in english
    left = i18n.t(key)
    i18n.setLanguage("de")
    right = i18n.t(key)
    i18n.setLanguage("en")
    n = 0
    while n < 10
      marker = "{" + n + "}"
      if str.contains(left, marker) != str.contains(right, marker) then
        defects = defects + [key + " " + marker]
      end if
      n = n + 1
    end while
  end for
  expect(len(defects) == 0, "placeholders match in both languages: " + str.join(defects, ", "))

  // --- fallback chain -------------------------------------------------------
  directory = _tempDirectory("fallback")
  _writeCatalogue(directory, "xx", "{\"__code\":\"xx\",\"__name\":\"Testisch\",\"only.xx\":\"xx\",\"shared\":\"xx\"}")
  _writeCatalogue(directory, "en", "{\"__code\":\"en\",\"__name\":\"English\",\"only.en\":\"en\",\"shared\":\"en\"}")
  expect(typeof(try(i18n.load(directory))) != "error", "test catalogues load from an explicit directory")
  expect(typeof(try(i18n.setLanguage("xx"))) != "error", "language without its own English keys can be selected")
  expect(i18n.t("shared") == "xx", "selected language wins")
  expect(i18n.t("only.en") == "en", "missing key falls back to English")
  expect(i18n.t("nope") == "nope", "key without any translation stays the key")
  expect(i18n.languageName("xx") == "Testisch", "display name of a custom catalogue")

  // A catalogue without __name is rejected instead of showing a blank entry.
  broken = _tempDirectory("broken")
  _writeCatalogue(broken, "yy", "{\"a\":\"b\"}")
  expect(typeof(try(i18n.load(broken))) == "error", "catalogue without __name is rejected")

  // --- startup --------------------------------------------------------------
  expect(typeof(try(i18n.init(directory))) != "error", "init loads an explicit directory")
  expected = false
  for each code in i18n.languages()
    if code == i18n.language() then expected = true end if
  end for
  expect(expected, "init selects an available language")
  expect(i18n.available(), "init leaves a usable catalogue")

  print "[OK]   i18n tests finished"
  return 0
end function
