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

## Toolchain dependency: MiniLang 1.3.34

The compiler maintainers published `docs/PLAN_1.3.34.md` in both compiler repos.
It closes every gap this project recorded on 2026-12-18:

| 1.3.34 item | Unblocks |
| --- | --- |
| `std.json` (parse/tryParse/stringify/stringifyPretty/get/set, byte-offset errors) | M6, MCP is JSON-RPC 2.0 |
| `std.process` spawn/wait/readLine/readAll with pipes | M6, app-managed bridge lifecycle |
| `std.bytes` `readU64LE` and friends | clean SQLite pointer handling in M1 |
| `nativeReadBytes` / `nativeWriteBytes` | replaces the `RtlCopyMemory` workaround in the storage layer |
| `std.net` IPv6 + `getaddrinfo` | IPv6 hosts in M2 |
| `std.crypto.aes_ctr`, `std.crypto.chacha20poly1305` | cipher coverage beyond `aes256-gcm@openssh.com` |
| `std.crypto.ed25519.keyPair/sign`, `std.crypto.rsa.generateKeyPair/signPkcs1/signPss` | Ed25519 and RSA client keys in M4 |
| `std.net.poll` (optional) | event loop instead of one thread per session |

Order of work stays: M1 and M2 with 1.3.33 are possible today. `std.json` and
`process.spawn` are the first two blocks we adopt once 1.3.34 is released, because
they decide M6.

## Milestones

| # | Milestone | State |
| --- | --- | --- |
| M0 | Specification and decisions | O1-O3 decided, O4-O8 open |
| M1 | Vault, profiles, MiniGui shell | vault, profiles, host keys, key store, unlock dialog, profile list and profile dialog done |
| M2 | First SSH connection with host key check | done against a local paramiko peer (kex, host key verify, AES-GCM packets, password/publickey auth, exec, PTY shell) |
| M3 | Interactive PTY terminal and tabs | done: native terminal control, VT screen model, PTY shell in a tab, resize, typed input, GUI end-to-end run against paramiko |
| M4 | Key manager | storage layer and key dialog done, end-to-end use in a session open |
| M5 | Encrypted session logs and audit trail | log format and test done, wiring into the GUI next |
| M6 | MCP bridge and tool layer | planned |
| M7 | sudo delegation | planned |
| M8 | Packaging and validation | planned |

## SSH transport decisions (spike C result)

| Topic | Decision |
| --- | --- |
| AEAD framing | `aes256-gcm@openssh.com` keeps the 4-byte packet length in clear as AAD; read `length + 16` bytes per packet and never re-check block alignment in AEAD mode |
| Padding | `padding = block - ((len(payload) + 1) mod block)` in AEAD mode (paramiko `addlen = 4`) |
| Userauth ECDSA | signature blob is `string algorithm, string (mpint r, mpint s)`; mpints need a leading zero byte when the high bit is set |
| Publickey probe | message 60 is both `PK_OK` and `INFO_REQUEST`; a key probe treats it as acceptance and must not start keyboard-interactive |
| Channel event order | `CHANNEL_DATA` may arrive before `CHANNEL_SUCCESS`, so request helpers buffer data events for the caller |
| Socket deadlines | the 15 s handshake deadline (`net.setReceiveTimeout`) is cleared after `NEWKEYS`; an interactive session must wait indefinitely, otherwise `recv` fails with `WSAETIMEDOUT` (10060) after a period of silence |
| Failed `recv` | `std.net.tcpRecvInto` widens the `int` return before comparing with `-1`, so a failed receive can surface as `4294967295`; `_readExact` validates the byte count and reports the Winsock code |
| Process image | built with `--subsystem windows` so no console window opens next to the application |

## Immediate next steps

1. M5: wire `log.sessionlog` into the GUI - open a log per tab, record
   `event`/`input`/`output`/`tool` entries, close and `secureZero` on disconnect.
2. M2 follow-up: rekeying and an OpenSSH `sshd` interop run.
3. M6: MCP bridge (stdio JSON-RPC 2.0, no-secret tool allowlist).
4. M7: sudo delegation.
5. M8: packaging (window-subsystem build, MiniGui DLLs next to the executable).
