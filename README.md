# MiniSecureSSHClient

A deliberately small, security-focused SSH client.

MiniSecureSSHClient is a Putty-style SSH client written in MiniLang with MiniGui.
Server profiles and credentials live encrypted in an SQLite database behind one
master password, so a connection is a single click and never asks for a password
again. An MCP tool layer lets an AI work on the same servers - listing profiles,
opening sessions, typing and reading in the console - while being structurally
unable to obtain a password or a private key.

The full behaviour is specified in `docs/SPEC.md`; decisions and milestones are in
`docs/ROADMAP.md`. The repository currently contains the specification, not the
implementation.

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

Specification (M0). See `docs/ROADMAP.md` for open decisions and milestones.

## Build

The client is a window application, not a console program. Build it with the
`windows` subsystem so Windows does not open a console next to the window:

```
set C=<compiler root>\MiniLangCompilerOptimization\MiniLangCompilerML
set M=<compiler root>\MiniLangCompilerOptimization\MiniGui
%C%\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I %M% -I %C% --subsystem windows
```

`build\msssh.exe` needs `minigui_extra.dll` and `minigui_desktop.dll` next to it.
Diagnostics are written to dialogs (and, during development, to log files); the
process has no standard output.

## Working on this project

Read `AGENTS.md` before changing anything. Keep documentation in English, keep
secrets and generated artifacts out of version control.
