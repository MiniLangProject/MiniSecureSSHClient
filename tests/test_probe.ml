/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the server identification used by the profile table.
// The SSH banner is the always-available hint, the login MOTD adds the exact
// release; both are parsed by pure functions here. Usage: test_probe.exe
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

  // A uname line is not a release file.
  expect(probe.fromRelease("Linux 5.15.0-91-generic\n")[0] == "", "uname text is not an os-release file")
  expect(probe.canonical("Linux 5.15.0-91-generic") == "linux", "uname output maps to the Linux badge")

  // Everything else is "unknown", never a wrong badge.
  expect(probe.fromRelease("")[0] == "", "empty release text is unknown")
  expect(probe.fromRelease("IRIX64 6.5\n")[0] == "", "unknown systems are not guessed")

  // Banner fallback at connect time, before the MOTD arrives.
  banner = probe.fromBanner("SSH-2.0-OpenSSH_9.6p1 Ubuntu-3ubuntu13.11")
  expect(banner[0] == "ubuntu", "Ubuntu banner is recognised")
  expect(banner[1] == "Ubuntu", "banner gives a display name")
  expect(probe.fromBanner("SSH-2.0-OpenSSH_9.6")[0] == "linux", "plain OpenSSH maps to Linux")
  expect(probe.fromBanner("SSH-2.0-Win32-OpenSSH_9.5")[0] == "windows", "Win32-OpenSSH maps to Windows")
  expect(probe.fromBanner("SSH-2.0-dropbear_2022.83")[0] == "linux", "Dropbear maps to Linux")
  expect(probe.fromBanner("SSH-2.0-FreeBSD-20231231")[0] == "freebsd", "FreeBSD banner is recognised")
  expect(probe.fromBanner("")[0] == "", "missing banner is unknown")

  // The MOTD carries the exact release; a partial line must not win.
  motd = probe.fromLoginText("Welcome to Ubuntu 24.04.5 LTS (GNU/Linux 6.8.0 x86_64)\n\nLast login: Sat Dec 19 16:00:00 2026 from 127.0.0.1\n")
  expect(motd[0] == "ubuntu", "Ubuntu MOTD is recognised")
  expect(motd[1] == "Ubuntu 24.04.5 LTS", "MOTD gives the exact release")
  alpine = probe.fromLoginText("Welcome to Alpine Linux 3.20 (x86_64)\n")
  expect(alpine[0] == "alpine", "Alpine MOTD is recognised")
  expect(alpine[1] == "Alpine Linux 3.20", "Alpine release is kept")
  expect(probe.fromLoginText("Welcome to Ubuntu")[0] == "", "partial welcome line does not set a release")
  expect(probe.fromLoginText("Last login: Sat Dec 19 2026\n")[0] == "", "text without a welcome line is ignored")

  // Families share one badge so the table does not invent a colour per clone.
  expect(probe.canonical("rocky") == "rhel", "RHEL clones share the RHEL badge")
  expect(probe.canonical("Red Hat Enterprise Linux") == "rhel", "Red Hat is recognised")
  expect(probe.canonical("opensuse-leap") == "suse", "openSUSE is recognised")
  expect(probe.canonical("alpine") == "alpine", "Alpine is recognised")
  expect(probe.canonical("plan9") == "", "unknown IDs stay unknown")

  print "probe: all checks passed"
  return 0
end function
