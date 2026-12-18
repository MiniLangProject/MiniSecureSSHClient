# MiniSecureSSHClient

A deliberately small, security-focused SSH client.

MiniSecureSSHClient is a new project. This repository currently contains only the
scaffold: goals, working rules and an open decision list in `docs/ROADMAP.md`.
Application code, the technology stack and the user interface are decided in the
project chat before implementation starts.

## Goals

- Small, auditable code base instead of a feature-complete terminal emulator.
- Secure by default: mandatory host-key verification, no silent downgrade of
  crypto settings, no inline password or key material on the command line.
- Predictable session handling, clear error messages and an honest statement of
  what is and is not implemented.

## Non-goals

- Replacing OpenSSH, PuTTY or a full terminal emulator.
- Acting as an SSH server, bastion host or jump-host manager.
- Storing private keys or passwords in the application itself.

## Status

Scaffold only. See `docs/ROADMAP.md` for the open decisions (stack, UI, target
platforms) and the planned first milestone.

## Working on this project

Read `AGENTS.md` before changing anything. Keep documentation in English, keep
secrets and generated artifacts out of version control.
