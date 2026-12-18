# MiniSecureSSHClient development

MiniSecureSSHClient is a Putty-style SSH client written in MiniLang with MiniGui.
It stores profiles and credentials encrypted in SQLite behind one master password
and exposes an MCP tool layer so an AI can work on the servers without ever
obtaining a credential. `docs/SPEC.md` is authoritative for behaviour and the
security invariants; `docs/ROADMAP.md` tracks decisions and milestones. Read both
before changing an interface.

- Keep the project small and auditable. Prefer a narrow feature set with tests
  over broad SSH/terminal coverage.
- Security defaults are not optional: host-key verification stays mandatory, no
  host-key-checking bypass switch, no legacy crypto downgrades, no secrets on the
  command line or in log output.
- Never store private keys, passphrases or session credentials in the repository
  or in the application's own data files. Use OS facilities (agent, key store) or
  ask the user at runtime.
- Keep documentation in English and distinguish implemented behavior from planned
  behavior.
- Record open decisions and milestones in `docs/ROADMAP.md` before starting a
  larger change.
- Do not commit generated credentials, private keys, test fixtures containing real
  hosts or build outputs.

After the first implementation milestone, extend this file with the build, test
and validation commands for the chosen stack.
