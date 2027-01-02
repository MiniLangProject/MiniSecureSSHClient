# MiniSecureSSHClient - Specification

Status: draft v0.1 (2026-12-18). This document is the agreed target before any
implementation starts. Open decisions are marked **[OPEN]** and collected in
section 14.

---

## 1. One-sentence summary

A Putty-style SSH client written in MiniLang with MiniGui that stores server
profile metadata and encrypted credentials in an SQLite vault,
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
9. Session activity is visible in the tab. The encrypted log records audit
   events and the contents of successful MCP console operations.

## 3. Non-goals

- No SSH server, no jump-host/bastion manager, no terminal multiplexer.
- No X11, agent, remote or dynamic forwarding.
- SCP is outside the current file transfer scope.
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
|  MCP HTTP     127.0.0.1:42871/mcp, fixed tool catalogue, UI queue         |
|                                                                          |
|  [ Secret boundary: MCP tools never return credential material ]        |
+-----------------------------------|--------------------------------------+
                                    | Streamable HTTP, loopback only
                             AI / MCP client
```

Design rules:

- **R1.** Secrets exist only inside the app process and only for the duration of
  an operation. They are never a tool result, never written to a plain-text
  file, never passed to the MCP process as an argument.
- **R2.** The MCP HTTP endpoint is hosted by the GUI with a fixed tool allowlist.
  It exposes no database or key material and starts only after the user enables KI.
- **R3.** Session audit events record the operation and its result where applicable.
- **R4.** Cryptographic material for a session is used inside the SSH engine and
  discarded afterwards; the engine does not expose it.

### 4.1 Platform building blocks

Base: MiniLang 1.3.3 (`MiniLangCompilerML`, self-hosted compiler, native Win64),
MiniGui for the user interface.

| Area | Module | Use in this project |
| --- | --- | --- |
| Crypto | `std.crypto` | SHA-256/384/512, HMAC-SHA-256/384/512, HKDF-SHA-256/384/512, PBKDF2-HMAC-SHA-256/384, `secureRandom`, `constantTimeEquals`, `secureZero`, `x25519` / `x25519PublicKey` |
| AEAD | `std.crypto.aes_gcm` | `seal` / `open` with AAD and tag length - vault records and encrypted log chunks |
| Signatures | `std.crypto.ecdsa_p256`, `std.crypto.rsa`, `std.crypto.ed25519` | ECDSA P-256 keygen/sign/verify; RSA PKCS#1 v1.5 and PSS verify; Ed25519 (RFC 8032) verify |
| Network | `std.net` | TCP client sockets |
| Concurrency | `std.threading`, `std.concurrent.*` | one reader thread per session, thread pool, channels for the UI queue |
| TLS | `std.tls` | only if an HTTP/SSE MCP transport is chosen |
| Process | `std.process` | starting and supervising the MCP bridge process |
| GUI | MiniGui (`MiniGuiLib/minigui.ml`) | window, controls, events, tab bar |

Crypto and protocol gaps, checked against compiler 1.3.33 on 2026-12-18 (see
`docs/VALIDATION.md`):

| Gap | Impact | Decision |
| --- | --- | --- |
| Portable Ed25519 signing fallback | Private operations need a native implementation | Use Monocypher for stored seeds or the selected agent |
| No RSA signing or key generation (verify only) | RSA client keys cannot be created or used | **decided 2026-12-25**: RSA keys are imported, not generated; PKCS#1 v1.5 signing runs through the Windows CNG provider (`src\ssh\rsakey.ml`), `std.crypto.rsa` stays verify-only |
| No JSON module | MCP is JSON-RPC 2.0 over stdio | `std.json` arrives in 1.3.34; M6 waits for it, no hand-written parser |
| `std.process` cannot spawn a child with pipes | the app cannot start and supervise the bridge itself | `process.spawn` arrives in 1.3.34 |
| No AES-CTR or ChaCha20-Poly1305 (only AES-GCM) | servers without `aes256-gcm@openssh.com` cannot be reached | 1.3.34 adds both; until then v1 uses GCM only |
| `std.net` is IPv4 only (`resolveIPv4`, no `getaddrinfo`) | IPv6-only hosts unreachable | 1.3.34 adds IPv6 and generic resolution |
| No `select`/`poll` | one thread per connection instead of an event loop | `std.threading` + channels, acceptable for a handful of tabs |
| No SQLite binding in `std` | storage | resolved: `winsqlite3.dll` binds via `extern`, verified with a sealed-BLOB roundtrip |
| SSH protocol itself | nothing to build on | implemented in this project (M2), primitives are all available |

All fixes stay inside the process. No gap may be solved by handing credentials to
an external tool.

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
- **N4** Record connection identity, audit events and, by default, the
  text of successful MCP console reads and writes. Metadata-only mode
  suppresses the text. Interrupted typing records a queued byte count. Do not log raw terminal streams, manual
  keystrokes or stored credentials. Console text can itself contain
  sensitive data. The connection settings and approval prompt disclose this recording.
- **N5** Host key verification is mandatory. Unknown key: interactive confirmation
  with fingerprint (TOFU). Changed key: connection is refused, no bypass flag.
- **N6** The master password is never stored, never logged and never sent to the
  MCP process. Only KDF parameters, salt and a verifier are stored.
- **N7** A locked application holds no usable key material in memory.
- **N8** Key authentication never falls back to a stored password silently. A key
  login tries the assigned key first; if the server rejects it and still offers
  `password`, the application asks in a dedicated dialog ("Passwort statt
  Schlüssel") before any password leaves the process.
- **N9** A master password change requires the current password and re-encrypts
  every secret - profile secrets, private key blobs, the verifier and all session
  logs - under a fresh salt and key. The change is refused while a session is
  live. SQLite commits the verifier and the replacement journal together.
  Staged logs are flushed before that commit and installed atomically afterward.

### 5.3 Key derivation and encryption

Implemented with `std.crypto` (CNG on Windows, OpenSSL elsewhere):

- Master password -> `pbkdf2Sha256(password, salt, iterations, 32)` -> **MK**
  (256 bit master key), memory only, wiped with `secureZero` on lock/exit.
  Salt from `secureRandom(16)` stored in `vault_meta`; iteration count is a
  stored parameter (target ~250 000, measured at unlock on the reference machine).
- Purpose-separated subkeys:
  `hkdfSha256(MK, salt = vault_salt, info = "profile-secret:" || profileId, 32)`
  and `hkdfSha256(MK, salt = vault_salt, info = "session-log:" || sessionId, 32)`.
  A subkey for one purpose must not decrypt data of another purpose.
- Encryption: `aes_gcm.seal(key, nonce, plaintext, aad, 16)`, nonce from
  `secureRandom(12)`, nonce stored in clear next to the ciphertext, AAD binds
  `recordType | recordId | field | schemaVersion`.
- Master password verification: decrypt a fixed magic block with the derived key
  and compare with `constantTimeEquals`; a wrong password fails before any data
  is exposed.
- In-memory hygiene: `secureZero` after every use of MK, subkeys and decrypted
  secrets. Never pass a decrypted vault secret into the logger.
- Preferences are not secrets: terminal font face/size and the SSH connect
  timeout are stored in the plain `settings` table (key/value text). Reading a
  missing or out-of-range value returns the conservative default instead of
  failing (Consolas 16 px, 15 s).
- The password change writes each log into a durable staged file before
  committing the SQLite rekey and replacement journal. After commit, each
  replacement uses an atomic rename. Interrupted replacements resume after
  unlocking with the new password. The log reader keeps the existing frame
  format for logs from older releases. Journal deletions commit in batches
  of up to 64. Recovery verifies already installed replacements on replay.
  Scanning and startup recovery run on workers. Directories with a log
  suffix are ignored. A failed cleanup does not block vault access.
- The Linux desktop requests a private umask before starting threads and
  limits access to user-owned app directories, vault and log files. Existing
  parent directories are left alone.
- Randomness: only `secureRandom` (CNG `BCryptGenRandom`), never `std.random`.
- Database: System SQLite through `winsqlite3.dll` on Windows and `libsqlite3.so.0` on Linux, secrets stored as BLOB ciphertext
  (verified: `spikes/sqlite_binding/probe.ml`, see `docs/VALIDATION.md`).

Note: Argon2id is not in `std.crypto`. PBKDF2 is the v1 choice; Argon2id can be
added later behind the same interface (the KDF algorithm id is stored per vault).

### 5.4 sudo delegation

The application can authenticate `sudo` on behalf of the AI. Three modes:

| Mode | Behaviour | Recommendation |
| --- | --- | --- |
| `manual` (default) | App never supplies the sudo password. The AI must ask the user. | default |
| `assist` | App detects the password prompt and injects the stored password into the PTY. The session does not allow MCP console reads. | opt-in per profile |
| `nopasswd` | Server is configured with a scoped `NOPASSWD` rule for a dedicated admin user. No secret is involved at all. | recommended primary path |

Implemented behaviour (v1, milestone M7):

- The app does not watch for password prompts in general. An injection is only
  armed by a command line that the user or the AI typed into the session and
  that contains a shell segment starting with `sudo` (segments split at `;`,
  `&&`, `||`, `|`, `&`, newline). The expectation expires after 15 seconds, so
  a prompt printed by the server (for example `echo "password for ...:"`) can
  never trigger an injection.
- `assist` waits until the real prompt line (`[sudo] password for <user>:`,
  `Password:`, `Passwort:`) is on the terminal row that holds the cursor, then
  writes the vaulted login password plus CR to the PTY after a 300 ms delay.
  sudo switches the terminal to no-echo with `TCSAFLUSH` right after printing the
  prompt; input that arrives earlier is discarded by the kernel.
- Approval per invocation, or an optional window stored per profile
  (`sudo_window_seconds`: 0 asks every time, otherwise 300/900/3600 seconds).
  While a window is active its remaining time is appended to the session status
  line (`- sudo 4:58`), so the delegation is visible at all times.
- Optional command allowlist for AI-originated commands only (`sudo_allowlist`,
  comma separated command names or paths). Empty allows everything, `*` allows
  everything, `shell` covers `sudo -i`/`sudo -s`. A denied command is not
  injected; the session log and the status line name the blocked command. Commands
  the person at the keyboard types are never filtered.
- Password assistance is bound to the approved connection's profile revision,
  the user and the verified host key. Editing a profile or its credentials
  revokes the existing session's delegation. The log records status events
  and accepted AI commands. It excludes the password injection. Console
  reads are disabled for sessions with password assistance.
- `assist` requires a stored profile password. A profile without one reports
  `sudo: kein gespeichertes Passwort` and injects nothing.
- There is no `sudo.run` MCP tool. The AI types `sudo …` through
  `console.write`; detection, approval and injection stay inside the application,
  so no tool result or log entry can carry the secret. A dedicated tool that
  bypasses the terminal is a documented follow-up (see ROADMAP).

Honest statement for the user: in `assist` and `nopasswd` mode the AI effectively
holds root rights on that server. The protection is against credential theft, not
against the AI doing damage as root. This must be a deliberate per-profile choice.

### 5.5 Console visibility

An approved MCP client can request bounded terminal history in ordinary
sessions. A remote application can display sensitive output, so the operator
decides which sessions the client may see. Sessions configured to inject a
sudo password reject MCP console reads for their lifetime.

## 6. Data model (SQLite)

Logical schema; column names are indicative.

| Table | Purpose | Notes |
| --- | --- | --- |
| `vault_meta` | KDF algorithm/params, salt, verifier block, schema version | no secret |
| `profiles` | id, name, host, port, username, auth_method, notes, created/modified | non-secret fields in clear |
| `profile_sequence` | high-water mark seeded from existing IDs | survives profile deletions |
| `profile_secrets` | profile_id, field, ciphertext, nonce, aad_version | `password`, `private_key`, `passphrase` |
| `host_keys` | profile_id/host/port, key_type, fingerprint, algorithm, first_seen, last_seen | TOFU store; changes are detected, not auto-accepted |
| `keys` | id, label, type, public_blob (clear), private_ciphertext + nonce | private key only in vault |
| `profiles` (sudo policy) | `sudo_mode` (`manual`/`assist`/`nopasswd`), `sudo_allowlist`, `sudo_window_seconds` | 5.4; migrated with idempotent `alter table` and `not null` defaults, no separate table |
| `audit_log` | timestamp, actor (`user`/`ai`), tool, arguments_json, result_summary, session_id | append-only |
| `session_meta` | id, profile_id, opened/closed, log_path, log_key_info | log index |
| `log_replacements` | session_id | committed password-change recovery work |
| `settings` | key, value, updated_at | plain, non-secret preferences (`ui.terminal.font`, `ui.terminal.size`, `ssh.connect.timeout`); created by `_ensureSchema` on create and open |

Missing keys and out-of-range values fall back to the documented default; the
table never holds credentials.

Session logs live as separate files per session, encrypted with the
`session-log` subkey, chunked with per-chunk nonces, append-only. Log settings default to full
content with no cap or automatic expiry. The optional per-session cap
includes framing and reserves space for a stop event. A confirmed expiry
policy applies at unlock after recovery. Only authenticated, completed
logs older than the configured period are eligible. Staged logs are skipped.

## 7. Components

### 7.1 Vault

Unlock/lock, key derivation, encrypt/decrypt helpers, memory wiping, session
subkey derivation, verifier check, the `settings` key/value accessors and the
password-change/rekey API (`planPasswordChange`, `rekeyStart`,
`rekeyProfileSecrets`, `rekeyMeta`, `rekeyCommit`, `rekeyAbort`). No UI, no
networking.

### 7.2 Profile manager

CRUD for profiles and secrets, validation (host, port range, auth method),
duplicate detection, grouping/favourites, export/import of profiles **without**
secrets (secrets are never part of a profile export).

The editor saves target, policy, authentication and any new password in one
transaction. Changing host, port or login user invalidates the old password
and connection metadata. Reconnect and duplicate check the tab's target
snapshot before acting. A mismatch leaves the tab intact. An encrypted
profile entry preserves the original name. Legacy logs are labeled with a
current name only after the encrypted connection and creation time agree.

A profile stores its authentication method (`password` or `publickey`) and, for
key authentication, the id of exactly one key in the key store. The editor shows
both fields side by side and rejects a key profile without a key (error 4805).
Switching a profile to `password` clears the key binding. The key manager refuses
to delete a key while a profile references it, so a profile never points at a
missing key.

The system column is filled from data the connection already produces: the SSH
banner (`SSH-2.0-OpenSSH_9.6p1 Ubuntu-3ubuntu13.5`) and, once the user is logged
in, the first server text (the MOTD, `Welcome to Ubuntu 24.04.4 LTS ...`). No
extra exec channel is opened for the probe, because OpenSSH starts the PAM
session and prints the MOTD only once per connection - a probe channel would
consume the login banner the user expects to see.

### 7.3 Key manager

- Generate ECDSA P-256 or Ed25519. Derive Ed25519 public keys from the
  32-byte seed before import and login. Check both OpenSSH public copies.
- Every key carries a label that is used only inside the vault. New keys ask for
  it up front; an import proposes the key comment or the file name and asks
  before storing; a stored key can be renamed later. A label is unique — a taken
  name is reported and the dialog stays open instead of overwriting the other
  key.
- Local SSH agent: select a single Ed25519 or ECDSA P-256 identity by public
  fingerprint. The agent signs a public-key authentication request only after
  the server accepts the exact algorithm and public key. The profile keeps the
  fingerprint. Use the local Windows named pipe or the Linux Unix-domain socket
  supplied by `SSH_AUTH_SOCK`. No agent forwarding is available.
- Public key: always readable, copyable, showable as OpenSSH format.
- Private key: stored encrypted in the vault; export is an explicit, confirmed
  user action with a warning and a user-chosen path, never silent or automatic.
- Store a P-256 private scalar, Ed25519 seed or RSA PKCS#1 DER under the
  per-key vault subkey. Never store file passphrases. Prompt up to three
  times at import and use background workers for key file operations.
- Import and export [OpenSSH](https://github.com/openssh/openssh-portable/blob/master/PROTOCOL.key)
  files with one identity. Accept unencrypted files or AES-256-CTR with
  bcrypt, an 8–64 byte salt and 1–512 rounds. Verify the check integers,
  public identity and padding. The desktop defaults to protected OpenSSH
  export with a fresh 16-byte salt and 32 rounds.
- Import and export PuTTY PPK v3 using HMAC-SHA-256 over the header fields,
  public blob and padded private plaintext. Protected exports use
  Argon2id with a fresh 16-byte salt, 65,536 KiB of memory, three passes,
  one lane and AES-256-CBC. Imports accept Argon2id, Argon2i and Argon2d.
  Limit memory to 262,144 KiB, passes to 128, lanes to 16, salts to 8–64
  bytes and memory times passes to 2,097,152 KiB. Check the MAC before
  interpreting private fields. Unencrypted v3 uses an empty MAC key.
- On Windows, PPK v2 authenticates padded plaintext. The reader also accepts
  files written by previous client versions with a valid ciphertext MAC.
  PPK v2, PFX, protected PKCS#8 and RSA private signing use Windows providers.
- Additional import formats include PKCS#1 RSA, SEC1 P-256, PKCS#8 PEM and
  DER (plain or encrypted with PBES2, PBKDF2 and AES-CBC) and PKCS#12/PFX
  with one exportable RSA key.
- Imported keys are named before they are stored: the dialog proposes the key
  comment or the file name, and the user can replace it.
- Additional export formats for RSA and P-256 include
  PKCS#8 PEM (unencrypted and PBES2/AES-256-CBC with PBKDF2-HMAC-SHA256).
  PKCS#1 PEM is offered as an additional choice for RSA keys. The dialog warns
  before the first write, asks the file passphrase twice (at least 8 characters)
  for the encrypted variants, suggests a file name derived from the label and
  reports only that file name afterwards. The client confirms replacements,
  writes and flushes a temporary file in the same directory, then installs it
  with one atomic rename. A failed stage or installation leaves the existing
  destination in place.
- Reject legacy encrypted PEM, unsupported OpenSSH ciphers, non-exportable
  PFX and incompatible algorithm or file combinations.
- Key assignment to profiles (one key per profile, multiple profiles may share).
  A profile with `publickey` authentication uses its assigned key for login; a
  password can stay stored as an explicit fallback and is only sent after the
  user confirms the fallback prompt.

### 7.4 SSH engine

Approach: implement the SSH-2 protocol in MiniLang on top of `std.crypto` and
`std.net`, so credentials never leave the process and no third-party SSH library
holds them. All primitives are verified on 1.3.33 (`docs/VALIDATION.md`); a native
binding stays a fallback only if the protocol work hits a wall.

Primitives are never hand-written: hashes, HMAC, HKDF, AES-GCM, X25519 and
signature verification all come from the platform crypto provider through
`std.crypto`.

Target algorithm set (v1):

| Layer | Algorithms |
| --- | --- |
| Key exchange | `curve25519-sha256` (and `curve25519-sha256@libssh.org`) via `x25519` |
| Host key | `ssh-ed25519`, `rsa-sha2-256/512`, `ecdsa-sha2-nistp256` - all three verified through `std.crypto` |
| Cipher | `aes256-gcm@openssh.com` (packet length as AAD), fallback `aes256-ctr` + `hmac-sha2-256` |
| Compression | none |
| User auth | `password`, `keyboard-interactive`, `publickey` with Ed25519, ECDSA P-256 and RSA keys. RSA signs with `rsa-sha2-512` and falls back to `rsa-sha2-256`; there is no SHA-1 `ssh-rsa` signature, although the key blob keeps the name `ssh-rsa`. A profile login uses one `ssh-userauth` service: the assigned key first; a password is only sent after a visible "Passwort statt Schlüssel" confirmation and only if the server still lists `password` |
| Connection | one `session` channel per connection: PTY request, `env`, `shell`, `exec`, `window-change`, `exit-status`, stderr as extended data, keepalive |

The client responds to a peer-initiated key re-exchange and requires the
verified host key to remain unchanged during the connection. Client-initiated
rekey remains outside the implemented scope.

**Local TCP forwarding** follows [RFC 4254 section 7.2](https://www.rfc-editor.org/rfc/rfc4254#section-7.2).
A connected desktop tab can own one listener bound to `127.0.0.1`. Recheck
the saved target, profile revision and pinned host fingerprint when opening
a separate authenticated SSH transport. Refuse all server-initiated channels.
Open a `direct-tcpip` channel per accepted connection with the requested
destination and the actual loopback peer address and port. Up to 16 peers
can share the transport. Each has a 128 KiB receive window and a 32 KiB
packet cap. Grant credit after local delivery. Preserve TCP half-closes.
Stop the worker on disconnect, reconnect, tab close and application exit.
Never save or restore listeners. MCP cannot configure a forward. Session
events record the start, stop and refusals without recording TCP payloads.
On MinUX, test the loopback bind before requesting a second SSH login.
Explain the limitation when the kernel rejects it and leave forwarding off.

Behaviour: host key check before any authentication, hard failure on mismatch,
configurable connect/auth timeouts, clean disconnect, no automatic reconnect with
stale host key state. The connect timeout comes from the settings page
(`ssh.connect.timeout`, default 15 s) and covers the TCP connect and the SSH
handshake; it is cleared after `NEWKEYS` so an idle interactive session stays
open.

A key login reports only the method (`publickey` or `password`) in the status
line and the session log; the credential itself never appears there. The stored
private scalar is decrypted only for the signing step and wiped with `secureZero`
immediately afterwards. RSA keys take the same route only as a PKCS#1 DER that
is handed to the Windows CNG provider; the signature is produced inside CNG and
the DER copy is wiped right after the key object exists, so no modular
exponentiation with private material ever runs in MiniLang (see section 12).

Transport-level messages are session-transparent: `SSH_MSG_DISCONNECT` (1) ends
the session, while `SSH_MSG_IGNORE` (2), `SSH_MSG_DEBUG` (3) and
`SSH_MSG_UNIMPLEMENTED` (4) are skipped as RFC 4253 (11.2-11.4) requires.
OpenSSH sends `SSH_MSG_IGNORE` chaff while a password is typed into a PTY session;
treating it as a close ended the session directly after a sudo prompt and lost the
command output (found during the M7 end-to-end run).

Verification: RFC test vectors for the key exchange and packet formats, interop
tests against OpenSSH, and negative tests (bad MAC, truncated packet, replayed
sequence number, host key mismatch).

### 7.5 Terminal emulator

- xterm/VT100 subset: cursor addressing, SGR colours (16/256/truecolor), erase
  line/display, scroll regions, alternate screen buffer (vim, less), line wrap,
  bracketed paste, optional mouse tracking.
- UTF-8 including wide characters, monospaced font selection, configurable
  colours (default black background), configurable scrollback per tab.
  Implemented font choice: Consolas or Courier New at 11-22 px, stored in
  `settings`; a change recreates the font, reflows the grid and applies to open
  and new terminals alike.
- Resize sends SSH window-change and reflows the emulator.
- Keyboard: Putty-like behaviour, including Ctrl-key combinations and local
  shortcuts that do not collide with the remote shell.
- Selection follows PuTTY: dragging with the left button marks text in absolute
  line coordinates and copies it on mouse up; a double click selects the run of
  characters under the cursor and copies that. The run is decided by the
  character class of the cell (word, blank or punctuation), so
  `alpha.beta-gamma42` yields `alpha`, `.`, `beta`, `-` and `gamma42`, and a
  double click on blank cells leaves the clipboard unchanged.

### 7.6 Session/tab manager

One tab = one SSH session = one connection. Open, close, rename, switch,
reconnect. Closing a tab asks for confirmation if a command is running and always
closes the connection cleanly. Tab state (log path, host, user) is shown in the
tab or status bar.

### 7.7 Logger

The GUI appends encrypted session lifecycle, authentication and AI activity
events. Each successful MCP console operation adds one frame. A write stores
the original text before line-ending conversion and the number of bytes
sent. A read stores the effective line limit and the text returned to the
caller. Earlier user input or server output may be visible in that snapshot.
Rejected calls do not record their arguments. The application marks a failed
log write in the session status. `logdump` streams the same frame format.

The unlocked Profiles page opens a searchable session log list. It defaults
to descending order by session start in milliseconds and displays local
time to the second. The list maps the ID to the current profile name or
retains the ID if the profile was deleted. An older filename without a
timestamp uses the first authenticated entry where available.

Double-click, Enter and Open log show read-only pages of up to 48 entries
and 16 KiB of entry text. Longer legacy entries continue at a UTF-8
boundary. Navigation stores file positions only. Each page closes the
authenticated reader and clears its key before returning to the UI.
The client clears the text control on exit and writes no plaintext log
copy. The log viewer is local to the GUI and adds no MCP tools.

### 7.8 MCP endpoint and tool layer

Transport (O4 revised 2026-12-21): the running GUI hosts Streamable HTTP at
`http://127.0.0.1:42871/mcp`. It binds only to IPv4 loopback, validates
`Host` and `Origin`, and accepts bounded JSON-RPC POST requests. By default each newly
initialized MCP client requires one GUI approval. The approved session receives
a cryptographically random `Mcp-Session-Id` header that is required for later
requests. Approving another client replaces the previous session.
An incomplete HTTP request has a two-second receive budget. A connection
closed before the request arrives, a timeout or a failed response write must
leave the listener available for the next client. Expired initialization
requests cannot grant access. The same monotonic 180-second deadline
follows every tool through approval, connection setup and typing. A late
confirmation cannot start an action. Already queued input may reach the
server. Never blindly retry a timed-out write.
The GUI executes every tool call on its UI thread, so the action is visible in
the tab. The operator enables the endpoint after unlock and controls local
connection approval. Requests are serialized. New tabs inherit the global default. An
individual permission can be set before client approval. It survives global
changes and replacement of the approved client until the user restores
inheritance or the SSH tab is closed. Every actual operation requires
a current approved session. Read access permits listing and console reads.
Write access also permits console writes and requesting a session close.

| Tool | Returns | Notes |
| --- | --- | --- |
| `profiles.list` | id, name, host, port, username, auth method, last connection, OS, fingerprint | **no secrets** |
| `profile.get` | same fields for one profile | redacted view only |
| `session.list` | session id, profile id, title, connected, active, access, close diagnostic when available | granted tabs only, including diagnostics while the grant remains active |
| `session.open` | session id, title, access | inherits the global tab permission; `allow-all` opens without another approval |
| `session.close` | closed status | write grant and confirmation according to the AI mode |
| `console.read` | last 1–2000 lines after trimming the blank screen tail, up to 64 KiB | Full logging records returned text and line limit. |
| `console.write` | bytes sent | Full logging records the text and sent byte count. With typing mode on, the GUI sends the text character by character with short pauses. Otherwise it sends one write. |
| `keys.list` | id, label, algorithm, fingerprint, public key | public data only |
| `key.public.get` | one public key in OpenSSH format | |

Planned extensions, not implemented yet: `profile.create/update/delete`,
`console.resize`, `console.watch`, `key.generate`, `sudo.run`.

Deliberately absent: any tool that returns a password, a private key, a
passphrase, a key file, a session token or the master password. The catalogue is
a fixed allowlist in `src/mcp/protocol.ml`; `tests\test_mcp.ml` fails if a tool
name suggests a secret getter or if the catalogue grows accidentally.

The default starts off at every launch. With the default off, the listener
runs only while live tabs have explicit grants. Only `session.list`,
`session.close`, `console.read` and `console.write` can act on those tabs.
Closing a session requires confirmation. Removing the last such grant
invalidates the token and stops the listener. **Block all** switches the
default off, resets all overrides, restores **Ask first** and ends the
approved connection.

Connection approval is a separate, in-memory choice. Every launch starts
with **Ask first**. Each new tab inherits that choice independently of its
access level. An explicit tab override lasts until the tab closes, the user
restores inheritance or **Block all** resets the choices. Automatic approval
never starts the endpoint by itself. Any local program can take the single
client slot if global tools or a live shared tab accept automatic connections.

When no scope accepts automatic connections, the initial confirmation
covers the connection as a whole. Otherwise, initialization only binds
automatic scopes to the new generation. A listing returns authorized tabs
only. A targeted operation may request approval for one accessible tab.
Global tool approval includes tabs inheriting the connection setting and
does not authorize explicit **Ask first** tabs. A waiting tab can also be
approved locally for this generation only. Returning to **Ask first**
withdraws automatic grants in the affected scope. Approval and execution
must both meet the request deadline.

In `allow-read`, session changes require confirmation. In `ask-always`
every call requires confirmation. The operator must explicitly select
`allow-all` to allow session changes without another prompt.

#### SFTP file browser

The active terminal tab opens a dedicated SFTP v3 subsystem over a new SSH
connection to the same saved profile and verified host key. The second
connection independently authenticates using the selected profile method.
The file browser opens immediately and shows the connection stage while the
SSH handshakes and requests run on workers. A connection error stays visible
in the browser. Cancel or Close stops setup by interrupting the separate
connection and preserves the terminal session.
Directory navigation, listing, single-file uploads and downloads run in a
worker. Transfers use at most eight 32 KiB requests per batch. Responses are
matched by request ID, including short reads. Transfers stage output under
a temporary name until completion. Existing regular destinations require
explicit consent.
Replacement on the server uses `posix-rename@openssh.com` when supported.
Staging requests owner-only POSIX access and limits replacement modes to
the previous owner's bits. Refuse unverifiable remote ownership or an unsafe
mode. Windows requests a private staging DACL and replacement with ACL merge.
Linux uses a hard link for exclusive publication when the filesystem lacks
no-replace rename support. Stat and upload share one cancellation flag.
Drain outstanding responses and check cancellation before installation.
Closing the browser interrupts its connection if a worker is still waiting.
The MCP catalogue carries no SFTP operations.

### 7.9 Packaging and updates

Inno Setup installs a fixed list of application files and manages their
replacement during upgrades. The Finish-page action opens the installed Start
menu shortcut with the application directory as its working directory and
runs as the original user when that context is available. Vault and log files
live under the user's
application data directory. Uninstall asks before removing those data files.
The setup ships the translation catalogues as `lang\*.json` next to the
executable; any file present in the repository's `lang` directory is packaged,
so a new language needs no change to the installer script.

The updater fetches bounded metadata from the official GitHub Releases
endpoint over HTTPS using WinHTTP on Windows, libcurl on Linux and
std.net.http with Mbed TLS and system CA roots on MinUX. It
rejects redirects and requires an SHA-256 digest on the expected x64 asset.
A newer stable release can offer the canonical GitHub release page. Windows
selects `MiniSecureSSHClient-<version>-win-x64-setup.exe` and opens the page
through the Windows shell. The Linux backend selects
`MiniSecureSSHClient-<version>-linux-x64.tar.gz` and uses the GIO default URI
handler. MinUX selects `MiniSecureSSHClient-<version>-minux-x64.tar.gz` and
shows the canonical release URL and filename in the dialog. A release
without a matching package leaves the updater idle. The operator controls
downloads and installation. The MinUX console client skips this check.

### 7.10 Localization

The interface language lives in JSON catalogues under `lang\` next to the
executable (`german.json`, `english.json`). Every catalogue carries two metadata
keys: `__code` is the stable code stored in the preferences (`de`, `en`) and
`__name` is the label shown in the settings combo (`Deutsch`, `English`). Adding
a language means adding a file - no source change and no rebuild. A catalogue
without `__code`/`__name`, a duplicate code, a document that is not a JSON object
or a missing directory is a hard error, so a broken packaging shows up at
startup instead of as half-translated dialogs.

Lookup order is selected language, then English, then the key itself; a missing
translation therefore shows a stable identifier instead of an empty label. The
selection is stored in `%APPDATA%\MiniSecureSSHClient\language.txt`, which is not
a secret and is available before the vault is unlocked. `i18n.init()` selects the
stored code, then `de`, then the first available catalogue; a missing `lang`
directory does not abort the start, the window then shows the keys.

Localized: every user-facing label, dialog caption, button, status line and error
text of the shell and its dialogs. Deliberately not localized: the session audit
log events, MCP tool names, arguments and results (that protocol stays
language-neutral), SSH diagnostics, the OS names in the profile table and the
terminal contents.

## 8. UI requirements (MiniGui)

- Main window: server overview table (left), terminal area with tabs (centre),
  status bar. The table shows name (with an OS badge), `user@host:port`, last
  successful connection, the detected system and the verified host-key
  fingerprint; double-click or Enter connects, the buttons stay as fallback.
  Column widths are measured from the real content with the row and header fonts
  (not fixed guesses), so a full `SHA256:` fingerprint stays complete at the
  default window size; spare width goes to name and address. On a narrow window
  the System column and the timestamp give way first, then the name and the
  address, and only then the fingerprint, which keeps the values readable with
  the same ellipsis rule everywhere. The scrollbar, when present, is excluded
  from the usable width.
- Unlock dialog at start: master password only, no other fields, no "remember".
- Profile editor dialog: general (name, host, port, user), auth side by side
  (method `Passwort`/`SSH-Schlüssel` and the key), an optional password as
  fallback, sudo mode, notes. Choosing `SSH-Schlüssel` without a key is rejected
  before saving.
- Settings dialog (`Einstellungen` in the toolbar, profile page): terminal font
  face and size, interface language, connect timeout for new connections
  (10/15/20/30/45/60/120 s, default 15 s; a running session keeps its timeout),
  the typing mode for AI input (`Tippmodus`: Aus/An, default Aus), the known host
  keys with "Ausgewählten entfernen" (removal forces a fresh confirmation on the
  next connect) and "Master-Passwort ändern…". Saving applies the font and the
  language to the open shell immediately; the values persist (the language code
  outside the vault, see 7.10).
- Master password dialog: current password, new password (at least 8
  characters), repetition. A wrong current password or a mismatch keeps the
  dialog open with an inline error. A successful change is reported inline and in
  the status line; the new password is required at the next start.
- Dialogs share the application's dark palette. The profile editor, the SSH key
  manager (list, generate, public key view, delete confirm) and the destructive
  confirmations are drawn by `ui.form`: borderless owned popup, painted panel,
  labels and error line, native EDIT/COMBOBOX/LISTBOX children recoloured via
  `WM_CTLCOLOR*`, owner-drawn combo rows and buttons from `ui.button`. No light
  system dialog frame appears anywhere in the flow.
  The main window opens centred on the monitor under the pointer. MiniGui
  centres forms, nested dialogs, Statistics, messages and file choosers on
  the owner's monitor, even when the owner is maximized or off-centre.
  It uses the centre of the full screen and moves the window only as far
  as needed to keep it in the work area. An oversized window starts at
  the work area's leading edge on that axis. On Wayland the compositor
  controls the final position. A modal dialog restores input to its owner
  if its callback fails.
- The AI approval dialog (`KI-Aktion`) uses the same form with a read-only detail
  block: it shows the tool name and the exact text that will be typed, so an AI
  command is approved sight unseen only in `allow-all` mode. Enter approves, Esc
  cancels, and nothing in the dialog exposes a password or private key.
- Terminal area: black background, monospaced font, scrollback, copy/paste,
  find **[optional]**. A scrollbar appears on the right edge only while the tab
  has scrollback, so an empty console stays clean. The grid never uses the
  scrollbar strip: columns are `(client width - scrollbar width) / cell width`
  and rows `client height / cell height`, and the PTY is set to exactly that
  size. A full line therefore keeps its last column visible beside the bar and
  wraps once, instead of hiding a character behind the bar.
- The terminal toolbar opens a modeless Statistics window for the selected tab.
  The SFTP browser also opens it while a transfer is running and shows the
  current transfer rate in its status line. The graphs sample once per second
  and retain the last two minutes in memory. Upload and download count
  terminal and file payload, with SFTP plotted separately. The SSH ping is
  the round-trip time to a global request on the established terminal
  connection. It is sent at most once every four seconds, with a single
  request outstanding. An expired or missing reply leaves a gap.
- Statistics display MCP tool call counts and request/reply sizes for the
  current application process. The external AI client supplies no model token
  usage data to the MCP endpoint, so model usage is shown as unavailable.
- The session toolbar shows the tab's configured permission as Denied,
  Read only or Read/Write, even without an approved client. The dialog
  highlights the selected setting and shows the global default and client
  approval separately.
- Visible AI indicator: when the MCP endpoint is active, the window shows a state
  (for example a coloured status LED) plus the currently running AI action.
- The update prompt names the installed and offered versions. Windows and
  Linux offer to open the official release page. MinUX shows the URL and
  archive name because the desktop has no external URI handler.

- Dialogs: host key confirmation (fingerprint, algorithm, first/last seen),
  sudo approval, export confirmation, delete confirmation.
- Lock/quit: wipes key material (N7).
- Language: German and English, switchable at runtime in the settings dialog
  (see 7.10).

## 9. Error handling and failure modes

| Situation | Behaviour |
| --- | --- |
| Wrong master password | Verifier fails, no data is decrypted, generic error message |
| Wrong current password on change | Rejected (4211), dialog stays open, nothing is re-encrypted |
| Short or mismatched new password | Rejected before any key is derived (4210 for fewer than 8 characters) |
| Password change with a live session | Refused; disconnect first so no log is being written |
| Password-change failure midway | SQLite rolls back before commit. Committed replacements resume after unlock |
| Missing or invalid settings value | Falls back to Consolas 16 px / 15 s and is rewritten on the next save |
| Host key unknown | Interactive confirmation with fingerprint; refused on cancel |
| Host key changed | Connection refused, profile marked, user must confirm explicitly |
| Auth failed | Clear message (wrong key/password/permissions), no retry loop |
| Wrong key-file passphrase on import | Prompt stays open, up to three attempts, then a plain "passphrase is wrong" message; nothing is stored |
| Unsupported key-file variant | Explain unsupported encryption, key type or file format separately from wrong passphrases |
| Key export cancelled or path not writable | No file is written; the key stays in the vault and the dialog reports the reason |
| Connection dropped | Session marked disconnected, log closed, no silent reconnect |
| Vault file corrupt | Detected via SQLite integrity check and GCM tags; restore path documented |
| AI call while locked | Refused with a clear audit entry |
| Log write failure | Session is flagged; the user decides whether to continue |

## 10. Performance and limits

- Target: startup to unlock dialog < 1 s, connect to shell prompt < 3 s on a LAN.
- The shipped Windows image is compressed with the compiler's built-in LZ4
  packer (`--pack`, no external tool). Packing changes only the file size and
  startup decompression, not behaviour; an unpacked build stays available for
  debugging.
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
| M8 | Packaging | build script, Inno Setup installer, GitHub release with browser-based update discovery, documentation, validation report |
| M9 | Settings and master-password change | font face/size, connect timeout, host-key removal, password change with full rekey |
| M10 | Terminal comfort | double-click word selection, optional typing mode for AI input |
| M11 | Localization | JSON catalogues, runtime language switch, persisted choice, fallback chain |
| M12 | Key import and export | format matrix of 7.3, RSA `rsa-sha2-512/256` login through CNG, import/export dialogs in the key manager |

## 12. Validation strategy

- Unit tests: KDF/verifier, subkey separation, AES-GCM round trip, AAD binding,
  tamper detection, memory wipe, redaction rules, VT emulator sequences.
- Settings and password change: `tests\test_storage.ml` stores and rereads the
  three preferences, rejects a wrong current password and a short new one, runs
  the full rekey (profile secrets, key store, verifier, log file) and proves that
  the old password no longer opens the vault while secrets, keys, settings and
  logs are readable with the new one.
- Log browser: `tests\test_logcatalog.ml` verifies session ordering,
  timestamp fallback, UTF-8 pagination, MCP text round trips, concurrent
  appends, malformed frames and the locked vault.
- MCP: `tests\test_mcp.ml` checks request parsing, the JSON-RPC envelopes and a
  fixed nine-tool catalogue; it fails if a tool name suggests a secret getter.
  `tests\test_mcp_http.py` exercises the loopback HTTP transport, including
  interrupted reads and writes, session-ID issuance, rejection and replacement
  (see `docs\VALIDATION.md`).
- Localization: `tests\test_i18n.ml` loads the shipped catalogues, proves that
  both languages carry the same keys and the same `{n}` placeholders, exercises
  the fallback chain (selected language, English, key) against throw-away
  catalogues and rejects malformed metadata.
- Crypto test vectors before anything depends on them: PBKDF2 (RFC 8018), HKDF
  (RFC 5869), AES-GCM (NIST SP 800-38D), X25519 (RFC 7748), ECDSA P-256
  verification, plus the SSH key-exchange hash and packet-MAC vectors.
- Ed25519 private operations use the native
  [Monocypher Ed25519 API](https://monocypher.org/manual/ed25519) or the
  user-selected agent. Never use the portable MiniLang verification fallback
  for private-key operations. The client wipes decrypted seeds after login.
- RSA private operations run through the Windows CNG provider only
  (`NCryptImportKey`/`NCryptSignHash` over PKCS#1 v1.5). The stored PKCS#1 copy
  exists for re-encoding and is wiped as soon as the CNG key object holds the
  components; no bigint exponentiation with private material is implemented.
  `tests\test_cng.ml` pins the CNG primitives (HMAC-SHA-1, PBKDF2, AES-CBC) to
  known-answer vectors.
- Key files: `tests\test_keyfile.py` writes one fixture per supported format and
  encryption state (OpenSSH, PPK v3, PPK v2 plain/`aes256-cbc`, PKCS#1, SEC1, PKCS#8
  PEM/DER encrypted and plain, PFX with and without password) with the Python
  `cryptography` package, then `tests\test_keyfile.ml` imports them, proves the
  derived public blob matches the fixture, writes every export format back and
  the Python side verifies those files with an independent implementation
  (`cryptography`, `paramiko`) including the RSA modulus. Negative cases cover a
  wrong passphrase, truncated DER, garbage input, changed PPK metadata,
  oversized Argon2 parameters and legacy encrypted PEM. Tests generate all
  private keys at runtime.
- `tests/test_modern_keys.ml` verifies protected key round trips across the
  desktop targets. `tests/test_forward.py` checks a pinned loopback server,
  Ed25519 login, parallel channels, refusal, half-close and listener teardown.
- RSA key login is exercised live: `tests\test_ssh.ml rsakey` imports a key file
  and authenticates against `tests\interop\paramiko_server.py`, which also
  proves the `rsa-sha2-512` signature that paramiko accepts.
- Negative security tests (must always fail):
  - no tool schema or tool result contains a secret field;
  - a tool call cannot be coerced into returning a password or private key;
  - logs and error messages omit stored credentials after a full user and AI workflow;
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
9. Session logs are encrypted automatically and exclude vault credentials.
   The local user can review AI console reads and writes after unlocking.
10. A changed host key stops the connection and is reported to the user.
11. Terminal font face/size and the connect timeout can be changed in the
    settings page, apply without a restart and persist across launches.
12. The master password can be changed only with the current password; afterwards
    the old password is rejected, the new one unlocks the vault and every stored
    secret and session log is still readable.
13. The interface switches between German and English without a restart, the
    choice survives a restart, and a further language is added by dropping a
    catalogue into `lang`.
14. An existing key file can be imported from every format listed in 7.3
    (including a passphrase-protected PPK v2 and a PFX), is stored encrypted
    under the vault and logs in to an SSH server. An unsupported variant is
    refused with a specific message instead of a generic failure.
15. A stored key can be exported to a user-chosen path after a warning, with the
    encrypted variants asking for a file passphrase twice; the status line names
    only the file, and no private material appears in the status line, the
    session log or any MCP result.

## 14. Open decisions

| ID | Decision | Options | Recommendation |
| --- | --- | --- | --- |
| O1 | Storage engine | `winsqlite3.dll` (system) / shipped `sqlite3.dll` / MiniSQL | **decided**: `winsqlite3.dll` - SQLite 3.53.4, no extra DLL, verified 2026-12-18 |
| O2 | KDF | PBKDF2-HMAC-SHA-256 (`std.crypto`) / Argon2id later | **decided**: PBKDF2 now, algorithm id stored so Argon2id can follow |
| O3 | SSH implementation | pure MiniLang on `std.crypto` / native library binding | **decided**: pure MiniLang; every primitive needed is verified in `docs/VALIDATION.md` |
| O4 | MCP transport | stdio / local HTTP | **revised 2026-12-21**: GUI-hosted Streamable HTTP on `127.0.0.1:42871/mcp` |
| O5 | Platform | Windows only / cross-platform | Windows, Linux and MinUX x64 share the MiniGui desktop and the SSH, SFTP and storage core |
| O6 | Key formats | Interoperability and protected export | OpenSSH, PPK v2/v3 and additional PEM/DER formats with platform limits in section 7.3 |
| O7 | UI language | German / English / both | **decided 2026-12-22**: both, switchable at runtime from JSON catalogues (`lang\*.json`, see 7.10) |
| O8 | Terminal scope | exec only / interactive PTY | interactive PTY (required by the goal) |
