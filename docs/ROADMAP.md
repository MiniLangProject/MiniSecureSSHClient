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

See section 14 of `docs/SPEC.md` (O1-O8). O4 (MCP transport) is decided: stdio
bridge plus a local owner-only named pipe to the GUI.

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
| MCP transport | the MCP client starts `build\msssh-mcp.exe` (stdio, newline-delimited JSON-RPC 2.0); it holds no vault and forwards tool calls over `\\.\pipe\MiniSecureSSHClient.mcp`, hosted by the GUI with the default owner-only DACL. No TCP listener |
| MCP execution | one background pipe thread accepts a client and queues requests; the UI pump executes at most one tool call per pass, so output, typing and repaints are not starved. Requests during a modal dialog wait in the queue |
| MCP catalogue | fixed allowlist in `src/mcp/protocol.ml` with JSON input schemas: `profiles.list`, `profile.get`, `session.list`, `session.open`, `session.close`, `console.read`, `console.write`, `keys.list`, `key.public.get`; `tests\test_mcp.ml` rejects secret-sounding names |
| MCP permissions | `allow-read` is the default on every launch; `ask-always` confirms every tool; `allow-all` needs an explicit warning dialog. The mode is session-scoped and shown by the `KI:` toolbar button and the status line |
| MCP logging | `console.read` writes an `ai: console.read` event, `console.write` an `ai: <text>` input entry; session open/close reuse the normal connect/disconnect audit path. Tool calls never receive vault secrets |
| Settings page | `Einstellungen` in the toolbar (only on the profile tab, where the toolbar is visible): font face (Consolas/Courier New) and size (11-22 px), connect timeout (10/15/20/30/45/60/120 s, default 15 s), typing mode for AI input (Aus/An, default Aus), known host keys with a removal button, master-password change. Values live in the plain `settings` table via `vault.getSetting`/`setSetting`; the dialog is a `darkform` popup (600x752) with four owner-drawn combos, one list box and painted buttons |
| Typing mode | `ui.typing.mode` = `on`/`off` in the settings table, default `off`; it only affects `console.write`, never manual typing, paste or the sudo injection. Each UTF-8 character is sent after a 25-85 ms pause drawn from a small LCG (reproducible, not cryptographic) plus 220 ms after CR/LF, with the GUI pump and the SSH reader serviced between steps so the console repaints while it types; a tab that closes mid-run aborts with 4820 |
| Terminal font | `terminal.setFont` recreates the HFONT from the stored face/size, recomputes the cell metrics and reflows the grid; saving applies it to every open tab and `_newSession` uses it for new tabs. A missing or out-of-range value falls back to Consolas 16 px |
| Connect timeout | the stored seconds are passed to `transport.connect(host, port, timeoutMs)`; the value covers the handshake and is cleared after `NEWKEYS`, so an idle shell stays connected. A running session keeps the timeout it was opened with |
| Host-key removal | `hostkeys.remove` deletes the TOFU row; the status note states that the next connection asks again. Removing a key never weakens the mandatory verification - it only forces a new confirmation |
| Master-password change | the dialog asks for the current password, the new one (at least 8 characters) and a repetition; `vault.planPasswordChange` verifies the current password (4211) and rejects a short new one (4210). Live sessions block the change. Logs are first rewritten to `.rekey` files, then the SQLite rekey transaction commits (secrets, keys, verifier), then the `.rekey` files replace the logs; any failure aborts the transaction and deletes the staged files |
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

## Packaging and updates (M8)

| Topic | Decision |
| --- | --- |
| Installer | Inno Setup 6 script `installer\MiniSecureSSHClient.iss`, built by `tools\build-installer.ps1`; admin install into `%ProgramFiles%\MiniSecureSSHClient`, start-menu entry, optional desktop shortcut, `lzma2/ultra64` and modern wizard, same shape as the C64Emulator package. It installs `msssh.exe`, `msssh-mcp.exe`, both MiniGui runtime DLLs, `LICENSE.txt`, `README.md` and `VERSION` |
| Version source | one number in `VERSION` and `const APP_VERSION` in `src\app\version.ml`; the build script refuses to package when they differ and the release tag is `v<version>`. The setup carries `VersionInfoVersion`, so Programs and Features and the file properties agree |
| Icon | `installer\msssh.ico` (dark tile, green prompt) is installed next to the executable and used for the shortcuts and the setup; MiniLang cannot embed a resource icon into the image, so the shortcut carries it |
| Uninstall | program files are removed; `%APPDATA%\MiniSecureSSHClient` (vault and session logs) is only deleted when the user answers the extra question, default No. An upgrade never touches it |
| Silent runs | `/VERYSILENT` cannot answer questions, so a silent install replaces the program files of a previous installation without asking, and a silent uninstall keeps the data. Interactive runs ask both questions; Inno only removes the install directory when Setup created it, so the previous-install cleanup does not recreate it |
| Update channel | `GET https://api.github.com/repos/MiniLangProject/MiniSecureSSHClient/releases/latest` once per start on a background thread (`src\app\update.ml`); the HTTP client is `std.net` + `std.tls` (SChannel) with a redirect limit of 5, so no WinHTTP/WinINet binding and no third-party updater |
| Update selection | only an asset whose name ends in `-win-x64-setup.exe` and whose URL starts with `https://`; the version comes from `tag_name` parsed as two to four numeric parts, and only a strictly newer version is offered. Garbage tags parse as 0.0.0, so a broken release never announces itself |
| Update verification | the downloaded bytes are only kept when `SHA-256` matches the release asset's `digest` field (GitHub computes it server-side); the digest must be 64 hex characters and is compared case-insensitively. Missing digest, digest mismatch or a short/failed transfer deletes the temporary file and reports in the status line |
| Update install | `ShellExecuteW` with the `runas` verb on the verified setup plus `/CLOSEAPPLICATIONS`; the installer closes the running application through the Restart Manager and keeps the vault. Nothing installs silently, and the download prompt plus the install prompt are separate decisions |
| Update tests | `tests\test_update.ml` covers version comparison, digest normalisation, asset selection, URL rules, chunked decoding and release parsing offline; `--live` additionally fetches the latest release, downloads the setup and compares the SHA-256 against the published digest |
| Package verification | `tools\verify-installer.ps1` compiles a lowest-privilege copy of the setup with a throwaway AppId, installs into `%LOCALAPPDATA%`, checks the file list and uninstall entry, installs over itself to prove the previous-install cleanup and uninstalls; `tools\verify-update-ui.ps1` builds a throwaway binary that reports an older version and drives the two update prompts against the published release, comparing the downloaded setup with the release digest and declining the UAC hand-off |

## Immediate next steps

1. M6 follow-ups: profile create/update/delete tools, `console.resize`, live
   `console.watch`, `key.generate`, and a dedicated `tool` audit entry kind
   (the current entries are `event`/`input` with an `ai:` prefix).
2. M2 follow-up: rekeying and an OpenSSH `sshd` interop run.
3. M7 follow-ups: a dedicated `sudo.run`-style tool that skips the terminal,
   keepass/agent-backed sudo secrets, and an allowlist editor with per-entry
   suggestions instead of a comma-separated text box.
4. M8 follow-ups: Authenticode-sign the setup and the executables (the updater
   currently trusts the GitHub digest field), a manual "Nach Updates suchen"
   entry so a declined prompt can be repeated without a restart, and delta
   updates if the package grows.
5. M5 follow-up: log rotation and a log browser in the GUI.
6. M9 follow-ups: a colour theme and scrollback size in the settings page, a
   font preview before saving, moving the settings button into the header so it
   is reachable from a session tab, and an Argon2id rekey once the KDF exists.
   A password change currently rewrites every log file at once; a rotation-aware
   variant should stream-copy very large logs instead.
