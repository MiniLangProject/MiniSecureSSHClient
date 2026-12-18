# MiniSecureSSHClient roadmap

The target is specified in `docs/SPEC.md`. This file tracks decisions and
progress; the spec is authoritative for behaviour.

## Fixed decisions

| Topic | Decision |
| --- | --- |
| Language | MiniLang (`.ml`), compiled to native Windows x64 |
| UI | MiniGui |
| Storage | SQLite, secrets encrypted with a master-password-derived key |
| Crypto | `std.crypto` of MiniLangCompilerML 1.3.3 (CNG backend): PBKDF2-SHA-256, HKDF-SHA-256, AES-256-GCM, X25519, `secureRandom`, `secureZero` |
| SSH | SSH-2 implemented in MiniLang on `std.crypto` + `std.net`; native binding only as fallback (O3) |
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

1. Settle O1 (storage binding), because M1 depends on it.
2. Spike A - crypto: `std.crypto` against test vectors (PBKDF2, HKDF, AES-GCM,
   X25519) on the target machine, including `secureZero` behaviour.
3. Spike B - storage: sqlite via `extern` (open, exec, prepared statement, BLOB
   round trip of an AES-GCM blob) or MiniSQL, whichever O1 selects.
4. Spike C - SSH: version exchange, kexinit, `curve25519-sha256`, host key
   verification and one AES-GCM packet against a local `sshd`.
5. Add the build and test commands to `AGENTS.md` once the spikes fix the
   toolchain.
