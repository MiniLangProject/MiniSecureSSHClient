/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Headless tests for the sudo-delegation policy in `app.sudopolicy`.
// These are the security-relevant decisions: which typed line arms the password
// injection, which screen line counts as a sudo prompt, and which AI command the
// optional allowlist permits. Usage: test_sudo.exe
import app.sudopolicy as sudo

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  // Profile mode and confirmation-window mappings round-trip with the dialog.
  expect(sudo.modeFromIndex(0) == "manual", "mode 0 is manual")
  expect(sudo.modeFromIndex(1) == "assist", "mode 1 is assist")
  expect(sudo.modeFromIndex(2) == "nopasswd", "mode 2 is nopasswd")
  expect(sudo.modeIndex("assist") == 1, "assist maps back to its index")
  expect(sudo.modeIndex("nopasswd") == 2, "nopasswd maps back to its index")
  expect(sudo.modeIndex("unknown") == 0, "unknown modes fall back to manual")
  expect(sudo.windowSeconds(0) == 0, "window 0 asks every time")
  expect(sudo.windowSeconds(1) == 300, "window 1 is five minutes")
  expect(sudo.windowSeconds(2) == 900, "window 2 is fifteen minutes")
  expect(sudo.windowIndex(0) == 0, "zero seconds asks every time")
  expect(sudo.windowIndex(300) == 1, "five minutes maps to index 1")
  expect(sudo.windowIndex(3600) == 3, "an hour maps to index 3")
  expect(sudo.windowIndex(120) == 1, "a short custom window maps to five minutes")

  // A line arms the expectation only when a shell segment starts with sudo.
  expect(sudo.sudoTarget("sudo apt-get update") == "apt-get", "plain sudo command is extracted")
  expect(sudo.sudoTarget("  sudo id  ") == "id", "surrounding blanks are ignored")
  expect(sudo.sudoTarget("sudo -u root systemctl restart nginx") == "systemctl", "option arguments are skipped")
  expect(sudo.sudoTarget("sudo -u root -i") == "shell", "sudo -i is a shell request")
  expect(sudo.sudoTarget("sudo -- sh -c id") == "sh", "double dash ends the options")
  expect(sudo.sudoTarget("sudo -p 'Password:' id") == "id", "quoted prompt argument is skipped")
  expect(sudo.sudoTarget("sudo") == "", "bare sudo has no target")
  expect(sudo.sudoTarget("") == "", "empty input is not a sudo line")
  expect(sudo.sudoTarget("echo sudo apt-get update") == "", "sudo as an argument does not arm the guard")
  expect(sudo.sudoTarget("echo \"[sudo] password for tester:\"") == "", "fake prompt text does not arm the guard")
  expect(sudo.sudoTarget("ls; sudo id") == "id", "sudo after a semicolon is recognised")
  expect(sudo.sudoTarget("sudo true && echo done") == "true", "sudo at the start of an && chain is recognised")
  expect(sudo.sudoTarget("cat x | sudo tee /etc/x") == "tee", "sudo after a pipe is recognised")
  expect(sudo.sudoTarget("FOO=1 sudo id") == "id", "environment prefix is skipped")
  expect(sudo.sudoTarget("command sudo id") == "id", "command prefix is skipped")
  expect(sudo.sudoTarget("sudo -S id") == "id", "stdin flag does not hide the command")

  // Prompt recognition covers the OpenSSH/Linux wording and localisation.
  expect(sudo.isPromptLine("[sudo] password for tester:"), "English sudo prompt is recognised")
  expect(sudo.isPromptLine("[sudo] Passwort für tester:"), "German sudo prompt is recognised")
  expect(sudo.isPromptLine("Password:"), "plain password prompt is recognised")
  expect(sudo.isPromptLine("[sudo] password for tester: "), "trailing blank does not hide the prompt")
  expect(not sudo.isPromptLine("tester@host:~$ "), "a shell prompt is not a password prompt")
  expect(not sudo.isPromptLine("sudo: a password is required"), "a sudo error is not a prompt")
  expect(not sudo.isPromptLine("Enter new password:"), "a new-password prompt is not a sudo prompt")
  expect(not sudo.isPromptLine(""), "an empty line is not a prompt")

  // The optional allowlist constrains AI commands, never the person typing.
  expect(sudo.allowed("", "rm"), "an empty allowlist allows every command")
  expect(sudo.allowed("apt-get, systemctl", "apt-get"), "listed command is allowed")
  expect(sudo.allowed("apt-get", "/usr/bin/apt-get"), "a full path matches its command name")
  expect(sudo.allowed(" apt-get , id ", "id"), "entries are trimmed")
  expect(sudo.allowed("*", "anything"), "star allows everything")
  expect(not sudo.allowed("apt-get", "rm"), "unlisted command is denied")
  expect(not sudo.allowed("apt-get", "apt"), "a prefix is not a command match")
  expect(sudo.allowed("shell", "shell"), "shell covers sudo -i")
  expect(not sudo.allowed("apt-get", ""), "an unknown target is denied by a list")

  // Console-read masking is a second line of defence, not the primary one.
  expect(sudo.mask("pw=secret-123 done", "secret-123") == "pw=[maskiert] done", "secret is masked")
  expect(sudo.mask("nothing here", "") == "nothing here", "an empty secret leaves text alone")
  expect(sudo.mask("a-b-a", "a") == "[maskiert]-b-[maskiert]", "all occurrences are masked")

  // Window countdown text shown in the status line.
  expect(sudo.countdown(1000, 61000) == "1:00", "countdown renders minutes and seconds")
  expect(sudo.countdown(61000, 1000) == "0:00", "an expired window is clamped to zero")

  // Log redaction: a manually typed sudo password must not reach the transcript.
  expect(not sudo.passwordPromptPending(0, "[sudo] password for tester:"), "an unarmed prompt does not hide input")
  expect(sudo.passwordPromptPending(5000, "[sudo] password for tester:"), "an armed prompt hides input")
  expect(sudo.passwordPromptPending(5000, "Password:"), "a plain password prompt hides input")
  expect(not sudo.passwordPromptPending(5000, "tester@host:~$ "), "a shell prompt does not hide input")
  expect(not sudo.passwordPromptPending(5000, "last password change:"), "a colon line without a prompt is ignored")

  print "sudo: all checks passed"
  return 0
end function
