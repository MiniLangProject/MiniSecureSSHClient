# MiniSecureSSHClient roadmap

The target is specified in `docs/SPEC.md`. This file tracks decisions and
progress; the spec is authoritative for behaviour.

## Fixed decisions

| Topic | Decision |
| --- | --- |
| Language | MiniLang (`.ml`), compiled to native Windows x64 |
| UI | MiniGui |
| Storage | SQLite, secrets encrypted with a master-password-derived key |
| Encryption | AES-256-GCM, purpose-separated subkeys via HKDF, KDF to be chosen (O2) |
| SSH | bound native library via MiniLang `extern` (library to be chosen, O3) |
| Host keys | mandatory verification, TOFU with explicit confirmation, no bypass |
| AI access | MCP bridge process without secrets, fixed tool allowlist |
| Platform | Windows x64 for v1 |

## Open decisions

See section 14 of `docs/SPEC.md` (O1-O8). Each one is settled before the
milestone that depends on it starts.

## Milestones

| # | Milestone | State |
| --- | --- | --- |
| M0 | Specification and decisions | in progress |
| M1 | Vault, profiles, MiniGui shell | planned |
| M2 | First SSH connection with host key check | planned |
| M3 | Interactive PTY terminal and tabs | planned |
| M4 | Key manager | planned |
| M5 | Encrypted session logs and audit trail | planned |
| M6 | MCP bridge and tool layer | planned |
| M7 | sudo delegation | planned |
| M8 | Packaging and validation | planned |

## Immediate next steps

1. Settle O1 (storage) and O3 (SSH backend), because M1 and M2 depend on them.
2. Build a minimal spike: MiniLang binary that links sqlite3 and an SSH library
   and proves both work from MiniLang `extern` calls.
3. Add the build and test commands to `AGENTS.md` once the spike defines them.
