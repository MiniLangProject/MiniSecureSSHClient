# MiniSecureSSHClient - Specification

Status: draft v0.1 (2026-12-18). This document is the agreed target before any
implementation starts. Open decisions are marked **[OPEN]** and collected in
section 14.

---

## 1. One-sentence summary

A Putty-style SSH client written in MiniLang with MiniGui that stores server
profiles and credentials in an SQLite database encrypted with a master password,
lets the user connect with one click, and lets an AI operate those servers over
MCP **without ever being able to obtain a credential**.

German original of the user's requirement:

> "Einen in MiniLang geschriebenen, an Putty orientierten, SSH-Client, der es KI
> ermöglicht mit meinen Servern zu arbeiten OHNE jemals an die Credentials zu
> kommen."

## 2. Goals

1. Server profiles (Putty-like) that can be created, edited and deleted.
2. Credentials (passwords, private keys) stored encrypted in SQLite, unlocked by
   one master password at application start.
3. One-click connection to a saved profile; no password prompt for the user.
4. SSH key management: generate, export, import, inspect public keys.
5. A real text console per session: black background, terminal-faithful
   rendering, keyboard interaction like Putty.
6. Tabs, one SSH session per tab.
7. An MCP tool layer so an AI can list servers, open/close connections, work in
   the console and read public keys - while being structurally incapable of
   reading passwords or private keys.
8. Optional delegated sudo: the application authenticates on behalf of the AI so
   it can use `sudo` without knowing the password.
9. Everything the user and the AI do is visible live in the tab, and everything
   is written to an encrypted session log automatically.

## 3. Non-goals

- No SSH server, no jump-host/bastion manager, no terminal multiplexer.
- No X11 forwarding, no agent forwarding, no port forwarding in v1 (agent
  forwarding would defeat the security model).
- No SFTP/SCP file browser in v1 (possible later milestone).
- No replacement for OpenSSH configuration files; profiles live in our database.
- No cloud component, no remote account, no telemetry.
- No "ignore host key" switch, no crypto downgrade switch, ever.

## 4. Architecture

```
+--------------------------------------------------------------------------+
| App process (MiniLang + MiniGui, native x64)                             |
|                                                                          |
|  Vault        master password -> KDF -> subkeys -> decrypt/encrypt       |
|  Profile DB   SQLite, secrets stored as AES-GCM ciphertext              |
|  Key Manager  generate / import / export keys (vault-backed)             |
|  SSH Engine   transport, kex, host key check, auth, channels, PTY        |
|  Terminal     VT/xterm emulator, rendering, input, resize                |
|  Tabs         session manager, one SSH connection per tab                |
|  Logger       encrypted, append-only, per session, redaction rules       |
|  Audit        every tool call and every privileged action                |
|                                                                          |
|  [ Secret boundary: nothing below this line ever receives key material ] |
+-----------------------------------|--------------------------------------+
                                    | local IPC (named pipe / 127.0.0.1 +
                                    | per-launch token), capability allowlist
+-----------------------------------|--------------------------------------+
| MCP bridge process (thin)         |                                      |
|  exposes tools, forwards calls,   |                                      |
|  holds NO secrets, stores NO keys |                                      |
+-----------------------------------|--------------------------------------+
                                    |
                             AI / MCP client (Claude, ...)
```

Design rules:

- **R1.** Secrets exist only inside the app process and only for the duration of
  an operation. They are never a tool result, never written to a plain-text
  file, never passed to the MCP process as an argument.
- **R2.** The MCP bridge is a separate process with a fixed tool allowlist. It
  has no database access and no key material.
- **R3.** Every AI-initiated call is logged (tool, arguments, result summary,
  session, timestamp) and visible in the UI.
- **R4.** Cryptographic material for a session is used inside the SSH engine and
  discarded afterwards; the engine does not expose it.

## 5. Security model

### 5.1 Threat model

In scope:

- An AI/MCP client that behaves unexpectedly, is prompt-injected, or is simply
  curious about credentials.
- Theft of the database file, the log files or the key store from disk.
- Accidental credential exposure through logs, error messages, clipboard or
  screenshots.
- Man-in-the-middle via changed or unknown host keys.

Out of scope:

- A compromised operating system with access to the unlocked process memory.
- An AI that is granted an actual root shell on the server (see 5.4 - this is a
  policy decision, not a technical accident).

### 5.2 Invariants ("never" list)

These are testable requirements, not aspirations:

- **N1** No tool returns a password, a private key, a passphrase or a derived key.
- **N2** No tool schema contains a field that could carry such a value.
- **N3** No secret is written to disk in plain text (profiles, logs, exports are
  the only exception and exports are explicit, confirmed user actions).
- **N4** No secret appears in a log file, in an error message, in a tool result,
  in a UI status line or in the clipboard without an explicit user action.
- **N5** Host key verification is mandatory. Unknown key: interactive confirmation
  with fingerprint (TOFU). Changed key: connection is refused, no bypass flag.
- **N6** The master password is never stored, never logged and never sent to the
  MCP process. Only KDF parameters, salt and a verifier are stored.
- **N7** A locked application holds no usable key material in memory.

### 5.3 Key derivation and encryption

- Master password -> KDF -> **MK** (256 bit master key), memory only, wiped on
  lock/exit. KDF: Argon2id if available natively, otherwise scrypt or PBKDF2-HMAC
  with documented parameters. **[OPEN: O2]**
- Purpose-separated subkeys via HKDF-SHA-256 over MK, e.g.
  `HKDF(MK, info = "profile-secret:" || profileId)`,
  `HKDF(MK, info = "session-log:" || sessionId)`.
  A subkey for one purpose must not decrypt data of another purpose.
- Encryption: AES-256-GCM, random 96-bit nonce per record, nonce stored in clear
  next to the ciphertext, AAD binds `recordType | recordId | field`.
- Master password verification: decrypt a fixed magic block with the derived key
  and compare; a wrong password must fail the check before any data is exposed.
- Database: SQLite file, secrets stored as BLOB ciphertext. **[OPEN: O1 - sqlite3
  amalgamation via `extern` vs. MiniSQL]**

### 5.4 sudo delegation

The application can authenticate `sudo` on behalf of the AI. Three modes:

| Mode | Behaviour | Recommendation |
| --- | --- | --- |
| `manual` (default) | App never supplies the sudo password. The AI must ask the user. | default |
| `assist` | App detects the password prompt and injects the stored password into the PTY. The injected bytes are masked in the log and excluded from console read results. | opt-in per profile |
| `nopasswd` | Server is configured with a scoped `NOPASSWD` rule for a dedicated admin user. No secret is involved at all. | recommended primary path |

Additional guard rails for `assist`:

- Approval per invocation, or an optional time window (for example 5 minutes)
  with a visible countdown in the UI.
- Optional command allowlist / denylist for the commands the AI may run with
  delegated authentication.
- The sudo password is never echoed, never logged, never part of a tool result.

Honest statement for the user: in `assist` and `nopasswd` mode the AI effectively
holds root rights on that server. The protection is against credential theft, not
against the AI doing damage as root. This must be a deliberate per-profile choice.

### 5.5 Console visibility and self-typed secrets

- If the user types into a password prompt inside an SSH session, the terminal
  switches to masked input and console read results return a placeholder.
- AI console read results are size- and rate-limited and always logged.
- The AI can watch a session live (subscription/stream), which is the intended
  way to follow long-running commands.

## 6. Data model (SQLite)

Logical schema; column names are indicative.

| Table | Purpose | Notes |
| --- | --- | --- |
| `vault_meta` | KDF algorithm/params, salt, verifier block, schema version | no secret |
| `profiles` | id, name, host, port, username, auth_method, notes, created/modified | non-secret fields in clear |
| `profile_secrets` | profile_id, field, ciphertext, nonce, aad_version | `password`, `private_key`, `passphrase` |
| `host_keys` | profile_id/host/port, key_type, fingerprint, algorithm, first_seen, last_seen | TOFU store; changes are detected, not auto-accepted |
| `keys` | id, label, type, public_blob (clear), private_ciphertext + nonce | private key only in vault |
| `sudo_profiles` | profile_id, mode, allowlist, window_seconds, requires_approval | 5.4 |
| `audit_log` | timestamp, actor (`user`/`ai`), tool, arguments_json, result_summary, session_id | append-only |
| `session_meta` | id, profile_id, opened/closed, log_path, log_key_info | log index |

Session logs live as separate files per session, encrypted with the
`session-log` subkey, chunked with per-chunk nonces, append-only.

## 7. Components

### 7.1 Vault

Unlock/lock, key derivation, encrypt/decrypt helpers, memory wiping, session
subkey derivation, verifier check. No UI, no networking.

### 7.2 Profile manager

CRUD for profiles and secrets, validation (host, port range, auth method),
duplicate detection, grouping/favourites, export/import of profiles **without**
secrets (secrets are never part of a profile export).

### 7.3 Key manager

- Generate: ed25519 (recommended) and RSA (>= 3072) key pairs.
- Public key: always readable, copyable, showable as OpenSSH format.
- Private key: stored encrypted in the vault; export is an explicit, confirmed
  user action with a warning and a user-chosen path.
- Import: OpenSSH private key, PuTTY `.ppk` **[OPEN: O6]**; passphrase-protected
  keys require the passphrase at import time and store it encrypted.
- Key assignment to profiles (one key per profile, multiple profiles may share).

### 7.4 SSH engine

- Backend: native SSH library bound via MiniLang `extern` (for example libssh2 or
  the OpenSSH libraries) - MiniLang `std` has no crypto and no SSH.
  **[OPEN: O3]**
- Required: TCP with IPv4/IPv6, version exchange, key exchange (curve25519-sha256
  and ecdh variants), host key algorithms ed25519/rsa, encryption aes256-gcm and
  chacha20-poly1305, `publickey` and `password` auth, shell + exec channels, PTY
  allocation, window-change, port forwarding **off**.
- Behaviour: host key check before authentication, hard failure on mismatch,
  configurable timeouts, clean disconnect, no automatic reconnect with stale
  host key state.

### 7.5 Terminal emulator

- xterm/VT100 subset: cursor addressing, SGR colours (16/256/truecolor), erase
  line/display, scroll regions, alternate screen buffer (vim, less), line wrap,
  bracketed paste, optional mouse tracking.
- UTF-8 including wide characters, monospaced font selection, configurable
  colours (default black background), configurable scrollback per tab.
- Resize sends SSH window-change and reflows the emulator.
- Keyboard: Putty-like behaviour, including Ctrl-key combinations and local
  shortcuts that do not collide with the remote shell.

### 7.6 Session/tab manager

One tab = one SSH session = one connection. Open, close, rename, switch,
reconnect. Closing a tab asks for confirmation if a command is running and always
closes the connection cleanly. Tab state (log path, host, user) is shown in the
tab or status bar.

### 7.7 Logger

- Automatic, per session, encrypted (AES-256-GCM, subkey from HKDF), append-only.
- Content: user input (masked where required), remote output, AI tool calls and
  result summaries, events (connect, disconnect, host key change, auth result,
  sudo approval), timestamps.
- Excluded: private keys, master password, sudo password injection, any secret
  the app itself supplied.
- Export requires an unlocked vault, an explicit user confirmation and a warning
  that the log contains server output.

### 7.8 MCP bridge and tool layer

Transport: stdio or local HTTP/SSE. **[OPEN: O4]** The bridge process holds no
secrets (R2) and is started by the app or configured externally.

Tool catalogue (v1):

| Tool | Returns | Notes |
| --- | --- | --- |
| `profiles.list` | id, name, host, port, username, auth method, last seen | **no secrets** |
| `profile.get` | same as above for one profile | redacted view only |
| `profile.create` / `profile.update` / `profile.delete` | id / status | delete needs user confirmation in the UI |
| `session.list` | open sessions with id, profile, state | |
| `session.open` | session id | uses the stored credential internally |
| `session.close` | status | |
| `console.read` | text, with masking and size limits | logged |
| `console.write` | status | the AI's input is visible in the tab and in the log |
| `console.resize` | status | |
| `console.watch` | stream of new output | live view, the intended long-running-command path |
| `keys.list` | id, label, type, fingerprint, public key | public data only |
| `key.public.get` | public key in OpenSSH format | |
| `key.generate` | id, label, fingerprint, public key | private key stays in the vault |
| `sudo.run` | exit code, output | only in `assist`/`nopasswd` mode, with approval rules from 5.4 |

Deliberately absent: any tool that returns a password, a private key, a
passphrase, a key file, a session token or the master password. This absence is
verified by an automated test (see section 12).

Permission modes for AI calls: `ask-always` (per call dialog), `allow-read`
(read-only tools automatic, everything else confirmed), `allow-all` (explicitly
enabled by the user, with a visible indicator).

## 8. UI requirements (MiniGui)

- Main window: profile list (left), terminal area with tabs (centre), status bar.
- Unlock dialog at start: master password only, no other fields, no "remember".
- Profile editor dialog: general (name, host, port, user), auth (method, key or
  password from vault), sudo mode, notes.
- Terminal area: black background, monospaced font, scrollback, copy/paste,
  find **[optional]**.
- Visible AI indicator: when the MCP bridge is active, the window shows a state
  (for example a coloured status LED) plus the currently running AI action.
- Dialogs: host key confirmation (fingerprint, algorithm, first/last seen),
  sudo approval, export confirmation, delete confirmation.
- Lock/quit: wipes key material (N7).
- Language: German and English **[OPEN: O7]**.

## 9. Error handling and failure modes

| Situation | Behaviour |
| --- | --- |
| Wrong master password | Verifier fails, no data is decrypted, generic error message |
| Host key unknown | Interactive confirmation with fingerprint; refused on cancel |
| Host key changed | Connection refused, profile marked, user must confirm explicitly |
| Auth failed | Clear message (wrong key/password/permissions), no retry loop |
| Connection dropped | Session marked disconnected, log closed, no silent reconnect |
| Vault file corrupt | Detected via SQLite integrity check and GCM tags; restore path documented |
| AI call while locked | Refused with a clear audit entry |
| Log write failure | Session is flagged; the user decides whether to continue |

## 10. Performance and limits

- Target: startup to unlock dialog < 1 s, connect to shell prompt < 3 s on a LAN.
- Scrollback default 10 000 lines per tab, configurable.
- Console read results capped (for example 64 KiB) with pagination/continuation.
- No artificial limit on the number of tabs, but each tab owns one connection.

## 11. Milestones

| # | Milestone | Contents |
| --- | --- | --- |
| M0 | Specification | this document, decisions O1-O7 settled |
| M1 | Vault + profiles + UI shell | unlock, CRUD, SQLite storage, MiniGui skeleton, encrypted storage tested |
| M2 | First connection | SSH engine bound, host key check, key auth, `exec` command, output in a tab |
| M3 | Interactive terminal | PTY, VT emulator, tabs, resize, keyboard, scrollback |
| M4 | Key manager | generate/import/export, assignment to profiles, public key view |
| M5 | Encrypted logging + audit | per-session logs, redaction, audit trail, live AI indicator |
| M6 | MCP bridge | tool catalogue, permission modes, negative tests for secret access |
| M7 | sudo delegation | `assist` and `nopasswd` modes, approval flow, masking |
| M8 | Packaging | build script, installer, documentation, validation report |

## 12. Validation strategy

- Unit tests: KDF/verifier, subkey separation, AES-GCM round trip, AAD binding,
  tamper detection, memory wipe, redaction rules, VT emulator sequences.
- Negative security tests (must always fail):
  - no tool schema or tool result contains a secret field;
  - a tool call cannot be coerced into returning a password or private key;
  - logs and error messages contain no secret after a full user and AI workflow;
  - host key mismatch refuses the connection.
- Integration tests: against a real `sshd` (Windows OpenSSH or a container),
  covering key auth, password auth, PTY interaction, resize, disconnect, and the
  full AI workflow (list -> open -> write -> read -> close).
- Manual acceptance: the checklist in section 13 executed by a human.

## 13. Acceptance criteria

1. The user types the master password once and can then connect to a saved
   profile with one click, without entering any credential.
2. Profiles can be created, edited and deleted; changes persist.
3. The terminal renders a real shell (prompt, colours, cursor, `vim`/`less` via
   the alternate screen) and accepts typing like Putty.
4. Multiple tabs run independent sessions.
5. Keys can be generated, the public key retrieved, keys imported and exported
   with confirmation.
6. An AI over MCP can list profiles, open and close sessions, write to and read
   from the console, watch output and read public keys.
7. No AI tool call can return a password, a private key or a passphrase; this is
   proven by automated tests.
8. The sudo delegation modes behave as described in 5.4, including approval and
   masking.
9. Every session is logged encrypted automatically; logs contain no secrets.
10. A changed host key stops the connection and is reported to the user.

## 14. Open decisions

| ID | Decision | Options | Recommendation |
| --- | --- | --- | --- |
| O1 | Storage engine | sqlite3 amalgamation via `extern` / MiniSQL | sqlite3 (matches the requirement, small surface) |
| O2 | KDF | Argon2id / scrypt / PBKDF2 | Argon2id if bindable, else scrypt |
| O3 | SSH backend | libssh2 / OpenSSH libraries / pure MiniLang implementation | bind a maintained library; never hand-roll crypto |
| O4 | MCP transport | stdio / local HTTP+SSE | stdio (simplest, no network listener) |
| O5 | Platform | Windows only / cross-platform | Windows only for v1 (MiniLang is Win64) |
| O6 | Key formats | OpenSSH only / + `.ppk` | OpenSSH first, `.ppk` later |
| O7 | UI language | German / English / both | German UI, English code and docs |
| O8 | Terminal scope | exec only / interactive PTY | interactive PTY (required by the goal) |
