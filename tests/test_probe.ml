// Headless tests for the server identification used by the profile table.
// The SSH banner is the always-available hint, /etc/os-release is the exact
// answer; both are parsed by pure functions here. Usage: test_probe.exe
import app.probe as probe

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  // /etc/os-release: ID wins, PRETTY_NAME is the label the table shows.
  release = probe.fromRelease("NAME=\"Ubuntu\"\nID=ubuntu\nID_LIKE=debian\nPRETTY_NAME=\"Ubuntu 24.04.4 LTS\"\nVERSION_ID=\"24.04\"\n")
  expect(release[0] == "ubuntu", "os-release ID ubuntu is recognised")
  expect(release[1] == "Ubuntu 24.04.4 LTS", "os-release PRETTY_NAME becomes the label")

  // Quotes are optional in os-release, and a missing pretty name still yields
  // a readable label instead of an empty cell.
  plain = probe.fromRelease("ID=debian\n")
  expect(plain[0] == "debian", "unquoted os-release ID is read")
  expect(plain[1] == "Debian", "missing PRETTY_NAME falls back to the distro name")

  // ID_LIKE helps for derivatives that use their own ID.
  like = probe.fromRelease("ID=linuxmint\nID_LIKE=\"ubuntu debian\"\n")
  expect(like[0] != "", "derivative with ID_LIKE still gets a badge")

  // A uname line is not a release file; `describe` falls back to matching the
  // raw text, which must still produce the Linux badge.
  expect(probe.fromRelease("Linux 5.15.0-91-generic\n")[0] == "", "uname text is not an os-release file")
  expect(probe.canonical("Linux 5.15.0-91-generic") == "linux", "uname output maps to the Linux badge")

  // Everything else is "unknown", never a wrong badge.
  expect(probe.fromRelease("")[0] == "", "empty release text is unknown")
  expect(probe.fromRelease("IRIX64 6.5\n")[0] == "", "unknown systems are not guessed")

  // Banner fallback while no exec channel is available yet.
  banner = probe.fromBanner("SSH-2.0-OpenSSH_9.6p1 Ubuntu-3ubuntu13.11")
  expect(banner[0] == "ubuntu", "Ubuntu banner is recognised")
  expect(banner[1] == "Ubuntu", "banner gives a display name")
  expect(probe.fromBanner("SSH-2.0-OpenSSH_9.6")[0] == "linux", "plain OpenSSH maps to Linux")
  expect(probe.fromBanner("SSH-2.0-Win32-OpenSSH_9.5")[0] == "windows", "Win32-OpenSSH maps to Windows")
  expect(probe.fromBanner("SSH-2.0-dropbear_2022.83")[0] == "linux", "Dropbear maps to Linux")
  expect(probe.fromBanner("SSH-2.0-FreeBSD-20231231")[0] == "freebsd", "FreeBSD banner is recognised")
  expect(probe.fromBanner("")[0] == "", "missing banner is unknown")

  // Families share one badge so the table does not invent a colour per clone.
  expect(probe.canonical("rocky") == "rhel", "RHEL clones share the RHEL badge")
  expect(probe.canonical("opensuse-leap") == "suse", "openSUSE is recognised")
  expect(probe.canonical("alpine") == "alpine", "Alpine is recognised")
  expect(probe.canonical("plan9") == "", "unknown IDs stay unknown")

  print "probe: all checks passed"
  return 0
end function
