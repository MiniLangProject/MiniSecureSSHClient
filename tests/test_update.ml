/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the GitHub release updater: version comparison, release
// parsing, digest normalization and the release URL. The
// network path runs only with `--live` so the default suite stays offline.
// Usage: test_update.exe [--live]
import std.string as str
import app.update as update
import app.version as version

#if TARGET_OS == "linux"
import app.update_linux as linux
const OTHER_ASSET = "MiniSecureSSHClient-1.0.1-win-x64-setup.exe"
#else
const OTHER_ASSET = "MiniSecureSSHClient-1.0.1-linux-x64.tar.gz"
#endif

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

  // --- release parsing ------------------------------------------------------
  name = "MiniSecureSSHClient-1.0.1" + update.ASSET_SUFFIX
#if TARGET_OS == "minux"
  expect(name == "MiniSecureSSHClient-1.0.1-minux-x64.tar.gz", "MinUX selects its x64 archive")
  win = "MiniSecureSSHClient-1.0.1-win-x64-setup.exe"
  expect(update.parseRelease(_releaseJson("1.0.1", win, _digest())) is void, "Windows-only release is ignored")
#endif
  parsed = update.parseRelease(_releaseJson("1.0.1", name, _digest()))
  expect(typeof(parsed) == "struct", "release JSON parses")
  expect(typeof(update.parseRelease(_releaseJson("1.0.1", OTHER_ASSET, _digest()))) == "void", "other-platform release is ignored")
  if typeof(parsed) == "struct" then
    expect(parsed.version == "1.0.1", "release version is extracted")
    expect(parsed.assetName == name, "platform asset is selected")
    expect(update.releaseUrl(parsed) == update.RELEASE_ROOT + "/tag/v1.0.1", "canonical release URL")
    expect(parsed.digest == _digest(), "asset digest is extracted")
    expect(str.contains(parsed.htmlUrl, "/releases/tag/"), "release page is kept")
  end if
  expect(typeof(update.parseRelease("{}")) == "void", "empty release is rejected")
  expect(typeof(update.parseRelease("not json")) == "void", "broken release JSON is rejected")
  expect(typeof(update.parseRelease("{\"tag_name\":\"v1.0.0\",\"assets\":[]}")) == "void", "release without setup is rejected")
  expect(typeof(update.parseRelease("{\"tag_name\":\"v1.0.0\",\"assets\":[{\"name\":\"setup.exe\",\"browser_download_url\":\"http://x/setup.exe\"}]}")) == "void", "http asset URL is rejected")

  foreignPage = str.replaceAll(_releaseJson("1.0.1", name, _digest()), "github.com", "example.invalid")
  expect(update.parseRelease(foreignPage).htmlUrl == parsed.htmlUrl, "release URL uses the project origin")
  expect(typeof(update.parseRelease(_releaseJson("1.0.1-beta.1", name, _digest()))) == "void", "non-release tag is ignored")
  expect(typeof(update.parseRelease(_releaseJson("1.0.1", name, "ab"))) == "void", "missing full digest is rejected")
  candidate = _releaseJson("1.0.1", name, _digest())
  expect(typeof(update.parseRelease("{\"draft\":true," + str.substr(candidate, 1, len(candidate) - 1))) == "void", "draft releases are ignored")
  expect(typeof(update.parseRelease("{\"prerelease\":true," + str.substr(candidate, 1, len(candidate) - 1))) == "void", "prereleases are ignored")

  print "update tests for " + version.APP_VERSION + ": all checks passed"

  // --- live check (network) -------------------------------------------------
  liveCheck = len(args) > 0 and args[0] == "--live"
#if TARGET_OS == "minux" and defined(MSSSH_TEST_LIVE)
  // The compiler's MinUX guest runner starts test programs without arguments.
  liveCheck = true
#endif
  if liveCheck then
    print "live check against " + update.API_URL
    live = update.fetchLatest()
    if typeof(live) == "error" then
      print "[FAIL] live release fetch: " + live.message
      return 1
    end if
#if TARGET_OS == "linux"
    limited = try(linux.fetchBody(update.API_URL, 64, update.TIMEOUT_MS))
    expect(typeof(limited) == "error" and limited.code == 4909, "live response exceeding the buffer is rejected")
    if live is void then
      print "[OK]   live release metadata has no matching Linux asset"
      return 0
    end if
#endif
#if TARGET_OS == "minux"
    limited = try(update._minuxBody(64))
    expect(typeof(limited) == "error" and limited.message == "body exceeds configured limit", "live response exceeding the buffer is rejected")
#endif
    expect(typeof(live) == "struct", "live release has a platform asset")
    print "[OK]   live release " + live.version + " asset=" + live.assetName + " digest=" + len(live.digest) + " chars"
    expect(len(live.digest) == 64, "live asset has a usable digest")

  end if
  return 0
end function
