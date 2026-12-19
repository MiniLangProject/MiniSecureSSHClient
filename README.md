# MiniSecureSSHClient

A deliberately small, security-focused SSH client.

MiniSecureSSHClient is a Putty-style SSH client written in MiniLang with MiniGui.
Server profiles and credentials live encrypted in an SQLite database behind one
master password, so a connection is a single click: the vault supplies either the
password or the assigned SSH key, and a rejected key leads to a visible fallback
prompt instead of a silent retry. An MCP tool layer lets an AI work on the same
servers - listing profiles, opening sessions, typing and reading in the console -
while being structurally unable to obtain a password or a private key.

The full behaviour is specified in `docs/SPEC.md`; decisions and milestones are in
`docs/ROADMAP.md`.

## Goals

- Small, auditable code base instead of a feature-complete terminal emulator.
- Secure by default: mandatory host-key verification, no silent downgrade of
  crypto settings, no inline password or key material on the command line.
- Real terminal behaviour: PTY, xterm/VT sequences, tabs, resize, colours.
- A hard secret boundary: credentials only inside the application process, never
  in the MCP bridge, never in a tool result, never in a log.
- Encrypted, automatic session logs for everything the user and the AI do.
- Predictable session handling, clear error messages and an honest statement of
  what is and is not implemented.

## Non-goals

- Replacing OpenSSH, PuTTY or a full terminal emulator.
- Acting as an SSH server, bastion host or jump-host manager.
- Agent or X11 forwarding, port forwarding or SFTP in v1.
- Storing private keys or passwords outside the encrypted vault.

## Status

Milestones M1-M7 are implemented and validated against a local paramiko peer and
WSL `sshd`: vault, profiles, host keys, key store, SSH transport with mandatory
host-key verification, PTY terminal in tabs, encrypted session logs, the MCP
tool layer and sudo delegation. A profile authenticates with its vaulted password
or with an assigned ECDSA P-256 key; the key is tried first, and a rejected key
leads to a visible password prompt instead of a silent retry. The profile page is
a dark server overview table
- name with OS badge, `user@host:port`, last connected, detected system and the
verified host-key fingerprint; double-click or Enter connects. Column widths are
measured from the actual values, so the full fingerprint stays readable. The
system badge
comes from the SSH banner and the MOTD the login already prints, so no probe
channel steals the login banner. Every dialog - unlock, profile create/edit,
delete confirmations, the SSH key manager and the public-key view - uses the same
dark design instead of light system message boxes. An AI client
starts `build\msssh-mcp.exe` and works through a fixed nine-tool allowlist; every
action runs in the visible tab and in the log, and no tool returns a password or
a private key. Configuration and the security model are in `docs/MCP.md`.

The `Einstellungen` page (M9) covers terminal font face/size (Consolas or
Courier New, 11-22 px), the connect timeout for new sessions (default 15 s), the
known host keys with an explicit removal that forces a fresh confirmation, and a
master-password change. Changing the password asks for the current one and
re-encrypts profile secrets, private keys, the verifier and every session log
under a fresh salt; live sessions block the change and a failed rekey leaves the
old password valid. Font and timeout apply without a restart and persist in the
vault.

Sudo stays on the normal terminal path: the AI types `sudo …` through
`console.write`, and the client injects the vaulted login password only in the
`assist` mode, only at a sudo prompt it expected from its own typed command, and
only after the person approves (per invocation or for a 5/15/60-minute window
with a countdown in the status line). A per-profile allowlist limits which sudo
commands the AI may start at all; `manual` is the default and `nopasswd` injects
nothing. `console.read` masks the password as `[maskiert]` and the log records
`[Eingabe verborgen]`. `docs/ROADMAP.md` tracks the details.

## Build

The client is a window application, not a console program. Build it with the
`windows` subsystem so Windows does not open a console next to the window:

```
set C=<compiler root>\MiniLangCompilerOptimization\MiniLangCompilerML
set M=<compiler root>\MiniLangCompilerOptimization\MiniGui
%C%\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I %M% -I %C% --subsystem windows --pack
```

`--pack` is the compiler's built-in LZ4 packer and needs no external tool; it
turns the 18 MB image into roughly 4.3 MB. Drop `--pack` (and use a different
output name) for an unpacked image when debugging startup. Packing changes only
file size and startup decompression, not behaviour.

The stdio bridge is a separate console executable (no `--subsystem windows`, it
must own stdin/stdout):

```
%C%\build\mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe -I src -I %C%
```

`build\msssh.exe` needs `minigui_extra.dll` and `minigui_desktop.dll` next to it.
Diagnostics are written to dialogs (and, during development, to log files); the
process has no standard output.

## Try it

The build directory contains everything the client needs: `msssh.exe`,
`minigui_extra.dll` and `minigui_desktop.dll`.

1. Start a server to talk to. Without any real SSH server, use the bundled test
   peer:

   ```
   powershell -ExecutionPolicy Bypass -File tools\dev-peer.ps1
   ```

   It prints `READY <port>` and the host-key fingerprint, and accepts the users
   `tester`/`root` with the password `testpass`.

2. Start `build\msssh.exe`. On the first run the unlock dialog switches to
   "Anlegen": choose a master password (at least 8 characters). The vault is
   stored in `%APPDATA%\MiniSecureSSHClient\vault.db`.

3. "Neues Profil": name `Local`, host `127.0.0.1`, port from step 1, user
   `tester`, password `testpass`.

4. "Verbinden", confirm the host-key fingerprint shown in step 1, then type in
   the terminal, e.g. `echo hallo` and Enter (`exit` ends the shell).

   `Profile` stays the first tab; every connection opens its own tab and becomes
   active. The `Trennen` action in the tab strip closes the current session, and
   the status line at the bottom reports what the client is doing.

5. Every session writes an encrypted log to
   `%APPDATA%\MiniSecureSSHClient\logs\<profile>-<timestamp>.mslog`. Read one
   with the bundled tool (the master password is typed at the prompt):

   ```
   build\logdump.exe %APPDATA%\MiniSecureSSHClient\vault.db <session>.mslog
   ```

   The log contains `connect`/`disconnect` events plus the input lines and the
   output the terminal showed. Passwords and private keys are never written.

A real SSH server works the same way; the client asks once per host whether to
trust the host key.

## Working on this project

Read `AGENTS.md` before changing anything. Keep documentation in English, keep
secrets and generated artifacts out of version control.
