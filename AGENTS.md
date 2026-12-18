# MiniSecureSSHClient development

MiniSecureSSHClient is a small, security-focused SSH client. The repository is at
scaffold stage: the stack, the user interface and the concrete scope are still
open and are recorded in `docs/ROADMAP.md`. Do not invent a large feature set
before those decisions are made in the project chat.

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
