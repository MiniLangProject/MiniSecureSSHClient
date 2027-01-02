# MiniSecureSSHClient roadmap

The target is specified in `docs/SPEC.md`. This file tracks decisions and
progress; the spec is authoritative for behaviour.

## 1.9.1 (2027-01-02)

Ship the MiniGui Windows drop-down fix and the AI connection controls
on the three desktop targets. The two permission dialogs apply changes
immediately and stay open. See [MCP settings](MCP.md#connection-approval)
for the scope of automatic approval.

## AI settings dialogs (2027-01-02)

Keep both AI dialogs open as the user changes permissions or connection
approval. Apply each action immediately and update both selected buttons,
the effective permission and any pending one-client grant in place.
Close and Escape dismiss the dialog without undoing the choices.

## Profile drop-downs on Windows (2027-01-02)

Keep the existing field heights and provide enough space for the native
drop-down list in MiniGui. Verify all four profile selectors and resizing
with a separate test vault and Windows combo box tests.

## AI connection prompts (2027-01-02)

- Let the user choose whether new local MCP clients require approval.
  Default to asking at launch. Each tab inherits this choice independently
  of its read and write settings and can override it for its lifetime.
- An automatic connection must only see automatically shared tabs and
  separately authorized resources. Keep other tabs private until approval.
- Keep the single active client, expiring requests, per-action prompts
  and existing restrictions. Block all restores the initial settings.

## 1.9.0 (2027-01-01)

- The key manager generates Ed25519 identities for SSH authentication.
  Users can exchange keys with other applications through OpenSSH and
  PuTTY files.
- Protected OpenSSH exports use bcrypt and AES-256-CTR. Protected PPK v3
  exports use Argon2id and AES-256-CBC.
- Each connected Windows or Linux tab can open a local TCP forward.
  The listener binds to IPv4 loopback, uses the tab's server identity and
  closes on disconnect. Remote, dynamic, agent and X11 forwarding remain
  outside the current scope.
- The tested MinUX kernel rejects loopback TCP listeners. Retest forwarding
  when MinUX adds loopback support.
- See [validation](VALIDATION.md) for key file interoperability,
  forwarding tests and reference coverage.

## API reference coverage (2027-01-01)

Document functions, native bindings, parameters, constants, fields and
globals in English. Keep the existing public API and the full source list
for each desktop target. Generate and check Windows, Linux and MinUX
references separately because MiniDoc preprocesses one target per run.

## MinUX release discovery (2027-01-01)

Version 1.8.1 uses the shared background worker and stable-release parser
for MinUX. The client requests bounded metadata over verified HTTPS from
the GitHub API. Staging preserves an installed CA store. The desktop shows
the canonical release URL and archive name because MinUX has no external
URI handler. The user controls downloads and installation. See the
[guest validation](VALIDATION.md) for the live check and notification.

## 1.8.0 release (2026-12-31)

Ship the desktop on Windows, Linux and MinUX x64 from the same sources
with MiniGui 0.7.0. Publish the Windows setup, Linux archive and MinUX
archive with checksums. The MinUX distribution includes the console client
and an offline installer for a local disk copy. Disk images stay local.

## Shared MiniGui desktop on MinUX (2026-12-31)

The desktop now uses the Windows and Linux entry point, views and event
handlers. The provisional MinUX form has been removed. MiniGui handles the
MinUX surface, controls, text and modal windows. The SQLite port supports
the existing vault, profiles and settings. The terminal build remains
available on headless systems. See [the port guide](MINUX.md) and
[guest checks](VALIDATION.md).

Remaining platform work includes a local agent transport, tray support,
native file picking, and the system clipboard. The MinUX
title bar, bundled fonts and in-window dialogs still differ from Windows.

## MinUX x64 port (2026-12-31)

The [terminal client](MINUX.md) uses the existing SSH-2, channel and SFTP
modules. It requires an independently obtained SHA256 fingerprint before
requesting a password and keeps login state in memory. The packaged binary
passed the guest tests for host pinning, password login and rejection,
interactive PTY and single-file transfers (see VALIDATION.md).

## 1.7.3 window placement

The main window opens on the monitor under the pointer. MiniGui centres
dialogs, Statistics, messages and file choosers on the owner's monitor.
It accounts for negative monitor coordinates and maximized window borders,
and keeps windows inside the usable area when they fit.

## 1.7.2 tab permissions and unlock dialog

The AI setting is now a default for tabs. Each tab can follow it or
explicitly select denied, read or read/write before a client connects.
Local client approval is independent of tab settings. With the default
off, only explicitly shared tabs are accessible and the listener stops
with the last exception. The unlock dialog shows a MiniGui padlock.

## 1.7.1 maintenance

Implemented after the December 29 audit. Profile IDs persist across
deletions, new logs preserve the session identity and saved passwords are
bound to the login target. MCP deadlines cover confirmations and typing.
Terminal extraction is bounded. SFTP pipelines transfers, restricts staging
permissions and checks cancellation during upload preparation. Exclusive
publication supports mounted filesystems with hard links.

Linux app data is private. Workers index logs and resume rekey batches.
Directories are skipped. Full MCP content is still the default. Operators
can select metadata-only logging, size limits and retention in the viewer.
See the dated checks and remaining test limits in `VALIDATION.md`.

## Fixed decisions

| Topic | Decision |
| --- | --- |
| Language | MiniLang (`.ml`), compiled to native Windows x64 |
| UI | Shared MiniGui controls and buffered surface |
| Storage | SQLite, secrets encrypted with a master-password-derived key |
| Crypto | `std.crypto` of MiniLangCompilerML 1.3.3 (CNG backend): PBKDF2-SHA-256, HKDF-SHA-256, AES-256-GCM, X25519, `secureRandom`, `secureZero` |
| SSH | SSH-2 implemented in MiniLang on `std.crypto` + `std.net`; native binding only as fallback (O3) |
| Host keys | mandatory verification, TOFU with explicit confirmation, no bypass |
| AI access | GUI-hosted loopback MCP endpoint, fixed tool allowlist |
| Platform | Windows and Linux x64 desktop |

## Direct loopback MCP endpoint (requested 2026-12-21)

- Replace the stdio bridge and named pipe in the Windows app with a Streamable HTTP endpoint hosted by `msssh.exe` on `127.0.0.1:42871/mcp`.
- Keep the fixed tool catalogue, one visible approval of the local AI client, global permissions inherited by every tab, optional tab overrides, and UI-thread dispatch.
- Bind only to loopback, validate `Host` and `Origin`, cap request size, and refuse browser cross-origin requests. No credential endpoint is added.
- Remove `msssh-mcp.exe` from the installer. Completed for v1.3.0: the
  installed GUI answered direct HTTP MCP requests, required a session ID after
  one client approval, opened a new server tab with the global write grant, and
  handled repeated console writes without disconnecting the SSH session.

## Encrypted session log browser (v1.7.0)

- Add a Logs button on Profiles. Reuse the MiniGui table and navigation
  for a searchable overview sorted by session start, newest first.
- Open an individual log read-only in the unlocked client. Read bounded
  pages through the existing authenticated reader, including legacy frames.
  Keep the reader out of MCP and never write decrypted copies to disk.
- Include the text of successful MCP console writes and reads. Inform the
  user when approving the AI client. Do not record raw terminal streams,
  manual keystrokes, authentication or sudo password payloads.

## MCP listener recovery (v1.6.2)

- Isolate failed reads and writes to the accepted socket. A port check,
  interrupted HTTP request or client timeout must leave the next connection
  usable and preserve the current approved session.
- Bound the time to receive a local HTTP request separately from interactive
  approval. Keep the existing single-session policy and UI dispatch.
- Explain the global switch and local approval in the per-tab AI dialog.

## Localization (requested 2026-12-22)

- The UI language is data, not code: `lang\german.json` and `lang\english.json`
  sit next to the executable. Each catalogue carries `__code` (the code stored in
  the preferences, `de`/`en`) and `__name` (the label shown in the settings
  combo, `Deutsch`/`English`). Adding a language is adding a file; no source
  change and no rebuild, and the installer packages `lang\*.json` as it is.
- The language is chosen in the settings dialog next to the font settings and
  applied immediately to the shell chrome (window title, toolbar, hint, tab
  strip, table headers, status line). Dialogs take the language when they open
  next, so a running dialog never changes under the mouse.
- The choice is persisted in `%APPDATA%\MiniSecureSSHClient\language.txt`: it must
  be known before the vault is unlocked and it is not a secret. A missing file
  falls back to `de`, then to the first catalogue found.
- Lookup order is selected language, English, key. A missing language directory
  does not stop the start; broken catalogue metadata (missing `__code`/`__name`,
  duplicate code, document that is not a JSON object) is a hard error.
- Untranslated by design: MCP tool names, arguments and results, session audit
  log events, SSH diagnostics, the OS names in the profile table and terminal
  contents. Session tab titles stay the profile names.
- Covered by `tests\test_i18n.ml` (catalogue loading, key and placeholder parity,
  fallback chain, metadata rejection) and a start-up smoke run; a click-through
  of the switch itself stays manual.

## SSH key import and export (requested 2026-12-25)

- Import and export exist for the key types the login path can actually use.
  ECDSA P-256 stays on the platform signer; RSA is added for the SSH userauth
  algorithms `rsa-sha2-512` and `rsa-sha2-256` and signs through the Windows CNG
  provider (never through the portable bigint implementation). Ed25519 private
  keys are still refused: its portable signer is not constant-time, and the
  agent remains the only Ed25519 path.
- Import formats: OpenSSH `openssh-key-v1` (unencrypted), PuTTY PPK v2
  (unencrypted and `aes256-cbc`), PKCS#1 `RSA PRIVATE KEY` (unencrypted), SEC1
  `EC PRIVATE KEY` (unencrypted, P-256 only), PKCS#8 `PRIVATE KEY` /
  `ENCRYPTED PRIVATE KEY` (PBES2 with PBKDF2 and AES-CBC), the DER form of
  PKCS#8, and PKCS#12/PFX with a single RSA key (Windows `PFXImportCertStore`).
- Export formats: OpenSSH (unencrypted), PPK v2 (unencrypted and
  `aes256-cbc`), PKCS#8 PEM (unencrypted and PBES2/AES-256-CBC with
  PBKDF2-HMAC-SHA256); PKCS#1 PEM is an extra choice for RSA keys.
- Deliberately refused with a specific message: encrypted OpenSSH keys
  (bcrypt_pbkdf/Blowfish), PPK v3 (`argon2id`), legacy encrypted PEM
  (`Proc-Type: 4,ENCRYPTED`, MD5-based key derivation), non-exportable PFX
  keys and Ed25519 private keys. Those formats need a primitive the toolchain
  does not provide; silently downgrading or reimplementing it would widen the
  attack surface more than the compatibility is worth.
- A passphrase is asked per file, used in memory only, and wiped. Imported keys
  are immediately re-encrypted under the vault subkey; the file passphrase is
  never stored. Export is a confirmed action with a warning, a user-chosen path
  and no secret in the status line, the session log or the MCP layer.
- File-format helpers live in `src\crypto\` (DER, PEM, AES-CBC, SHA-1/HMAC-SHA1
  for PPK v2, RSA CNG signing, PFX) and `src\ssh\` (key parsers, writers and
  the RSA key type). `tests\test_keyfile.ml` covers round-trips, both
  encryption states and malformed input.

## Setup launch, file replacement and Linux core (v1.5.2)

- Use the installed Start menu shortcut for the setup's final launch, with the
  application directory as its working directory and the original user's
  credentials. Exercise the launch from Inno Setup in the installer rehearsal.
- Stage a key export beside its selected destination, flush and close it, then
  publish it atomically. Preserve an existing destination when staging or
  replacement fails. Require consent before replacement.
- Use the system SQLite library and platform socket options on Linux x64.
  Validate the shared vault, SSH/SFTP and the session channel on Linux. Track the
  GTK desktop and Linux package separately from these core changes.

## Linux release discovery

- Keep shared tag, platform-asset, digest and canonical release-page validation
  in the updater. Use WinHTTP on Windows and libcurl with the system trust
  store on Linux. Bound the HTTPS response and keep automatic redirects off.
- Select the platform-specific x64 asset. A Windows-only release leaves the
  Linux update state empty. Open the canonical release page via the system
  handler, with the download and installation under user control.

## Shared MiniGui desktop (requested 2026-12-26)

- Use a single application UI for Windows and Linux. Keep native controls and
  platform windowing behind MiniGui and render the existing VT model through a
  buffered MiniGui surface.
- Match the previous Windows layout and dark palette on both desktops,
  including the profile table, status bar, tabs, password fields and popups.
  The window manager and platform font engine supply native decoration and
  text rasterization.
- Put reusable surface input, font and dialog behavior in MiniGui. Keep
  profile, vault, SSH/SFTP, logging and MCP behavior in the client.
- Use the existing roaming application-data directory on Windows and the XDG
  data directory on Linux. Exercise startup, vault, profiles and terminal
  interaction on both backends with isolated application data.

## SFTP connection progress

- Show the file browser before starting the separate SSH connection. Display
  the connection, authentication and SFTP startup phases and allow cancellation
  while a remote reply is pending.
- Keep host-key verification tied to the active terminal. A failed or canceled
  SFTP attempt leaves that terminal connected.

## Live connection statistics

- Add a shared MiniGui statistics window to the terminal toolbar and make it
  accessible during SFTP transfers. Keep two minutes of per-tab upload, download
  and SSH round-trip samples in memory.
- Count file payload separately from terminal payload. Show actual MCP tool calls
  and message sizes. Model token usage depends on usage data from the external
  AI client, which the current MCP integration does not receive.

## Modal dialog visibility and recovery

- Keep owned Windows dialogs within their owner's monitor work area. Reuse
  MiniGui's shared modal path so Settings and AI Access follow the same rule.
- Restore the owner when a dialog callback returns an error.

## Open decisions

See section 14 of `docs/SPEC.md` (O1-O8). O4 was revised on 2026-12-21 to a
GUI-hosted loopback HTTP endpoint; O6 was decided on 2026-12-25 (OpenSSH, PPK v2,
PKCS#8 and PFX import, see the section above); O7 was decided on 2026-12-22
(both languages, switchable at runtime).

## Audit follow-up (v1.1)

- Replace recursive upgrade cleanup with Inno Setup's managed file replacement.
  Keep updates user-initiated at the browser while release signing is unavailable.
- Bind sudo approval and credential selection to live connection identity. Require
  explicit approval for newly connected local MCP clients and bound all queues.
- Persist a recoverable SQLite log-replacement journal in the password-change
  transaction and stream log frames in both directions.
- Keep network operations off the GUI thread, clean up failed and closed
  transports, validate protocol interoperability and cover the terminal's
  history and alternate screen in regression tests.

## Agent, SFTP and per-tab MCP access (v1.2)

- Use the SSH agent protocol for Ed25519 and P-256 authentication with one
  selected public-key fingerprint per profile. Keep the Windows pipe and the
  Linux `SSH_AUTH_SOCK` socket behind a platform-specific transport.
- Add an SFTP v3 browser with bounded, cancellable transfers and explicit
  overwrite consent. Authenticate a second connection to the same pinned
  host and user so SFTP remains independent of the interactive channel.
- Require a local user grant per SSH tab and per approved MCP connection.
  Keep file transfers under direct user control.
- The Windows application and Linux agent transport have separate validation
  entries. A Linux desktop milestone covers the GUI, database binding, SSH
  transport, MCP bridge and packaging.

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
| M1 | Vault, profiles, MiniGui shell | vault, profiles, host keys, key store, unlock dialog, dark server overview table and profile dialog done |
| M2 | First SSH connection with host key check | done against a local paramiko peer (kex, host key verify, AES-GCM packets, password/publickey auth, exec, PTY shell) |
| M3 | Interactive PTY terminal and tabs | done: native terminal control, VT screen model, PTY shell in a tab, resize, typed input, scrollbar with drag/wheel, GUI end-to-end run against paramiko and WSL sshd |
| M4 | Key manager | done: storage layer, key dialog, one key bound per profile for `publickey` login, deletion guard while a profile uses the key; verified end-to-end against the WSL sshd (ECDSA key accepted, explicit password fallback when the key is rejected) |
| M5 | Encrypted session logs and audit trail | done: one log per session opened/closed by the GUI, input/output/event entries, `secureZero` on close, `logdump` tool for reading |
| M6 | MCP bridge and tool layer | done: stdio bridge over a local owner-only named pipe, fixed nine-tool allowlist, UI-thread execution, session-log entries, three permission modes; verified end-to-end with the WSL test peer |
| M7 | sudo delegation | done: `manual`/`assist`/`nopasswd` per profile, prompt detection armed only by a typed `sudo` segment, delayed injection, approval per invocation or per window with a visible countdown, AI-only command allowlist, password masked in `console.read`; verified end-to-end against the WSL peer (WSL also proved the transport IGNORE fix) |
| M8 | Packaging and validation | done: window-subsystem build, packed image, Inno Setup installer, GitHub release and the SHA-256-verified in-application update check (see VALIDATION 2026-12-20); Authenticode signing stays a follow-up |
| M9 | Settings and master-password change | done: font face/size, connect timeout, host-key removal, password change with full rekey (profile secrets, key store, verifier, staged session logs); storage test and GUI end-to-end run |
| M10 | Terminal comfort: word selection and AI typing mode | done: double-click word selection with PuTTY character classes and `CS_DBLCLKS` on the terminal class, and an optional `Tippmodus` that sends `console.write` character by character; verified on a live session by `tools\verify-terminal-features.ps1` (see VALIDATION 2026-12-20) |
| M11 | Localization | done: `lang\german.json` / `lang\english.json`, `src\i18n.ml`, runtime switch in the settings dialog, persisted code, fallback chain; catalogue test and unpacked smoke run (see VALIDATION 2026-12-22) |
| M12 | SSH key import and export | done: format matrix above (2026-12-25), RSA `rsa-sha2-512/256` login through CNG, import/export dialogs in the key manager; `tests\test_keyfile.ml`/`.py`, `tests\test_cng.ml`, the live `test_ssh.exe rsakey` runs and `tools\verify-key-ui.ps1` (see VALIDATION 2026-12-25) |
| M12.1 | Key naming and rename (1.5.1) | done (2026-12-26): every new, imported and stored key goes through one name dialog, the import proposes the key comment or file name, `keystore.rename` keeps the ciphertext untouched, duplicates are rejected with 4501; `tests\test_storage.ml`, `test_i18n` and the extended `tools\verify-key-ui.ps1` |

## Shell layout and visual design (v1.1)

| Topic | Decision |
| --- | --- |
| Tabs | `Profile` is always tab 0; every session adds one tab and becomes active right after connect |
| Tab switching | one page switch driven by the tab index: the profile page (table, hint, flat buttons) or exactly one terminal is visible |
| Profile table | `src/ui/table.ml` is a custom-painted control instead of a native list box: header, columns Name / Benutzer@Adresse / Zuletzt verbunden / System / Fingerprint, alternating rows, hover, focus ring, keyboard navigation and a scrollbar that only appears when rows overflow |
| Column widths | measured with `GetTextExtentPoint32W` from the header and the widest value per column (`_fitColumns`), not from fixed pixel guesses: a full 50-character `SHA256:` fingerprint gets its real width, spare space goes to name and address. On a too-narrow window the System column and the timestamp shrink first, then name and address, and only then the fingerprint; the scrollbar width is subtracted from the usable width |
| System column | the OS badge sits in front of the profile name only; the System column carries the readable release (`Ubuntu 24.04.4`) so the icon does not repeat in every row |
| Double-click connect | the table sets an activation flag on double-click or Enter; the main loop calls the same `_connectProfile` path as the button, so host-key checks and vault reads are unchanged |
| Connection metadata | `profiles.last_connected_at`, `os_id`, `os_name` and `host_fingerprint` are written after a successful authentication and shown in the table; existing vaults get them through idempotent `alter table` migration |
| OS identification | `src/app/probe.ml` reads only data the connection already produces: the SSH banner (`SSH-2.0-OpenSSH_9.6p1 Ubuntu-3ubuntu13.5`) and the first MOTD text after login (`Welcome to Ubuntu 24.04.4 LTS`), which requires a version digit; unknown systems stay blank rather than showing a wrong badge. No probe exec channel: it would open the PAM session first and swallow the login banner |
| Chrome | `src/ui/chrome.ml` draws the header, tab strip, disconnect action and status line; the status text is mirrored into the window title so UI automation can read it |
| Buttons | `src/ui/button.ml` implements flat, hoverable buttons (`normal`/`primary`/`danger`); MiniGui push buttons keep the classic theme and cannot be coloured |
| Native window classes | `chrome`, `button` and `terminal` use `WS_CLIPSIBLINGS` and no `CS_OWNDC`: an own DC keeps a stale clip region and lets the chrome paint over its siblings (the reported "invisible buttons until hover") |
| Dialogs | every modal window uses the dark shell design: `src/ui/form.ml` is a borderless owned popup with painted frame, title, subtitle, labels and error line; fields stay native `EDIT`/`COMBOBOX`/`LISTBOX` but are recoloured through `WM_CTLCOLOR*`, combo rows and the closed field are owner-drawn, combos get an app-coloured chevron and border, buttons come from `ui.button`. `form.confirm`/`form.alert`/`form.showText` replace the light MiniGui message boxes |
| Profile dialog auth fields | "Anmeldung" and "SSH-Schlüssel für die Anmeldung" sit side by side at y=288; the password field stays below as an optional, encrypted fallback; the dialog is 600x668 px and rejects a key profile without a key (4805) |
| AI approval | `_aiConfirm` uses `form.confirmDetail`: the tool name as the message, the exact text that will be typed in a read-only block (CRLF-normalised, since a native multiline `EDIT` ignores bare `\n`), `Erlauben`/`Abbrechen` as painted buttons. The dialog owner is `_win.handle`, not the MiniGui app object: passing the app handle made `CreateWindowExW` fail with `ERROR_ACCESS_DENIED` |
| Terminal focus | `terminal.focus` raises the root window (`SetForegroundWindow`) before `SetFocus`, because `SetFocus` is ignored while the top-level window is not active and the console would look dead |
| Input to a closed tab | never dropped silently - the status bar reports that the session is gone |
| Channel window | OpenSSH confirms a session channel with a window of 0 and grants credit with the `pty-req`/`shell` exchange; every wait for a channel reply must absorb `CHANNEL_WINDOW_ADJUST`, otherwise writes are queued forever and the console looks dead |
| Stuck writes | input that stays queued is reported in the status bar instead of failing silently |
| Interop peer | `tests/interop/paramiko_server.py` reproduces OpenSSH's zero initial window by default (`--window-size 0`, credit granted in `check_channel_pty_request`) |
| Resize | MiniGui's Win32 `pump` does not dispatch `WM_SIZE` to bound handlers, so the shell compares the client size in its own loop and reflows chrome, content and terminal |
| Fonts and colours | dark palette (`#14171c` page, `#171b21` header, `#3b82f6` accent), Segoe UI 20/15/12 px |
| Keyboard paths | `vt.inputBytes` forwards control characters 1-31 and 127 and maps Backspace to 127; the terminal handles `WM_SYSKEYDOWN`/`WM_SYSCHAR` for F10, Alt+key and AltGr, reads modifiers through `GetKeyboardState`, and emits xterm modifier sequences (`CSI 1;<mod><final>`, Shift+Tab `CSI Z`) from the pure `keyText` function |
| AltGr | Ctrl+Alt is treated as AltGr and passes the produced character without an `ESC` prefix; Alt+Space and Alt+F4 keep their Windows meaning |
| VT charsets | `ESC ( 0` selects the DEC graphics charset; ncurses uses `ESC ( B`/`ESC ( 0` for box drawing, so `htop`/`mc` render frames |
| Tab context menu | right-click on a session tab opens a native `TrackPopupMenu`: duplicate the stored profile in a new tab, reconnect in place, disconnect, close. Closing a live session asks first; a disconnected tab closes without a question. Duplicate and reconnect go through the same `_connectProfile` path so host-key checks and credential handling are unchanged |
| Tab lamps | each session tab carries a state lamp: green while the session is open, red once it ended; the profile tab has none |
| Repaint | terminal and chrome draw into one off-screen bitmap per size and blit it once in `WM_PAINT`, which removes the flash of the previous clear-then-draw pass |
| Unlock window | `src/ui/unlock.ml` draws the master-password window itself (dark frame, masked native `EDIT` fields, `ui.button`); Enter confirms, Esc closes the application, Tab switches between the two fields while a vault is created |
| Startup order | the shell is built and painted before the unlock window appears, so the application is visible behind the modal window instead of an empty frame under a stock dialog |
| Console clipboard | PuTTY semantics: dragging with the left button marks text in absolute line coordinates and copies it on mouse up (CF_UNICODETEXT, CRLF, trailing blanks trimmed); right click pastes the clipboard and normalises line breaks to CR |
| Console word selection | a double click selects the run of cells that share the cursor cell's class (0 blank, 1 word = ASCII alnum plus `_` and everything >= 128, 2 punctuation) and copies it through the same `_copyToClipboard` path as a drag; a double click on blank cells leaves the clipboard untouched. The terminal registers `CS_DBLCLKS` - without that class style Windows never sends `WM_LBUTTONDBLCLK` |
| Console scrollbar | painted overlay at the right edge (`SCROLLBAR_W = 10`), proportional thumb with a 24 px minimum, drag, track paging and wheel; hidden entirely while the tab has no scrollback, so a fresh console stays clean |
| Console grid width | the grid is laid out inside `client width - SCROLLBAR_W` and `client height` with integer division, so the bar never covers a glyph; the PTY is resized to exactly those columns and rows (`stty size` reports the same pair, checked by `tools\verify-terminal-features.ps1`). Without the reserved strip the bar hid the last column of a full line and a wrapped line looked truncated |
| MCP transport | revised 2026-12-21: the GUI hosts Streamable HTTP on `127.0.0.1:42871/mcp`; the old stdio bridge and pipe are historical |
| MCP execution | one background HTTP listener accepts requests and queues them; the UI pump executes at most one tool call per pass, so output, typing and repaints are not starved. Requests during a modal dialog wait in the queue |
| MCP catalogue | fixed allowlist in `src/mcp/protocol.ml` with JSON input schemas: `profiles.list`, `profile.get`, `session.list`, `session.open`, `session.close`, `console.read`, `console.write`, `keys.list`, `key.public.get`; `tests\test_mcp.ml` rejects secret-sounding names |
| MCP permissions | the HTTP endpoint starts disabled, requires local approval and can be disabled again from the KI toolbar |
| MCP logging | Successful `console.read` and `console.write` calls record the returned or accepted text in the encrypted log with the line limit or sent byte count. Session open/close reuse the normal connect/disconnect audit path. Tool calls never receive vault secrets |
| Settings page | `Einstellungen` in the toolbar (only on the profile tab, where the toolbar is visible): font face (Consolas/Courier New) and size (11-22 px), connect timeout (10/15/20/30/45/60/120 s, default 15 s), typing mode for AI input (Aus/An, default Aus), known host keys with a removal button, master-password change. Values live in the plain `settings` table via `vault.getSetting`/`setSetting`; the dialog is a `darkform` popup (600x752) with four owner-drawn combos, one list box and painted buttons |
| Typing mode | `ui.typing.mode` = `on`/`off` in the settings table, default `off`; it only affects `console.write`, never manual typing, paste or the sudo injection. Each UTF-8 character is sent after a 25-85 ms pause drawn from a small LCG (reproducible, not cryptographic) plus 220 ms after CR/LF, with the GUI pump and the SSH reader serviced between steps so the console repaints while it types; a tab that closes mid-run aborts with 4820 |
| Terminal font | `terminal.setFont` recreates the HFONT from the stored face/size, recomputes the cell metrics and reflows the grid; saving applies it to every open tab and `_newSession` uses it for new tabs. A missing or out-of-range value falls back to Consolas 16 px |
| Connect timeout | the stored seconds are passed to `transport.connect(host, port, timeoutMs)`; the value covers the handshake and is cleared after `NEWKEYS`, so an idle shell stays connected. A running session keeps the timeout it was opened with |
| Host-key removal | `hostkeys.remove` deletes the TOFU row; the status note states that the next connection asks again. Removing a key never weakens the mandatory verification - it only forces a new confirmation |
| Master-password change | the dialog asks for the current password, the new one (at least 8 characters) and a repetition; `vault.planPasswordChange` verifies the current password (4211) and rejects a short new one (4210). Live sessions block the change. Logs are first rewritten to `.rekey` files, then the SQLite rekey transaction commits (secrets, keys, verifier), then the `.rekey` files replace the logs; the journal allows an interrupted replacement to resume after unlock |
| Settings errors | inline error line in the dialog (`_settingsStatus`/`_passwordStatus`); a wrong current password leaves the dialog and the vault untouched. Success is reported inline and in the status line |

## SSH transport decisions (spike C result)

| Topic | Decision |
| --- | --- |
| AEAD framing | `aes256-gcm@openssh.com` keeps the 4-byte packet length in clear as AAD; read `length + 16` bytes per packet and never re-check block alignment in AEAD mode |
| Padding | `padding = block - ((len(payload) + 1) mod block)` in AEAD mode (paramiko `addlen = 4`) |
| Userauth ECDSA | signature blob is `string algorithm, string (mpint r, mpint s)`; mpints need a leading zero byte when the high bit is set |
| Publickey probe | message 60 is both `PK_OK` and `INFO_REQUEST`; a key probe treats it as acceptance and must not start keyboard-interactive |
| Profile key login | one `ssh-userauth` service per profile login: the assigned key first, the password only after a visible "Passwort statt Schlüssel" prompt and only when the server still lists `password`; a stored password is never sent silently in key mode |
| Publickey fallback | the rejected key stays in the same service; the fallback calls `auth.passwordOn` (no second `SSH_MSG_SERVICE_REQUEST`) and stores the confirmed password like the normal password path |
| Key deletion guard | `keystore.inUse` counts profiles by `key_id`; the key manager refuses the delete and points at the profile, so no profile references a missing key |
| Channel event order | `CHANNEL_DATA` may arrive before `CHANNEL_SUCCESS`, so request helpers buffer data events for the caller |
| Socket deadlines | the handshake deadline (`net.setReceiveTimeout`, from the settings value, default 15 s) is cleared after `NEWKEYS`; an interactive session must wait indefinitely, otherwise `recv` fails with `WSAETIMEDOUT` (10060) after a period of silence |
| Failed `recv` | `std.net.tcpRecvInto` widens the `int` return before comparing with `-1`, so a failed receive can surface as `4294967295`; `_readExact` validates the byte count and reports the Winsock code |
| Channel writes | `ssh.session.write` is `synchronized` and queues bytes the server window cannot take yet; they are flushed from `CHANNEL_WINDOW_ADJUST`. Concurrent writers (GUI input, reader-thread window adjusts) would otherwise interleave packets |
| Peer reset | Winsock 10053/10054 after the channel produced data is a close (`close:reset`), not a session failure; `CHANNEL_CLOSE` is sent best effort |
| Transport chatter | `SSH_MSG_IGNORE` (2), `SSH_MSG_DEBUG` (3) and `SSH_MSG_UNIMPLEMENTED` (4) must be skipped, not treated as a close (RFC 4253 11.2-11.4). OpenSSH sends IGNORE chaff on every keystroke while a password is typed; the old `kind == 2 -> close` branch ended the session right after a sudo prompt (found in the M7 run, see VALIDATION 2026-12-19) |
| sudo prompt arming | the expectation is set by the typed line, not by the server output: only a shell segment starting with `sudo` arms it, it expires after 15 s, and the prompt must sit on the cursor row; a spoofed prompt from `echo` cannot inject a password |
| sudo injection timing | 300 ms after prompt detection: sudo calls `tcsetattr(TCSAFLUSH)` after printing, and earlier input is discarded by the line discipline (proved by a lost password packet plus a successful `auth.log` entry on a later run) |
| sudo window storage | per profile `sudo_window_seconds` (0/300/900/3600); the remaining time is appended to the session status line, so an open delegation window is always visible |
| sudo allowlist scope | constrains only AI-originated sudo commands (typed commands stay free); empty and `*` allow everything, `shell` covers `sudo -i`/`-s` |
| sudo tool surface | no `sudo.run` tool: the AI types `sudo …` through `console.write`, so approval, prompt detection and the secret stay inside the GUI process; `console.read` replaces the stored password with `[maskiert]` while `assist` is active |
| Process image | built with `--subsystem windows` so no console window opens next to the application, and with `--pack` (built-in LZ4, no external tool): 18 585 600 -> 4 348 976 bytes (M7 build). `build\msssh-debug.exe` keeps the unpacked image for debugging |

## Packaging and updates

The Inno Setup package replaces its managed files. All desktop builds check
GitHub release metadata after vault unlock. Windows and Linux offer the
official release page in the browser. MinUX displays the release URL and
archive name. Authenticode signing requires a publisher signing identity.

## Immediate next steps

1. M6 follow-ups: profile create/update/delete tools, `console.resize`, live
   `console.watch`, `key.generate`, and a dedicated `tool` audit entry kind
   (current console entries use an `ai:` prefix).
2. M2 follow-up: client-initiated rekeying.
3. M7 follow-ups: a dedicated `sudo.run`-style tool that skips the terminal,
   keepass/agent-backed sudo secrets, and an allowlist editor with per-entry
   suggestions instead of a comma-separated text box.
4. M8 follow-ups: Authenticode-sign the setup and the executables (the updater
   currently trusts the GitHub digest field), a manual "Nach Updates suchen"
   entry so a declined prompt can be repeated without a restart, and delta
   updates if the package grows.
5. M5 follow-up: log rotation.
6. M9 follow-ups: a colour theme and scrollback size in the settings page, a
   font preview before saving, moving the settings button into the header so it
   is reachable from a session tab, and an Argon2id rekey once the KDF exists.
   A password change currently rewrites every log file at once; a rotation-aware
   variant should stream-copy very large logs instead.
