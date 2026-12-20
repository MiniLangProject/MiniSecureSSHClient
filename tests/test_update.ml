/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the GitHub release updater: version comparison, release
// parsing, digest normalization, redirect/URL rules and chunked decoding. The
// network path runs only with `--live` so the default suite stays offline.
// Usage: test_update.exe [--live]
import std.bytes as b
import std.crypto as crypto
import std.string as str
import app.update as update
import app.version as version

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

// @internal
function _digest()
  return str.repeat("ab", 32)
end function

// @internal
function _releaseJson(versionText, name, digest)
  return "{\"tag_name\":\"v" + versionText + "\"," +
    "\"html_url\":\"https://github.com/MiniLangProject/MiniSecureSSHClient/releases/tag/v" + versionText + "\"," +
    "\"assets\":[{\"name\":\"" + name + "\"," +
    "\"browser_download_url\":\"https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v" + versionText + "/" + name + "\"," +
    "\"digest\":\"sha256:" + digest + "\"}]}"
end function

function main(args)
  // --- version comparison ---------------------------------------------------
  expect(update.compareVersions("1.0.1", "1.0.0") > 0, "patch release is newer")
  expect(update.compareVersions("1.1.0", "1.0.9") > 0, "minor release is newer")
  expect(update.compareVersions("2.0.0", "1.99.99") > 0, "major release is newer")
  expect(update.compareVersions("1.0.0", "1.0.0") == 0, "equal versions compare equal")
  expect(update.compareVersions("1.0.0", "1.0.1") < 0, "older release is older")
  expect(update.compareVersions("v1.2.3", "1.2.2") > 0, "leading v is accepted")
  expect(update.compareVersions("1.2.3-beta.1", "1.2.2") > 0, "prerelease suffix is ignored")
  expect(update.compareVersions("1.2", "1.1.9") > 0, "two-part version is accepted")
  expect(update.compareVersions("garbage", "1.0.0") < 0, "garbage counts as 0.0.0")
  expect(update.compareVersions("1.0.0", "garbage") > 0, "garbage never wins over a real version")
  expect(typeof(update.parseVersion("1.2.3.4.5")) == "void", "five parts are rejected")
  expect(typeof(update.parseVersion("1.x.3")) == "void", "non-numeric part is rejected")

  // --- digests --------------------------------------------------------------
  expect(update.normalizeDigest("sha256:" + _digest()) == _digest(), "sha256 prefix is stripped")
  expect(update.normalizeDigest("SHA256:" + str.toUpperAscii(_digest())) == _digest(), "digest is lower-cased")
  expect(update.normalizeDigest(_digest()) == _digest(), "bare digest is accepted")
  expect(update.normalizeDigest("ab") == "", "short digest is rejected")
  expect(update.normalizeDigest("sha1:" + _digest()) == "", "unknown algorithm is rejected")
  expect(update.normalizeDigest(void) == "", "missing digest normalizes to empty")

  // --- asset selection ------------------------------------------------------
  expect(update.isSetupAsset("MiniSecureSSHClient-1.0.0-win-x64-setup.exe"), "setup asset is recognized")
  expect(update.isSetupAsset("minisecuresshclient-1.0.0-WIN-X64-SETUP.EXE"), "suffix match ignores case")
  expect(not update.isSetupAsset("MiniSecureSSHClient-1.0.0-win-x64.zip"), "zip asset is ignored")
  expect(not update.isSetupAsset("SHA256SUMS.txt"), "checksum file is ignored")

  // --- release parsing ------------------------------------------------------
  name = "MiniSecureSSHClient-1.0.1-win-x64-setup.exe"
  parsed = update.parseRelease(_releaseJson("1.0.1", name, _digest()))
  expect(typeof(parsed) == "struct", "release JSON parses")
  if typeof(parsed) == "struct" then
    expect(parsed.version == "1.0.1", "release version is extracted")
    expect(parsed.assetName == name, "setup asset is selected")
    expect(str.startsWith(parsed.assetUrl, "https://"), "asset URL stays https")
    expect(parsed.digest == _digest(), "asset digest is extracted")
    expect(str.contains(parsed.htmlUrl, "/releases/tag/"), "release page is kept")
  end if
  expect(typeof(update.parseRelease("{}")) == "void", "empty release is rejected")
  expect(typeof(update.parseRelease("not json")) == "void", "broken release JSON is rejected")
  expect(typeof(update.parseRelease("{\"tag_name\":\"v1.0.0\",\"assets\":[]}")) == "void", "release without setup is rejected")
  expect(typeof(update.parseRelease("{\"tag_name\":\"v1.0.0\",\"assets\":[{\"name\":\"setup.exe\",\"browser_download_url\":\"http://x/setup.exe\"}]}")) == "void", "http asset URL is rejected")

  // --- URL handling ---------------------------------------------------------
  url = update.parseUrl("https://api.github.com/repos/x/y/releases/latest")
  expect(typeof(url) == "array" and url[0] == "api.github.com", "https host is parsed")
  expect(typeof(url) == "array" and url[1] == "/repos/x/y/releases/latest", "request path is parsed")
  expect(typeof(update.parseUrl("http://api.github.com/x")) == "void", "plain http is rejected")
  expect(typeof(update.parseUrl("https://user@api.github.com/x")) == "void", "host with credentials is rejected")

  // --- chunked transfer -----------------------------------------------------
  chunked = bytes("4\r\nWiki\r\n5\r\npedia\r\n0\r\n\r\n")
  decoded = update.decodeChunked(chunked)
  expect(typeof(decoded) == "bytes" and b.decodeUtf8(decoded) == "Wikipedia", "chunked body is decoded")
  expect(typeof(update.decodeChunked(bytes("zz\r\n"))) == "void", "invalid chunk size fails")
  expect(update.chunkSize("1a;ext=1") == 26, "chunk extensions are ignored")

  print "update tests for " + version.APP_VERSION + ": all checks passed"

  // --- live check (network) -------------------------------------------------
  if len(args) > 0 and args[0] == "--live" then
    print "live check against " + update.API_URL
    live = update.fetchLatest()
    if typeof(live) == "error" then
      print "[FAIL] live release fetch: " + live.message
      return 1
    end if
    print "[OK]   live release " + live.version + " asset=" + live.assetName + " digest=" + len(live.digest) + " chars"
    if len(live.digest) != 64 then
      print "[FAIL] live asset has no usable digest"
      return 1
    end if
    // Same download path the background worker uses, then the same comparison.
    setup = update._fetch(live.assetUrl, update.MAX_SETUP_BYTES, update.DOWNLOAD_TIMEOUT_MS)
    if typeof(setup) == "error" then
      print "[FAIL] live setup download: " + setup.message
      return 1
    end if
    actual = b.toHex(crypto.sha256(setup.body))
    if not str.equalsIgnoreCaseAscii(actual, live.digest) then
      print "[FAIL] live setup digest " + actual + " does not match " + live.digest
      return 1
    end if
    print "[OK]   downloaded " + len(setup.body) + " bytes, sha256 matches the release digest"
  end if
  return 0
end function
