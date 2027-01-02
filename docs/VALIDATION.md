# Validation log

Evidence for claimed behaviour. Every entry names the exact commands and the
observed result, so a claim in `docs/SPEC.md` can be re-checked.

## 2026-12-18 - toolchain and building blocks

Machine: Windows 11 x64. Python 3.14.3 available (`py -3.14`), MSVC linker
available (used by MiniGui's native helper build).

### Toolchain

| Component | Version | Location |
| --- | --- | --- |
| MiniLang self-hosted compiler | 1.3.33 | `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML` |
| MiniLang Python reference compiler | 1.3.33 | `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerPy` |
| MiniGui | 0.4.0 | `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui` |
| SQLite | 3.53.4 | `C:\Windows\System32\winsqlite3.dll` |

Warning: `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerML` is a
stale copy at 1.3.3 without the 1.3.31-1.3.33 crypto additions (no SHA-512, no
ECDSA signing, no RSA, no Ed25519). Always use the `MiniLangCompilerOptimization`
tree, or pin the compiler path in the build script.

### Crypto standard library

```
mlc_win64.exe tests\crypto_cng.ml    crypto_cng.exe    -I <compiler root>
mlc_win64.exe tests\crypto_modern.ml crypto_modern.exe -I <compiler root>
mlc_win64.exe tests\ecdsa_p256.ml    ecdsa_p256.exe    -I <compiler root>
```

All three compiled and every check passed (exit code 0):

| Test | Coverage | Result |
| --- | --- | --- |
| `crypto_cng.ml` | SHA-256/384, HMAC-SHA-256/384, HKDF-SHA-256/384 against RFC 5869/RFC 4231, AES-256-GCM NIST vectors, GCM tamper rejection (ciphertext, tag, AAD, nonce, key), X25519 RFC 7748, `constantTimeEquals`, `secureZero`, `secureRandom`, threads | 34 checks, all OK |
| `crypto_modern.ml` | SHA-512, HMAC-SHA-512, HKDF-SHA-512, ECDSA P-256 keygen/sign/verify, RSA PKCS#1 v1.5 and PSS verify over SHA-256/384/512, Ed25519 RFC 8032 verify and tamper rejection | 62 checks, all OK |
| `ecdsa_p256.ml` | module smoke test | OK |

Consequence for the project: host key verification for `ssh-ed25519`,
`rsa-sha2-256/512` and `ecdsa-sha2-nistp256` is available. Client keys can be
generated and signed only for ECDSA P-256; Ed25519 and RSA signing/key
generation are not in `std.crypto` 1.3.33.

### SQLite binding

`spikes\sqlite_binding\probe.ml` compiles against `winsqlite3.dll` without an
import library and runs green:

```
mlc_win64.exe spikes\sqlite_binding\probe.ml probe.exe -I <compiler root>
probe.exe
```

Output (verbatim, shortened to the result lines):

```
sqlite3 3.53.4
[OK]   sqlite3_open
[OK]   create table
[OK]   seal appends the 16 byte tag
[OK]   prepare insert
[OK]   bind nonce
[OK]   bind sealed
[OK]   insert completes
[OK]   finalize insert
[OK]   prepare select
[OK]   select returns a row
[OK]   finalize select
[OK]   nonce survives the roundtrip
[OK]   ciphertext survives the roundtrip
[OK]   sealed value decrypts
[OK]   plaintext matches
[OK]   tampered ciphertext is rejected
[OK]   wrong AAD is rejected
[OK]   sqlite3_close
sqlite binding: all checks passed
```

Two interop details the project depends on:

- `extern` resolves `winsqlite3.dll` imports without a `.lib`, so no C toolchain
  and no extra DLL are needed.
- SQLite returns buffers as pointers. MiniLang has no "read pointer" builtin, so
  the probe uses `nativeBytesPtr` (bytes -> pointer) and `kernel32!RtlCopyMemory`
  (pointer -> bytes). This is the pattern the storage layer will use.

### MiniGui

Built the stock example with the 1.3.33 Python compiler:

```
examples\hello-gui\build.ps1 -Output <temp>\hello-gui.exe
```

Result: native helper libraries built with MSVC, `tools\minigui.exe` rebuilt with
compiler 1.3.33, application linked (4 035 072 bytes). Build-level compatibility
with 1.3.33 is proven; runtime behaviour of our own windows is not tested yet.

## 2026-12-18 - vault, storage and SSH interop

### Vault

```
mlc_win64.exe tests\test_vault.ml <tmp>\test_vault.exe -I src -I <compiler>
test_vault.exe <tmp>\vault_test.db
```

All checks passed: wrong master password rejected, profiles encrypted at rest,
audit rows written, secrets wiped on lock.

### Profiles, host keys and SSH key store

```
mlc_win64.exe tests\test_storage.ml <tmp>\test_storage.exe -I src -I <compiler>
test_storage.exe <tmp>\storage_test.db
```

Result (`storage: all checks passed`) covers:

- profile create/get/find/update/delete and duplicate-name rejection,
- profile secrets encrypted and removed with the profile,
- TOFU host-key store: unknown/matching/changed fingerprints,
- ECDSA P-256 key generation, `ssh_keys` row with plaintext public blob and
  AES-GCM sealed private scalar under the `ssh-key:<id>` subkey,
- private key decrypts to the original scalar after lock/unlock.

### SSH against a local paramiko peer

Peer: `tests/interop/paramiko_server.py` (paramiko 5.0.0, Python 3.11) on
`127.0.0.1`, users `tester`/`root`, password `testpass`.

```
mlc_win64.exe tests\test_ssh.ml <tmp>\test_ssh.exe -I src -I <compiler>
test_ssh.exe 127.0.0.1 <port> password tester testpass
test_ssh.exe 127.0.0.1 <port> exec tester testpass "uname -a"
test_ssh.exe 127.0.0.1 <port> key tester
```

Verified:

| Scenario | Result |
| --- | --- |
| kex `curve25519-sha256`, `aes256-gcm@openssh.com` | handshake completes |
| host key `ecdsa-sha2-nistp256` | signature verified, `SHA256:` fingerprint printed |
| host key `ssh-rsa` (`rsa-sha2-256`) | signature verified |
| host key `ssh-ed25519` | signature verified |
| password authentication | success reply parsed |
| session channel + `exec` request | request accepted, stdout/stderr/exit-status/eof/close events delivered |
| publickey authentication (ECDSA P-256 client key) | accepted by the peer |

Framing facts confirmed against paramiko's `Packetizer` and used in
`src/ssh/transport.ml`:

- `aes256-gcm@openssh.com` treats the 4-byte packet length as cleartext AAD; the
  length field itself is never encrypted, the ciphertext plus 16-byte tag follow.
- Padding is computed with `addlen = 4` in AEAD mode, i.e.
  `padding = block - ((len(payload) + 1) mod block)`.
- The receive path must read `length + 16` bytes (ciphertext + tag), not
  `length` bytes, and must not re-check `(length + 4) % block` in AEAD mode.
- The GCM nonce is 12 bytes with the low 8 bytes incremented big-endian per
  packet, shared between the length and body of one packet.

Interop issues found and fixed:

- ECDSA signatures over the userauth request must be encoded as two mpints
  (leading zero byte when the high bit is set), not as fixed 32-byte strings.
- An `SSH_MSG_USERAUTH_PK_OK` reply reuses message number 60, the same as
  `SSH_MSG_USERAUTH_INFO_REQUEST`; the publickey probe must treat it as
  acceptance instead of starting keyboard-interactive.
- Channel data can arrive before the `CHANNEL_SUCCESS` reply, so
  `session.ml` buffers `CHANNEL_DATA`/`CHANNEL_EXTENDED_DATA` while waiting for
  a request reply.

## 2026-12-19 - window application build

The client is built as a GUI image so Windows never opens a console window next
to the application:

```
mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <MiniGui> -I <compiler> --subsystem windows
```

Evidence:

| Check | Result |
| --- | --- |
| PE optional header `Subsystem` of `build\msssh.exe` | `2` (IMAGE_SUBSYSTEM_WINDOWS_GUI) |
| `Application.create` + unlock dialog + vault creation | unchanged, `vault.db` written (53248 bytes) |
| Diagnostics | the process has no stdout; startup errors use a dialog |

## 2026-12-19 - GUI end-to-end session (M1, M2, M3)

The complete path was exercised for the first time: unlock the vault, store a
profile and its password, connect, accept the host key, type into the PTY shell
and disconnect.

Build and peer:

```
mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <MiniGui> -I <compiler> --subsystem windows
python tests\interop\paramiko_server.py --port 2242 --password testpass
```

The GUI ran with `APPDATA` pointed at a fresh temporary directory; the
automation clicks the real controls (`BM_CLICK` via `PostMessage`) and types by
posting `WM_CHAR` to the terminal window.

| Step | Observed result |
| --- | --- |
| unlock dialog, empty password | switches to "create vault" mode, `vault.db` created (53248 bytes) |
| "Neues Profil" with name/host/port/user/password | profile row and `profile_secrets` row written; list box shows the entry after the dialog closes |
| "Verbinden" | TCP connect, version exchange, X25519 KEX, host-key check |
| host-key dialog | `ecdsa-sha2-nistp256 SHA256:...`, "Ja" stores the fingerprint and continues |
| session | status `Verbunden: tester@127.0.0.1:2242`, `MiniSecureTerminal` child window created, PTY size sent |
| remote output | `welcome` / `$ ` rendered in the terminal, cursor visible |
| typing `echo hallo aus der GUI` + Enter | bytes reach the PTY; the peer answers `echo:echo hallo aus der GUI`, rendered on screen |
| screenshot | `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-terminal-e2e.png` |
| "Trennen" | status `Sitzung getrennt: Local`, tab button disabled |

Defects found and fixed during this run:

- The 15 s handshake deadline stayed active on the session socket, so the reader
  thread failed with `WSAETIMEDOUT` (10060) after a period of silence and the
  session died. `transport.connect` now clears the receive/send deadlines after
  `NEWKEYS`.
- `std.net.tcpRecvInto` returned `4294967295` instead of an error value when
  `recv` failed (the `-1` comparison happens after widening to 64 bit).
  `_readExact` now validates the byte count and reports the Winsock code
  (`ssh: recv failed (10060)`), so a broken socket is no longer mistaken for a
  packet.
- `MiniGui.Control.setItems` does not fill a native `LISTBOX`; the shell fills it
  with `clearItems`/`addItem` (LB_ADDSTRING).
- `vault.setProfileSecret` expects bytes; the profile dialog passes a string and
  the secret is decoded before use.
- The test peer only split shell input on `\n`; a terminal sends `\r` for Enter,
  so `tests/interop/paramiko_server.py` now accepts CR, LF and CRLF.

Regression run after these transport changes (`build\mlc_win64.exe <test> -I src
-I <compiler>`, peer on port 2243):

| Test | Result |
| --- | --- |
| `test_vt.exe` | `vt: all checks passed` |
| `test_sessionlog.exe <tmp>\sessionlog.db` | `sessionlog: all checks passed` |
| `test_session_thread.exe 127.0.0.1 2243 tester testpass` | `app.channel: all checks passed` |
| `test_ssh.exe ... password` / `exec` / `key` | all checks passed |

## 2026-12-19 - responsive shell, channel flow control, encrypted log (M3, M5)

### Build and drivers

```
mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <MiniGui> -I <compiler> --subsystem windows
mlc_win64.exe src\tools\logdump.ml build\logdump.exe -I src -I <compiler>
python tests\interop\paramiko_server.py --port 2257 --password testpass
powershell -NoProfile -File gui_e2e2.ps1 -Port 2257
```

The GUI driver still clicks real controls, but the shell's own buttons are a
custom window class (`MiniSecureButton`) drawn with GDI, so it posts
`WM_LBUTTONDOWN`/`WM_LBUTTONUP` at the button centre. Tab clicks go to the
`MiniSecureChrome` window; the status line is mirrored into that window's title
so automation can read it.

| Step | Observed result |
| --- | --- |
| tab strip after unlock | `Profile` is tab 0, the profile list fills the content area |
| "Neues Profil" (flat button) → dialog → "Speichern" | list shows `Local — tester@127.0.0.1:2257` |
| "Verbinden" → host-key question → "Ja" | status `Verbunden: tester@127.0.0.1:2257` |
| tab strip after connect | second tab `Local` appears and is active; the profile list is hidden, the terminal is visible |
| typing `echo hallo aus der GUI` + Enter | `echo:echo hallo aus der GUI` and `$ ` rendered |
| click `Profile` tab | status `Bereit.`, terminal hidden, list visible |
| click `Local` tab | status `Sitzung: Local`, terminal visible again |
| maximize the window | client 1184 → 2560, chrome 1184 → 2560, terminal 1148 → 2524; all follow the window |
| "Trennen" pill in the tab strip | status `Sitzung getrennt: Local (getrennt)` |
| close the window | process exits with code 0 (cleanup path reached) |

Screenshots: `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-shell.png`,
`msssh-profile.png`, `msssh-terminal-e2e.png`.

### Encrypted session log (M5)

One log file per session is opened on connect
(`%APPDATA%\MiniSecureSSHClient\logs\<profileId>-<unixMillis>.mslog`) and closed
on disconnect, together with `secureZero` of its key. Input is buffered per line,
output is flushed at most every 400 ms, events (`connect`, `exit:`, `eof`,
`close:`, `error:`) are written immediately.

```
%APPDATA%\MiniSecureSSHClient\logs\1-1797638341330.mslog   302 bytes
ASCII scan for "hallo"                                    not found
first frame length field                                  77 = 12 + 49 + 16
logdump build\...\vault.db <log>                          decrypts
```

`logdump` output of that file (password typed at the prompt, never on the
command line):

```
1797638341330 event connect tester@127.0.0.1:2257
1797638341733 output welcome
$ 
1797638345417 input echo hallo aus der GUI
1797638345818 output echo:echo hallo aus der GUI
$ 
1797638351003 event disconnect
entries: 5
```

### Channel flow control and shutdown

`app.channel` and `ssh.session` were changed after the reported
`ssh.session: remote window exhausted`:

- `write` queues bytes when the server's window is smaller than the write and
  flushes them from `CHANNEL_WINDOW_ADJUST`; it never fails with "remote window
  exhausted" any more. Verified with a 300000-byte burst above one window:
  `test_session_thread` prints `a burst above one window is accepted`,
  `the burst is queued completely`, `the burst is flushed once credit arrives`.
- `write` is `synchronized`: the reader thread sends window adjusts on the same
  transport, and two concurrent writers interleaved SSH packets.
- A Winsock reset/abort (10053/10054) after data is reported as a close
  (`close:reset`), not as a session failure.
- `CHANNEL_CLOSE` is sent best effort; a close packet on an already dropped
  connection no longer aborts the caller.

### Regression run

Same commands as above; peer on port 2243 for the SSH tests, 2256 for the
repeated session-thread run (3 consecutive passes).

| Test | Result |
| --- | --- |
| `test_vt.exe` | `vt: all checks passed` |
| `test_sessionlog.exe <tmp>\sessionlog.db` | `sessionlog: all checks passed` |
| `test_session_thread.exe 127.0.0.1 2256 tester testpass` | `app.channel: all checks passed` (3/3) |
| `test_ssh.exe ... password` / `exec` / `key` | all checks passed |
| `test_sqlite.exe`, `test_vault.exe`, `test_storage.exe` | all checks passed |

Defects found while wiring the shell:

- `_openLog` returned an array and the caller tested `typeof(...) == "struct"`,
  so the array landed in the error branch and `.message` aborted the process.
- An uncaught error in a button handler ended the whole application. Every
  action is now called through `try(...)` and reported in the status bar.
- MiniGui's Win32 `pump` never delivers `WM_SIZE` to bound handlers; the shell
  compares the client size in its own loop (`syncClientSize`).

## 2026-12-19 - invisible controls (own-DC clipping) and dialog layout

Reported: "the buttons are invisible until the mouse moves over them" - after the
modern shell landed, the toolbar was blank and clicks landed on the chrome
instead of the button below the cursor.

Cause: `chrome`, `button` and `terminal` registered their window classes with
`CS_OWNDC`. An own DC keeps the clip region from its first use, so the chrome's
`BeginPaint` no longer clipped to its *visible* region and painted its dark
background over the toolbar, the profile list, the hint label and later the
terminal. The controls only reappeared when something invalidated them again -
a mouse hover invalidates the button, which is exactly what was observed.

Fix:

| File | Change |
| --- | --- |
| `src/ui/chrome.ml`, `src/ui/button.ml`, `src/ui/terminal.ml` | class style `CS_OWNDC` -> `0`, window style gains `WS_CLIPSIBLINGS` |
| `src/ui/button.ml` | pre-fill the client rect with the page colour so the rounded corners do not keep stale pixels; `InvalidateRect` once after creation |
| `src/ui/chrome.ml` | `InvalidateRect` once after creation (the first `WM_PAINT` is posted during creation and may be dropped) |
| `src/ui/app.ml` | `_profileResult` reports `Profil gespeichert.` instead of leaving the stale empty-state text |
| `src/ui/app.ml` | unlock dialog 580x380, profile dialog 600x420, Segoe UI fonts, buttons inside the client area (they were clipped) |

Evidence (`gui_click.ps1`, fresh `APPDATA`, real hit-tested clicks):

| Check | Before | After |
| --- | --- | --- |
| toolbar crop right after unlock, no user input | uniform dark, no buttons | `Verbinden`, `Neues Profil`, `Bearbeiten`, `Löschen`, `SSH-Schlüssel` drawn |
| toolbar crop after forcing a chrome repaint | buttons erased | buttons unchanged |
| real click on `Neues Profil` via `WindowFromPoint` | hit `MiniSecureChrome`, nothing happened | hit `MiniSecureButton`, the `Profil` dialog opens |
| real click on `Verbinden` without a selection | no reaction | status `Bitte zuerst ein Profil auswählen.` |
| save a profile | status still `Noch keine Profile. ...` | status `Profil gespeichert.` |

Screenshots: `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-look.png` (profile page),
`msssh-buttons-before.png` / `msssh-buttons-after-chrome.png` (toolbar),
`msssh-unlock.png`, `msssh-profile-dialog.png`.

The GUI end-to-end run was repeated after the change (peer on port 2262) and
still reports `Verbunden: tester@127.0.0.1:2262`, a typed command echoed by the
peer, tab switching, maximize reflow (client 1184 -> 2560, terminal
1148 -> 2524), the encrypted 302-byte log without plaintext and
`Sitzung getrennt: Local (getrennt)`. Regression suite: `test_vt`,
`test_sessionlog`, `test_session_thread`, `test_ssh` (password/exec/key),
`test_sqlite`, `test_vault`, `test_storage` - all checks passed.

## 2026-12-19 - keyboard input in the console

Reported: "typing in the console does nothing". Two causes were found.

1. Until the `CS_OWNDC` fix above, the chrome painted over the terminal, so the
   prompt and every echo stayed invisible; typing looked dead.
2. `terminal.focus` only called `SetFocus`. `SetFocus` is ignored unless the
   top-level window is the active one, so after the host-key dialog or a raised
   window the keystrokes went to another application. `focus` now raises the
   root window (`GetAncestor(..., GA_ROOT)` + `SetForegroundWindow`) and then
   sets focus. Input that arrives in a tab whose session is closed is no longer
   swallowed: the status bar reports
   `Diese Sitzung ist getrennt - Eingabe wird nicht gesendet.`

Evidence (`gui_typing.ps1`, real `SendInput` keystrokes, not posted `WM_CHAR`;
peer on port 2276):

| Check | Result |
| --- | --- |
| window under the terminal centre after `SetForegroundWindow` | `MiniSecureTerminal` (the control receives the clicks) |
| keystrokes `echo hallo per tastatur` + Enter | screen changes, the peer answers `echo:echo hallo per tastatur`, `$ ` prompt follows |
| screenshot | `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-terminal-e2e.png` |
| typing after `Trennen` | status `Diese Sitzung ist getrennt - Eingabe wird nicht gesendet.` |

The earlier end-to-end scripts posted `WM_CHAR` straight to the terminal, which
bypasses focus and foreground handling - that is why this defect was not caught
before. `gui_typing.ps1` uses `SendInput` with unicode keyboard events and
forces the window to the foreground first.

## 2026-12-19 - console typing against a real OpenSSH server (M3)

Reported after testing against their own server: "the connection still only
shows the login, then nothing happens on the console when I type". The paramiko
peer had always accepted the input, so the defect only appeared with OpenSSH.

Cause: OpenSSH confirms a session channel with **initial window 0**
(`CHANNEL_OPEN_CONFIRMATION` window field) and grants the real credit with a
`CHANNEL_WINDOW_ADJUST` that arrives while the client is still waiting for the
`pty-req`/`shell` answers. `session.requestPty` and `session._request` only
looked for `CHANNEL_SUCCESS`/`CHANNEL_FAILURE` and silently dropped every other
packet type, including type 93. The channel kept `remoteWindow = 0`, `_flush`
never put a byte on the wire, `write` still reported the length as accepted, and
the console looked dead while the session was technically open.

Fix (`src/ssh/session.ml`):

| Change | Effect |
| --- | --- |
| new `_absorb(ch, packet)` handles `CHANNEL_WINDOW_ADJUST` (93), channel data (94/95) and global requests (80) while waiting for a reply | the credit granted with the pty request is no longer lost |
| `open()` also accepts a window adjust that arrives before/with the confirmation and adds it to the initial window | no lost credit during channel setup |
| global requests are answered with `REQUEST_FAILURE` when they want a reply | OpenSSH's `hostkeys-00@openssh.com` no longer hangs a request |
| new `pendingBytes`/`app.channel.pending` | bytes that could not be sent are visible |
| `src/ui/app.ml` reports `Der Server nimmt keine Eingabe an: N Bytes warten auf sein Sendefenster.` when input stays queued | a stuck write can never look like a dead console again |

`tests/interop/paramiko_server.py` now behaves like OpenSSH by default
(`--window-size 0`): it confirms the channel with a zero window and sends a
2 MiB `CHANNEL_WINDOW_ADJUST` from `check_channel_pty_request`. The regression
suite therefore reproduces the defect.

Evidence - `tests/probe_shell.ml` (manual probe, pty shell, one typed line)
against the peer in OpenSSH mode (port 2262):

```
=== old client (before the fix) ===
RESULT: no echo of the typed line
--- channel state: remoteId=0 localId=0 window=0 maxPacket=32768
=== fixed client ===
RESULT: the server echoed the typed line
--- channel state: remoteId=0 localId=0 window=2097147 maxPacket=32768
```

Evidence - real OpenSSH, Ubuntu 24.04 in WSL, `sshd -p 2223` with password auth
(`useradd -m tester`, `echo tester:testpass | chpasswd`):

```
mlc_win64.exe tests\probe_shell.ml build\probe_shell.exe -I src -I <compiler>
build\probe_shell.exe 127.0.0.1 2223 tester testpass "echo REAL_SSHD"
  host key: ssh-ed25519 SHA256:X3YFycnNVUq16z1Gtqtixxh+mAnqcwcP6H2U5GCZjYE
  send window after the requests: 2097152
  RESULT: the server echoed the typed line
```

GUI, same real server (`gui_typing.ps1 -Port 2223`, real `SendInput` keys):

```
status: 'Verbunden: tester@127.0.0.1:2223'
real typing changed the screen: True
log size: 1994
after maximize:  client=2560 chrome=2560 terminal=2524
status after typing in the closed tab: 'Diese Sitzung ist getrennt - Eingabe wird nicht gesendet.'
```

The decrypted session log contains the transcript
(`1797641013216 input echo hallo per tastatur`,
`1797641013629 output echo hallo per tastatur`) and no plaintext at rest.
Screenshot: `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-typing-default.png`
(`tester@NilsPC1:~$ echo hallo per tastatur` / `hallo per tastatur` / new
prompt with cursor) and `msssh-shell.png` (maximized).

Full suites after the change: `test_vt`, `test_sessionlog`,
`test_session_thread` (including the 300000-byte burst), `test_ssh`
(password/exec/key), `test_sqlite`, `test_vault`, `test_storage` - all checks
passed. The GUI end-to-end run also passes against the OpenSSH-like peer
(port 2264).

The test sshd and the temporary `tester` account were removed afterwards
(`pkill -f 'sshd -p 2222'`, `userdel -r tester`).

## 2026-12-19 - keyboard paths, VT charsets, tab context menu

Machine: Windows 11 x64. Compiler 1.3.36, MiniGui 0.4.0. Real server: OpenSSH
9.6 in WSL (`sshd -p 2223`, user `tester`/`testpass`, `htop` installed).

### Control characters and special keys

`src/terminal/vt.ml` forwarded no control characters, and
`src/ui/terminal.ml` ignored `WM_SYSKEYDOWN`/`WM_SYSCHAR`, so Ctrl+C, Esc,
F10, Shift+Tab and AltGr never reached the remote side.

```
mlc_win64.exe tests\test_keymap.ml build\test_keymap.exe -I src -I <compiler>
build\test_keymap.exe
```

| Check | Result |
| --- | --- |
| deliverable control bytes (`Ctrl+C`=3, `Ctrl+D`=4, `Ctrl+Z`=26, `Esc`=27, `Backspace`=127) | 29 checks, all OK |
| `keyText` modifier sequences (`CSI 1;<mod><final>`, Shift+Tab `CSI Z`, Alt prefix, AltGr passthrough) | all OK |
| `WM_SYSCHAR`/`WM_SYSKEYDOWN` handling and `skipChar` swallow | covered by the same test |

`test_vt` also gained charset checks (`ESC ( B` consumed, `ESC ( 0` maps
`q` to `─`, `ESC ) 0` leaves G0 alone) and passes.

GUI end-to-end with real `SendInput` (`gui_keys.ps1 -Port 2223`):

```
status after connect: 'Verbunden: tester@127.0.0.1:2223'
status after keys:   'Verbunden: tester@127.0.0.1:2223'
status after htop:   'Verbunden: tester@127.0.0.1:2223'
app alive: True
```

`cat -v` shows `^[`, `^[[Z`, `^[[21~`, `@` and Ctrl+C interrupts it; F10
leaves `htop` and the following `echo nach-htop` runs at the prompt.
Screenshots: `msssh-keys-catv.png`, `msssh-keys-htop.png`,
`msssh-keys-after-htop.png`.

### Tab context menu

Native `TrackPopupMenu`; the chrome records the right-clicked tab and the shell
opens the menu (`Selbe Verbindung im neuen Tab`, `Verbindung trennen`,
`Tab schließen`). Duplicate re-uses the stored profile and therefore the same
host-key and credential path.

`gui_tabmenu.ps1 -Port 2223` and `gui_tabclose_closed.ps1 -Port 2223`
(real clicks and keystrokes):

```
terminals after connect: 1
saw menu: True
terminals after duplicate: 2
duplicated: True
saw menu (close): True
confirm dialog: True
terminals after close: 1
status after close: 'Tab geschlossen: WSL'
app alive: True

probe menu while connected: True
disconnected: True
saw menu (closed tab): True
dialog shown when already disconnected: False
terminals after close: 0
closed without confirmation: True
status after close: 'Tab geschlossen: WSL (getrennt)'
```

Screenshots: `msssh-tabmenu.png` (open tab), `msssh-tabmenu-duplicated.png`
(two `WSL` tabs, the new one active), `msssh-tabclose-confirm.png`
(confirmation for a live session), `msssh-tabmenu-closed.png` (one tab left),
`msssh-tabclose-disconnected.png` (profile page after the last tab closed).

Full suites after the change: `test_vt`, `test_keymap`, `test_sessionlog`,
`test_session_thread` (300000-byte burst), `test_ssh` (password/exec/key) -
all checks passed.

## 2026-12-19 - dark unlock window, tab lamps, clipboard in the console

Machine: Windows 11 x64. Compiler 1.3.36, MiniGui 0.4.0. Real server: OpenSSH
9.6 in WSL (`sshd -p 2223`, user `tester`/`testpass`).

### Master password window in the shell design

`src/ui/unlock.ml` replaces the stock MiniGui dialog: an own window class
(`MiniSecureUnlock`) paints frame, title, hint and error line in the dark
palette, hosts masked native `EDIT` fields (dark through `WM_CTLCOLOREDIT`) and
reuses `ui.button`. Enter confirms, Esc closes the application, Tab moves
between the two fields when a new vault is created. `run()` now builds and
paints the shell first (`chrome`, profile page, status `Hauptpasswort
eingeben …`) and only then shows the modal window, so the application is
visible behind it instead of a bare light dialog on an empty frame.

`gui_unlock_clip.ps1` (fresh `APPDATA`, real keystrokes against WSL OpenSSH):

```
dark unlock appeared: True
unlock phase 0 with 1 field(s)
unlock phase 1 with 2 field(s)
vault created, unlock closed: True
status after unlock: 'Noch keine Profile. "Neues Profil" anlegen.'
password prompt: True
connected: True
```

`gui_persist.ps1` (create, close with `WM_CLOSE`, start again):

```
size while running: 53248
exited cleanly: True
size after close: 53248
second start shows unlock: True
unlocked on second start: True
```

`gui_unlock_existing.ps1` (existing vault, wrong password first):

```
unlock appeared on existing vault: True
unlock stayed open after a wrong password: True
unlocked with the right password: True
```

The error line reads `Entsperren fehlgeschlagen: vault: wrong master password`
in the same dark window. Screenshots: `msssh-unlock-dark.png`,
`msssh-unlock-shell-behind.png`, `msssh-unlock-wrong-password.png`,
`msssh-profile-after-unlock.png`.

### Clipboard in the console (PuTTY semantics)

`src/ui/terminal.ml` tracks a selection in absolute line coordinates
(scrollback + screen), paints it in `#264F78` and copies it to the clipboard
(CF_UNICODETEXT) when the drag ends; trailing blanks are trimmed and lines are
joined with CRLF. Right click pastes the clipboard into the session and
normalises line breaks to CR.

```
clipboard after drag holds the selection: True
clipboard text: 'tester@NilsPC1:~$ echo SELECTME-42 | SELECTME-42 | tester@NilsPC1:~$'
server saw paste: 'PASTED-99'      # clipboard was 'echo PASTED-99 > /tmp/msssh_paste_marker'
app alive: True
```

Screenshots: `msssh-console-selection.png` (marked rows highlighted),
`msssh-console-paste.png` (pasted command at the prompt).

### Tab lamps, reconnect and repaint

`chrome.setTabs` now receives one lamp state per tab: green for a live session,
red for a closed one. The tab menu gained `Verbindung neu aufbauen`, which drops
the old tab and reconnects the stored profile in place. Terminal and chrome
paint into an off-screen bitmap and blit once, which removes the clear-then-draw
flash on every keystroke and output chunk.

```
disconnected: True                       # lamp red, status 'Sitzung getrennt'
saw menu: True
reconnected: True
terminals after reconnect: 1
status after reconnect: 'Verbunden: tester@127.0.0.1:2223 - seit 11.20.00 (0 h 00 min 00 sec)'
```

Screenshots: `msssh-tab-lamp-green.png`, `msssh-tab-lamp-red.png`,
`msssh-tab-reconnected.png`.

Full suites after these changes: `test_vt`, `test_keymap`, `test_sessionlog`,
`test_session_thread` (300000-byte burst), `test_ssh` (password/exec/key) - all
checks passed.

## 2026-12-19 - Server overview table, console scrollbar, packed image

The profile list is no longer a native list box. `src/ui/table.ml` paints a dark
table with a header and the columns Name (with an OS badge), `Benutzer@Adresse`,
`Zuletzt verbunden`, `System` and `Fingerprint`. Selection, hover, keyboard
(Home/End/PgUp/PgDn/arrows), wheel, a scrollbar that only appears when rows
overflow, and double-click/Enter activation are handled by the control; the
main loop polls `takeActivated` and connects the stored profile.

A connection now records what it learned: `profiles.last_connected_at`,
`os_id`, `os_name` and `host_fingerprint`. `src/app/probe.ml` identifies the
server from the SSH banner and, once authenticated, from
`cat /etc/os-release || uname -sr` on a short exec channel. Existing vaults are
migrated with idempotent `alter table ... add column` statements; the values are
read back with Python's `sqlite3` after the session.

The console draws a scrollbar at the right edge only while the tab has
scrollback. Thumb, track paging and wheel all move `scrollOffset`; the geometry
is the pure `scrollbarGeometry` helper.

Build (packed; `build\msssh.exe` is the shipped image, `build\msssh-debug.exe`
the unpacked one):

```
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
OK: packed ...\build\msssh.exe (16462848 -> 3861552 bytes)
```

Headless tests:

```
test_scrollbar  9 checks passed
test_probe     20 checks passed      # banner, os-release, ID_LIKE, uname, families
test_storage   24 checks passed      # 15-column profile select, keys survive lock/unlock
```

End-to-end against WSL `sshd` on port 2223 with the packed image:

```
unlock window: 17568902
vault created: True
table: 29494724
empty table thumb pixels: 0
profile dialog after save: 0
table thumb pixels before connect: 0
host key box: 6100954
terminal after double-click: 6166490     # connected without the Verbinden button
term thumb pixels (bottom): 330
term thumb pixels (scrolled): 330
table thumb pixels after connect: 0     # one row, nothing to scroll
```

Second run against an existing vault with a longer wait, to prove the scrollbar
appears late and only with scrollback:

```
thumb pixels: before=0 after=330 scrolled=330
```

Stored row after the session:

```
('WSL Ubuntu', 1797682360467, 'ubuntu', 'Ubuntu 24.04.4 LTS', 'SHA256:X3YFycnNVUq16z1Gtqtixxh+mAnqcwcP6H2U5GCZjYE')
```

`msssh-table-connected.png` shows `19.12.2026 13:12`, the Ubuntu badge and
`Ubuntu 24.04.4`; `msssh-console-no-scrollbar.png` shows a prompt without a
scrollbar, `msssh-console-scrollbar.png`/`-up.png` the thumb before and after
one wheel notch following `seq 1 300`.

## 2026-12-19 - MCP bridge and tool layer (M6)

The MCP client starts `build\msssh-mcp.exe`, which speaks newline-delimited
JSON-RPC 2.0 on stdio and forwards `tools/call` to the running GUI over
`\\.\pipe\MiniSecureSSHClient.mcp`. The GUI pipe thread only queues requests;
the UI pump executes one call per pass, so the action appears in the tab and in
the session log. The bridge holds no vault state.

Build:

```
<compiler>\build\mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe -I src -I <compiler>
OK: wrote ...\build\msssh-mcp.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)

<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
OK: packed ...\build\msssh.exe (18194432 -> 4256816 bytes)
```

Headless protocol/catalogue test:

```
<compiler>\build\mlc_win64.exe tests\test_mcp.ml build\test_mcp.exe -I src -I <compiler>
build\test_mcp.exe
mcp: all checks passed
```

35 checks cover request parsing (numeric/string ids, notifications, malformed
JSON, missing method, missing tool name), the nine-tool catalogue, closed input
schemas, JSON round trip, success/error envelopes, `initialize` content and the
argument helpers. The test also fails if a tool name contains
`password`/`passphrase`/`secret`/`private`/`credential`/`master`.

End-to-end with a scripted stdio client while the GUI was unlocked and connected
to the WSL peer on port 2223:

```
init: {"jsonrpc":"2.0","id":1,"result":{...,"serverInfo":{"name":"MiniSecureSSHClient","version":"0.7.0"}}}
tools: profiles.list,profile.get,session.list,session.open,session.close,console.read,console.write,keys.list,key.public.get
profiles: 1=WSL Ubuntu@127.0.0.1:2223

# allow-read (default)
profiles.list dialogs: 0
open dialogs: 1
open: {"session_id":1,"profile_id":1,"title":"WSL Ubuntu","connected":true}
write dialogs: 1
read text: "Last login: ...\ntester@NilsPC1:~$ echo MCP-OK\nMCP-OK\ntester@NilsPC1:~$"
denied close: isError=true, text "The user denied session.close."
sessions at end: session 1 still connected
keys.private.get: isError=true, text "Unknown tool: keys.private.get."

# ask-always (one click on KI)
profiles.list dialogs: 1
open dialogs: 1
sessions dialogs: 1
write dialogs: 1
read dialogs: 1
keys dialogs: 1

# allow-all (second click, warning dialog confirmed)
open dialogs: 0
write dialogs: 0
allow-all close dialogs: 0
sessions at end: []
```

Screenshots: `msssh-mcp-allow-all.png` shows the `KI: Fragen` toolbar button and
the status line `KI-Modus: Jede Aktion fragen.`; `msssh-mcp-session.png` shows
the tab with the `echo MCP-OK` output produced through `console.write`.

## 2026-12-19 - sudo delegation (M7)

Design: there is no `sudo.run` tool. The AI types `sudo …` through
`console.write`, so approval, prompt detection and the secret stay inside the GUI
process. A per-profile mode decides what happens at the prompt:

- `manual` (default): the client never types a password; a person can still type
  it in the terminal.
- `assist`: after an approval dialog the client types the vaulted login password.
- `nopasswd`: the server has a sudoers rule; nothing is injected.

`assist` is guarded by four independent rules (see `docs/SPEC.md` 5.4): the
expectation for an injection is armed only by a `sudo` segment the client itself
typed and expires after 15 s, the prompt must sit on the cursor row, approval is
per invocation or per stored window (0/300/900/3600 s, countdown in the status
line), and an optional per-profile allowlist limits which sudo commands the AI
may start. Log redaction of typed input follows the same armed prompt, but has
no 15 s limit: it stays active while the prompt is on the cursor row, so a person
may take longer than the injection deadline to type the password.

### Build

```
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
OK: wrote build\msssh.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)

<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh-debug.exe -I src -I <minigui> -I <compiler> --subsystem windows
OK: wrote build\msssh-debug.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)
```

`build\msssh.exe` 4 348 976 bytes, `build\msssh-debug.exe` 18 585 600 bytes
(211 canonical objects; the packed image was 18 585 600 -> 4 348 976).

### Unit tests

```
<compiler>\build\mlc_win64.exe tests\test_sudo.ml build\test_sudo.exe -I src -I <compiler>
build\test_sudo.exe
sudo: all checks passed
```

56 checks in `tests\test_sudo.ml` cover the pure policy module
`src\app\sudopolicy.ml`: mode and window index mapping, unknown values falling
back to `manual`, sudo target extraction (options, `--`, a quoted `-p` prompt
argument, environment and command prefixes, `-n`, `;`/`&&`/`|` chains), prompt
recognition (English `[sudo] password for tester:`, German `Passwort:`, plain
`Password:`, but not a shell prompt, a sudo error or a new-password prompt),
allowlist matching (empty/`*`, trimmed entries, full paths, prefix is not a
match, `shell` covers `sudo -i`), password masking, countdown clamping and the
`passwordPromptPending` redaction decision.

```
build\test_storage.exe <temp db>
storage: all checks passed
```

34 checks (10 of them sudo-related): a new profile defaults to `manual`, empty
allowlist and window 0; mode, allowlist and window round-trip through the
vault; `setSudoPolicy` updates and resets them.

```
build\test_mcp.exe
mcp: all checks passed
```

35 checks; the catalogue is still the nine tools and none of them is named like
a secret getter (`sudo.run` remains absent).

### End-to-end against OpenSSH

Peer: WSL `OpenSSH_9.6p1` on `127.0.0.1:2223`, user `tester` (password
`testpass`), trusted Ed25519 host key. The harness
(`%TEMP%\opencode\gui_mcp.ps1`) starts the packed `build\msssh.exe`, unlocks the
test vault, sets the profile's sudo policy through the profile dialog, drives the
MCP bridge and confirms or denies the native dialogs.

Manual mode, password typed into the terminal (redaction proof):

```
manual typed root: True dialogs total: 0
```

`logdump` of that session (`1-1797689589113.mslog`):

```
1797689594241 input sudo -k; sudo id
1797689594641 output sudo -k; sudo id
[?2004l[sudo] password for tester:
1797689596274 input [Eingabe verborgen]
1797689596676 output
uid=0(root) gid=0(root) groups=0(root)
```

The typed secret is not in the log; only the masked placeholder is. The
`console.read` result of the same session contained no `testpass` either.

Assist mode, ask every time:

```
sudo assist root: True dialogs total: 1
```

Session log:

```
event sudo assist (jedes Mal fragen, Liste: )
input ai: sudo -k; sudo id
event sudo: Passwort eingefügt (id)
```

One approval dialog, one injection, `id` reported `uid=0`; the console text
returned by `console.read` did not contain the password.

Assist mode with a 5-minute window (two commands back to back):

```
window first root: True dialogs: 1
window second root: True sudo dialogs total: 1 (delta  + 1 + )
```

The second `sudo -k; sudo id` produced root without another dialog. Log:
`event sudo assist (5 Minuten, Liste: )`, then two
`event sudo: Passwort eingefügt (id)` entries 3.9 s apart. The status line showed
the countdown `- sudo 4:52` (screenshot below).

Allowlist deny (`free -h`, AI runs `sudo -k; sudo id`):

```
deny write dialogs: 1 sudo=0
deny read (sudo dialogs): 0
```

The `console.write` itself was confirmed, but no sudo dialog appeared and no
password was injected; the log records
`event sudo: KI-Befehl nicht freigegeben: id`, and the console stayed at
`[sudo] password for tester:`.

Nopasswd mode (temporary `/etc/sudoers.d/90-tester-nopasswd` with
`tester ALL=(ALL) NOPASSWD: ALL`, removed afterwards):

```
rule-ok
nopasswd read 0 (dialogs=0 sudo=0):
...
tester@NilsPC1:~$ sudo -n id
uid=0(root) gid=0(root) groups=0(root)
tester@NilsPC1:~$
nopasswd root: True dialogs total: 0
```

### Transport fix found by this milestone

The first assist runs ended right after the prompt with
`event error:AES-256-GCM authentication failed`. Cause: `src\ssh\session.ml`
treated `SSH_MSG_IGNORE` (2) as a session close, and OpenSSH sends IGNORE chaff
for every keystroke while a password is being typed. Types 2, 3 and 4 are now
skipped (RFC 4253 11.2-11.4), 1 is a close and 20 an error; `_openChannel` uses
the same dispatch. After the fix, four unpacked and four packed runs in a row
reported `sudo assist root: True dialogs total: 1`.

### Peer control

To prove the server really consumed the injected secret, the same exchange was
replayed outside the client. `plink` (`C:\Program Files\PuTTY\plink.exe`) with
`sudo -k; sudo id` followed by `testpass` on stdin printed:

```
echo FIN
uid=0(root) gid=0(root) groups=0(root)
```

An `strace -f` attach to the sshd session (`%TEMP%\opencode\strace-attach.sh`)
showed the password write and the root result in the same session:

```
write(9, "testpass\r", 9) = 9
read(12, "uid=0(root) gid=0(root) groups=0(root)\r\n", 16384) = 40
```

### Screenshots

`C:\Users\nilsk\Dropbox\ide3-bilder\`:

- `msssh-sudo-assist.png` - root output in the tab after one approval
- `msssh-sudo-window.png` - status line with the `- sudo 4:52` countdown
- `msssh-sudo-dialog.png` - the `sudo-Delegation` approval dialog
- `msssh-sudo-profile.png` - profile dialog with sudo mode, window and allowlist

## 2026-12-19 - login banner/MOTD repaired, profile and key dialogs in the shell design

### Why the MOTD disappeared

After a successful authentication the client opened an extra exec channel to run
`cat /etc/os-release` for the system badge. OpenSSH starts the PAM session - and
prints the login banner/MOTD - for the first channel that requests a shell or a
PTY. The probe channel took that slot, so the user's terminal opened after the
MOTD had already been consumed and showed only a prompt.

The probe channel is gone. `src/app/probe.ml` now parses only data the session
already carries: `fromBanner(serverVersion)` for the first guess and
`fromLoginText(text)` for the first server text after login. `fromLoginText`
accepts a `Welcome to <name>` line only when the name contains a version digit,
so a truncated line cannot overwrite a better cached name. `src/ui/app.ml`
refines the badge from the terminal text within 8 s and keeps the banner value
otherwise.

### Build

```
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
OK: wrote build\msssh.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)

<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh-debug.exe -I src -I <minigui> -I <compiler> --subsystem windows
OK: wrote build\msssh-debug.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)

<compiler>\build\mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe -I src -I <compiler>
OK: wrote build\msssh-mcp.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)
```

217 canonical objects; `build\msssh-debug.exe` is the unpacked image used for
the GUI runs below.

### Unit tests

```
<compiler>\build\mlc_win64.exe tests\test_probe.ml build\test_probe.exe -I src -I <compiler>
build\test_probe.exe
probe: all checks passed

<compiler>\build\mlc_win64.exe tests\test_mcp.ml build\test_mcp.exe -I src -I <compiler>
build\test_mcp.exe
mcp: all checks passed

<compiler>\build\mlc_win64.exe tests\test_storage.ml build\test_storage.exe -I src -I <compiler>
build\test_storage.exe <temp>\storage_check.db
storage: all checks passed

<compiler>\build\mlc_win64.exe tests\test_sudo.ml build\test_sudo.exe -I src -I <compiler>
build\test_sudo.exe
sudo: all checks passed
```

### Login banner end-to-end (WSL Ubuntu 24.04.4, OpenSSH 9.6p1 on 127.0.0.1:2223)

A full MCP session with `session.open`, `console.read` and `console.write`
(`%TEMP%\opencode\gui_mcp.ps1`, vault copy in `%TEMP%\opencode\appdata_table`)
now shows the complete MOTD in the tab before the prompt:

```
Welcome to Ubuntu 24.04.4 LTS (GNU/Linux 6.18.33.1-microsoft-standard-WSL2 x86_64)
...
System information as of Sat Dec 19 ...
Last login: ...
tester@NilsPC1:~$ echo MCP-OK
MCP-OK
tester@NilsPC1:~$
```

The overview row keeps `os=ubuntu name=Ubuntu 24.04.4 LTS` while the profile is
disconnected, i.e. the value survives without a connected session. Screenshot:
`C:\Users\nilsk\Dropbox\ide3-bilder\msssh-mcp-session.png`.

### Dark dialogs

`src/ui/form.ml` is the shared modal form: borderless owned popup, painted panel,
title/subtitle/headline/note/error labels, native `EDIT` (single-line, password,
read-only multiline) and `COMBOBOX` fields recoloured via `WM_CTLCOLOR*`, an
owner-drawn combo list and closed field, a `WM_NCPAINT`/`WM_PAINT` overlay that
replaces the light system arrow and border with the palette (`#0f1217` field,
`#333a46` border, `#98a1b0` chevron), and `ui.button` buttons. `form.ask`
recolours and synchronously repaints the whole window tree before entering its
pump loop (`RedrawWindow` with `RDW_ALLCHILDREN | RDW_UPDATENOW`), so the first
frame is complete.

Rewired to it: profile create/edit (inline validation instead of closing the
dialog), profile delete confirmation, SSH key manager (list, generate name,
public-key view, delete confirmation), and the generic alert used on those
paths. `Copy` into the public-key view uses the read-only multiline field.

GUI run (`%TEMP%\opencode\darkform_check.ps1`, same vault copy, restored after
the run) opened and drove every window; `PrintWindow` renders are in
`C:\Users\nilsk\Dropbox\ide3-bilder\`:

- `msssh-dark-profile.png` - profile form, both combos filled, buttons painted
- `msssh-dark-profile-dropdown.png` - owner-drawn sudo list (`#0f1217`, blue selection)
- `msssh-dark-profile-edit.png` - edit form with prefilled values
- `msssh-dark-profile-error.png` - inline error `Bitte einen Namen angeben.`
- `msssh-dark-key-name.png` - dark name prompt for a new key
- `msssh-dark-keys-generated.png` - key list after generate
- `msssh-dark-key-public.png` - public-key view (selectable, read-only)
- `msssh-dark-key-confirm.png` - dark delete confirmation
- `msssh-dark-main.png` - main window after the run, status `Profil gelöscht.`

### Profile table column layout

The old layout used fixed pixel guesses (`last = 150`, `os = 165`,
`fingerprint = 235`, capped at a third of the window), so the fingerprint column
was narrower than a `SHA256:` value and the text was hard-clipped at the right
edge. `src/ui/table.ml` now measures instead of guessing:

- `_textWidth` wraps `GetTextExtentPoint32W` with the header or row font.
- `_fitColumns` starts from the widest of header and every value per column, adds
  two pixels of slack and gives spare width to name and address (55/45). A full
  fingerprint (50 characters, about 420 px with the row font) therefore gets its
  real width at the default 1200 px window.
- On a narrower window the shrink order is System (floor 62 px, the badge already
  shows the distro) -> `Zuletzt verbunden` (floor 125 px, keeps the header) -> name
  (150) -> address (130) -> fingerprint (240). Values ellipsize, the headers stay
  readable.
- The scrollbar width is subtracted from the usable width while rows overflow, so
  the last column is never drawn underneath it.
- The duplicated OS badge in the System column is gone; that column now carries
  only the readable release (`Ubuntu 24.04.4`).

Build (same commands as above) and tests (`test_probe`, `test_mcp`,
`test_storage`, `test_sudo`, `test_scrollbar`) all pass unchanged.

GUI run (`%TEMP%\opencode\table_shot.ps1`, vault copy restored after the run)
captured the table at three widths; the two probes added by the script exercise
long name/address values:

- `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-table.png` - 1200 px: fingerprint
  `SHA256:X3YFycnNVUq16z1Gtqtixxh+mAnqcwcP6H2U5GCZjYE` complete, no ellipsis
- `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-table-1000.png` - 1000 px: headers
  intact, timestamp complete, System/name/address ellipsized, fingerprint complete
- `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-table-1500.png` - 1500 px: spare width
  goes to name and address
- `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-table-fp-zoom.png` - 4x crop of the
  fingerprint, character by character identical to the value `profiles.list`
  returns (50 characters, checked with `%TEMP%\opencode\table_fp.ps1`)

### Dark AI approval dialog

The last light window in the flow was the MiniGui `KI-Aktion` message box. It is
replaced by `form.confirmDetail` (new in `src/ui/form.ml`): message label plus a
read-only multiline field for the exact text that will be typed, `Erlauben` and
`Abbrechen` as painted buttons. Two fixes came with it:

- `_aiConfirm` passed `_app` (the MiniGui application object) as the dialog
  owner. `CreateWindowExW` then failed with `ERROR_ACCESS_DENIED`; the owner must
  be `_win.handle`. The error message now carries the Win32 code.
- A native multiline `EDIT` breaks lines only on CRLF, so `In Sitzung ... tippen:`
  and the command collapsed into one line. `edit` normalises `\n` to `\r\n` for
  read-only text areas, and `ask` no longer puts the keyboard caret into a
  read-only viewer (first editable field wins, else the form itself so Enter
  still confirms).

Both dialogs were driven end to end with `%TEMP%\opencode\gui_mcp.ps1` (approval
by clicking the painted `Erlauben` button, denial by `Abbrechen`), then the
session opened, `console.write` typed `echo MCP-OK` and `console.read` returned
the MOTD plus `MCP-OK`. Screenshots:

- `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-dark-ai-approval.png` - `session.open`
  request, detail `Verbindung zu „WSL Ubuntu“ (tester@127.0.0.1:2223) öffnen?`
- `C:\Users\nilsk\Dropbox\ide3-bilder\msssh-dark-ai-command.png` - `console.write`
  request with the command `echo MCP-OK` on its own line

The profile and key dialogs were re-run afterwards (`darkform_check.ps1`) to
confirm the focus and CRLF changes did not affect them; `msssh-dark-*.png` were
refreshed and the run restored the vault.

## 2026-12-19 - SSH key login from a profile (M4)

### Behaviour

A profile stores `auth_method` (`password`/`publickey`) and a nullable `key_id`.
The profile dialog offers "Anmeldung" and "SSH-Schlüssel für die Anmeldung" side
by side, keeps the password as an optional encrypted fallback and rejects a key
profile without a key (error 4805). `auth.login` is key-only - it has no
password parameter and uses one `ssh-userauth` service for the assigned key. If
the key is rejected and the server still lists `password`, the GUI asks in a
"Passwort statt Schlüssel" dialog and only then calls `auth.passwordOn` on the
same service (no second `SSH_MSG_SERVICE_REQUEST`). A rejected key can therefore
never fall through to a stored password silently. The private scalar is decrypted
only for signing and wiped with `secureZero`. The key manager refuses to delete
a key that a profile references.

### Build

```
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
OK: packed build\msssh.exe (19455488 -> 4529200 bytes)

<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh-debug.exe -I src -I <minigui> -I <compiler> --subsystem windows
OK: wrote build\msssh-debug.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)

<compiler>\build\mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe -I src -I <compiler>
OK: wrote build\msssh-mcp.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)
```

### Unit tests

```
build\test_storage.exe <fresh temp>\storage_check.db
storage: all checks passed
build\test_mcp.exe
mcp: all checks passed
build\test_probe.exe
probe: all checks passed
build\test_sudo.exe
sudo: all checks passed
build\test_scrollbar.exe
exit 0 ([OK] line per check, no summary line)
```

The storage test now also checks `clientkey.publicPoint`, the `setAuth` roundtrip
(`publickey`/`password`, key id set and cleared) and `keystore.inUse` before and
after the binding.

```
build\test_ssh.exe 127.0.0.1 2242 password tester testpass
ssh password: all checks passed
build\test_ssh.exe 127.0.0.1 2242 exec tester testpass "uname -a"
ssh exec: all checks passed
build\test_ssh.exe 127.0.0.1 2242 key tester
ssh publickey: all checks passed
build\test_ssh.exe 127.0.0.1 2242 login tester testpass
ssh key login: all checks passed
build\test_ssh.exe 127.0.0.1 2243 fallback tester testpass
ssh password fallback: all checks passed
```

Peer: `tests\interop\paramiko_server.py --port 2242 --password testpass` and, for
the fallback run, `--port 2243 --password testpass --authorized-fingerprint
00000000000000000000000000000000`, which rejects every key while still offering
`password`. The `fallback` mode asserts the rejection, that the server still
offers `password`, and that `auth.passwordOn` succeeds on the same service - it
has no password argument to pass to `auth.login`.

### GUI end-to-end against the WSL sshd (packed image)

`%TEMP%\opencode\keyauth_e2e.ps1` drives the packed `build\msssh.exe` on a fresh
copy of the table test vault (`appdata_table` -> `appdata_keyauth`), generates
`aaa-e2e-key`, reads its public line from the key viewer, installs it into
`/home/tester/.ssh/authorized_keys` (mode 600) and creates `Fallback Test` with a
second, unknown key (`zzz-e2e-bad-key`). Both profiles were saved with
`auth_method=publickey`; the values were re-read from SQLite after saving:

```
key 2 aaa-e2e-key
key 1 probe-key
key 3 zzz-e2e-bad-key
profile 2 Fallback Test auth=publickey key=3
profile 1 WSL Ubuntu auth=publickey key=2
installed key fingerprint: 256 SHA256:4RrCxXXyj0Oooe9JKF6gihz5LTISoLAhmMJ9/BYakuc no comment (ECDSA)
```

The WSL `sshd` (`-p 2223 -o LogLevel=DEBUG3 -E /tmp/sshd-debug.log`) recorded:

```
Postponed publickey for tester from 127.0.0.1 port 41528 ssh2 [preauth]
Accepted publickey for tester from 127.0.0.1 port 41528 ssh2: ECDSA SHA256:4RrCxXXyj0Oooe9JKF6gihz5LTISoLAhmMJ9/BYakuc
```

The fallback profile (unknown key) produced a visible `Passwort statt Schlüssel`
prompt; after entering the test password:

```
Failed publickey for tester from 127.0.0.1 port 40776 ssh2: ECDSA SHA256:1oTJK1GY9Yovk+EHiMXWOxEAgG8a4m98TKNVB/0Mogk
Accepted password for tester from 127.0.0.1 port 40776 ssh2
```

This run used the final key-only `auth.login`, so the password acceptance above
can only have come from the visible fallback prompt. The accepted publickey
fingerprint is exactly the installed key. An earlier pass
looked connected but had stayed on `auth=password` because the owner-drawn combo
ignores `CB_GETITEMTEXT` and the change had not been applied; the SQLite read
exposed it. The final script asserts the persisted `auth_method`/`key_id` before
connecting, which is why the runs above are unambiguous. (Owner-drawn combos do
not expose item text; the script selects by the creation order documented in
`_showProfileDialog`.)

Screenshots (`C:\Users\nilsk\Dropbox\ide3-bilder`):

- `msssh-keyauth-profile.png` - reopened profile dialog showing `SSH-Schlüssel`
  and `aaa-e2e-key (ecdsa-sha2-nistp256)`
- `msssh-keyauth-public.png` - public key viewer with the installed line
- `msssh-keyauth-connected.png` - session tab open, status
  `Verbunden: tester@127.0.0.1:2223`
- `msssh-keyauth-fallback.png` - `Passwort statt Schlüssel` prompt after the
  server rejected the key (text now fits; the prompt uses `DT_END_ELLIPSIS`)
- `msssh-keyauth-fallback-connected.png` - second session after the fallback

Cleanup: the script restores the previous `authorized_keys` (the file did not
exist before the run, so it is removed again); the WSL test `sshd` and its
`/tmp/sshd-debug.log` stay local to the test machine. The temporary
`99-e2e-verbose.conf` was deleted again.

## 2026-12-20 - settings page and master-password change (M9)

### What changed

- `vault` gained a plain `settings` table (created by `_ensureSchema` on create
  and on open), `getSetting`/`setSetting`, `verifyPassword`,
  `planPasswordChange` and the rekey transaction (`rekeyStart`,
  `rekeyProfileSecrets`, `rekeyMeta`, `rekeyCommit`, `rekeyAbort`).
- `keystore.rekey` and `sessionlog.rekey` rewrite private key blobs and encrypted
  logs under the new master key; log frames and nonces are new, the plaintext
  entry count is unchanged.
- `terminal.setFont` recreates the font and reflows the grid.
- The GUI has an `Einstellungen` toolbar button and dialog (font face/size,
  connect timeout, host-key removal, master-password change), all in the dark
  `ui.form` design.

### Build

```
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
OK: wrote build\msssh.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)
OK: packed build\msssh.exe (20057088 -> 4682800 bytes)

<compiler>\build\mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe -I src -I <compiler>
OK: wrote build\msssh-mcp.exe (native x64 PE, MiniLang self-hosted compiler 1.3.36)
```

The unpacked `build\msssh-debug.exe` was built from the same sources and drove the
GUI run below.

### Unit tests

```
build\test_storage.exe <fresh temp>\storage_check.db
storage: all checks passed            (70 [OK] lines)
build\test_mcp.exe
mcp: all checks passed                (35 [OK] lines)
build\test_probe.exe
probe: all checks passed              (27 [OK] lines)
build\test_sudo.exe
sudo: all checks passed               (56 [OK] lines)
build\test_scrollbar.exe
exit 0                                (9 [OK] lines)
build\test_sessionlog.exe <temp>\sessionlog.db
sessionlog: all checks passed
build\test_vault.exe <temp>\vault_check.db
vault: all checks passed
```

`test_storage` now also covers the settings and rekey path. New checks include
`missing setting returns the default`, `setting roundtrips`, `wrong current
password is rejected`, `short new password is rejected`, `log rekey staged`,
`profile secret readable after rekey`, `private key readable after rekey`,
`log readable after rekey`, `old master password no longer opens the vault`,
`new master password opens the vault`, `profile secret survives the password
change`, `private key survives the password change`, `settings survive the
password change` and `log survives the password change`.

The SSH suite ran against `tests\interop\paramiko_server.py` on ports 2242/2243
(the second peer rejects every key with `--authorized-fingerprint
00000000000000000000000000000000`):

```
build\test_ssh.exe 127.0.0.1 2242 password tester testpass   ssh password: all checks passed
build\test_ssh.exe 127.0.0.1 2242 exec tester testpass "uname -a"
                                                             ssh exec: all checks passed
build\test_ssh.exe 127.0.0.1 2242 key tester                 ssh publickey: all checks passed
build\test_ssh.exe 127.0.0.1 2242 login tester testpass      ssh key login: all checks passed
build\test_ssh.exe 127.0.0.1 2243 fallback tester testpass   ssh password fallback: all checks passed
```

### GUI end-to-end (automated)

`%TEMP%\opencode\settings_e2e.ps1` drives `build\msssh-debug.exe` with a separate
`APPDATA` (`%TEMP%\opencode\appdata_settings`). `%TEMP%\opencode\seed_settings.exe`
creates the vault with `e2e-master-pass-1` and one profile (`WSL Ubuntu`,
`tester@127.0.0.1:2223`) whose password is vaulted. The script selects rows and
buttons by window class/text and reads owner-drawn combos through `CB_GETCURSEL`
(the documented creation order is face, size, timeout). Verbatim output:

```
seed: seeded
run 1 status: Verbunden: tester@127.0.0.1:2223 - seit 00.05.12 (0 h 00 min 00 sec)
settings combos: 3
settings selection: face=1 size=7 timeout=3
settings saved and closed: True
stored selection: face=1 size=7 timeout=3
run 1 closed: True
run 2 status: Verbunden: tester@127.0.0.1:2223 - seit 00.05.29 (0 h 00 min 00 sec)
run 2 closed: True
password edits: 3
wrong password kept dialog open: True
password changed, dialog closed: True
run 3 closed: True
old password rejected: True
new password unlocked: True status='Tresor entsperrt. KI-Bridge bereit (Nur Lesen).'
settings combos after restart: 3
settings after restart: face=1 size=7 timeout=3
run 4 closed: True
logs in appdata:
1-1797721512881.mslog
1-1797721529927.mslog
```

Selected indexes 1/7/3 mean `Courier New`, `20 px`, `30 s`. After the run SQLite
held exactly:

```
[('ui.terminal.font', 'Courier New'), ('ui.terminal.size', '20'), ('ssh.connect.timeout', '30')]
```

The first run saved the settings and a second app start re-read the same indexes,
including a new terminal that inherited the stored font. The third run entered a
wrong current password first: the dialog stayed open and nothing was re-encrypted;
the correct current password then closed the dialog and reported the change. The
fourth start rejected `e2e-master-pass-1`, accepted `e2e-master-pass-2` and still
showed the stored settings.

Independent checks after the change:

```
probe_pw.exe <vault.db> e2e-master-pass-1   rejected: vault: wrong master password
probe_pw.exe <vault.db> e2e-master-pass-2   accepted

verify_logs.exe <vault.db> e2e-master-pass-2 <logs dir>
[OK]   1-1797721512881.mslog: 4 entries
[OK]   1-1797721529927.mslog: 3 entries
logs checked: 2
```

So the two session logs written before the change were rewritten with fresh
nonces and are readable only with the new password; the old password opens neither
the vault nor a log.

### Screenshots

The Windows console session was locked during the run (`LockApp` and `LogonUI`
were active), so the captures contain the lock screen instead of the application.
The user chose to skip the optical check rather than unlock the machine. No image
from this run is used as evidence: the GUI behaviour above rests on window-state
queries (dialog open/closed, control counts, combo indexes), on the SQLite read
and on the log-decryption probe. The optical check is listed under "Not yet
verified".

### Cleanup

The temporary `APPDATA` tree lives under `%TEMP%\opencode\appdata_settings` and is
not part of the repository. The WSL test `sshd` on port 2223 was left running for
the repeat run; it and its `/tmp/sshd-debug.log` stay local to the test machine.
The paramiko peers were stopped after the suite.

## 2026-12-20 - documentation pass, license and MiniDoc

### What changed

- `LICENSE` added (Apache License, Version 2.0, copyright 2026 Nils Kopal).
- All 44 MiniLang files under `src/` (30) and `tests/` (14) carry the short
  Apache-2.0 header block that MiniDoc expects.
- Every public declaration has a summary and `@param` contracts. File-local
  helpers, internal constants and module state are marked `@internal`, so
  MiniDoc reports them separately instead of as undocumented API.
- `minidoc.toml` configures MiniDoc for this repository. The rendered reference
  is committed under `docs/api` (Markdown and HTML) and regenerated whenever the
  source comments change.

### MiniDoc

```
minidoc.exe --config minidoc.toml --check -I <compiler root> -I <MiniGui>
MiniDoc: 66 file(s), 3833 symbol(s), 0 warning(s).
```

Documentation coverage from the generated `Metrics.md`:

| Category | Documented | Total |
| --- | ---: | ---: |
| API declarations | 256 | 256 |
| Constants | 14 | 14 |
| Fields | 358 | 358 |
| Globals | 61 | 61 |
| Parameters | 439 | 439 |
| Overall | 1128 | 1128 (100%) |

### Build and tests after the comment-only change

```
mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <MiniGui> -I <compiler> --subsystem windows --pack
OK: packed ... (20057600 -> 4682288 bytes)
mlc_win64.exe src\app\main.ml build\msssh-debug.exe ...
mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe ...

build\test_storage.exe <fresh temp>\storage.db    storage: all checks passed
build\test_mcp.exe                                mcp: all checks passed
build\test_vault.exe <fresh temp>\vault.db        vault: all checks passed
```

The packed image keeps its previous size (20 057 600 -> 4 682 288 bytes), so the
comments changed no code. The storage and vault tests fail on a second run
against the same file ("vault already exists") by design; each run above used a
fresh directory.

## 2026-12-20 - screenshots for the README

### Method

The console session of the test machine was locked (`LogonUI` was running), so a
plain screen grab would only show the lock screen. The captures are therefore
taken with `PrintWindow(..., PW_RENDERFULLCONTENT)` on window handles that the
harness finds by window class, and every shot is repeated until two consecutive
captures are byte-identical - a half-painted frame cannot reach the documentation
that way. Window class names were verified on the running application
(`MiniSecureUnlock`, `MiniSecureForm`, `MiniSecurePrompt`, `MiniSecureTable`,
`MiniSecureTerminal`, `#32770` for the host-key message box).

```
# the WSL OpenSSH server on 127.0.0.1:2223 used by the M9 run was still running
powershell -ExecutionPolicy Bypass -File tools\capture-screenshots.ps1 -Port 2223
```

The run created a fresh vault (`screenshot-pass-1234`, `%TEMP%\opencode\appdata_shots`,
deleted at the start of every run), two ECDSA P-256 client keys, three demo
profiles and one live session, then wrote seven PNGs to `docs\images`:

| Image | What it shows |
| --- | --- |
| `unlock.png` | Unlock dialog: one master password field, `Entsperren` / `Beenden` |
| `profiles.png` | Profile table with three rows (user@host:port), toolbar, status line |
| `profile.png` | Profile editor: name, host, port, user, auth method, key, password fallback, sudo rule, AI allowlist |
| `keys.png` | Key manager listing `backup@nightly` and `deploy@staging` as `ecdsa-sha2-nistp256`; only the public part is readable |
| `settings.png` | Settings page: font `Consolas`, 16 px, connect timeout 15 s, known host keys list, master-password button |
| `hostkey.png` | Mandatory host-key confirmation for `127.0.0.1:2223` with the `ssh-ed25519` fingerprint before the first connection |
| `terminal.png` | Connected tab `Lokal (WSL)`: `uname -sr` (`6.6.87.2-microsoft-standard-WSL2`), `ls -l / | head -n 20`, marker line; status bar `Verbunden: tester@127.0.0.1:2223` |

All values in the images are placeholders: the local peer on 127.0.0.1, the
TEST-NET-1/2 addresses 192.0.2.10 and 198.51.100.7, user `tester` and the test
passwords from `tools\dev-peer.ps1` and the throwaway vault. The prompt inside
the session was set to `tester@demo-box:~$` before the capture so that the local
PC name does not appear in a published image.

### Result

The application renders as intended: dark shell with tab strip and lamp, dark
dialogs, the profile table with selection, the key manager, the settings page and
an interactive session. This closes the optical check for the settings dialog -
the rendered dialog with its font, timeout, host-key and master-password controls
is now documented by an image. The effect of a font change and the
master-password dialogs still have no optical check (see "Not yet verified").

## 2026-12-20 - terminal word selection and AI typing mode (M10)

### Method

`tools\verify-terminal-features.ps1` drives the real application over the MCP
bridge on a live session; no mouse is available on the locked console, so the
double click is dispatched as the exact message sequence Windows sends
(`WM_LBUTTONDOWN`, `WM_LBUTTONUP`, `WM_LBUTTONDBLCLK`, `WM_LBUTTONUP`) and the
run additionally asserts that the terminal window class carries `CS_DBLCLKS`, so
Windows itself would deliver `WM_LBUTTONDBLCLK` to a real double click.

The script runs the application twice with fresh throwaway vaults
(`%TEMP%\opencode\appdata_verify`, password `validate-pass-1234`) and one profile
`Prüfpeer` -> `127.0.0.1:2223` (`tester`/`testpass`): run A keeps the typing mode
off, run B enables it in the settings dialog. Two instances are needed because
the toolbar with `Einstellungen` and the `KI:` button lives on the profile page,
which is hidden while a session tab is active.

```
# the WSL OpenSSH peer on 127.0.0.1:2223 from the M9 run
Get-Process msssh* -ErrorAction SilentlyContinue | Stop-Process -Force
mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
powershell -NoProfile -ExecutionPolicy Bypass -File tools\verify-terminal-features.ps1 -Port 2223
```

### Result

Every check passed (`all checks passed`, exit code 0):

| Check | Observed |
| --- | --- |
| terminal class carries `CS_DBLCLKS` | `GCL_STYLE=0x8` |
| measured grid | 128x29 cells as the harness computed it at the time (it divided by the full client width, which the wrap fix below corrected), 9x21 px at 16 px Consolas |
| double click on the line `echo alpha.beta-gamma42` | word `alpha` found in row 1 |
| character classes along that line | clipboard sequence `'alpha' '.' 'beta' '-' 'gamma42'` |
| double click on blank cells right of the text | clipboard keeps `'gamma42'` |
| `console.write` with the typing mode off | 8 / 17 / 17 ms for 18 characters (one write) |
| `Tippmodus` persisted in the vault | combo items `Aus`/`An`, after save and reopen index 1, status `Einstellungen gespeichert.` |
| screen while typing 29 characters | lit pixels 242 (before) -> 296 (250 ms) -> 375 (650 ms) -> 841 (finished) |
| `console.write` with the typing mode on | 1502 ms for 26 characters, `sent_bytes` 26 |
| typing mode versus one write | 1502 ms versus 8 ms |

The screen samples come from `PrintWindow(..., PW_RENDERFULLCONTENT)` captures
during the write, so the console demonstrably grows while the AI input arrives;
the duration is measured in a second pass without captures.

Two defects were found by the harness and fixed: `_onSettingsAction` assigned
`_typingMode` without declaring it `global`, so the runtime flag never changed
although the vault setting was saved, and the settings dialog needed a taller
panel (600x752) for the new row.

The same build re-ran the other suites: `build\test_mcp.exe` (all checks passed),
`build\crypto.exe` (`crypto_modern: all checks passed`), MiniDoc (66 files, 3848
symbols, 0 warnings) and `tools\capture-screenshots.ps1 -Port 2223 -Settle 1200`,
which regenerated `docs\images\settings.png` (now with the `Tippmodus` row,
`Aus`) and `docs\images\terminal.png`; the other five images came out unchanged.

## 2026-12-20 - console grid no longer runs under the scrollbar (long-line wrap)

### Symptom and cause

Long command lines and wrapped output looked truncated at the right edge: the
scrollbar is painted as an overlay over the rightmost 10 px of the terminal
window, while `_layout` laid the grid out over the full client width. With the
default 16 px Consolas (9 px cells) and a 1148 px client width the grid got 128
columns and the bar covered exactly the 128th one, so the last glyph of a full
line sat under the thumb and a line that should wrap to the next row appeared to
break in the wrong place.

`src/ui/terminal.ml` now lays the grid out inside the reserved strip:
`cols = (client width - SCROLLBAR_W) div cell width`, `rows = client height div
cell height`. The strip is reserved unconditionally, so the column count does
not change when the first scrollback line appears and the bar becomes visible;
the existing window-change path then reports the same pair to the PTY.

### Method

`tools\verify-terminal-features.ps1` gained two checks in run A. The first types
`stty size` and compares the answer (read back through `console.read`) with the
grid the harness derives from the client rect and the measured cell metrics. The
second prints a line of exactly `cols` bytes followed by a single `Y`, captures
the window with `PrintWindow(..., PW_RENDERFULLCONTENT)` and measures the fullest
row: inked cells, index of the last inked column, bright pixels inside the
scrollbar strip, and whether the next row starts with a glyph.

```
Get-Process msssh* -ErrorAction SilentlyContinue | Stop-Process -Force
mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack
powershell -NoProfile -ExecutionPolicy Bypass -File tools\verify-terminal-features.ps1 -Port 2223
```

### Result

`all checks passed` (exit code 0); the new checks:

| Check | Observed |
| --- | --- |
| measured grid | 126x28 cells, 9x21 px at 16 px Consolas |
| PTY size matches the grid | `stty size` answered `28 126`, grid computed as `28x126` |
| full line stays left of the scrollbar | 126 inked cells, last column 125, 0 bright pixels in the bar strip, next row starts with the `Y` |

A separate manual run on the same peer confirmed the pixel geometry directly:
the rightmost glyph pixel of the 126-byte line is at x=1133 while the bar strip
starts at x=1138 and contains no glyph pixels, so no character is covered.

The harness itself had two defects that hid the problem and are fixed with it:
it divided by the full client width (128 columns) and PowerShell's `[int]` casts
round instead of truncating (29 rows where the control computes 28); it now uses
`[Math]::Floor` and subtracts `SCROLLBAR_W`. The `stty size` read polls the
screen instead of trusting one fixed delay.

The same build re-ran the other suites: `build\test_mcp.exe` (`mcp: all checks passed`),
`build\crypto.exe` (`crypto_modern: all checks passed`), MiniDoc
(`66 file(s), 3848 symbol(s), 0 warning(s)`, `docs\api` regenerated) and
`tools\capture-screenshots.ps1 -Port 2223 -Settle 1200`; only
`docs\images\terminal.png` changed.

## 2026-12-20 - Windows setup (M8) and update check over GitHub Releases

### Scope

`tools\build-installer.ps1` compiles both executables from the current sources,
copies `minigui_desktop.dll` and `minigui_extra.dll` from the MiniGui runtime
directory plus `LICENSE`, `README.md` and `VERSION` into
`artifacts\publish\win-x64`, and runs Inno Setup 6 on
`installer\MiniSecureSSHClient.iss`. The script aborts when `VERSION` and
`const APP_VERSION` in `src\app\version.ml` differ.

The setup installs with administrator rights into
`%ProgramFiles%\MiniSecureSSHClient`, writes a start-menu entry and an optional
desktop shortcut, cleans up a previous installation and asks separately before
removing `%APPDATA%\MiniSecureSSHClient` on uninstall. The application checks
`https://api.github.com/repos/MiniLangProject/MiniSecureSSHClient/releases/latest`
once per start on a worker thread, offers only a strictly newer tag, downloads
only an `https://` asset named `*-win-x64-setup.exe` after its SHA-256 matches
the asset `digest`, and hands it to the shell with the `runas` verb.

Two harnesses make the results reproducible: `tools\verify-installer.ps1` and
`tools\verify-update-ui.ps1`. Both print `PASS`/`FAIL` per check and exit
non-zero on a failure.

### Build

```
Get-Process msssh* -ErrorAction SilentlyContinue | Stop-Process -Force
powershell -ExecutionPolicy Bypass -File tools\build-installer.ps1
```

Output:

| Item | Value |
| --- | --- |
| file | `artifacts\installer\MiniSecureSSHClient-1.0.0-win-x64-setup.exe` |
| size | 5 658 754 bytes |
| SHA-256 | `a58659e83c130b435531b6690489bbece4c1635c92c04c3ad041e1fc27b96228` |
| file version | `1.0.0.0`, product version `1.0.0`, description `MiniSecureSSHClient Setup` |
| published release | `v1.0.0`, same size and digest (`gh api .../releases/latest`) |

### Updater unit and live checks

```
mlc_win64.exe tests\test_update.ml build\test_update.exe -I src -I <compiler>
build\test_update.exe
build\test_update.exe --live
```

`update tests for 1.0.0: all checks passed` covers version comparison
(`v1.2.3`, `1.2`, pre-release suffixes, garbage as no offer), digest
normalisation, asset selection, the `https://` rule, rejection of
`http://` and `user@host` URLs, chunked decoding and release parsing. The live
run printed

```
live check against https://api.github.com/repos/MiniLangProject/MiniSecureSSHClient/releases/latest
[OK]   live release 1.0.0 asset=MiniSecureSSHClient-1.0.0-win-x64-setup.exe digest=64 chars
[OK]   downloaded 5658754 bytes, sha256 matches the release digest
```

### Installer rehearsal

```
powershell -ExecutionPolicy Bypass -File tools\verify-installer.ps1
```

The harness builds a copy of the setup script with `PrivilegesRequired=lowest`,
`{localappdata}`, a throwaway AppId and a throwaway output name, so no elevation
prompt appears. All 19 checks passed:

| Check | Observed |
| --- | --- |
| install | exit code 0 |
| file list | `msssh.exe`, `msssh-mcp.exe`, `minigui_desktop.dll`, `minigui_extra.dll`, `msssh.ico`, `LICENSE.txt`, `README.md`, `VERSION` |
| uninstall entry | registered under the expected key, `DisplayVersion` 1.0.0, `InstallLocation` equals the install directory |
| start | the installed application starts and stays up |
| upgrade | a second silent install exits 0, removes a stale marker file from the old installation and leaves a working application |
| uninstall | exit code 0, install directory and uninstall entry removed |

The first upgrade rehearsal left an empty install directory behind. The cause
was `ForceDirectories` in `CurStepChanged`: it recreated the directory after
Inno had decided that Setup did not create it, so the uninstaller kept it. The
script now leaves the directory creation to Setup; the same rehearsal then
removed the directory.

### Update flow in the running application

```
powershell -ExecutionPolicy Bypass -File tools\verify-update-ui.ps1
```

The harness temporarily builds `build\msssh-verify-update.exe` with
`APP_VERSION = "0.9.0"` (restoring `src\app\version.ml` afterwards), creates a
throwaway vault in a temporary `%APPDATA%`, and drives the real dialogs:

| Check | Observed |
| --- | --- |
| window title | `MiniSecureSSHClient 0.9.0` |
| offer | `Update verfügbar` names `Version 1.0.0` and `Installiert ist 0.9.0` |
| buttons | `Ja` / `Nein`; `Ja` starts the download |
| install question | `Update installieren` appears after the download |
| declining | `Nein` keeps the application running |
| downloaded file | `%TEMP%\MiniSecureSSHClient\updates\MiniSecureSSHClient-1.0.0-win-x64-setup.exe`, 5 658 754 bytes, SHA-256 `a58659e8...` equals the release digest |

The offer dialog shows the installed and the offered version plus the note that
the setup is checked against the published SHA-256 before it starts; the second
dialog asks before the application is closed. Both are separate decisions.

### Not covered by the automated runs

The last step of the update calls
`ShellExecuteW(..., "runas", setup, "/CLOSEAPPLICATIONS", ...)`, which raises the
Windows consent prompt. The session used for these runs is not elevated, so a
scripted run cannot accept it; the harness declines the question. The setup
itself, the silent upgrade path and the uninstaller were exercised above, and
the shell hand-off is a single documented call. Authenticode signing of the setup
and the executables remains a follow-up.

The same build re-ran `build\test_mcp.exe` (`mcp: all checks passed`) and
`build\crypto.exe` (`crypto_modern: all checks passed`).

## 2026-12-21 - audit build, interoperability and focused benchmarks

The audited revision was `6570f30c15bdce9ad1b0a96c3c24754e494e2a2d`. It matched
`origin/main`. Windows 11 Pro x64 build 26300, Ryzen 9 9900X, MiniLang
1.3.37, Python 3.11.9 and Paramiko 5.0.0. The output directory and test databases
were isolated under `%TEMP%\msssh-audit-8152e408`.

### Fresh Windows builds and regression suites

Run from the repository root in PowerShell with `$out` set to the temporary
directory.

```powershell
$c = (Resolve-Path '../MiniLangCompilerOptimization/MiniLangCompilerML').Path
$gui = (Resolve-Path '../MiniLangCompilerOptimization/MiniGui').Path
$cc = Join-Path $c 'build/mlc_win64.exe'
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $gui -I $c --subsystem windows --pack
& $cc src/mcp/main.ml "$out/msssh-mcp.exe" -I src -I $gui -I $c
& $cc src/tools/logdump.ml "$out/logdump.exe" -I src -I $gui -I $c
foreach ($test in @('test_keymap','test_mcp','test_probe','test_scrollbar',
    'test_sudo','test_update','test_vt','test_sessionlog','test_sqlite',
    'test_storage','test_vault','test_ssh','test_session_thread','smoke_terminal',
    'probe_shell')) {
    & $cc "tests/$test.ml" "$out/$test.exe" -I src -I $gui -I $c
}
foreach ($test in @('test_keymap','test_mcp','test_probe','test_scrollbar',
    'test_sudo','test_update','test_vt')) { & "$out/$test.exe" }
foreach ($test in @('test_sessionlog','test_sqlite','test_storage','test_vault')) {
    & "$out/$test.exe" "$out/$test.db"
}
Copy-Item -LiteralPath 'build/minigui_desktop.dll','build/minigui_extra.dll' -Destination $out
Push-Location -LiteralPath $out
try { & .\smoke_terminal.exe } finally { Pop-Location }
& "$out/test_update.exe" --live
```

All three product builds and the eleven offline suites passed. The native
terminal smoke test passed its nine checks, including visible pixels, key input
and resizing. The live updater test retrieved release v1.0.0 and verified the
5,658,754-byte download against the GitHub asset digest. `Get-FileHash -Algorithm SHA256`
on the local setup under `artifacts` matched that release digest.
`Get-AuthenticodeSignature` on the same file returned `NotSigned`.

### SSH interoperability

The repository's test peer listened on loopback. `$port` represents the
temporary port selected for each peer. The commands use fixture credentials.

```powershell
python tests/interop/paramiko_server.py --port $port --host-key-type ecdsa --window-size 0
& "$out/test_ssh.exe" 127.0.0.1 $port password tester testpass
& "$out/test_ssh.exe" 127.0.0.1 $port exec tester testpass audit-marker
& "$out/test_ssh.exe" 127.0.0.1 $port key tester testpass
& "$out/test_ssh.exe" 127.0.0.1 $port login tester testpass
& "$out/test_ssh.exe" 127.0.0.1 $port shell tester testpass
& "$out/test_session_thread.exe" 127.0.0.1 $port tester testpass
# Separate peers on temporary ports
python tests/interop/paramiko_server.py --port $port --host-key-type rsa --window-size 0
& "$out/test_ssh.exe" 127.0.0.1 $port password tester testpass
python tests/interop/paramiko_server.py --port $port --host-key-type ed25519 --window-size 0
& "$out/test_ssh.exe" 127.0.0.1 $port password tester testpass
python tests/interop/paramiko_server.py --port $port --authorized-fingerprint ('00' * 16)
& "$out/test_ssh.exe" 127.0.0.1 $port fallback tester testpass
```

All nine runs passed. They covered password and ECDSA client-key authentication,
exec stdout/stderr and status, a PTY shell, a threaded burst above one window,
three host-key types, and the explicit password call after key rejection.

### Focused performance and terminal correctness

The temporary probes were built with
`` & $cc "$out/$probe.ml" "$out/$probe.exe" -I src -I $c `` for
`bench`, `log_bench` and `terminal_check`. Each performance case ran three
times from `$out`. Elapsed times exclude process startup. Peak working set comes
from `Process.PeakWorkingSet64` polled at approximately 5 ms while the child ran.

| Command | Input and measurement | Result |
| --- | --- | --- |
| `.\bench.exe vt` | 80 by 24 grid, 78 ASCII bytes plus CRLF per line, batches of 500, 500, 1,000, 1,000 and 1,000 | The 1,000-line batch ending at 1,977 history rows took 71–83 ms. The final 1,000 lines at the full 2,000-row cap took 8.73–8.89 s. Peak working set was 102–103 MiB for one screen. |
| `.\bench.exe http 128.chunked` | 8 MiB payload in 128 HTTP chunks of 64 KiB, timed inside the decoder | 36–37 ms, 122–130 MiB peak working set. |
| `.\bench.exe http 512.chunked` | 32 MiB payload in 512 HTTP chunks of 64 KiB, timed inside the decoder | 540–546 ms, 358–359 MiB peak working set. |
| `.\log_bench.exe logbench-256-1.db 256` | 256 frames of 16 KiB text, timing only the log rewrite | 65–74 ms, 93 MiB peak working set for the whole probe. |
| `.\log_bench.exe logbench-1024-1.db 1024` | 1,024 frames of 16 KiB text, timing only the log rewrite | 550–556 ms, 154 MiB peak working set for the whole probe. |
| `.\terminal_check.exe` | Three rows of distinct ASCII, enter alternate screen, resize from 6 by 3 to 3 by 3, leave alternate screen | The 3-by-3 grid retained 18 cells and restored the old cursor column 5. Displayed rows were `abc`, `def`, `ghi` instead of `abc`, `ghi`, `mno`. A wide glyph followed by one ASCII glyph advanced the cursor two columns. |

The HTTP fixtures used `10000\r\n`, 65,536 ASCII bytes and `\r\n` per chunk,
followed by `0\r\n\r\n`. Each log probe run used a fresh database. These are
component measurements. Full-application memory, network throughput and the
elevated end-to-end install were outside this run.

## 2026-12-21 - 1.1.0 audit follow-up

Windows 11 x64, MiniLang 1.3.37, MiniGui 0.4.0, Paramiko 5.0.0 and
Inno Setup 6. The test programs used temporary databases and loopback peers.

### Regression commands

From the repository root in PowerShell, with `$out` set to a fresh directory:

```powershell
$c = (Resolve-Path '../MiniLangCompilerOptimization/MiniLangCompilerML').Path
$gui = (Resolve-Path '../MiniLangCompilerOptimization/MiniGui').Path
$cc = Join-Path $c 'build/mlc_win64.exe'
$offline = 'test_keymap','test_mcp','test_mcp_pipe','test_probe','test_scrollbar',
    'test_sudo','test_update','test_vt','test_sessionlog','test_sqlite','test_storage','test_vault'
foreach ($test in $offline + @('test_ssh','test_session_thread','smoke_terminal')) {
    & $cc "tests/$test.ml" "$out/$test.exe" -I src -I $gui -I $c
}
foreach ($test in $offline[0..7]) { & "$out/$test.exe" }
foreach ($test in $offline[8..11]) { & "$out/$test.exe" "$out/$test.db" }
Copy-Item -LiteralPath 'build/minigui_desktop.dll','build/minigui_extra.dll' -Destination $out
Push-Location -LiteralPath $out
try { & .\smoke_terminal.exe } finally { Pop-Location }
& "$out/test_update.exe" --live
```

All twelve offline test programs and the native terminal smoke test passed.
The MCP pipe test used two sequential local clients and checked exact framing
across a buffer boundary and a fresh connection identity on reconnect. The
storage test reopened the vault after a committed password change with one
log still staged and a second already renamed. Recovery finished both entries
and a repeated recovery had no additional effect.

The ten loopback runs passed. They used the SSH commands and separate
host-key fixtures from the audit build section, plus the following extra run:

```powershell
python tests/interop/paramiko_server.py --port $port --rekey-on-shell
& "$out/test_session_thread.exe" 127.0.0.1 $port tester testpass
```

Both threaded runs delivered an echo larger than one SSH window and refused
a write larger than the local send queue. In the rekey run the server completed
its new exchange before printing the shell prompt. The package and update UI
were checked with the following commands:

```powershell
.\tools\build-installer.ps1
.\tools\verify-installer.ps1 -WorkDir "$out/installer-rehearsal"
.\tools\verify-update-ui.ps1 -WorkDir "$out/update-rehearsal"
.\tools\verify-update-ui.ps1 -SkipBuild -WorkDir "$out/update-rehearsal2"
powershell.exe -NoProfile -File .\tools\verify-terminal-features.ps1 -Exe "$PWD/artifacts/publish/win-x64/msssh.exe" -Bridge "$PWD/artifacts/publish/win-x64/msssh-mcp.exe" -AppData "$out/desktop-connection2" -Port 2223 -ConnectionOnly
```

The installer rehearsal used a distinct, lowest-privilege Inno Setup identity.
First install, in-place upgrade and uninstall passed. The old installation's
unmanaged sentinel survived the upgrade, and the installed application started
before and after replacement. The update UI rehearsal found the offer for the
published release, displayed the official release-page action and remained
running after the action was declined.

The desktop connection rehearsal used the packed GUI and bridge from the
release's publish directory and the local WSL OpenSSH fixture on port 2223.
The first tool call failed with the bridge disabled. A new SSH tab opened
after host-key confirmation, and the same bridge saw the active tab after
the harness approved its local connection.

### Performance comparison

The VT probe repeated the earlier audit's 80-by-24 workload with the same
lines and batches. Run `.\vt_bench.exe` and
`` .\log_bench.exe release-log-1024-1.db 1024 `` from the temporary probe output
directory. The log case used the same frame count, frame size and timing
boundary as the audit.

| Component | 1.0.0 | 1.1.0 |
| --- | --- | --- |
| 1,000 terminal lines at full scrollback | 8.73–8.89 s | 62–93 ms |
| Terminal probe peak working set | 102–103 MiB | 25–26 MiB |
| Rewrite approximately 16 MiB of session logs | 550–556 ms | 41–46 ms |
| Log probe peak working set at 16 MiB | 154 MiB | 75 MiB |

WinHTTP handles bounded update metadata in 1.1.0. Setup downloads are handled
by the browser. The release executable's Authenticode status is `NotSigned`.

## Not yet verified

| Item | Why it matters | When |
| --- | --- | --- |
| Setup started by the application through the UAC prompt | the harness can drive the two dialogs and the verified download but cannot accept the Windows consent prompt, so the `ShellExecuteW` hand-off and the Restart Manager close are not exercised end to end | once by hand on an installed copy, see the M8 section above |
| Optical check of the font change and the master-password dialogs | the console session was locked during the automated M9 run; the settings dialog itself is now shown in `docs/images/settings.png`, and the behaviour is proven by window state, SQLite and log checks | repeat `settings_e2e.ps1` with a person at the console |
| Ed25519 and RSA signing/key generation for client keys | not required for v1, ECDSA P-256 covers the requirement | not planned |
| Client-initiated SSH rekeying | long sessions when the peer does not initiate a new exchange | M2 |
| Session log rotation and a log browser UI | long-lived installations | M5 |
| Sudo or `su` on a channel without a PTY | prompt detection requires a visible terminal | not planned |
| A sudo password that differs from the login password | `assist` reuses the vaulted login password | not planned |

## 2026-12-21 — v1.2 agent, SFTP and per-tab MCP grants

The Windows x64 build used MiniLangCompilerML 1.3.37 and MiniGui 0.4.0.
Run from the repository root in PowerShell with a fresh `$out` directory.
The OpenSSH fixture is the isolated WSL server on `127.0.0.1:2223` with the
disposable `tester` account and `testpass` password.

```powershell
$c = (Resolve-Path ../MiniLangCompilerOptimization/MiniLangCompilerML).Path
$g = (Resolve-Path ../MiniLangCompilerOptimization/MiniGui).Path
$cc = Join-Path $c build/mlc_win64.exe
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $c -I $g --subsystem windows --pack
& $cc src/mcp/main.ml "$out/msssh-mcp.exe" -I src -I $c
foreach ($test in @('test_mcp', 'test_storage', 'test_ssh', 'test_agent', 'test_sftp')) {
  & $cc "tests/$test.ml" "$out/$test.exe" -I src -I $c
}
& "$out/test_mcp.exe"
& "$out/test_storage.exe" "$out/v12-storage-delivery.db"
& "$v11/test_storage.exe" "$out/v11-migration.db"
& "$out/test_storage.exe" "$out/v11-migration.db" --reopen-v11

$fixture = (wsl.exe --user tester -- mktemp -d /tmp/msssh-sftp.XXXXXXXX).Trim()
if ($fixture -notmatch '^/tmp/msssh-sftp\.[A-Za-z0-9]{8}$') { throw 'Fixture did not start' }
try { & "$out/test_sftp.exe" 2223 $fixture "$out/delivery-sftp" }
finally {
  wsl.exe --user tester -- rm -f -- "$fixture/fixture.bin" "$fixture/canceled.bin"
  wsl.exe --user tester -- rmdir -- $fixture
}

Copy-Item -LiteralPath 'build/minigui_desktop.dll','build/minigui_extra.dll' -Destination $out
powershell.exe -NoProfile -File .\tools\verify-terminal-features.ps1 -Exe "$out\msssh.exe" -Bridge "$out\msssh-mcp.exe" -AppData "$out\desktop-v12-final" -Port 2223 -Password testpass -ConnectionOnly
```

`$v11` is the output path containing the storage test built from the v1.1.0
tag. Its test vault reopened successfully. The migrated profile had an empty
agent fingerprint and the original encrypted password remained readable.
The new storage and MCP suites passed. SFTP round-tripped 180,001 binary bytes
in multiple blocks and verified early cancellation, no extra remote files,
refused overwrites and confirmed local and remote replacements. The packed
desktop build loaded the OpenSSH home directory in the SFTP window. The
desktop harness verified hidden, read-only, writable and revoked tab access.
It also confirmed that a fresh MCP connection inherits no grants and that
an MCP session-open request asks for approval even in allow-all mode.

### SSH agent

Use one Windows console for the fixture and one for the local Paramiko test
peer. Set `$port` to a free loopback port and use the exact same `$pipe`
name in the fixture and test consoles.

```powershell
$pipe = '\\.\pipe\msssh-agent-fixture-' + [guid]::NewGuid().ToString('N')
python .\tests\interop\windows_agent.py $pipe

python .\tests\interop\paramiko_server.py --port $port

$env:SSH_AUTH_SOCK = $pipe
& "$out/test_agent.exe"
& "$out/test_ssh.exe" 127.0.0.1 $port login tester testpass
& "$out/test_ssh.exe" 127.0.0.1 $port password tester testpass
& "$out/test_ssh.exe" 127.0.0.1 $port agent tester $fingerprint
```

Set `$fingerprint` to the public fingerprint printed by the fixture. The
Windows fixture used a disposable key from Python's `cryptography` library
and verified both exact identity selection and Ed25519 SSH login. Existing
vaulted P-256 and password login passed against the same peer. The Windows
OpenSSH agent service was disabled on the test host. The pipe test used the
fixture via `SSH_AUTH_SOCK`.

```powershell
& $cc tests/test_agent.ml "$out/test_agent_linux" -I src -I $c --target linux-x64
$lin = '/mnt/' + $out.Substring(0, 1).ToLowerInvariant() + $out.Substring(2).Replace('\', '/')
wsl.exe --exec bash "$lin/verify-agent.sh" "$lin/test_agent_linux"
```

The disposable `verify-agent.sh` contained the following commands.

```bash
set -eu
umask 077
fixture="$(mktemp -d /tmp/msssh-agent.XXXXXXXX)"
trap 'rm -f -- "$fixture/identity" "$fixture/identity.pub" "$fixture/agent.sock"; rmdir -- "$fixture"' EXIT
ssh-keygen -q -t ed25519 -N '' -f "$fixture/identity"
ssh-agent -a "$fixture/agent.sock" bash -c 'ssh-add "$1/identity" && exec "$2"' -- "$fixture" "$1"
```

The Linux x64 executable passed six checks with WSL OpenSSH's `ssh-agent`,
including signature verification and rejection of an unknown fingerprint.
This covers the local agent transport on Linux.

### Release package rehearsal

The v1.2.0 setup was rebuilt from the staged sources in a fresh directory
using MiniLangCompilerML 1.3.37 and Inno Setup 6.

```powershell
powershell.exe -NoProfile -File .	oolsuild-installer.ps1
powershell.exe -NoProfile -File .	oolserify-installer.ps1 -WorkDir "$out\installer-check"
$publish = (Resolve-Path 'artifacts/publish/win-x64').Path
powershell.exe -NoProfile -File .	oolserify-terminal-features.ps1 -Exe "$publish\msssh.exe" -Bridge "$publish\msssh-mcp.exe" -AppData "$out\desktop-release" -Port 2223 -Password testpass -ConnectionOnly
```

The isolated installer rehearsal verified the installed files and registry
entry, application startup, preservation of an unmanaged file during
reinstallation, and removal of the install directory and registry entry.
The packaged binaries passed the native SFTP browser and MCP tab-grant
checks again. The release executable reports product version 1.2.0 and is
unsigned.

## 2026-12-21 - MCP connection survives idle time

On Windows x64, the running v1.2.0 client kept its SSH connection while the
MCP tab grant disappeared after an idle period. The pipe server had a 60-second
deadline on every read, including reads waiting for the first byte of a new
request. The server now starts that deadline only after a partial request has
arrived. A connected, idle client keeps its approved connection generation.

The official MiniLang Compiler 1.3.37 Windows archive matched its published
SHA-256 sidecar. MiniGui was checked out at v0.4.0. From the repository root,
with these dependencies in the adjacent `tmp` directory, the exact commands
were:

```powershell
$c = (Resolve-Path '..\tmp\MiniLangCompilerML-1.3.37\package\MiniLangCompilerML-1.3.37-windows-x64').Path
$g = (Resolve-Path '..\tmp\MiniGui-0.4.0').Path
& "$c\mlc.exe" tests\test_mcp_pipe.ml build\test_mcp_pipe.exe -I src -I $c
& .\build\test_mcp_pipe.exe
& "$c\mlc.exe" tests\test_mcp.ml build\test_mcp.exe -I src -I $c
& .\build\test_mcp.exe
& "$c\mlc.exe" src\mcp\main.ml build\msssh-mcp.exe -I src -I $c
& "$c\mlc.exe" src\app\main.ml build\msssh.exe -I src -I $g -I $c --subsystem windows --pack
```

All commands exited 0. The pipe test used a 200 ms partial-line timeout,
waited 500 ms between two requests on each of two clients, and observed the
same connection generation for both requests. The MCP catalogue test passed,
and the bridge and packed GUI compiled successfully. The installed GUI was not
replaced during this validation.

A portable archive with the two compiled executables and the installed
MiniGui 0.4.0 runtime DLLs was staged at
`artifacts/publish/MiniSecureSSHClient-1.2.0-mcp-idle-fix.zip`.
Its SHA-256 is
`3f3423b10539a26e9f78e6c8061dbf09679fdefced8143eedb49f671b3c6620f`.
Inno Setup 6.7.3 also compiled the local setup from that staging directory
with the following command (the output was then renamed to distinguish this
unpublished fix from the official v1.2.0 release):

```powershell
& 'C:\Users\nilsk\AppData\Local\Programs\Inno Setup 6\ISCC.exe' '/DAppVersion=1.2.0' '/DAppVersionInfo=1.2.0.0' '/DSourceDir=C:\Users\nilsk\Desktop\Projekte\Alles mögliche\MiniSecureSSHClient\artifacts\publish\win-x64' '/DOutputDir=C:\Users\nilsk\Desktop\Projekte\Alles mögliche\MiniSecureSSHClient\artifacts\installer' 'installer\MiniSecureSSHClient.iss'
```

`artifacts/installer/MiniSecureSSHClient-1.2.0-mcp-idle-fix-setup.exe` has
SHA-256
`91f8e86a3163bed5199cb79dee025fd1b28f0e59108986c5fe84ff2bca473e97`.
It was built but not installed, so a live-client validation remains open.

## 2026-12-21 - v1.2.1 release build

`VERSION` and `src/app/version.ml` both declare 1.2.1. The official MiniLang
Compiler 1.3.37 and MiniGui 0.4.0 Windows archives each matched their
published SHA-256 sidecars. From the repository root, the following commands
exited 0:

```powershell
& .\tools\build-installer.ps1 -CompilerRoot 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\tmp\MiniLangCompilerML-1.3.37\package\MiniLangCompilerML-1.3.37-windows-x64' -MiniGuiRoot 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\tmp\MiniGui-0.4.0-release\package'
& .\tools\verify-installer.ps1 -WorkDir 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\MiniSecureSSHClient\artifacts\installer-check-1.2.1'
& .\build\test_mcp_pipe.exe
& .\build\test_mcp.exe
& .\build\test_update.exe
```

The installer rehearsal passed a separate, lowest-privilege installation,
upgrade, application start and uninstall under a throwaway AppId. The MCP pipe
and protocol tests passed. The update tests reported all checks passed for
1.2.1. The resulting Windows x64 setup is 5,736,024 bytes with SHA-256
`f507565d5c35005750d439dd0ca108c25514c0c532335a61d1a8534f7ce44ece`.
The release setup itself was not installed on the user's active client.

## 2026-12-21 - Direct loopback MCP and SSH encryption diagnosis

The official MiniLang 1.3.37 package at
`C:\Users\nilsk\Desktop\Projekte\Alles mögliche\tmp\MiniLangCompilerML-1.3.37\package\MiniLangCompilerML-1.3.37-windows-x64`
and MiniGui 0.4.0 package at
`C:\Users\nilsk\Desktop\Projekte\Alles mögliche\tmp\MiniGui-0.4.0-release\package`
were used. From the repository root these commands exited 0:

```powershell
$c = 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\tmp\MiniLangCompilerML-1.3.37\package\MiniLangCompilerML-1.3.37-windows-x64'
$g = 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\tmp\MiniGui-0.4.0-release\package'
& "$c\build\mlc_win64.exe" tests\test_mcp_http.ml build\test_mcp_http.exe -I src -I $c
python tests\test_mcp_http.py build\test_mcp_http.exe
& "$c\build\mlc_win64.exe" tests\test_gcm_stress.ml build\test_gcm_stress.exe -I src -I $c
& build\test_gcm_stress.exe
& "$c\build\mlc_win64.exe" tests\test_mcp.ml build\test_mcp.exe -I src -I $c
& build\test_mcp.exe
& "$c\build\mlc_win64.exe" tests\test_storage.ml build\test_storage.exe -I src -I $c
& build\test_storage.exe "$env:TEMP\msssh-test_storage-130.db"
& "$c\build\mlc_win64.exe" tests\test_sessionlog.ml build\test_sessionlog.exe -I src -I $c
& build\test_sessionlog.exe "$env:TEMP\msssh-test_sessionlog-130.db"
& "$c\build\mlc_win64.exe" tests\test_vault.ml build\test_vault.exe -I src -I $c
& build\test_vault.exe "$env:TEMP\msssh-test_vault-130.db"
& .\tools\build-installer.ps1 -CompilerRoot $c -MiniGuiRoot $g
& .\tools\verify-installer.ps1 -WorkDir 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\MiniSecureSSHClient\artifacts\installer-check-1.3.0-final'
```

The HTTP test checked JSON-RPC responses, loopback binding, exclusive port
ownership, Host and Origin validation, content type rejection, GET 405, the
session ID header, rejection of missing or invalid IDs, and replacement of a
previous client session.
The GCM test completed 400 encrypt/decrypt round trips across two threads and
was repeated three times. Storage, vault, encrypted log, MCP catalogue, and
installer rehearsal passed. Ten `test_ssh.exe 127.0.0.1 2223 shell tester
testpass` runs against `python -u tests\interop\paramiko_server.py --port 2223
--password testpass` each completed handshake, authentication and shell input.

The direct HTTP endpoint was also checked in the installed application with
`curl.exe` POST requests for `initialize`, `notifications/initialized`,
`profiles.list`, `session.open`, `session.list`, `console.write`, and
`console.read`. A `pwd` and a `docker ps` command reached the Netcup server.
A later command exposed the original client-side failure as
`AES-256-GCM encryption failed`. The current build serializes CNG GCM calls and
retries a failed encryption before any packet is sent. After that fix, the
installed GUI opened the Netcup SSH profile through local MCP with inherited
write access. Repeated `console.write`/`console.read` calls changed the trusted
proxy address in MiniCodeBridge's `.env`, recreated only its app container, and
left the SSH tab connected. The public HTTPS root then returned 302 to `/login`,
the login page returned 200, and `/healthz` returned 200.

The final session-ID transport hardening passed the headless HTTP test, the
packed GUI build, and the isolated installer rehearsal:

```powershell
& "$c\build\mlc_win64.exe" tests\test_mcp_http.ml build\test_mcp_http.exe -I src -I $c
python tests\test_mcp_http.py build\test_mcp_http.exe
& .\tools\build-installer.ps1 -CompilerRoot $c -MiniGuiRoot $g
& .\tools\verify-installer.ps1 -WorkDir 'C:\Users\nilsk\Desktop\Projekte\Alles mögliche\MiniSecureSSHClient\artifacts\installer-check-1.3.0-token'
```

The rehearsal passed initial installation, upgrade, process start and removal
with the old bridge executable absent. The final setup is 5,440,114 bytes and
has SHA-256 `2eb4fbbaee9d9d94049c9b2eb54439a88e757d4ff1d8770ee272f7677672c2db`.
The installed GUI executable matches the packaged one by SHA-256. In that GUI,
`initialize` returned `Mcp-Session-Id`, a `tools/call` request without that
header returned HTTP 400, and an invalid ID returned HTTP 404. The valid ID
listed an already connected Netcup tab with `write` access. `session.open`
created another tab with inherited `write` access and no tab-specific dialog;
`console.write` ran `pwd`, `console.read` showed `/root`, and `session.close`
removed only the test tab. `session.list` still showed the original tab as
connected. The public `https://minicode.kopaldev.de/` again resolved to the
login page with HTTP 200 after following its redirect and TLS verification 0.

## 2026-12-22 - Switchable German/English UI (M11)

`VERSION`, `src/app/version.ml` (`APP_VERSION`) and `src/mcp/protocol.ml`
(`SERVER_VERSION`, reported as `serverInfo.version`) all declare 1.4.0; no
release was published for this change. The official MiniLang Compiler 1.3.37
at
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML`
and MiniGui 0.4.0 at
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui`
were used. From the repository root these commands exited 0:

```powershell
$c = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML'
$g = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
& "$c\build\mlc_win64.exe" tests\test_i18n.ml build\test_i18n.exe -I src -I $c
& build\test_i18n.exe
& "$c\build\mlc_win64.exe" tests\test_mcp.ml build\test_mcp.exe -I src -I $c
& build\test_mcp.exe
& "$c\build\mlc_win64.exe" tests\test_mcp_http.ml build\test_mcp_http.exe -I src -I $c
python tests\test_mcp_http.py build\test_mcp_http.exe
& "$c\build\mlc_win64.exe" "$c\tests\crypto_modern.ml" build\crypto.exe -I $c
& build\crypto.exe
& "$c\build\mlc_win64.exe" src\app\main.ml build\msssh-debug.exe -I src -I $g -I $c --subsystem windows
& .\tools\build-installer.ps1
& .\tools\verify-installer.ps1
& .\tools\verify-language-ui.ps1 -Exe .\artifacts\publish\win-x64\msssh.exe
```

`test_i18n.exe` ran 36 checks: both catalogues load, both are listed with their
`__name`, the stored code wins over `DEFAULT_LANGUAGE`, every key exists in both
languages, every `{n}` placeholder appears in both languages, the fallback chain
(selected language, English, key) works, `f1`-`f4` fill 0-4 values and reject
nothing, and a catalogue without `__name` is rejected. Each shipped catalogue
holds 299 keys, of which 297 are UI strings and two are the `__code`/`__name`
metadata. `test_mcp.exe`, `test_mcp_http.py`, `crypto_modern` and the installer
rehearsal all passed.

The installer rehearsal now also asserts that `lang\german.json` and
`lang\english.json` are installed; installation, upgrade, application start and
removal passed. The resulting 1.4.0 setup is 5,563,573 bytes with SHA-256
`9dfa88c2b3606c62118b35ceb20ed5ebbd895852b0d61861e449f9f83e0d47a3`.
`tools\build-installer.ps1` copies every `lang\*.json` into the publish
directory and fails when either shipped catalogue is missing.

`tools\verify-language-ui.ps1` drove the packaged executable through a throwaway
vault and passed 11 checks: the unlock dialog starts in German, the settings
dialog opens as `Einstellungen`, switching the language combo and saving writes
`language.txt` with `en`, the next settings dialog is titled `Settings` with
`Save`/`Cancel` buttons, and a restart shows the unlock dialog with the English
`Quit`/`Unlock` buttons. The screenshots of that run (German and English settings
dialog, English main window, English unlock dialog) were inspected by hand: no
clipped label, the new language row and its note fit the dialog, and the whole
chrome - tab title, toolbar, table headers, hint and status line - is
retranslated.

Known limit of the automated check: the owner-drawn button captions keep their
original window text, so the script verifies the painted result through
screenshots and the captions of the dialogs that are created afterwards, not by
reading the button text of the main window.

## 2026-12-25 - SSH key import and export (M12)

`VERSION`, `src/app/version.ml` (`APP_VERSION`) and `src/mcp/protocol.ml`
(`SERVER_VERSION`) all declare 1.5.0. The official MiniLang Compiler 1.3.37 at
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML`
and MiniGui 0.4.0 at
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui`
were used. From the repository root these commands exited 0:

```powershell
$c = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML'
$g = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
& "$c\build\mlc_win64.exe" tests\test_cng.ml build\test_cng.exe -I src -I $c
& build\test_cng.exe
& "$c\build\mlc_win64.exe" tests\test_keyfile.ml build\test_keyfile.exe -I src -I $c
python tests\test_keyfile.py
& "$c\build\mlc_win64.exe" tests\test_i18n.ml build\test_i18n.exe -I src -I $c
& build\test_i18n.exe
& "$c\build\mlc_win64.exe" tests\test_mcp.ml build\test_mcp.exe -I src -I $c
& build\test_mcp.exe
& "$c\build\mlc_win64.exe" tests\test_mcp_http.ml build\test_mcp_http.exe -I src -I $c
python tests\test_mcp_http.py build\test_mcp_http.exe
& "$c\build\mlc_win64.exe" "$c\tests\crypto_modern.ml" build\crypto.exe -I $c
& build\crypto.exe
& "$c\build\mlc_win64.exe" tests\test_ssh.ml build\test_ssh.exe -I src -I $c
python -u tests\interop\paramiko_server.py --port 2261
& build\test_ssh.exe 127.0.0.1 2261 password tester testpass
& build\test_ssh.exe 127.0.0.1 2261 exec tester testpass "uname -a"
& build\test_ssh.exe 127.0.0.1 2261 key tester
& build\test_ssh.exe 127.0.0.1 2261 login tester testpass
& build\test_ssh.exe 127.0.0.1 2261 shell tester testpass
& build\test_ssh.exe 127.0.0.1 2261 rsakey tester build\keyfile-fixtures\rsa_pkcs1.pem
& build\test_ssh.exe 127.0.0.1 2261 rsakey tester build\keyfile-fixtures\rsa_pkcs8.pem
& build\test_ssh.exe 127.0.0.1 2261 rsakey tester build\keyfile-fixtures\rsa_ppk2.ppk
& build\test_ssh.exe 127.0.0.1 2261 rsakey tester build\keyfile-fixtures\rsa_openssh.key
& build\test_ssh.exe 127.0.0.1 2261 rsakey tester build\keyfile-fixtures\rsa_der.pk8
& build\test_ssh.exe 127.0.0.1 2261 rsakey tester build\keyfile-fixtures\rsa_nopass.pfx
python -u tests\interop\paramiko_server.py --port 2262 --authorized-fingerprint 00000000000000000000000000000000
& build\test_ssh.exe 127.0.0.1 2262 fallback tester testpass
& "$c\build\mlc_win64.exe" src\app\main.ml build\msssh-debug.exe -I src -I $g -I $c --subsystem windows
& "$c\build\mlc_win64.exe" src\app\main.ml build\msssh.exe -I src -I $g -I $c --subsystem windows --pack
& .\tools\build-installer.ps1
& .\tools\verify-installer.ps1
& .\tools\verify-language-ui.ps1 -Exe .\artifacts\publish\win-x64\msssh.exe
& .\tools\verify-key-ui.ps1 -Exe .\artifacts\publish\win-x64\msssh.exe
```

`test_cng.exe` passed five known-answer checks (HMAC-SHA-1, PBKDF2-SHA-256,
PBKDF2-SHA-1, AES-256-CBC encrypt and decrypt).

`test_keyfile.py` generates all fixtures with the Python `cryptography` package
into `build\keyfile-fixtures` (no private key is committed), runs the MiniLang
driver and verifies the files it wrote back. `test_keyfile.exe` ran 42 checks:
DER integer/OID/sequence round trips and a truncated DER rejection, PEM round
trip, label cleaning, 13 positive imports (RSA OpenSSH, PKCS#1, PKCS#8 plain and
encrypted, PKCS#8 DER, PPK v2 plain and encrypted, PFX with and without
password; EC OpenSSH, SEC1, PKCS#8, PPK v2) each proving the public blob matches
the fixture, two RSA signatures (SHA-256 and SHA-512) verified with the public
key plus the public blob comparison, ten export round trips (RSA PKCS#8
plain/encrypted, PKCS#1, OpenSSH, PPK v2 plain/encrypted; EC PKCS#8
plain/encrypted, OpenSSH, PPK v2) and ten negative cases (short export
passphrase, encrypted OpenSSH, PPK v3, legacy encrypted PEM, wrong and missing
PKCS#8 passphrase, wrong PPK passphrase, Ed25519, unknown format, wrong PFX
password). The Python side added 15 checks: the PKCS#8 (plain and encrypted),
PKCS#1 and OpenSSH files load with
`serialization.load_pem_private_key` / `load_ssh_private_key` and carry the
fixture's private exponent; both PPK v2 files pass the hand-written PPK parser
(MAC, public blob, private exponent); the EC exports carry the fixture scalar;
the public line matches `ssh-rsa <base64> exported rsa`; and
`paramiko.RSAKey.from_private_key` / `paramiko.ECDSAKey.from_private_key`
recover the same public keys from the OpenSSH exports. All invented values are
throwaway passphrases; no real host or key appears in any output.

`test_i18n.exe` ran 37 checks; each catalogue now holds 339 entries, 337 UI
strings plus the `__code`/`__name` metadata, and both languages are in parity.
`test_mcp.exe`, `test_mcp_http.py` and `crypto_modern` still pass unchanged, so
the new key material type did not alter the MCP catalogue or the crypto
baseline.

Live interop on port 2261 used `tests\interop\paramiko_server.py`. `password`,
`exec`, `key`, `login` and `shell` passed as before; `rsakey` passed for six
different source files (PKCS#1, PKCS#8, PPK v2, OpenSSH, PKCS#8 DER and a PFX
without password), i.e. the CNG signer produced an `rsa-sha2-512` signature that
paramiko accepted. Two runs need a different peer on purpose and are therefore
listed separately: `fallback` needs a server whose authorized fingerprint does
not match the generated key (port 2262), and the PFX fixture that carries a
password (`rsa.pfx`) is not used in this mode because `test_ssh.exe` parses the
key file without a passphrase; the passphrase-protected PFX import is covered by
`test_keyfile.exe` and by the PPK passphrase prompt of `verify-key-ui.ps1`.

`tools\verify-key-ui.ps1` drove the packaged executable through a throwaway
vault and passed 24 checks: the key manager opens with `Importieren...` and
`Exportieren...`, the list starts empty, a plain PEM and an encrypted PKCS#8 PEM
are imported (the second one through the native passphrase prompt), the export
warning appears, the format combo offers six formats for an RSA key, the
unencrypted OpenSSH export writes a private key file, the encrypted PPK v2
export asks for the passphrase twice and refuses a five-character one, the
PKCS#1 export writes `-----BEGIN RSA PRIVATE KEY-----`, re-importing the
exported PPK asks for its passphrase and then for another name because the label
is taken, and the Python verifier confirms that the OpenSSH and PPK exports carry
the same RSA modulus as the fixture. The screenshots (`key-manager-empty`,
`key-manager-imported`, `export-warning`, `export-formats`, `export-passphrase`,
`import-rename`, `key-manager-final`) were inspected by hand: the widened dialog
fits both button rows, the warning is readable in red, and no label is clipped.
`tools\verify-language-ui.ps1` still passes its 13 checks on the same build.

The installer rehearsal passed (install, upgrade over the same directory,
unmanaged file survives, uninstall) and the uninstall entry names 1.5.0. The
resulting setup is 5,915,180 bytes with SHA-256
`b222cb22585b5867b2c880eeaef3e2a872d3f5cc2a87e9d42d4cbd2f7a59e09c`; the
published `artifacts\publish\win-x64\msssh.exe` used for the UI runs is
5,944,880 bytes.

The release was published on the same day:

```powershell
git push origin main
gh release create v1.5.0 --target main --title "MiniSecureSSHClient 1.5.0" --notes-file <release notes> "artifacts\installer\MiniSecureSSHClient-1.5.0-win-x64-setup.exe"
& "$c\build\mlc_win64.exe" tests\test_update.ml build\test_update.exe -I src -I $c
& build\test_update.exe --live
```

`https://github.com/MiniLangProject/MiniSecureSSHClient/releases/tag/v1.5.0`
is public, not a draft and not a pre-release, and points at commit `eccb262`.
The only asset is `MiniSecureSSHClient-1.5.0-win-x64-setup.exe` (5,915,180
bytes); GitHub reports `sha256:b222cb22585b5867b2c880eeaef3e2a872d3f5cc2a87e9d42d4cbd2f7a59e09c`,
identical to the local file. The in-application update check read the live
metadata back:
`live check against https://api.github.com/repos/MiniLangProject/MiniSecureSSHClient/releases/latest`
followed by `live release 1.5.0 asset=MiniSecureSSHClient-1.5.0-win-x64-setup.exe digest=64 chars`.
The version jump from 1.3.0 to 1.5.0 is intentional: 1.4.0 (the language
switch) was committed but never published, so this release carries both
changes.

Known limits of the automated checks: the file and folder dialogs are driven
through `#32770` child windows, so the check depends on the English/German
system dialog captions of the Windows build used; and the export passphrase
dialog has no `EN_CHANGE` hook, so a validation message of the previous press
stays visible until the next press (it disappears with the dialog on success).

## 2026-12-26 - Key naming and rename (1.5.1)

The name of a stored key is now chosen in one dialog for new, imported and
renamed keys. An import proposes the key comment or the file name, a stored key
can be renamed without touching its ciphertext (`keystore.rename` issues only
`update ssh_keys set label`), and a taken name is refused with error 4501 while
the dialog stays open.

MiniLang 1.3.46 at
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML`
and MiniGui 0.4.0 at
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui`
were used. From the repository root these commands exited 0:

```powershell
$c = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML'
$g = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
& "$c\build\mlc_win64.exe" src\app\main.ml build\msssh.exe -I src -I $g -I $c --subsystem windows --pack
& "$c\build\mlc_win64.exe" tests\test_storage.ml build\test_storage.exe -I src -I $c
& build\test_storage.exe "$env:TEMP\msssh-test_storage-151.db"
& "$c\build\mlc_win64.exe" tests\test_i18n.ml build\test_i18n.exe -I src -I $c
& build\test_i18n.exe
& "$c\build\mlc_win64.exe" tests\test_keyfile.ml build\test_keyfile.exe -I src -I $c
& build\test_keyfile.exe build\keyfile-fixtures
python tests\test_keyfile.py
& "$c\build\mlc_win64.exe" tests\test_mcp.ml build\test_mcp.exe -I src -I $c
& build\test_mcp.exe
& "$c\build\mlc_win64.exe" tests\test_mcp_http.ml build\test_mcp_http.exe -I src -I $c
python tests\test_mcp_http.py build\test_mcp_http.exe
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\build-installer.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\verify-key-ui.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\verify-language-ui.ps1 -Exe "$PWD/artifacts/publish/win-x64/msssh.exe"
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\verify-installer.ps1
```

Results:

| Check | Result |
| --- | --- |
| `test_storage.exe` | 80 checks, `storage: all checks passed`; the new checks rename a key, read it back by the new label, restore the old label, reject `other-key` with 4501 and keep the label after the rejection |
| `test_i18n.exe` | 37 checks; each catalogue holds 345 entries, 343 UI strings plus two metadata entries, with identical keys and placeholders |
| `test_keyfile.exe` + Python | 42 checks and the Python `cryptography`/`paramiko` driver, `ALL PASS` |
| `test_mcp.exe` | 41 checks, `mcp: all checks passed` |
| `test_mcp_http.py` | exclusive loopback HTTP, host/origin/media validation, GET 405 and the session token pass |
| `verify-key-ui.ps1` | 35 checks; the import name prompt is accepted with the proposed file name, an empty name keeps the rename dialog open, a rename shows the new label, a taken name keeps the name dialog open until a free name is entered, a new key uses the same dialog; the screenshots `import-name`, `key-rename` and `import-rename` show the prefilled fields, and `import-rename` shows the red message naming the taken key |
| `verify-language-ui.ps1` | 13 checks on the same packaged build |
| `verify-installer.ps1` | 22 checks; install, start, upgrade over the same directory, unmanaged file survives, uninstall, uninstall entry names 1.5.1 |

The first installer rehearsal reported `FAIL installed application starts and
stays up` because `verify-language-ui.ps1` was driving a second GUI instance at
the same time; the rehearsal was repeated alone and passed all 22 checks. The
key dialog's edit control answers `WM_SETTEXT` but not `WM_GETTEXT`, so the UI
check verifies the proposed name by the resulting list row instead of reading
the field.

The packaged `artifacts\publish\win-x64\msssh.exe` is 5,961,776 bytes and
identical to the local `build\msssh.exe`. The setup
`artifacts\installer\MiniSecureSSHClient-1.5.1-win-x64-setup.exe` is 5,923,871
bytes with SHA-256
`4a31bec37a201b5c43308c46e20cc0893e21e15696f1ab5c6fe71c1ba0b6a489`.

The release was published right after the commit:

```powershell
git push origin main
gh release create v1.5.1 --target main --title "MiniSecureSSHClient 1.5.1" --notes-file <release notes> "artifacts\installer\MiniSecureSSHClient-1.5.1-win-x64-setup.exe"
& "$c\build\mlc_win64.exe" tests\test_update.ml build\test_update.exe -I src -I $c
& build\test_update.exe --live
```

`https://github.com/MiniLangProject/MiniSecureSSHClient/releases/tag/v1.5.1`
is public, not a draft and not a pre-release, and its tag points at commit
`96a1aad`. The only asset is
`MiniSecureSSHClient-1.5.1-win-x64-setup.exe` (5,923,871 bytes); GitHub reports
`sha256:4a31bec37a201b5c43308c46e20cc0893e21e15696f1ab5c6fe71c1ba0b6a489`,
identical to the local file. The live metadata of `releases/latest` lagged
behind the new release for a few seconds and then reported 1.5.1; the
in-application update check ended with
`live release 1.5.1 asset=MiniSecureSSHClient-1.5.1-win-x64-setup.exe digest=64 chars`.

## 2026-12-26 — v1.5.2 setup launch, atomic export and Linux core

The Windows build used the MiniLang 1.3.46 and MiniGui checkouts under
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization`
(`$c` and `$g` respectively). From the repository root, `$out` was a fresh
temporary directory.

```powershell
$cc = Join-Path $c 'build/mlc_win64.exe'
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $c -I $g --subsystem windows --pack
& $cc tests/test_publishfile.ml "$out/test_publishfile.exe" -I src -I $c
& "$out/test_publishfile.exe" "$out/export-win-final"
& $cc tests/test_storage.ml "$out/test_storage.exe" -I src -I $c
& "$out/test_storage.exe" "$out/windows-storage.db"
& $cc tests/test_sftp.ml "$out/test_sftp.exe" -I src -I $c
& "$out/test_sftp.exe" 2223 $remote "$out/sftp-win"
```

The Windows publisher test held an existing test file open with no delete
sharing. The replacement failed and preserved its original bytes. A new
destination and a confirmed replacement succeeded, and no staged file
remained. The Windows vault and SFTP regressions passed.

An isolated source snapshot used the Windows binary, both MiniGui DLLs,
the language catalogues, license, README and version file in its publish
directory. From that snapshot:

```powershell
powershell.exe -NoProfile -File .\tools\build-installer.ps1 -CompilerRoot $c -MiniGuiRoot $g -SkipBuild
powershell.exe -NoProfile -File .\tools\verify-installer.ps1 -WorkDir "$out/installer-check"
$publish = (Resolve-Path 'artifacts/publish/win-x64').Path
powershell.exe -NoProfile -File .\tools\verify-key-ui.ps1 -Exe "$publish/msssh.exe" -OutDir "$out/key-ui-output" -AppData "$out/key-ui-data" -FixtureDir $fixtureDir
```

The installer rehearsal used a distinct per-user installation, start menu
group and test app data directory. It advanced the Inno Setup wizard through
Finish with the launch option selected. Its log shows a ShellExec of the
installed shortcut, and the client process started from the test installation.
Installer upgrade, shortcut startup and uninstall passed. The key-manager
GUI suite passed import, naming, protected PPK export and re-import, and
independently verified the OpenSSH and PPK outputs.

Linux ELF files were built with the same compiler and run in WSL2. `$linuxOut`
is the WSL path for `$out`, `$local` is a disposable Linux directory, and
`$remote` is a disposable directory belonging to the loopback OpenSSH
fixture account on port 2223.

```powershell
& $cc tests/test_storage.ml "$out/test-storage-linux" --target linux-x64 -I src -I $c
& $cc tests/test_sftp.ml "$out/test-sftp-linux" --target linux-x64 -I src -I $c
& $cc tests/test_publishfile.ml "$out/test-publish-linux" --target linux-x64 -I src -I $c
wsl.exe --exec "$linuxOut/test-storage-linux" "$local/storage.db"
wsl.exe --exec timeout 22s "$linuxOut/test-sftp-linux" 2223 $remote "$local/local"
wsl.exe --exec "$linuxOut/test-publish-linux" $exportDir
wsl.exe --exec stat -c '%a' "$exportDir/export.key"
& $cc "$out/pty-openssh.ml" "$out/pty-openssh-linux" --target linux-x64 -I src -I $c
wsl.exe --exec timeout 20s "$linuxOut/pty-openssh-linux" 127.0.0.1 2223 tester testpass
& $cc src/app/main.ml "$out/desktop-linux" --target linux-x64 -I src -I $c -I $g
```

The Linux vault test passed storage, key metadata, password change and
recovery. SFTP round-tripped 180,001 binary bytes with cancellation and
overwrite checks. The publisher test passed and the output mode was `600`.
The PTY probe reused `tests/test_session_thread.ml` with an OpenSSH prompt,
an output marker produced by `printf`, a resize and a clean close. The full
Linux desktop build advanced past SQLite and still fails on the Windows
WinHTTP binding in `app.update`; the GTK desktop is a separate milestone.

## 2026-12-26 — Linux release discovery

MiniLang 1.3.46 built the update tests for Windows x64 and Linux x64. The
Linux binary ran under WSL2 Ubuntu 24.04.4 with libcurl 8.5.0 and GIO. From
the client repository root, `$out` was a fresh temporary directory and
`$linuxOut` was its WSL path.

```powershell
$cc = Join-Path $c 'build/mlc_win64.exe'
& $cc tests/test_update.ml "$out/test_update.exe" -I src -I $c
& "$out/test_update.exe" --live
& $cc tests/test_update.ml "$out/test-update-linux" -I src -I $c --target linux-x64
wsl.exe --exec "$linuxOut/test-update-linux" --live
& $cc src/app/main.ml "$out/msssh-windows.exe" -I src -I $c -I $g --subsystem windows --pack
& $cc src/app/main.ml "$out/msssh-linux" -I src -I $c -I $g --target linux-x64
```

The offline suites passed version, digest, platform, draft, prerelease and
canonical URL checks. Windows found the official 1.5.1 setup and its
64-character SHA-256 digest. Linux fetched the same metadata and returned
no update candidate because it carries only the Windows setup. A second
Linux request with a 64-byte limit rejected the live response as oversized.
A valid Linux asset was accepted by the offline suite.

A temporary GIO probe pointed the HTTPS handler at a test recorder through
disposable XDG data and config directories. The probe passed
`update.openRelease` a version and an unrelated page string. The recorder
received only the canonical project release URL.

```powershell
& $cc "$out/test-open-release.ml" "$out/test-open-release" -I src -I $c --target linux-x64
wsl.exe --exec timeout 15s bash "$linuxOut/test-gio.sh" "$linuxOut/test-open-release"
```

The Windows packed application built. The Linux desktop build advanced
past the updater and stopped at `ui.app.SendMessageW`, imported from
`user32.dll`. The GTK shell and terminal controls remain part of the Linux
desktop milestone.

## 2026-12-26 — shared MiniGui desktop with the previous appearance

Built the same entry point as a Windows PE and Linux ELF with MiniLang 1.3.46.
Built the GTK library from the matching MiniGui working tree. Test data and
screenshots live in the scratch directory below. The native Windows libraries
and both language catalogues were copied beside the executables.

```powershell
$c = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML'
$g = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$cc = Join-Path $c 'build/mlc_win64.exe'
$q = Join-Path $env:TEMP 'msssh-shared-ui-175f'
$x = (wsl.exe --exec wslpath -a $q).Trim()

wsl.exe --cd $g --exec bash native/linux/build.sh $x
& $cc src/app/main.ml "$q/verified-msssh.exe" -I src -I $g -I $c --subsystem windows --no-object-pipeline
& $cc src/app/main.ml "$q/verified-msssh-linux" -I src -I $g -I $c --target linux-x64 --no-object-pipeline
& $cc src/app/main.ml "$q/packed-msssh.exe" -I src -I $g -I $c --subsystem windows --pack

powershell.exe -NoProfile -File tools/verify-language-ui.ps1 -Exe "$q/verified-msssh.exe" -OutDir "$q/verified-lang-shots" -AppData "$q/verified-lang-data"
powershell.exe -NoProfile -File tools/verify-language-ui.ps1 -Exe "$q/packed-msssh.exe" -OutDir "$q/packed-lang-shots" -AppData "$q/packed-lang-data"
powershell.exe -NoProfile -File tools/verify-key-ui.ps1 -Exe "$q/verified-msssh.exe" -OutDir "$q/verified-key-shots" -AppData "$q/verified-key-data" -FixtureDir (Join-Path (Get-Location) 'build/keyfile-fixtures')
wsl.exe --cd $x --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 desktop-smoke.py
wsl.exe --cd $x --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 desktop-transfer-smoke.py
powershell.exe -NoProfile -File "$q/windows-ssh-smoke.ps1" -Root $q

& $cc tests/test_i18n.ml "$q/windows-test_i18n.exe" -I src -I $g -I $c --no-object-pipeline
& "$q/windows-test_i18n.exe"
& $cc tests/test_i18n.ml "$q/linux-test_i18n" -I src -I $g -I $c --target linux-x64 --no-object-pipeline
wsl.exe --cd 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniSecureSSHClient' --exec xvfb-run -a "$x/linux-test_i18n"
& $cc tests/smoke_terminal.ml "$q/windows-smoke_terminal.exe" -I src -I $g -I $c --no-object-pipeline
& "$q/windows-smoke_terminal.exe"
& $cc tests/smoke_terminal.ml "$q/linux-smoke_terminal" -I src -I $g -I $c --target linux-x64 --no-object-pipeline
wsl.exe --cd 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniSecureSSHClient' --exec xvfb-run -a "$x/linux-smoke_terminal"
```

- Windows and Linux created and unlocked isolated vaults. Both connected to a
  disposable OpenSSH account on `127.0.0.1:2223`, ran a command entered through
  the terminal and opened the SFTP browser. The Windows run opened a copy of the
  Linux test vault and ended with clean shutdown.
- The Linux desktop checked the mandatory host-key prompt, native tab menu,
  settings and PTY resize from `28 113` to `23 89`. MiniGui handled the GTK
  controls over the same terminal surface used by the Windows build. The native
  Linux file picker selected a local fixture for SFTP upload. Its contents were
  read back from the loopback server and matched byte for byte.
- The Windows key workflow passed import, passphrase prompts, rename validation
  and both plain and encrypted exports. Python verified the key material in the
  exported OpenSSH and encrypted PPK containers against the fixture.
- Compared the dark Windows shell, settings and key dialogs with the prior
  Windows captures. The shared layout retains the previous button positions,
  spacing, tab actions, row colors and status indicators. Text rasterization
  and system dialog decorations vary with the platform.

## 2026-12-26 — v1.5.2 release packages

Built the release with the public Windows MiniLang 1.3.46 ZIP and its bundled
standard library. The ZIP SHA-256 matched the digest in GitHub asset metadata.
Both builds use MiniGui `875cb3afb70ec36e75db013ff802a7a1b8c9d67e`. The
Windows runtime DLLs and GTK library were rebuilt from that revision.

```powershell
$q = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991'
$g = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$compiler = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64'
$cc = Join-Path $compiler 'mlc.exe'
$x = (wsl.exe --exec wslpath -a $q).Trim()
gh release download v1.3.46 --repo MiniLangProject/MiniLangCompilerML --pattern 'MiniLangCompilerML-1.3.46-windows-x64.zip' --dir $q
& "$g/native/windows/build.ps1" -OutputDir "$q/win-native"
wsl.exe --cd $g --exec bash native/linux/build.sh "$x/linux-native"
& $cc src/app/main.ml "$q/win-build/msssh.exe" -I src -I $g -I $compiler --subsystem windows --pack
& $cc src/app/main.ml "$q/linux-build/msssh" -I src -I $g -I $compiler --target linux-x64 --no-object-pipeline
$iscc = Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
& $iscc '/DAppVersion=1.5.2' '/DAppVersionInfo=1.5.2.0' "/DSourceDir=$q/win-build" "/DOutputDir=$q/assets" (Join-Path (Get-Location) 'installer/MiniSecureSSHClient.iss')
python "$q/package-linux.py" (Get-Location).Path $g $q
powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$q/win-build" -WorkDir "$q/installer-verify"
powershell.exe -NoProfile -File tools/verify-key-ui.ps1 -Exe "$q/win-build/msssh.exe" -OutDir "$q/key-ui-shots" -AppData "$q/key-ui-data" -FixtureDir (Join-Path (Get-Location) 'build/keyfile-fixtures')
& $cc tests/test_update.ml "$q/test-update-win.exe" -I src -I $compiler --no-object-pipeline
& "$q/test-update-win.exe"
& $cc tests/test_update.ml "$q/test-update-linux" -I src -I $compiler --target linux-x64 --no-object-pipeline
wsl.exe --exec "$x/test-update-linux"
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-152-package.XXXXXX); printf "Extracted test directory %s\n" "$root"; tar -xzf "$1/assets/MiniSecureSSHClient-1.5.2-linux-x64.tar.gz" -C "$root"; cd "$root"; ldd MiniSecureSSHClient-1.5.2-linux-x64/msssh; xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 "$1/test-linux-package.py"' bash $x
```

The Inno Setup rehearsal used an isolated installation, Start menu group and
vault. Finish launched the installed application, upgrade preserved an
unmanaged file, and uninstall removed the test installation and shortcut.
The Windows key dialog and both platform-specific updater tests passed.

The Linux archive was extracted on an Ubuntu 24.04 x64 filesystem. In Xvfb
the packaged application created a vault, saved a profile, confirmed the server
host key, executed commands on the loopback SSH server, resized the PTY and
uploaded a file through the native SFTP picker. The uploaded bytes matched
the fixture. The settings dialog opened after switching back to Profiles.

The GitHub release was published at tag `v1.5.2` on client revision
`998bd3897b1a57a76dfa8bcc52560462bbcd09fe`. The public URLs for the Windows
setup, Linux archive and checksum file were downloaded independently and
matched the staged files byte for byte by SHA-256. The live updater selected
the correct v1.5.2 asset and its 64-character digest on both platforms.

```powershell
gh api repos/MiniLangProject/MiniSecureSSHClient/releases/latest
& "$q/test-update-win.exe" --live
wsl.exe --exec "$x/test-update-linux" --live
foreach ($name in 'MiniSecureSSHClient-1.5.2-win-x64-setup.exe','MiniSecureSSHClient-1.5.2-linux-x64.tar.gz','SHA256SUMS.txt') {
    curl.exe --fail --silent --show-error --location --retry 2 --max-time 40 --output "$q/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.5.2/$name"
    (Get-FileHash -LiteralPath "$q/public-download/$name" -Algorithm SHA256).Hash -eq (Get-FileHash -LiteralPath "$q/assets/$name" -Algorithm SHA256).Hash
}
```

## 2026-12-26 — README gallery on v1.5.2

Captured all seven windows from the packaged Windows v1.5.2 executable with
the German catalogue. The run used an isolated vault, two generated demo
keys, TEST-NET profile addresses and a loopback SSH peer on port 2223. Checked
the seven PNGs for completed window paints and reviewed the terminal output
for demo data before copying the gallery into `docs/images`.

```powershell
$out = 'C:\Users\nilsk\AppData\Local\Temp\msssh-screens-152-e6f7'
$exe = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991\win-build\msssh.exe'
powershell.exe -NoProfile -File tools/capture-screenshots.ps1 -Exe $exe -OutDir (Join-Path $out 'reviewed-gallery') -AppData (Join-Path $out 'appdata-reviewed') -Port 2223
```


## 2026-12-26 — SFTP connection progress and cancellation

Reproduced the reported behaviour in the v1.5.2 Windows executable. A local
Python relay passed the terminal connection through to the disposable OpenSSH
server on port 2223 and accepted the separate SFTP TCP connection without
sending a server greeting. The released client showed no file browser while
it waited.

The corrected Windows and Linux builds displayed the file browser while the
SSH connection was stalled. Cancel closed both the browser and the stalled
TCP connection within the two-second test deadline. On Windows the original
terminal executed a command after cancellation, retry loaded the remote
directory, and a later stalled dial reported its timeout inside the browser.
The Linux Xvfb run retried, uploaded through the native picker and read back
the exact bytes through the established terminal.

The regression harnesses used isolated application data. The local artifacts
directory below contains verify-sftp-startup.ps1, test-sftp-linux.py and the
loopback relay slow-ssh-relay.py.

```powershell
$out = Join-Path $env:TEMP 'msssh-sftp-fix-0bfd'
$release = Join-Path $env:TEMP 'msssh-release-152-b5e991'
$compiler = Join-Path $release 'compiler/MiniLangCompilerML-1.3.46-windows-x64'
$gui = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$cc = Join-Path $compiler 'mlc.exe'
$x = (wsl.exe --exec wslpath -a $out).Trim()
Copy-Item -Path "$release/win-build/*.dll" -Destination $out
Copy-Item -LiteralPath 'lang' -Destination $out -Recurse -Force
Copy-Item -LiteralPath "$release/linux-native/libminigui_gtk.so" -Destination $out
& $cc src/app/main.ml "$out/msssh-fixed.exe" -I src -I $compiler -I $gui --subsystem windows --no-object-pipeline
& $cc src/app/main.ml "$out/msssh-fixed-linux" -I src -I $compiler -I $gui --target linux-x64 --no-object-pipeline
powershell.exe -NoProfile -File "$out/verify-sftp-startup.ps1" -Work "$out/win-original-check" -Exe "$release/win-build/msssh.exe" -ExpectOld
powershell.exe -NoProfile -File "$out/verify-sftp-startup.ps1" -Work "$out/win-fixed-final" -Exe "$out/msssh-fixed.exe"
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 test-sftp-linux.py
```


The SFTP transfer suites passed on both platforms, including directory listing,
binary round trips, cancellation and overwrite checks. The catalogue tests
passed on both platforms with matching German and English keys and placeholders.

```powershell
& $cc tests/test_sftp.ml "$out/test-sftp-win.exe" -I src -I $compiler --no-object-pipeline
$remoteWin = (wsl.exe --user tester --exec mktemp -d /tmp/msssh-sftp-check-win.XXXXXX).Trim()
& "$out/test-sftp-win.exe" 2223 $remoteWin "$out/sftp-win-io"
& $cc tests/test_sftp.ml "$out/test-sftp-linux" -I src -I $compiler --target linux-x64 --no-object-pipeline
$remoteLinux = (wsl.exe --user tester --exec mktemp -d /tmp/msssh-sftp-check-linux.XXXXXX).Trim()
$local = (wsl.exe --exec mktemp -d /tmp/msssh-sftp-local-linux.XXXXXX).Trim()
wsl.exe --exec "$x/test-sftp-linux" 2223 $remoteLinux "$local/local"
& $cc tests/test_i18n.ml "$out/test-i18n-win.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-i18n-win.exe"
& $cc tests/test_i18n.ml "$out/test-i18n-linux" -I src -I $compiler --target linux-x64 --no-object-pipeline
wsl.exe --exec "$x/test-i18n-linux"
git diff --check
```


## 2026-12-26 — Live SSH and SFTP statistics

The model tests passed on Windows and Linux including per-direction payload
rates, idle traffic, RTT timeout and recovery, and a bounded two-minute
history. Both language tests passed, including German and English placeholder
matching. The Windows MCP protocol and HTTP regression tests passed.

The Windows UI run verified the order of the three toolbar buttons, a measured
SSH response, and command execution while the statistics window was open. A
throttled loopback SSH relay made the SFTP transfers slow enough to check
nonzero rates in the browser and in the dashboard. The native picker uploaded
and downloaded a test file and the round-trip SHA-256 matched. The Linux Xvfb
run found a rendered SSH RTT trace and a nonzero upload trace, executed
commands with the dashboard open and checked the uploaded bytes through the
terminal. The Windows SFTP startup regression passed cancellation, retry and
the timeout display with the same executable.

The two desktop harnesses and the throttled relay are in the local test
directory. All desktop tests used isolated vaults and the loopback SSH fixture
on port 2223.

```powershell
$out = Join-Path $env:TEMP 'msssh-stats-d3c4'
$release = Join-Path $env:TEMP 'msssh-release-152-b5e991'
$regression = Join-Path $env:TEMP 'msssh-sftp-fix-0bfd'
$gui = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$compiler = Join-Path $release 'compiler/MiniLangCompilerML-1.3.46-windows-x64'
$cc = Join-Path $compiler 'mlc.exe'
$x = (wsl.exe --exec wslpath -a $out).Trim()
Copy-Item -LiteralPath 'lang' -Destination $out -Recurse -Force
Copy-Item -Path "$release/win-build/*.dll" -Destination $out
Copy-Item -LiteralPath "$release/linux-native/libminigui_gtk.so" -Destination $out
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $compiler -I $gui --subsystem windows --no-object-pipeline
& $cc src/app/main.ml "$out/msssh-linux" -I src -I $compiler -I $gui --target linux-x64 --no-object-pipeline
powershell.exe -NoProfile -File "$out/verify-statistics.ps1" -Work "$out/win-gui-4" -Exe "$out/msssh.exe"
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 test-statistics-linux.py
powershell.exe -NoProfile -File "$regression/verify-sftp-startup.ps1" -Work "$out/win-sftp-regression" -Exe "$out/msssh.exe"
& $cc tests/test_metrics.ml "$out/test-metrics.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-metrics.exe"
& $cc tests/test_metrics.ml "$out/test-metrics-linux" -I src -I $compiler --target linux-x64 --no-object-pipeline
wsl.exe --exec "$x/test-metrics-linux"
& $cc tests/test_i18n.ml "$out/test-i18n.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-i18n.exe"
& $cc tests/test_i18n.ml "$out/test-i18n-linux" -I src -I $compiler --target linux-x64 --no-object-pipeline
wsl.exe --exec "$x/test-i18n-linux"
& $cc tests/test_mcp.ml "$out/test-mcp.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-mcp.exe"
& $cc tests/test_mcp_http.ml "$out/test-mcp-http.exe" -I src -I $compiler --no-object-pipeline
python tests/test_mcp_http.py "$out/test-mcp-http.exe"
git diff --check
```


The threaded SSH regression also passed with the local Paramiko fixture,
including interactive input, resize, graceful close and a burst larger than
the peer's receive window.

```powershell
python -u tests/interop/paramiko_server.py --port 2238
# In a separate PowerShell from the repository root
& $cc tests/test_session_thread.ml "$out/test-session-thread.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-session-thread.exe" 127.0.0.1 2238 tester testpass
```


## 2026-12-26 — v1.6.0 release packages

Built with the public MiniLang 1.3.46 Windows x64 compiler and rebuilt the
native Windows and GTK libraries from MiniGui
875cb3afb70ec36e75db013ff802a7a1b8c9d67e. The compiler ZIP was checked against
the GitHub release digest.

The Inno Setup rehearsal used an isolated installation, Start menu group and
vault. Finish launched the application. Upgrade preserved an unmanaged file,
and uninstall removed the test installation and shortcut. The packed Windows
application passed the toolbar and live SSH RTT checks and showed the SFTP
upload and download rates during a byte-identical file round trip.

The Linux archive was extracted on an Ubuntu 24.04 x64 WSL2 filesystem. All
shared libraries resolved. The packaged application opened the dashboard,
rendered the SSH RTT curve, accepted terminal input while the dashboard was
open and showed live SFTP upload throughput. The file received by the loopback
server matched the upload. The platform-specific updater suites passed.

```powershell
$out = Join-Path $env:TEMP 'msssh-release-160-78d3'
$previous = Join-Path $env:TEMP 'msssh-release-152-b5e991'
$gui = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$compiler = Join-Path $previous 'compiler/MiniLangCompilerML-1.3.46-windows-x64'
$cc = Join-Path $compiler 'mlc.exe'
$x = (wsl.exe --exec wslpath -a $out).Trim()
gh release view v1.3.46 --repo MiniLangProject/MiniLangCompilerML --json assets --jq '.assets[] | select(.name == "MiniLangCompilerML-1.3.46-windows-x64.zip") | {name,digest}'
Get-FileHash -LiteralPath "$previous/MiniLangCompilerML-1.3.46-windows-x64.zip" -Algorithm SHA256
& "$gui/native/windows/build.ps1" -OutputDir "$out/win-native"
wsl.exe --cd $gui --exec bash native/linux/build.sh "$x/linux-native"
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $compiler --subsystem windows --pack
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $compiler --target linux-x64 --no-object-pipeline
Copy-Item -LiteralPath "$out/win-native/minigui_desktop.dll","$out/win-native/minigui_extra.dll",'VERSION','README.md' -Destination "$out/win-build"
Copy-Item -LiteralPath 'lang' -Destination "$out/win-build" -Recurse
$iscc = Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
& $iscc '/DAppVersion=1.6.0' '/DAppVersionInfo=1.6.0.0' "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" (Join-Path (Get-Location) 'installer/MiniSecureSSHClient.iss')
python "$out/package-linux.py" (Get-Location).Path $gui $out
powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/installer-verify"
powershell.exe -NoProfile -File "$out/verify-statistics.ps1" -Work "$out/win-desktop" -Exe "$out/win-build/msssh.exe"
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-160-package.XXXXXX); printf "Extracted test directory %s\n" "$root"; tar -xzf "$1/assets/MiniSecureSSHClient-1.6.0-linux-x64.tar.gz" -C "$root"; cp "$1/test-linux-package.py" "$1/throttled-relay.py" "$root/"; cd "$root"; test "$(cat MiniSecureSSHClient-1.6.0-linux-x64/VERSION | tr -d "\r\n")" = 1.6.0; file MiniSecureSSHClient-1.6.0-linux-x64/msssh; ldd MiniSecureSSHClient-1.6.0-linux-x64/msssh > linux-dependencies.log; ldd MiniSecureSSHClient-1.6.0-linux-x64/libminigui_gtk.so >> linux-dependencies.log; if grep -F "not found" linux-dependencies.log; then exit 1; fi; xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 test-linux-package.py' bash $x
& $cc tests/test_update.ml "$out/test-update-win.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-update-win.exe"
& $cc tests/test_update.ml "$out/test-update-linux" -I src -I $compiler --target linux-x64 --no-object-pipeline
wsl.exe --exec "$x/test-update-linux"
```


The public v1.6.0 release points to client revision
692cf884600a835a13f08e45b69578641e08fb83. GitHub reported matching SHA-256
digests for all three draft assets. After publication the public Windows setup,
Linux archive and checksum manifest were downloaded and matched the staged
files byte for byte by SHA-256. After the anonymous latest-release response
refreshed, the live updater selected the matching v1.6.0 asset and its digest on
Windows and Linux.

```powershell
gh api repos/MiniLangProject/MiniSecureSSHClient/releases/latest
& "$out/test-update-win.exe" --live
wsl.exe --exec "$x/test-update-linux" --live
foreach ($name in 'MiniSecureSSHClient-1.6.0-win-x64-setup.exe','MiniSecureSSHClient-1.6.0-linux-x64.tar.gz','SHA256SUMS.txt') {
    curl.exe --fail --silent --show-error --location --retry 2 --max-time 40 --output "$out/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.6.0/$name"
    (Get-FileHash -LiteralPath "$out/public-download/$name" -Algorithm SHA256).Hash -eq (Get-FileHash -LiteralPath "$out/assets/$name" -Algorithm SHA256).Hash
}
```


## 2026-12-28 — Modal dialog visibility and owner recovery

With the released Windows v1.6.0 binary, moving the bottom of the main
window past the work area reproduced both reported failures. The Settings
dialog's Cancel button was below the desktop, and AI Access opened entirely
below it. The modal dialogs disabled input to the main window as expected.

The test used an isolated vault, a disposable OpenSSH account on loopback
port 2223 and a main window placed 218 pixels above the work-area boundary.
The corrected build opened each dialog fully within the active work area
three times and restored input after each dismissal. Settings was dismissed
both by Escape and by its Cancel button. AI Access was dismissed by Close.

The Windows and Linux MiniGui modal regression injected a callback error.
The failure propagated and the next dialog opened and closed normally. On
Windows the test also asserted that the owner was enabled immediately after
the failure. The corrected Linux client passed the Xvfb desktop walkthrough,
including the SSH terminal, SFTP upload and Settings.

```powershell
$root = Join-Path (Get-Location) '.msssh-dialog-check-316a'
$client = Join-Path $root 'client'
$mini = Join-Path $root 'minigui'
$tools = Join-Path $root 'verify'
$release = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-160-78d3'
$compiler = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64'
$cc = Join-Path $compiler 'mlc.exe'
powershell.exe -NoProfile -File "$tools/check-settings.ps1" -Exe "$release/win-build/msssh.exe" -Work "$tools/released-ai-check" -ExpectOffscreen -IncludeAi
Push-Location $client
& $cc src/app/main.ml "$tools/msssh-fixed.exe" -I src -I $mini -I $compiler --subsystem windows --no-object-pipeline
& $cc src/app/main.ml "$tools/msssh-fixed-linux" -I src -I $mini -I $compiler --target linux-x64 --no-object-pipeline
Pop-Location
& $cc "$mini/tests/minigui/modal_recovery.ml" "$tools/modal-recovery.exe" -I $mini -I $compiler --no-object-pipeline
& $cc "$mini/tests/minigui/modal_recovery.ml" "$tools/modal-recovery-linux" -I $mini -I $compiler --target linux-x64 --no-object-pipeline
& "$tools/modal-recovery.exe"
powershell.exe -NoProfile -File "$tools/check-settings.ps1" -Exe "$tools/msssh-fixed.exe" -Work "$tools/fixed-windows" -IncludeAi
wsl.exe --cd $tools --exec xvfb-run -a ./modal-recovery-linux
wsl.exe --cd $tools --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 test-linux-dialogs.py
```


## 2026-12-28 — v1.6.1 release packages

Built both x64 packages with MiniLang 1.3.46 from the client snapshot and
MiniGui 7d242c43cca7734eb088d02e8c4850833cb516ac. The MiniGui native sources
had no changes relative to 875cb3a, so the packages use the same Windows
and GTK runtime libraries as v1.6.0.

The Windows installer rehearsal passed launch on Finish, upgrade and
uninstall using an isolated installation and vault. The packed release
executable passed the Settings and AI Access edge-of-screen tests. Each
dialog opened three times, stayed in the work area and restored owner input
after dismissal. On Ubuntu 24.04 x64 under WSL2, the extracted Linux package
resolved all shared libraries and passed the terminal, live statistics,
SFTP upload and Settings walkthrough. The updater unit suites passed on
both platforms.

```powershell
$root = Join-Path (Get-Location) '.msssh-release-161-739c'
$source = Join-Path $root 'client'
$mini = Join-Path $root 'minigui'
$compiler = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64'
$cc = Join-Path $compiler 'mlc.exe'
$x = (wsl.exe --exec wslpath -a $root).Trim()
& $cc "$source/src/app/main.ml" "$root/win-build/msssh.exe" -I "$source/src" -I $mini -I $compiler --subsystem windows --pack
& $cc "$source/src/app/main.ml" "$root/linux-build/msssh" -I "$source/src" -I $mini -I $compiler --target linux-x64 --no-object-pipeline
$iscc = Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
& $iscc '/DAppVersion=1.6.1' '/DAppVersionInfo=1.6.1.0' "/DSourceDir=$root/win-build" "/DOutputDir=$root/assets" "$source/installer/MiniSecureSSHClient.iss"
powershell.exe -NoProfile -File "$source/tools/verify-installer.ps1" -PublishDir "$root/win-build" -WorkDir "$root/installer-verify"
powershell.exe -NoProfile -File "$root/check-settings.ps1" -Exe "$root/win-build/msssh.exe" -Work "$root/win-desktop" -IncludeAi
python "$root/package-linux.py" $source $mini $root
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-161-package.XXXXXX); printf "Extracted test directory %s\n" "$root"; tar -xzf "$1/assets/MiniSecureSSHClient-1.6.1-linux-x64.tar.gz" -C "$root"; cp "$1/test-linux-package.py" "$1/throttled-relay.py" "$root/"; cd "$root"; test "$(tr -d "\r\n" < MiniSecureSSHClient-1.6.1-linux-x64/VERSION)" = 1.6.1; file MiniSecureSSHClient-1.6.1-linux-x64/msssh; ldd MiniSecureSSHClient-1.6.1-linux-x64/msssh > linux-dependencies.log; ldd MiniSecureSSHClient-1.6.1-linux-x64/libminigui_gtk.so >> linux-dependencies.log; if grep -F "not found" linux-dependencies.log; then exit 1; fi; xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 test-linux-package.py' bash $x
& $cc "$source/tests/test_update.ml" "$root/test-update-win.exe" -I "$source/src" -I $compiler --no-object-pipeline
& "$root/test-update-win.exe"
& $cc "$source/tests/test_update.ml" "$root/test-update-linux" -I "$source/src" -I $compiler --target linux-x64 --no-object-pipeline
wsl.exe --exec "$x/test-update-linux"
```


The published v1.6.1 release points to client revision
fb80cb8724715932f02db088aa7ca5c33d552a55. GitHub reported matching SHA-256
digests for all three draft assets. The three public downloads matched the
tested files byte for byte by SHA-256. The live updater selected the matching
Windows or Linux v1.6.1 package and its 64-character digest.

```powershell
gh api repos/MiniLangProject/MiniSecureSSHClient/releases/latest
foreach ($name in 'MiniSecureSSHClient-1.6.1-win-x64-setup.exe','MiniSecureSSHClient-1.6.1-linux-x64.tar.gz','SHA256SUMS.txt') {
    curl.exe --fail --silent --show-error --location --retry 2 --max-time 40 --output "$root/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.6.1/$name"
    (Get-FileHash -LiteralPath "$root/public-download/$name" -Algorithm SHA256).Hash -eq (Get-FileHash -LiteralPath "$root/assets/$name" -Algorithm SHA256).Hash
}
& "$root/test-update-win.exe" --live
wsl.exe --exec "$x/test-update-linux" --live
```


## 2026-12-28 — English v1.6.1 README gallery

Captured eight windows from the published Windows v1.6.1 build using the
English catalogue, a temporary vault, TEST-NET profile addresses, generated
demo keys and a disposable OpenSSH peer. The Statistics capture displays
live throughput and totals from a real SFTP upload through a throttled
loopback relay. The capture script supplies English Yes/No captions to the
host-key prompt when Windows uses a different display language. The host-key
decision and client binaries are unchanged by the capture.

```powershell
$release = 'C:\Users\nilsk\Documents\alles mögliche\.msssh-release-161-739c'
$out = Join-Path $env:TEMP 'msssh-gallery-161-2eb8c'
# Start the disposable relay beside the release test harness first.
$port = [int](Get-Content -LiteralPath "$out/relay/port")
powershell.exe -NoProfile -File tools/capture-screenshots.ps1 -Exe "$release/win-build/msssh.exe" -OutDir "$out/gallery" -AppData "$out/appdata" -Port $port
```


The eight public gallery PNGs at fa81bc597eac4704cb1f74b207b41dad05d28721
matched the local captures. The public README linked the Statistics image.

## 2026-12-28 — Session toolbar AI permission caption

The Windows app test opened the session toolbar in an isolated vault against
the disposable localhost SSH peer. The denied caption appeared immediately,
the AI Access dialog still opened, and the button moved to a second toolbar
row at a narrow window width. The Linux Xvfb app test opened a terminal,
rendered Statistics, uploaded a file via SFTP and opened Settings.

A probe built the same caption and permission-update functions with native
MiniGui controls on Windows and Linux. It used in-memory MCP grant state
without opening an MCP listener. Both builds showed all three German and
English captions, updated the selected session after an override or
revocation, and showed denied when the approval generation was stale.
The catalogue parity test passed.

```powershell
$out = Join-Path $env:TEMP 'msssh-ai-caption-19fe'
$compiler = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64'
$gui = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$cc = Join-Path $compiler 'mlc.exe'
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $gui -I $compiler --subsystem windows --no-object-pipeline
& $cc src/app/main.ml "$out/msssh-linux" -I src -I $gui -I $compiler --target linux-x64 --no-object-pipeline
powershell.exe -NoProfile -File "$out/verify-caption-windows.ps1" -Exe "$out/msssh.exe" -Work "$out/win-gui-b" -IncludeAi
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 test-caption-linux.py
& $cc "$out/probe/caption-probe.ml" "$out/caption-probe.exe" -I "$out/probe/src" -I $gui -I $compiler --no-object-pipeline
& $cc "$out/probe/caption-probe.ml" "$out/caption-probe-linux" -I "$out/probe/src" -I $gui -I $compiler --target linux-x64 --no-object-pipeline
Push-Location $out
& "$out/caption-probe.exe"
Pop-Location
wsl.exe --cd $out --exec xvfb-run -a ./caption-probe-linux
& $cc tests/test_i18n.ml "$out/test-i18n.exe" -I src -I $compiler --no-object-pipeline
& "$out/test-i18n.exe"
```


## 2026-12-29 — v1.6.2 MCP recovery and release packages

An isolated instance of the installed Windows v1.6.1 binary returned HTTP
404 for GET /, then timed out after a connect-and-close probe despite still
owning the listening port. Cycling AI mode off and back to read restored
HTTP 404. The same test with the packed v1.6.2 binary returned 404 at all
three checkpoints. No production vault or remote server was used.

The protocol, translation catalogue and updater tests passed on Windows
and Linux x64. The HTTP regression passed repeatedly on both systems with
an empty port probe, incomplete headers and body, malformed input, a split
request, a stalled connection, and a reset during an authenticated reply.
The next ping retained its grant. Token replacement and listener restart
also passed.

The Windows and Linux GUI tests used disposable vaults and a loopback
OpenSSH test session. A local test client requested initialization after
a port probe and received a session ID after the GUI approval. Both
applications reported 1.6.2, accepted the initialized notification and
returned the correct session.list results after granting read/write and
revoking access. The Linux GUI test also rejected the old token after AI
mode was cycled. The Windows test verified the three German button captions
against the live session list. The earlier Settings and AI dialog tests
passed, including a narrow terminal window.

The packages use MiniLang 1.3.46 and unchanged MiniGui 7d242c4 runtime
libraries from the v1.6.1 staging directory. The extracted Ubuntu 24.04
WSL2 package resolved its dependencies, resized the SSH terminal, rendered
the RTT and SFTP graphs, uploaded a file with byte-identical contents and
opened Settings. The first Windows installer rehearsal failed its
post-upgrade launch check. Two fresh rehearsals of the same binaries
passed Finish, upgrade, launch and uninstall.
A separate isolated upgrade from the v1.6.1 release binary to v1.6.2
matched the packaged executable hash. The hidden shortcut launches did
not expose MainWindowTitle, so the final rehearsal enumerated the test
process's own windows. The unlock dialog was present on three consecutive
launches. A separate interactive launch created a test vault, opened
Settings three times and restored input after each dismissal.

```powershell
$out = Join-Path $env:TEMP 'msssh-mcp-161-753c'
$last = Join-Path $env:TEMP 'msssh-ai-caption-19fe'
$ccRoot = 'C:\Users\nilsk\AppData\Local\Temp\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64'
$gui = 'K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui'
$cc = "$ccRoot/mlc.exe"
powershell.exe -NoProfile -File "$out/verify-mcp.ps1" -Exe "C:\Program Files\MiniSecureSSHClient\msssh.exe" -Work "$out/win-installed" -ExpectOld
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $ccRoot --subsystem windows --pack
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item lang/*.json "$out/lang"
Copy-Item README.md,VERSION "$out/win-build"
foreach ($test in 'test_mcp','test_mcp_http','test_update','test_i18n') {
    $base = $test.Replace('_','-')
    & $cc "tests/$test.ml" "$out/$base-win.exe" -I src -I $ccRoot --no-object-pipeline
    & $cc "tests/$test.ml" "$out/$base-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
    if ($test -ne 'test_mcp_http') {
        & "$out/$base-win.exe"
        wsl.exe --cd $out --exec "./$base-linux"
    }
}
Copy-Item tests/test_mcp_http.py "$out/test_mcp_http.py"
foreach ($n in 1..3) { py -3.14 tests/test_mcp_http.py "$out/test-mcp-http-win.exe" }
wsl.exe --cd $out --exec bash -c 'set -e; for iteration in 1 2 3; do python3 test_mcp_http.py ./test-mcp-http-linux; done'
powershell.exe -NoProfile -File "$out/verify-mcp.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-fixed"
powershell.exe -NoProfile -File "$last/verify-caption-windows.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-desktop" -IncludeAi
powershell.exe -NoProfile -File "$out/verify-handshake.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-handshake"
$iscc = Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
& $iscc '/DAppVersion=1.6.2' '/DAppVersionInfo=1.6.2.0' "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss"
foreach ($dir in 'installer-verify','installer-check2','installer-check3') {
    powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/$dir"
}
powershell.exe -NoProfile -File "$out/upgrade-test/tools/test-upgrade.ps1" -PublishDir "$out/win-build" -WorkDir "$out/upgrade-check2"
py -3.14 "$out/package-linux.py" $PWD.Path $gui $out
$x = (wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-162-package.XXXXXX); printf "Extracted test directory %s\n" "$root"; echo "$root" > "$1/linux-test-dir"; tar -xzf "$1/assets/MiniSecureSSHClient-1.6.2-linux-x64.tar.gz" -C "$root"; cp "$1/test-linux-package.py" "$1/throttled-relay.py" "$root/"; cd "$root"; test "$(tr -d "\r\n" < MiniSecureSSHClient-1.6.2-linux-x64/VERSION)" = 1.6.2; file MiniSecureSSHClient-1.6.2-linux-x64/msssh; ldd MiniSecureSSHClient-1.6.2-linux-x64/msssh > linux-dependencies.log; ldd MiniSecureSSHClient-1.6.2-linux-x64/libminigui_gtk.so >> linux-dependencies.log; if grep -F "not found" linux-dependencies.log; then exit 1; fi; xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 test-linux-package.py' bash $x
$root = (Get-Content "$out/linux-test-dir").Trim(); $x = (wsl.exe --exec wslpath -a $out).Trim(); wsl.exe --exec bash -c 'set -e; cd "$1"; cp "$2/test-linux-mcp.py" .; xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 test-linux-mcp.py' bash $root $x
```


## 2026-12-29 — v1.6.2 public release checks

The annotated tag resolves to bfddb9d702a89799ecb949df8f81c1bd7afa95e6.
All three draft assets matched their local sizes and SHA-256 digests.
GitHub marked v1.6.2 as the latest stable release. Each public download
matched the corresponding tested file. Both live updater tests selected
the correct v1.6.2 platform asset and returned a 64-character digest.

```powershell
$out = Join-Path $env:TEMP 'msssh-mcp-161-753c'
$slug = 'MiniLangProject/MiniSecureSSHClient'
git ls-remote origin refs/heads/main refs/tags/v1.6.2 'refs/tags/v1.6.2^{}'
$ErrorActionPreference='Stop'
$meta=gh release view v1.6.2 --repo $slug --json databaseId,isDraft,tagName | ConvertFrom-Json
if ($meta.tagName -ne 'v1.6.2') {throw 'Draft tag mismatch'}
$r=gh api "repos/$slug/releases/$($meta.databaseId)" | ConvertFrom-Json
if ($r.assets.Count -ne 3 -or $r.tag_name -ne 'v1.6.2' -or $r.prerelease) {throw 'Release metadata unexpected'}
foreach ($filename in 'MiniSecureSSHClient-1.6.2-linux-x64.tar.gz','MiniSecureSSHClient-1.6.2-win-x64-setup.exe','SHA256SUMS.txt') {
  $asset = $r.assets | Where-Object name -eq $filename
  $expected=Get-Item "$out/assets/$filename"
  $hash=(Get-FileHash $expected.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($asset.state -ne 'uploaded' -or $asset.size -ne $expected.Length -or $asset.digest -ne ('sha256:'+$hash)) {throw "GitHub digest, state or size mismatch for $filename"}
  Write-Host "Verified $filename $hash"
}
$ErrorActionPreference='Stop'
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if ($latest.tag_name -ne 'v1.6.2' -or $latest.draft -or $latest.prerelease) {throw 'Not latest'}
Write-Output "Latest release $($latest.html_url)"
foreach ($name in 'MiniSecureSSHClient-1.6.2-win-x64-setup.exe','MiniSecureSSHClient-1.6.2-linux-x64.tar.gz','SHA256SUMS.txt') {
    curl.exe --fail --silent --show-error --location --retry 2 --max-time 40 --output "$out/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.6.2/$name"
    if ($LASTEXITCODE -ne 0 -or (Get-FileHash "$out/public-download/$name" -Algorithm SHA256).Hash -ne (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash) {throw "Public download mismatch $name"}
    Write-Output "PASS public download SHA-256 $name"
}
$x=(wsl.exe --exec wslpath -a $out).Trim()
& "$out/test-update-win.exe" --live *> "$out/updater-win.log"; $win=$LASTEXITCODE; Get-Content "$out/updater-win.log" -Tail 6
wsl.exe --exec "$x/test-update-linux" --live *> "$out/updater-linux.log"; $linux=$LASTEXITCODE; Get-Content "$out/updater-linux.log" -Tail 6
if ($win -ne 0 -or $linux -ne 0 -or -not (Select-String -Quiet -SimpleMatch -Pattern 'live release 1.6.2 asset=MiniSecureSSHClient-1.6.2-win-x64-setup.exe digest=64' "$out/updater-win.log") -or -not (Select-String -Quiet -SimpleMatch -Pattern 'live release 1.6.2 asset=MiniSecureSSHClient-1.6.2-linux-x64.tar.gz digest=64' "$out/updater-linux.log")) {throw 'Updater results not current'}
```

## 2026-12-29 — Session log browser and MCP console contents

Local builds used MiniLang 1.3.46 and MiniGui `7d242c4`. Both x64
applications compiled. The fixtures used new, isolated vaults. No personal
logs or remote accounts were used.

```powershell
$ccRoot = "$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc = "$ccRoot\mlc.exe"
$gui = "K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$out = "$env:TEMP\msssh-log-view-b6c1"
git -C "$gui" rev-parse --short HEAD
Copy-Item lang/*.json "$out/lang"
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $gui -I $ccRoot --subsystem windows
& $cc src/app/main.ml "$out/msssh-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline
& $cc src/tools/logdump.ml "$out/logdump-win.exe" -I src -I $ccRoot --no-object-pipeline
& $cc src/tools/logdump.ml "$out/logdump-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
foreach ($test in 'test_logcatalog','test_sessionlog','test_i18n','test_mcp') {
  $base = $test.Replace('_','-')
  & $cc "tests/$test.ml" "$out/$base-win.exe" -I src -I $ccRoot --no-object-pipeline
  & $cc "tests/$test.ml" "$out/$base-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
}
& "$out/test-logcatalog-win.exe" "$out/win-c"
wsl.exe --cd $out --exec ./test-logcatalog-linux ./linux-c
Push-Location $out
& ./test-sessionlog-win.exe check-win.db
& ./test-i18n-win.exe
& ./test-mcp-win.exe
wsl.exe --cd $out --exec ./test-sessionlog-linux check-linux.db
wsl.exe --cd $out --exec ./test-i18n-linux
wsl.exe --cd $out --exec ./test-mcp-linux
Pop-Location
```

All four suites passed on both platforms. The catalogue test checks an
empty directory, 100 sessions sorted by millisecond, profiles that no
longer exist, legacy timestamps, UTF-8 across page boundaries, appends,
MCP command and result contents, malformed files and locked vaults.
The translation check caught a missing comma during development. Both
catalogues loaded and passed parity after correction.

Additional local automation used the MiniGui desktop libraries next to
the executables, temporary application data directories and loopback
OpenSSH on port 2223. These UI scripts and screenshots are local test
artifacts outside the repository. The Windows tests used German and
Linux ran in English on WSL with Xvfb.

```powershell
powershell.exe -NoProfile -File "$out/test-win.ps1" -Exe "$out/msssh.exe" -Work "$out/ui-4"
powershell.exe -NoProfile -File "$out/test-live.ps1" -Exe "$out/msssh.exe" -Work "$out/live-3"
powershell.exe -NoProfile -File "$out/test-mcp-logs.ps1" -Exe "$out/msssh.exe" -Work "$out/mcp-3"
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 test-linux.py
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 test-linux-ai-logs.py
# $testPassword is the throwaway vault password from the earlier mcp-2 run.
Push-Location $out
$data = "mcp-2/MiniSecureSSHClient"
$name = (Get-ChildItem "$data/logs/*.mslog" | Select-Object -First 1).Name
$dump = $testPassword | & ./logdump-win.exe "$data/vault.db" "$data/logs/$name"
Pop-Location
wsl.exe --cd $out --exec python3 test-dump.py
git diff --check
```

- Both GUIs opened the overview, filtered by profile, opened a log,
  displayed multiple pages and returned to the profile list. Windows
  covered the open button, Enter, reverse order, a malformed file and a
  narrow window. Linux covered double-click. The empty-list and narrow
  layout failures found on the first Windows runs were fixed and retested.
- The Windows MCP test denied a write under a read grant. After an
  explicit write grant the log showed the accepted command and response.
  It excluded the blocked command, the login password and manual input
  typed after the read. Refresh displayed a second write while the viewer
  was open. Switching to the terminal cleared the detail control.
- On Linux, an accepted UTF-8 command and two identical reads produced
  three distinct entries. The command and both results matched the
  decrypted text. A separate CLI check read the same Windows test log
  on both platforms. The CLI now accepts and wipes the byte buffer
  returned by the compiler's console password reader.

## 2026-12-29 — v1.7.0 release builds

The packed Windows x64 build and the extracted Linux x64 package passed
the isolated log viewer and SSH/MCP checks. Both used MiniLang 1.3.46
and the unchanged MiniGui 7d242c4 runtime files from v1.6.2. All seven
test suites below passed on both platforms. The Linux GUI ran in WSL
under Xvfb. Its dependencies resolved and two identical reads produced
two entries matching the returned console text.

The Windows installer rehearsal passed launch from Finish, reinstall
and uninstall. A separate disposable v1.6.2 installation upgraded to
v1.7.0. The installed executable matched the new build and showed the
unlock dialog on three launches. The interactive Settings test passed.
The installer rehearsals use an isolated AppId and a per-user location.
The local automation from the preceding log tests was updated for the
release version, fixture directories and extracted package path.

```powershell
$ccRoot = "$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc = "$ccRoot\mlc.exe"
$gui = "K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$prev = "$env:TEMP\msssh-mcp-161-753c"
$out = "$env:TEMP\msssh-release-170-bc47"
$iscc = Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
Copy-Item "$prev/win-build/minigui_desktop.dll","$prev/win-build/minigui_extra.dll" "$out/win-build"
Copy-Item "$prev/linux-native/libminigui_gtk.so" "$out/linux-native"
Copy-Item "$prev/package-linux.py" "$out"
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item lang/*.json "$out/lang"
Copy-Item README.md,VERSION "$out/win-build"
Copy-Item tests/test_mcp_http.py "$out"
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $ccRoot --subsystem windows --pack
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline
& $cc src/tools/logdump.ml "$out/logdump-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
& $iscc '/DAppVersion=1.7.0' '/DAppVersionInfo=1.7.0.0' "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss"
py -3.14 "$out/package-linux.py" $PWD.Path $gui $out
foreach($test in 'test_logcatalog','test_sessionlog','test_i18n','test_mcp','test_mcp_http','test_update','test_storage') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$out/$binary" -I src -I $ccRoot @extra --no-object-pipeline *> "$out/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$out/$binary.build.log" -Tail 10; throw "Could not compile $binary"}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_sessionlog' -or $test -eq 'test_storage'){$params=@("./$base-$target.db")}
    Push-Location $out
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $out --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $out --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; throw "FAIL $binary"}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
powershell.exe -NoProfile -File "$out/test-win.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-gui"
if ($LASTEXITCODE -ne 0) {throw 'Windows GUI check failed'}
powershell.exe -NoProfile -File "$out/test-mcp-logs.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-mcp"
if ($LASTEXITCODE -ne 0) {throw 'Windows MCP check failed'}
powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/installer-check"
if ($LASTEXITCODE -ne 0) {throw 'Windows setup rehearsal failed'}
powershell.exe -NoProfile -File "$out/upgrade-test/tools/test-upgrade.ps1" -PublishDir "$out/win-build" -WorkDir "$out/upgrade-check"
if ($LASTEXITCODE -ne 0) {throw 'Windows upgrade rehearsal failed'}
$sha = foreach($name in 'MiniSecureSSHClient-1.7.0-linux-x64.tar.gz','MiniSecureSSHClient-1.7.0-win-x64-setup.exe'){
  (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $name
}
[IO.File]::WriteAllText("$out/assets/SHA256SUMS.txt",($sha -join "`n")+"`n",[Text.Encoding]::ASCII)
Get-Content "$out/assets/SHA256SUMS.txt"
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-170-package.XXXXXX); echo "$root" > "$1/linux-test-dir"; tar -xzf "$1/assets/MiniSecureSSHClient-1.7.0-linux-x64.tar.gz" -C "$root"; cp -r "$1/linux-fixture" "$1/test-linux.py" "$1/test-linux-ai-logs.py" "$1/logdump-linux" "$root/"; cd "$root"; test "$(tr -d "\r\n" < MiniSecureSSHClient-1.7.0-linux-x64/VERSION)" = 1.7.0; file MiniSecureSSHClient-1.7.0-linux-x64/msssh; ldd MiniSecureSSHClient-1.7.0-linux-x64/msssh > linux-dependencies.log; ldd MiniSecureSSHClient-1.7.0-linux-x64/libminigui_gtk.so >> linux-dependencies.log; if grep -F "not found" linux-dependencies.log; then exit 1; fi; for script in test-linux.py test-linux-ai-logs.py; do xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 "$script"; done; cp linux-overview.png linux-ai-logs.png "$1/"' bash $x
```

## 2026-12-29 — v1.7.0 public release checks

The annotated tag resolves to `4d50d9281bdb5aabdff2b0a1e676d3f66bfffcaa`.
The GitHub draft matched the local file lengths and SHA-256 digests.
GitHub marked v1.7.0 as the latest stable release. Both public packages
and the checksum file matched the tested files. The first Windows
updater request still returned v1.6.2. On retry both live checks selected
the v1.7.0 package for their platform with a 64-character digest.

```powershell
$out = Join-Path $env:TEMP 'msssh-release-170-bc47'
$slug = 'MiniLangProject/MiniSecureSSHClient'
$ErrorActionPreference = 'Stop'
git ls-remote origin refs/heads/main refs/tags/v1.7.0 'refs/tags/v1.7.0^{}'
$meta = gh release view v1.7.0 --repo $slug --json databaseId,isDraft,tagName | ConvertFrom-Json
if (!$meta.isDraft -or $meta.tagName -ne 'v1.7.0') {throw 'Unexpected draft state'}
$r = gh api "repos/$slug/releases/$($meta.databaseId)" | ConvertFrom-Json
if ($r.assets.Count -ne 3 -or $r.tag_name -ne 'v1.7.0' -or $r.prerelease -or !$r.draft) {throw 'Unexpected release metadata'}
foreach ($name in 'MiniSecureSSHClient-1.7.0-linux-x64.tar.gz','MiniSecureSSHClient-1.7.0-win-x64-setup.exe','SHA256SUMS.txt') {
  $asset = $r.assets | Where-Object name -eq $name
  $local = Get-Item "$out/assets/$name"
  $hash=(Get-FileHash $local.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($asset.state -ne 'uploaded' -or $asset.size -ne $local.Length -or $asset.digest -ne ('sha256:'+$hash)) {throw "GitHub digest, state or size mismatch for $name"}
  Write-Output "Verified $name $hash"
}
gh release edit v1.7.0 --repo $slug --draft=false --latest
if ($LASTEXITCODE -ne 0) {throw 'Publish failed'}
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if ($latest.tag_name -ne 'v1.7.0' -or $latest.draft -or $latest.prerelease -or $latest.assets.Count -ne 3) {throw 'Not latest'}
Write-Output "Latest release $($latest.html_url)"
foreach ($name in 'MiniSecureSSHClient-1.7.0-win-x64-setup.exe','MiniSecureSSHClient-1.7.0-linux-x64.tar.gz','SHA256SUMS.txt') {
  curl.exe --fail --silent --show-error --location --retry 2 --max-time 50 --output "$out/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.7.0/$name"
  if ($LASTEXITCODE -ne 0 -or (Get-FileHash "$out/public-download/$name" -Algorithm SHA256).Hash -ne (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash) {throw "Public download mismatch $name"}
  Write-Output "PASS public download SHA-256 $name"
}
$x=(wsl.exe --exec wslpath -a $out).Trim()
& "$out/test-update-win.exe" --live *> "$out/updater-win.log"; $win=$LASTEXITCODE; Get-Content "$out/updater-win.log" -Tail 6
wsl.exe --exec "$x/test-update-linux" --live *> "$out/updater-linux.log"; $linux=$LASTEXITCODE; Get-Content "$out/updater-linux.log" -Tail 6
if ($win -ne 0 -or $linux -ne 0 -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.0 asset=MiniSecureSSHClient-1.7.0-win-x64-setup.exe digest=64' "$out/updater-win.log") -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.0 asset=MiniSecureSSHClient-1.7.0-linux-x64.tar.gz digest=64' "$out/updater-linux.log")) {throw 'Updater results not current'}
```

## 2026-12-29 — v1.7.0 desktop audit

Product code at `f50289c` matches `v1.7.0`. Windows passed the 16
suites in the loop and the separate SFTP suite. Linux on WSL passed
the same tests with the publish destination on ext4. On the 9p mount
at /mnt/c, the Linux publish test failed with native error 22 twice.
The SSH peer was the isolated loopback fixture on port 2223. All test
files and profiles were disposable.

- Replacing 0600 files via SFTP produced a 0644 local download and a
  0664 server file in two runs. Contents matched. With umask 0022, the
  Linux test application data and logs directories had mode 0755, and
  the database and log file had mode 0644 inside a private test root.
- A 2 MiB SFTP upload/download took 52/109 ms through the local relay
  with no extra delay. Adding 20 ms per direction yielded 2835/2880
  and 2825/2893 ms. Reducing the chunk to 32512 in a separate temporary
  build gave inconclusive loopback results.
- Both platforms reused the deleted profile ID 1. The Windows viewer
  displayed the replacement profile name above the former connection.
  The log catalogue ignored a directory named folder.mslog but password
  change failed on it. Reading three lines of a 24-row terminal with
  three populated rows at the top returned empty text. Reading 24
  returned all three. Three 2000-line reads of the 160-column fixture
  took 407 ms on Windows and 423 ms on Linux, producing 241878 bytes each.
- The first scan of 1000 newly written logs took 2718 ms on Windows
  and 4 ms on ext4. Two repeats took 63/62 and 3/3 ms respectively.
  The 100 additional 64 KiB console entries in one file used 6561600
  bytes. Password change and subsequent journal recovery for these
  1001 files took 9047/17422 ms on Windows and 13848/22290 ms on Linux.
- In the packaged Windows GUI the open button appeared after 1095 ms
  on the first pass, then 63–97 ms. Rounds 2–15 showed 64.5–65.0 MiB
  of private bytes and 279 handles after returning to Profiles.
- The other observations in the local report on profile edits, tab
  reconnection, tool approval deadlines, partial typing and cancellation
  during upload preparation are source review findings only.

The local audit folder holds the temporary benchmarks and UI automation
outside the product repository. Each run uses fresh directories.

```powershell
$ccRoot = "$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc = "$ccRoot\mlc.exe"
$gui = "K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$stage = "$env:TEMP\msssh-release-170-bc47"
$out = "$env:TEMP\msssh-audit-170-408b"
git diff --stat v1.7.0..HEAD
Copy-Item lang/*.json "$out/lang"
Copy-Item tests/test_mcp_http.py "$out"
Copy-Item "$stage/win-build/*.dll","$stage/linux-native/libminigui_gtk.so" "$out"
foreach($test in 'test_logcatalog','test_sessionlog','test_i18n','test_mcp','test_mcp_http','test_update','test_storage','test_vault','test_sqlite','test_metrics','test_probe','test_sudo','test_vt','test_keymap','test_scrollbar','test_publishfile') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$out/$binary" -I src -I $gui -I $ccRoot @extra --no-object-pipeline *> "$out/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$out/$binary.build.log" -Tail 10; Write-Output "BUILD FAILED $binary"; continue}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_publishfile'){New-Item -ItemType Directory -Path "$out/$target-pub" | Out-Null; $params=@("./$target-pub")}
    if($test -in 'test_sessionlog','test_storage','test_vault','test_sqlite'){$params=@("./$base-$target.db")}
    Push-Location $out
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $out --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $out --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; Write-Output "FAIL $binary"; continue}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
$root=(wsl.exe --exec mktemp -d /tmp/msssh-audit-170.XXXXXXXX).Trim()
$remote=(wsl.exe --user tester --exec mktemp -d /tmp/msssh-audit-170-sftp.XXXXXXXX).Trim()
$winremote=(wsl.exe --user tester --exec mktemp -d /tmp/msssh-audit-170-win.XXXXXXXX).Trim()
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --cd $out --exec findmnt -T . -no FSTYPE,TARGET
wsl.exe --cd $out --exec ./test-publishfile-linux "$x/linux-pub"
wsl.exe --cd $root --exec findmnt -T . -no FSTYPE,TARGET
wsl.exe --cd $root --exec mkdir test-publish2
wsl.exe --cd $root --exec "$x/test-publishfile-linux" "$root/test-publish2"
& $cc tests/test_sftp.ml "$out/test-sftp-win.exe" -I src -I $ccRoot --no-object-pipeline
& "$out/test-sftp-win.exe" 2223 $winremote "$out/win-sftp"
& $cc tests/test_sftp.ml "$out/test-sftp-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
& $cc "$out/measure_sftp.ml" "$out/measure-sftp-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
wsl.exe --exec cp "$x/test-sftp-linux" "$x/measure-sftp-linux" "$root/"
wsl.exe --cd $root --exec ./test-sftp-linux 2223 $remote ./test
wsl.exe --user tester --exec chmod 600 "$remote/fixture.bin"
wsl.exe --exec chmod 600 "$root/test-download.bin"
wsl.exe --user tester --exec stat -c '%a %s %n' "$remote/fixture.bin"
wsl.exe --exec stat -c '%a %s %n' "$root/test-download.bin"
wsl.exe --cd $root --exec ./measure-sftp-linux 2223 $remote ./test
wsl.exe --user tester --exec stat -c '%a %s %n' "$remote/fixture.bin"
wsl.exe --exec stat -c '%a %s %n' "$root/test-download.bin"
& $cc "$out/measure_sftp.ml" "$out/measure-sftp-alt" -I "$out/variant-src" -I $ccRoot --target linux-x64 --no-object-pipeline
wsl.exe --exec cp "$x/measure-sftp-alt" "$root/"
foreach($file in 'measure-sftp-alt','measure-sftp-linux','measure-sftp-alt','measure-sftp-linux','measure-sftp-alt'){
  wsl.exe --cd $root --exec "./$file" 2223 $remote ./test
}
wsl.exe --cd $root --exec python3 "$x/measure_latency.py" "$remote"
& $cc "$out/measure_logs.ml" "$out/measure-logs-win.exe" -I src -I $ccRoot --no-object-pipeline
& $cc "$out/measure_logs.ml" "$out/measure-logs-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
wsl.exe --exec cp "$x/measure-logs-linux" "$root/"
& "$out/measure-logs-win.exe" "$out/bench-win"
wsl.exe --cd $root --exec ./measure-logs-linux ./bench-linux
& $cc "$out/behavior.ml" "$out/behavior-win.exe" -I src -I $gui -I $ccRoot --no-object-pipeline
& $cc "$out/behavior.ml" "$out/behavior-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline
& "$out/behavior-win.exe" "$out/behavior-win"
wsl.exe --cd $out --exec ./behavior-linux "$root/behavior-linux"
wsl.exe --cd $root --exec bash -c 'umask; stat -c "%a %n" behavior-linux behavior-linux/vault.db behavior-linux/logs behavior-linux/logs/1-1780149800000-0123456789abcdef.mslog'
powershell.exe -NoProfile -File "$out/measure-ui.ps1" -Exe "$stage/win-build/msssh.exe" -Work "$out/ui-bench"
powershell.exe -NoProfile -File "$out/profile-history.ps1" -Exe "$stage/win-build/msssh.exe" -Work "$out/history"
```

## 2026-12-29 · Post-1.7.0 audit remediation

Working tree based on f50289c, MiniGui 7d242c4, official MiniLang 1.3.46.
Windows x64 and Linux x64 under WSL. All vaults and SSH accounts used
for validation were disposable fixtures. The existing test SSH peer was
restricted to loopback port 2223. No release or installation was performed.

- All 16 headless suites and the separate SFTP suite passed on each platform.
  Focused reruns covered the subsequent changes to storage, permissions,
  log preferences, recovery, terminal extraction and translations. The
  Windows and Linux desktop builds succeeded. Early builds caught missing
  local declarations around synchronized blocks, corrected before UI tests.
- Profile tests covered non-reuse, target changes, retained credentials on
  an unchanged target and rollback of an injected secret-write failure. The
  original Windows audit fixture with a reused ID showed **Profil #1** over
  the correct historical event. In the Linux UI a username change cleared
  the synthetic password. Duplicate and reconnect left the original SSH
  tab active. The viewer retained the original encrypted name.
- Full MCP writes and reads passed with native Windows controls and GTK
  under Xvfb. The Linux reader verified repeated identical reads. The
  Windows walkthrough checked refresh and clearing, with no incidental manual
  or authentication entries. A separate Linux test build changed only the
  request budget to 2,400 ms and the typing default to on. Confirming open
  and close after HTTP 504 left the session list unchanged. Timed-out
  typing recorded the partial queued count without partial text. Production
  still uses 180,000 ms. This test cannot retract data already queued to SSH.
- The 80×24 terminal returned all three occupied rows for a three-line
  request. Three oversized 2,000-line requests with the 65,536-byte cap took
  32 ms on Windows and 24 ms on Linux. Unbounded extraction took 156 / 94 ms
  for the same three attempts in the local comparison.
- A directory named folder.mslog no longer stopped rekey. An interrupted
  rename, a failed recovery transaction and replay passed. For 1,001 logs,
  measured change / recovery times were 12,422 / 6,625 ms on Windows and
  16,387 / 346 ms on Linux ext4. The preceding audit measured recovery alone
  at 17,420 / 22,290 ms. Measurements include local filesystem effects.
- Both log viewers opened the new settings dialog. The Windows test chose
  metadata, 16 MiB and 30 days and confirmed retention in a synthetic vault.
  Unit tests cover the defaults, size marker, readable history and expiration
  of completed logs only. Linux tests showed mode 0700 on the app and logs
  directories and 0600 on the vault and logs, including a copied fixture
  with permissive modes. A folder with a log suffix was left untouched.
- The first Windows stress test found a retained mutex per scan. After
  closing it, 15 rounds with 1,001 logs showed 310 handles from round five
  through fifteen, with 36.5–36.9 MiB private bytes over those rounds. The
  first overview control was visible at 61 ms. The first selectable results
  were observed at 1,147 ms, then at 126–173 ms on subsequent rounds. The UI
  loads in the background. Control visibility alone does not measure readiness.
- SFTP tests covered cancelled preparation, multi-batch binary transfers,
  reordered and duplicate IDs, counter rollover, overwrite refusal and
  confirmed replacement. The 2 MiB loopback benchmark with 40 ms added RTT
  took 605 / 619 ms upload and 1,085 / 885 ms download. Original audit
  times were 2,835 / 2,825 ms and 2,880 / 2,893 ms. Every round trip matched.
  Both ext4 endpoints retained 0600. A separate Windows replacement retained
  an explicit protected DACL. Exclusive file publication and SFTP passed
  on the Windows mount via WSL 9p as well as native ext4. POSIX modes on
  mounts depend on the host filesystem. Extended remote ACLs, other SFTP
  servers, a live cancellation at every possible packet boundary and
  long-duration load were outside this test.

### Commands

The scratch directory holds local probes and UI automation derived from the
preceding audit and release checks. These scripts are outside the repository.
The suites use fresh directories. The two additional focused runs used the
same loop below with the indicated suite names and output directories.

```powershell
$ccRoot="$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc="$ccRoot\mlc.exe"
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$stage="$env:TEMP\msssh-release-170-bc47"
$audit="$env:TEMP\msssh-audit-170-408b"
$out="$env:TEMP\msssh-fix-170-8af1"
New-Item -ItemType Directory "$out/lang" | Out-Null
Copy-Item lang/*.json "$out/lang" -Force
Copy-Item "$stage/win-build/*.dll","$stage/linux-native/libminigui_gtk.so",tests/test_mcp_http.py "$out"
$root=(Get-Content "$audit/linux-root").Trim(); $remote=(Get-Content "$audit/peer-root").Trim(); $x=(wsl.exe --exec wslpath -a $out).Trim(); if ($root -notmatch '^/tmp/msssh-audit-170\.[A-Za-z0-9]+$' -or $remote -notmatch '^/tmp/msssh-audit-170-sftp\.[A-Za-z0-9]+$'){throw 'Missing disposable folder'};
$suiteDir="$out/suite"; New-Item -ItemType Directory "$suiteDir/lang" | Out-Null; Copy-Item lang/*.json "$suiteDir/lang"; Copy-Item "$out/*.dll","$out/*.so",tests/test_mcp_http.py "$suiteDir"; foreach($test in 'test_logcatalog','test_sessionlog','test_i18n','test_mcp','test_mcp_http','test_update','test_storage','test_vault','test_sqlite','test_metrics','test_probe','test_sudo','test_vt','test_keymap','test_scrollbar','test_publishfile') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$suiteDir/$binary" -I src -I $gui -I $ccRoot @extra --no-object-pipeline *> "$suiteDir/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$suiteDir/$binary.build.log" -Tail 10; Write-Output "BUILD FAILED $binary"; continue}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_publishfile'){New-Item -ItemType Directory -Path "$suiteDir/$target-pub" | Out-Null; $params=@("./$target-pub")}
    if($test -in 'test_sessionlog','test_storage','test_vault','test_sqlite'){$params=@("./$base-$target.db")}
    Push-Location $suiteDir
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $suiteDir --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $suiteDir --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; Write-Output "FAIL $binary"; continue}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
# Repeated with $suiteDir="$out/verify" and test_storage, test_logcatalog,
# test_publishfile, test_i18n, test_sessionlog, test_keymap.
# Repeated with $suiteDir="$out/verifyfs" and test_publishfile.
& $cc src/app/main.ml "$out/msssh-c.exe" -I src -I $gui -I $ccRoot --subsystem windows
& $cc src/app/main.ml "$out/msssh-c-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline
& $cc src/app/main.ml "$out/msssh-d-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline
$peer=(wsl.exe --user tester --exec mktemp -d /tmp/msssh-fix-170-peer.XXXXXXXX).Trim()
if ($peer -notmatch '^/tmp/msssh-fix-170-peer\.[A-Za-z0-9]+$'){throw 'Missing disposable folder'}
Write-Output $peer
& $cc tests/test_sftp.ml "$out/test-sftp-win.exe" -I src -I $gui -I $ccRoot  --no-object-pipeline; if($LASTEXITCODE){exit 1}
& "$out/test-sftp-win.exe" 2223 $peer "$out/two-win"
$peer=(wsl.exe --user tester --exec mktemp -d /tmp/msssh-fix-170-peer.XXXXXXXX).Trim()
if ($peer -notmatch '^/tmp/msssh-fix-170-peer\.[A-Za-z0-9]+$'){throw 'Missing disposable folder'}
Write-Output $peer
& $cc tests/test_sftp.ml "$out/test-sftp-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline; if($LASTEXITCODE){exit 1}
wsl.exe --cd $out --exec ./test-sftp-linux 2223 $peer "$root/two-linux"
$peer=(wsl.exe --user tester --exec mktemp -d /tmp/msssh-fix-170-peer.XXXXXXXX).Trim()
if ($peer -notmatch '^/tmp/msssh-fix-170-peer\.[A-Za-z0-9]+$'){throw 'Missing disposable folder'}
Write-Output $peer
& $cc tests/test_sftp.ml "$out/test-sftp-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline; if($LASTEXITCODE){exit 1}
wsl.exe --cd $out --exec ./test-sftp-linux 2223 $peer "./three-linux"
& $cc "$audit/measure_sftp.ml" "$out/measure-sftp-linux" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline; if($LASTEXITCODE){exit 1}
wsl.exe --exec mkdir -p "$root/fix"
wsl.exe --exec cp "$x/measure-sftp-linux" "$root/fix/"
Copy-Item "$audit/measure_latency.py" "$out" -Force
wsl.exe --exec cp "$x/measure_latency.py" "$root/fix/"
wsl.exe --user tester --exec chmod 600 "$remote/fixture.bin"
wsl.exe --exec touch "$root/fix/test-download.bin"
wsl.exe --exec chmod 600 "$root/fix/test-download.bin"
wsl.exe --cd "$root/fix" --exec python3 measure_latency.py $remote
wsl.exe --user tester --exec stat -c '%a %s %n' "$remote/fixture.bin"
wsl.exe --exec stat -c '%a %s %n' "$root/fix/test-download.bin"
wsl.exe --cd $root --exec mkdir -p fix/pub2
wsl.exe --cd $root --exec "$x/verify/test-publishfile-linux" "$root/fix/pub2"
wsl.exe --cd $root --exec stat -c '%a %s %n' "$root/fix/pub2/export.key"
& $cc "$out/acl.ml" "$out/acl.exe" -I src -I $gui -I $ccRoot --no-object-pipeline
if($LASTEXITCODE){exit 1}
$target="$out/acl-test.data"
[IO.File]::WriteAllText($target,'before')
$acl=Get-Acl -LiteralPath $target
$acl.SetAccessRuleProtection($true,$false)
$acl.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new([Security.Principal.WindowsIdentity]::GetCurrent().User,'FullControl','Allow'))
Set-Acl -LiteralPath $target -AclObject $acl
$oldDacl=(Get-Acl -LiteralPath $target).GetSecurityDescriptorSddlForm('Access')
& "$out/acl.exe" $target
if($LASTEXITCODE -ne 0 -or [IO.File]::ReadAllText($target) -ne 'replacement'){throw 'Failed to replace'}
if($oldDacl -ne (Get-Acl -LiteralPath $target).GetSecurityDescriptorSddlForm('Access')){throw 'DACL changed'}
Write-Output 'PASS Windows DACL preserved'
$src="$out/measure_logs.ml"; $bin="measure_logs-win.exe"; & $cc $src "$out/$bin" -I src -I $gui -I $ccRoot  --no-object-pipeline; if($LASTEXITCODE){exit 1}
& "$out/$bin" "$out/measure_logs1"
$src="$out/measure_logs.ml"; $bin="measure_logs-linux"; & $cc $src "$out/$bin" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline; if($LASTEXITCODE){exit 1}
wsl.exe --exec cp "$x/$bin" "$root/fix/"; wsl.exe --cd "$root/fix" --exec "./$bin" "./measure_logs1"
$src="$out/behavior.ml"; $bin="behavior-win.exe"; & $cc $src "$out/$bin" -I src -I $gui -I $ccRoot  --no-object-pipeline; if($LASTEXITCODE){exit 1}
& "$out/$bin" "$out/behavior1"
$src="$out/behavior.ml"; $bin="behavior-linux"; & $cc $src "$out/$bin" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline; if($LASTEXITCODE){exit 1}
wsl.exe --exec cp "$x/$bin" "$root/fix/"; wsl.exe --cd "$root/fix" --exec "./$bin" "./behavior1"
$src="src/tools/logdump.ml"; $bin="logdump-win.exe"; & $cc $src "$out/$bin" -I src -I $gui -I $ccRoot  --no-object-pipeline; if($LASTEXITCODE){exit 1}
$src="src/tools/logdump.ml"; $bin="logdump-linux"; & $cc $src "$out/$bin" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline; if($LASTEXITCODE){exit 1}
powershell.exe -NoProfile -File "$out/measure-ui.ps1" -Exe "$out/msssh-b.exe" -Work "$out/large1"
powershell.exe -NoProfile -File "$out/measure-ui.ps1" -Exe "$out/msssh-c.exe" -Work "$out/large2"
powershell.exe -NoProfile -File "$out/gui.ps1" -Exe "$out/msssh-c.exe" -Work "$out/ui3"
powershell.exe -NoProfile -File "$out/test-mcp-logs.ps1" -Exe "$out/msssh-c.exe" -Work "$out/mcp2"
powershell.exe -NoProfile -File "$out/profile-history.ps1" -Exe "$out/msssh-c.exe" -Work "$out/history1"
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 gui-c.py
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 gui-ai-c.py
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 profile-change.py
Push-Location $out; try {& $cc timed/app/main.ml "$out/deadline-linux" -I timed -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline}finally{Pop-Location}
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 deadline.py
wsl.exe --exec find /tmp/msssh-sftp-linux-cnaruoyn/MiniSecureSSHClient -maxdepth 2 -printf '%m %f\n'
wsl.exe --exec find /tmp/msssh-logs-ui-ao7acf_1/MiniSecureSSHClient/logs -maxdepth 1 -printf '%m %f\n'
wsl.exe --exec stat -c '%a %n' /tmp/msssh-logs-ui-ao7acf_1/MiniSecureSSHClient/vault.db
git -c core.safecrlf=false diff --check
```

## 2026-12-29 — v1.7.1 release builds

Built the packed Windows x64 client, Inno Setup 6 package (file version
1.7.1.0) and Linux x64 archive with MiniLang 1.3.46 and unchanged MiniGui
7d242c4 runtime files. The archive check compared every file and mode.
All eight focused suites below passed on both platforms. See the preceding
audit remediation record for the broader suite and transfer tests.

The isolated Windows installer rehearsal passed, including Finish launch,
shortcuts and uninstall. A separate disposable v1.7.0 to v1.7.1 upgrade
preserved an unmanaged file, installed the expected executable, launched
three times and passed the log viewer walkthrough. These rehearsals use a
throwaway per-user identity. No administrator installation was performed.
The packed Windows client and the extracted Linux archive under WSL/Xvfb
passed the GUI and local MCP/SSH checks with synthetic data. Linux reported
no missing linked libraries. The protocol announced 1.7.1 on both platforms.

Package SHA-256 values before upload

```text
e17b115da7310b91e26cb0dc49a626e1b8025b0b81ddb4d4d27ea602e9d480b3  MiniSecureSSHClient-1.7.1-linux-x64.tar.gz
ea200bac734861de751af101a1658df240a8126da1c35acd66c138f008a96234  MiniSecureSSHClient-1.7.1-win-x64-setup.exe
```

The local GUI and upgrade drivers below are adapted from the preceding
synthetic tests and live outside the repository.

```powershell
$ccRoot="$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc="$ccRoot\mlc.exe"
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$stage="$env:TEMP\msssh-release-170-bc47"
$fix="$env:TEMP\msssh-fix-170-8af1"
$out="$env:TEMP\msssh-release-171-c9ab"
$v='1.7.1'
$iscc=Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
$ErrorActionPreference='Stop'
if (Test-Path -LiteralPath $out){throw 'Stage not empty'}
foreach($folder in 'win-build/lang','linux-native','linux-build','assets','public-download','lang'){New-Item -ItemType Directory -Path "$out/$folder" | Out-Null}
if ((Get-Content VERSION -Raw).Trim() -ne $v -or !(Select-String -Quiet -SimpleMatch ('const APP_VERSION = "' + $v + '"') src/app/version.ml)) {throw 'App version mismatch'}
Copy-Item "$stage/win-build/minigui_desktop.dll","$stage/win-build/minigui_extra.dll" "$out/win-build"
Copy-Item "$stage/linux-native/libminigui_gtk.so" "$out/linux-native"
Copy-Item "$stage/package-linux.py" "$out"
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item lang/*.json "$out/lang"
Copy-Item README.md,VERSION "$out/win-build"
Copy-Item tests/test_mcp_http.py "$out"
foreach($file in 'gui.ps1','test-mcp-logs.ps1','gui-c.py','gui-ai-c.py'){
 $script=[IO.File]::ReadAllText("$fix/$file").Replace('1.7.0','1.7.1').Replace('msssh-c-linux','MiniSecureSSHClient-1.7.1-linux-x64/msssh')
 [IO.File]::WriteAllText("$out/$file",$script,[Text.UTF8Encoding]::new($file.EndsWith('.ps1')))
}
Copy-Item "$stage/upgrade-test" "$out" -Recurse
Copy-Item VERSION "$out/upgrade-test" -Force
Copy-Item installer/MiniSecureSSHClient.iss,installer/msssh.ico "$out/upgrade-test/installer" -Force
$file="$out/upgrade-test/tools/test-upgrade.ps1"
$text=[IO.File]::ReadAllText($file).Replace('1.7.0','1.7.1').Replace('1.6.2','1.7.0').Replace('msssh-mcp-161-753c','msssh-release-170-bc47').Replace('$env:TEMP\msssh-ai-caption-19fe\verify-caption-windows.ps1','$repo\..\gui.ps1')
[IO.File]::WriteAllText($file,$text,[Text.UTF8Encoding]::new($true))
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $ccRoot --subsystem windows --pack *> "$out/build-win.log"
Get-Content "$out/build-win.log" -Tail 4; if ($LASTEXITCODE){throw 'Windows compile failed'}
& $iscc '/DAppVersion=1.7.1' '/DAppVersionInfo=1.7.1.0' "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss" *> "$out/iscc.log"
Get-Content "$out/iscc.log" -Tail 5; if ($LASTEXITCODE){throw 'ISCC failed'}
(Get-Item "$out/assets/MiniSecureSSHClient-1.7.1-win-x64-setup.exe").VersionInfo | Select-Object ProductVersion,FileVersion
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline *> "$out/build-linux.log"
Get-Content "$out/build-linux.log" -Tail 4; if ($LASTEXITCODE){throw 'Linux compile failed'}
py -3.14 "$out/package-linux.py" $PWD.Path $gui $out
if ($LASTEXITCODE){throw 'Package failed'}
& $cc src/tools/logdump.ml "$out/logdump-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
foreach($test in 'test_logcatalog','test_update','test_mcp','test_mcp_http','test_i18n','test_storage','test_sessionlog','test_publishfile') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$out/$binary" -I src -I $gui -I $ccRoot @extra --no-object-pipeline *> "$out/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$out/$binary.build.log" -Tail 10; Write-Output "BUILD FAILED $binary"; throw 'test failed'}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_publishfile'){New-Item -ItemType Directory -Path "$out/$target-pub" | Out-Null; $params=@("./$target-pub")}
    if($test -in 'test_sessionlog','test_storage','test_vault','test_sqlite'){$params=@("./$base-$target.db")}
    Push-Location $out
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $out --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $out --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; Write-Output "FAIL $binary"; throw 'test failed'}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
powershell.exe -NoProfile -File "$out/gui.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-gui"
if ($LASTEXITCODE -ne 0) {throw 'Windows GUI check failed'}
powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/installer-check"
if ($LASTEXITCODE -ne 0) {throw 'Windows setup rehearsal failed'}
powershell.exe -NoProfile -File "$out/upgrade-test/tools/test-upgrade.ps1" -PublishDir "$out/win-build" -WorkDir "$out/upgrade-check"
if ($LASTEXITCODE -ne 0) {throw 'Windows upgrade rehearsal failed'}
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-171-package.XXXXXX); echo "$root" > "$1/linux-test-dir"; tar -xzf "$1/assets/MiniSecureSSHClient-1.7.1-linux-x64.tar.gz" -C "$root"; cp -r "$1/linux-fixture" "$1/gui-c.py" "$1/gui-ai-c.py" "$1/logdump-linux" "$root/"; cd "$root"; test "$(tr -d "\r\n" < MiniSecureSSHClient-1.7.1-linux-x64/VERSION)" = 1.7.1; file MiniSecureSSHClient-1.7.1-linux-x64/msssh; ldd MiniSecureSSHClient-1.7.1-linux-x64/msssh > linux-dependencies.log; ldd MiniSecureSSHClient-1.7.1-linux-x64/libminigui_gtk.so >> linux-dependencies.log; if grep -F "not found" linux-dependencies.log; then exit 1; fi; for script in gui-c.py gui-ai-c.py; do xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 "$script"; done; cp linux-overview.png linux-ai-logs.png "$1/"' bash $x
if ($LASTEXITCODE) {throw 'Linux package checks failed'}
powershell.exe -NoProfile -File "$out/test-mcp-logs.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-mcp"
if ($LASTEXITCODE -ne 0) {throw 'Windows MCP check failed'}
$sha = foreach($name in 'MiniSecureSSHClient-1.7.1-linux-x64.tar.gz','MiniSecureSSHClient-1.7.1-win-x64-setup.exe'){
  (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $name
}
[IO.File]::WriteAllText("$out/assets/SHA256SUMS.txt",($sha -join "`n")+"`n",[Text.Encoding]::ASCII)
Get-Content "$out/assets/SHA256SUMS.txt"
```

## 2026-12-29 — v1.7.1 public release verification

Annotated tag `v1.7.1` resolves to `f83e8aa633fc505a695e8de1bdb07c85253b68bb`.
GitHub draft 502342300 had three matching SHA-256 digests and sizes. After
publication all three public downloads matched the tested files. The first
live updater checks still saw v1.7.0. On retry both clients selected their
v1.7.1 asset and reported a 64-character digest.

After retirement of the eight previous releases, the paginated GitHub list
returned only v1.7.1. All eight earlier tag object IDs matched the snapshot
taken before release. Verification commands are grouped by their run phase.

```powershell
$out="$env:TEMP\msssh-release-171-c9ab"
$slug="MiniLangProject/MiniSecureSSHClient"
$ErrorActionPreference='Stop'
# Before pushing the release tag
git ls-remote --tags --refs origin > "$out/tags-before.txt"
# Draft verification
$meta = gh release view v1.7.1 --repo $slug --json databaseId,isDraft,tagName | ConvertFrom-Json
if (!$meta.isDraft -or $meta.tagName -ne 'v1.7.1') {throw 'Unexpected draft state'}
$r = gh api "repos/$slug/releases/$($meta.databaseId)" | ConvertFrom-Json
if ($r.assets.Count -ne 3 -or $r.tag_name -ne 'v1.7.1' -or $r.prerelease -or !$r.draft) {throw 'Unexpected release metadata'}
foreach ($name in 'MiniSecureSSHClient-1.7.1-linux-x64.tar.gz','MiniSecureSSHClient-1.7.1-win-x64-setup.exe','SHA256SUMS.txt') {
  $asset = $r.assets | Where-Object name -eq $name
  $local = Get-Item "$out/assets/$name"
  $hash=(Get-FileHash $local.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($asset.state -ne 'uploaded' -or $asset.size -ne $local.Length -or $asset.digest -ne ('sha256:'+$hash)) {throw "GitHub digest, state or size mismatch for $name"}
  Write-Output "Verified $name $hash"
}
$r.id | Set-Content "$out/new-release-id.txt"
Write-Output "Verified draft $($r.id) [$($r.name)]"
# Public release verification
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if ($latest.id -ne 502342300 -or $latest.tag_name -ne 'v1.7.1' -or $latest.draft -or $latest.prerelease -or $latest.assets.Count -ne 3) {throw 'Not latest'}
Write-Output "Latest release $($latest.html_url)"
foreach ($name in 'MiniSecureSSHClient-1.7.1-win-x64-setup.exe','MiniSecureSSHClient-1.7.1-linux-x64.tar.gz','SHA256SUMS.txt') {
  curl.exe --fail --silent --show-error --location --retry 2 --max-time 50 --output "$out/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.7.1/$name"
  if ($LASTEXITCODE -ne 0 -or (Get-FileHash "$out/public-download/$name" -Algorithm SHA256).Hash -ne (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash) {throw "Public download mismatch $name"}
  Write-Output "PASS public download SHA-256 $name"
}
$x=(wsl.exe --exec wslpath -a $out).Trim()
& "$out/test-update-win.exe" --live *> "$out/updater-win.log"; $win=$LASTEXITCODE; Get-Content "$out/updater-win.log" -Tail 4
wsl.exe --exec "$x/test-update-linux" --live *> "$out/updater-linux.log"; $linux=$LASTEXITCODE; Get-Content "$out/updater-linux.log" -Tail 4
if ($win -ne 0 -or $linux -ne 0 -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.1 asset=MiniSecureSSHClient-1.7.1-win-x64-setup.exe digest=64' "$out/updater-win.log") -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.1 asset=MiniSecureSSHClient-1.7.1-linux-x64.tar.gz digest=64' "$out/updater-linux.log")) {throw 'Updater results not current'}
# Final release and tag checks
$remaining=@(gh api --paginate "repos/$slug/releases?per_page=100" --jq '.[].tag_name')
if($LASTEXITCODE -ne 0 -or $remaining.Count -ne 1 -or $remaining[0] -cne 'v1.7.1'){throw "Unexpected release list $remaining"}
Write-Output "Release list: $remaining"
$tagsNow=git ls-remote --tags --refs origin
if($LASTEXITCODE -ne 0){throw 'Cannot check tags'}
$tagsBefore=Get-Content "$out/tags-before.txt"
foreach ($t in $tagsBefore) {if ($tagsNow -cnotcontains $t){throw "Tag has changed: $t"}}
Write-Output "Unchanged tags: $($tagsBefore.Count)"
git ls-remote origin refs/heads/main refs/tags/v1.7.1 'refs/tags/v1.7.1^{}'
git status -sb
```

## 2026-12-29 — Unreleased tab defaults and unlock illustration

MiniLang 1.3.46 and MiniGui 7d242c4 produced Windows x64 and Linux x64
builds. Both targets passed the MCP protocol, HTTP and localization tests.
The permission checks cover all four defaults, explicit choices, unknown
values, tab-only tools and approved connection generations.

The native GUI runs used temporary vaults, the local OpenSSH test peer and
the temporary desktop scripts listed below. Windows used German. Linux
used English on GTK under WSL and Xvfb. Both displayed the padlock between
the heading and prompt and unlocked an existing test vault. The Linux run
typed into the initial field without clicking it. Fresh vault creation
worked in both SSH runs. The preview copies match the tested application
binaries. No installed copy or release was updated.

- Windows showed the inherited read caption and all four tab choices before
  approval. After approval, the test verified read access, a rejected write,
  an explicit write grant, console I/O and encrypted log display. The Windows
  SSH/MCP run used a separate source copy with port 42769 because another
  process owned 42871. The normal Windows build ran the unlock and GUI checks.
- Linux used the regular listener on port 42871. A single write override
  worked with the default off. Profile, key and session-open calls failed.
  A second approved client kept the tab choice and invalidated the previous
  token. A second SSH tab inherited read access alongside the write override.
  A denied tab disappeared from the list and rejected direct I/O. Restoring
  inheritance followed later changes, including read/write. Always ask
  allowed rejecting a read. Removing the last grant, blocking all, closing
  the last shared tab via MCP and disconnecting all retired the listener.
  The close response arrived successfully. Logdump found one write and
  two reads across the two logs.
- Earlier probe runs missed the disconnect button and read only the first
  file in the two-tab log directory. The final run corrected the click
  coordinate and checked both files.

Commands from the repository root in separate PowerShell processes. The
scratch workspace held matching language resources, native libraries,
synthetic fixtures and local probes. The probes are outside the repository.

```powershell
$ccRoot="$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc="$ccRoot\mlc.exe"
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$release="$env:TEMP\msssh-release-171-c9ab"
$out="$env:TEMP\msssh-ui-171-d7bb"
$bin='msssh-b.exe'; & $cc src/app/main.ml "$out/$bin" -I src -I $gui -I $ccRoot --subsystem windows *> "$out/$bin.build.log"; $rc=$LASTEXITCODE; Get-Content "$out/$bin.build.log" -Tail 10
$bin='msssh-b-linux'; & $cc src/app/main.ml "$out/$bin" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline *> "$out/$bin.build.log"; $rc=$LASTEXITCODE; Get-Content "$out/$bin.build.log" -Tail 10
$suiteDir="$out/units3"; New-Item -ItemType Directory "$suiteDir/lang" | Out-Null; Copy-Item lang/*.json "$suiteDir/lang"; Copy-Item "$out/*.dll","$out/*.so",tests/test_mcp_http.py "$suiteDir"; foreach($test in 'test_mcp','test_mcp_http','test_i18n') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$suiteDir/$binary" -I src -I $gui -I $ccRoot @extra --no-object-pipeline *> "$suiteDir/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$suiteDir/$binary.build.log" -Tail 10; Write-Output "BUILD FAILED $binary"; continue}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_publishfile'){New-Item -ItemType Directory -Path "$suiteDir/$target-pub" | Out-Null; $params=@("./$target-pub")}
    if($test -in 'test_sessionlog','test_storage','test_vault','test_sqlite'){$params=@("./$base-$target.db")}
    Push-Location $suiteDir
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $suiteDir --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $suiteDir --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; Write-Output "FAIL $binary"; continue}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
# Temporary test source copied from src. The port substitution was applied
# only there. Refresh the changed UI source for the final test build.
Copy-Item -LiteralPath src/ui/app.ml -Destination "$out/src/ui/app.ml"
$p="$out/src/mcp/http.ml"
[IO.File]::WriteAllText($p,[IO.File]::ReadAllText($p).Replace('const PORT = 42871','const PORT = 42769'),[Text.UTF8Encoding]::new($false))
Push-Location $out; try {& $cc src/app/main.ml "$out/msssh-test2.exe" -I src -I $gui -I $ccRoot --no-object-pipeline --subsystem windows *> "$out/msssh-test2.exe.build.log"; $rc=$LASTEXITCODE; Get-Content "$out/msssh-test2.exe.build.log" -Tail 6; if ($rc) {throw $rc}} finally {Pop-Location}
powershell.exe -NoProfile -File "$out/test-mcp-logs.ps1" -Exe "$out/msssh-test2.exe" -Work "$out/winchecks3"
powershell.exe -NoProfile -File "$out/gui.ps1" -Exe "$out/msssh-b.exe" -Work "$out/ui2"
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 gui-ai-c.py
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 gui-c.py
$preview = "build/preview-ai-tabs"
New-Item -ItemType Directory -Path "$preview/windows","$preview/linux","$preview/screens" | Out-Null
Copy-Item "$out/msssh-b.exe" "$preview/windows/msssh.exe"
Copy-Item "$out/msssh-b-linux" "$preview/linux/msssh"
Copy-Item "$out/*.dll" "$preview/windows"
Copy-Item "$out/libminigui_gtk.so" "$preview/linux"
foreach ($target in 'windows','linux') {
  Copy-Item lang "$preview/$target/lang" -Recurse
  Copy-Item README.md,VERSION "$preview/$target"
}
Copy-Item "$out/ui2/login.png","$out/ui2/global.png" "$preview/screens"
Copy-Item "$out/winchecks3/wait3.png" "$preview/screens/tab.png"
if ((Get-FileHash "$preview/windows/msssh.exe").Hash -ne (Get-FileHash "$out/msssh-b.exe").Hash -or (Get-FileHash "$preview/linux/msssh").Hash -ne (Get-FileHash "$out/msssh-b-linux").Hash) { throw 'Preview mismatch' }
git -c core.safecrlf=false diff --check
git status --short
```

## 2026-12-29 — v1.7.2 release builds

MiniLang 1.3.46 produced the packed Windows x64 executable and Linux x64
ELF with MiniGui 7d242c4. Inno Setup 6 produced version 1.7.2.0. The archive
check compared the bytes and modes of every Linux file. All eight test
suites below passed on both platforms.

- The Windows release build passed the German GUI walkthrough. The
  disposable per-user installer tests passed fresh installation, Finish
  launch, shortcut and uninstall checks. A separate upgrade from v1.7.1
  preserved an unmanaged file, matched the packaged executable hash, started
  the client three times and passed the GUI walkthrough. No admin install
  was performed.
- Another application occupied the default Windows MCP port. A separate
  packed test executable using loopback port 42769 passed the SSH and MCP
  checks for inherited read, denied writes, explicit write and encrypted logs.
  The published build uses the original port.
- The extracted Linux package passed dependency, unlock, log viewer and
  two-tab OpenSSH/MCP checks under WSL and Xvfb on the default port. Tests
  covered pre-approval grants, client replacement, profile and key isolation,
  inheritance across default changes, denial, confirmation, revocation,
  session close, disconnect and encrypted console contents.

Package SHA-256 values before upload

```text
92af7bd73508c1645dd476fc48146203b734aac9fff09e52440fb73673d3b0d3  MiniSecureSSHClient-1.7.2-linux-x64.tar.gz
6e7271315e378f3dcd4ed063728d37838eec63bd3ab205535b26df54e5d790c9  MiniSecureSSHClient-1.7.2-win-x64-setup.exe
```

The commands use local synthetic fixtures and the external GUI drivers
from the preceding validation. Build, test and packaging commands are
grouped by target.

```powershell
$ccRoot="$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc="$ccRoot\mlc.exe"
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$stage="$env:TEMP\msssh-release-171-c9ab"
$fix="$env:TEMP\msssh-ui-171-d7bb"
$out="$env:TEMP\msssh-release-172-9f22"
$v='1.7.2'
$iscc=Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
$ErrorActionPreference='Stop'
if (Test-Path -LiteralPath $out){throw 'Stage not empty'}
foreach($folder in 'win-build/lang','linux-native','linux-build','assets','public-download','lang'){New-Item -ItemType Directory -Path "$out/$folder" | Out-Null}
if ((Get-Content VERSION -Raw).Trim() -ne $v -or !(Select-String -Quiet -SimpleMatch ('const APP_VERSION = "' + $v + '"') src/app/version.ml)) {throw 'App version mismatch'}
Copy-Item "$stage/win-build/minigui_desktop.dll","$stage/win-build/minigui_extra.dll" "$out/win-build"
Copy-Item "$stage/linux-native/libminigui_gtk.so" "$out/linux-native"
Copy-Item "$stage/package-linux.py" "$out"
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item lang/*.json "$out/lang"
Copy-Item README.md,VERSION "$out/win-build"
Copy-Item tests/test_mcp_http.py "$out"
foreach($file in 'gui.ps1','test-mcp-logs.ps1','gui-c.py','gui-ai-c.py'){
 $script=[IO.File]::ReadAllText("$fix/$file").Replace('1.7.1','1.7.2').Replace('msssh-b-linux','MiniSecureSSHClient-1.7.2-linux-x64/msssh')
 [IO.File]::WriteAllText("$out/$file",$script,[Text.UTF8Encoding]::new($file.EndsWith('.ps1')))
}
Copy-Item "$stage/upgrade-test" "$out" -Recurse
Copy-Item VERSION "$out/upgrade-test" -Force
Copy-Item installer/MiniSecureSSHClient.iss,installer/msssh.ico "$out/upgrade-test/installer" -Force
$file="$out/upgrade-test/tools/test-upgrade.ps1"
$text=[IO.File]::ReadAllText($file).Replace('1.7.1','1.7.2').Replace('1.7.0','1.7.1').Replace('msssh-release-170-bc47','msssh-release-171-c9ab')
[IO.File]::WriteAllText($file,$text,[Text.UTF8Encoding]::new($true))
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $ccRoot --subsystem windows --pack *> "$out/build-win.log"
Get-Content "$out/build-win.log" -Tail 4; if ($LASTEXITCODE){throw 'Windows compile failed'}
& $iscc '/DAppVersion=1.7.2' '/DAppVersionInfo=1.7.2.0' "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss" *> "$out/iscc.log"
Get-Content "$out/iscc.log" -Tail 5; if ($LASTEXITCODE){throw 'ISCC failed'}
(Get-Item "$out/assets/MiniSecureSSHClient-1.7.2-win-x64-setup.exe").VersionInfo | Select-Object ProductVersion,FileVersion
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline *> "$out/build-linux.log"
Get-Content "$out/build-linux.log" -Tail 4; if ($LASTEXITCODE){throw 'Linux compile failed'}
py -3.14 "$out/package-linux.py" $PWD.Path $gui $out
if ($LASTEXITCODE){throw 'Package failed'}
& $cc src/tools/logdump.ml "$out/logdump-linux" -I src -I $ccRoot --target linux-x64 --no-object-pipeline
if ($LASTEXITCODE){throw 'Logdump compile failed'}
foreach($test in 'test_logcatalog','test_update','test_mcp','test_mcp_http','test_i18n','test_storage','test_sessionlog','test_publishfile') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$out/$binary" -I src -I $gui -I $ccRoot @extra --no-object-pipeline *> "$out/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$out/$binary.build.log" -Tail 10; Write-Output "BUILD FAILED $binary"; throw 'test failed'}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_publishfile'){New-Item -ItemType Directory -Path "$out/$target-pub" | Out-Null; $params=@("./$target-pub")}
    if($test -in 'test_sessionlog','test_storage','test_vault','test_sqlite'){$params=@("./$base-$target.db")}
    Push-Location $out
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $out --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $out --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; Write-Output "FAIL $binary"; throw 'test failed'}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
Copy-Item -LiteralPath src -Recurse -Destination "$out/src"
$p="$out/src/mcp/http.ml"
[IO.File]::WriteAllText($p,[IO.File]::ReadAllText($p).Replace('const PORT = 42871','const PORT = 42769'),[Text.UTF8Encoding]::new($false))
Copy-Item "$out/win-build/*.dll" "$out"
Push-Location $out
try {& $cc src/app/main.ml "$out/msssh-test.exe" -I src -I $gui -I $ccRoot --subsystem windows --pack *> "$out/build-test.log"; if($LASTEXITCODE){throw 'Test copy failed'}} finally {Pop-Location}
powershell.exe -NoProfile -File "$out/test-mcp-logs.ps1" -Exe "$out/msssh-test.exe" -Work "$out/win-mcp"
if ($LASTEXITCODE -ne 0) {throw 'Windows MCP check failed'}
powershell.exe -NoProfile -File "$out/gui.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-gui"
if ($LASTEXITCODE -ne 0) {throw 'Windows GUI check failed'}
powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/installer-check"
if ($LASTEXITCODE -ne 0) {throw 'Windows setup rehearsal failed'}
powershell.exe -NoProfile -File "$out/upgrade-test/tools/test-upgrade.ps1" -PublishDir "$out/win-build" -WorkDir "$out/upgrade-check"
if ($LASTEXITCODE -ne 0) {throw 'Windows upgrade rehearsal failed'}
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail; root=$(mktemp -d /tmp/msssh-172-package.XXXXXX); echo "$root" > "$1/linux-test-dir"; tar -xzf "$1/assets/MiniSecureSSHClient-1.7.2-linux-x64.tar.gz" -C "$root"; cp -r "$1/linux-fixture" "$1/gui-c.py" "$1/gui-ai-c.py" "$1/logdump-linux" "$root/"; cd "$root"; test "$(tr -d "\r\n" < MiniSecureSSHClient-1.7.2-linux-x64/VERSION)" = 1.7.2; file MiniSecureSSHClient-1.7.2-linux-x64/msssh; ldd MiniSecureSSHClient-1.7.2-linux-x64/msssh > linux-dependencies.log; ldd MiniSecureSSHClient-1.7.2-linux-x64/libminigui_gtk.so >> linux-dependencies.log; if grep -F "not found" linux-dependencies.log; then exit 1; fi; for script in gui-c.py gui-ai-c.py; do xvfb-run -a -s "-screen 0 1440x1100x24" dbus-run-session -- python3 "$script"; done; cp linux-login.png linux-globalChoice.png linux-tabChoice.png "$1/"' bash $x
if ($LASTEXITCODE) {throw 'Linux package checks failed'}
$sha = foreach($name in 'MiniSecureSSHClient-1.7.2-linux-x64.tar.gz','MiniSecureSSHClient-1.7.2-win-x64-setup.exe'){
  (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $name
}
[IO.File]::WriteAllText("$out/assets/SHA256SUMS.txt",($sha -join "`n")+"`n",[Text.Encoding]::ASCII)
Get-Content "$out/assets/SHA256SUMS.txt"
```

## 2026-12-29 — v1.7.2 public release verification

Annotated tag `v1.7.2` resolves to `04e06a18c2b8aa85360f516bae442f169c2a98b3`.
The GitHub draft matched all three asset sizes and SHA-256 digests. After
publication, each unauthenticated download matched the local file.
The first Windows live update query returned v1.7.1. On retry both
platforms selected their v1.7.2 package with a 64-character digest.

After deleting the v1.7.1 release, the paginated inventory contained only
v1.7.2. All nine earlier tag object IDs matched the pre-push snapshot.
These commands record the checks and the one-time release transition.

```powershell
$out="$env:TEMP\msssh-release-172-9f22"
$slug="MiniLangProject/MiniSecureSSHClient"
$ErrorActionPreference='Stop'
# Snapshot before pushing the new tag
git ls-remote --tags --refs origin > "$out/tags-before.txt"
# Checks before and after publication
$meta = gh release view v1.7.2 --repo $slug --json databaseId,isDraft,tagName | ConvertFrom-Json
if (!$meta.isDraft -or $meta.tagName -ne 'v1.7.2') {throw 'Unexpected draft state'}
$r = gh api "repos/$slug/releases/$($meta.databaseId)" | ConvertFrom-Json
if ($r.assets.Count -ne 3 -or $r.tag_name -ne 'v1.7.2' -or $r.prerelease -or !$r.draft) {throw 'Unexpected release metadata'}
foreach ($name in 'MiniSecureSSHClient-1.7.2-linux-x64.tar.gz','MiniSecureSSHClient-1.7.2-win-x64-setup.exe','SHA256SUMS.txt') {
  $asset = $r.assets | Where-Object name -eq $name
  $local = Get-Item "$out/assets/$name"
  $hash=(Get-FileHash $local.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($asset.state -ne 'uploaded' -or $asset.size -ne $local.Length -or $asset.digest -ne ('sha256:'+$hash)) {throw "GitHub digest, state or size mismatch for $name"}
  Write-Output "Verified $name $hash"
}
$r.id | Set-Content "$out/new-release-id.txt"
Write-Output "Verified draft $($r.id) [$($r.name)]"
$rid=[int](Get-Content "$out/new-release-id.txt")
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if ($latest.id -ne $rid -or $latest.tag_name -ne 'v1.7.2' -or $latest.draft -or $latest.prerelease -or $latest.assets.Count -ne 3) {throw 'Not latest'}
Write-Output "Latest release $($latest.html_url)"
foreach ($name in 'MiniSecureSSHClient-1.7.2-win-x64-setup.exe','MiniSecureSSHClient-1.7.2-linux-x64.tar.gz','SHA256SUMS.txt') {
  curl.exe --fail --silent --show-error --location --retry 2 --max-time 50 --output "$out/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.7.2/$name"
  if ($LASTEXITCODE -ne 0 -or (Get-FileHash "$out/public-download/$name" -Algorithm SHA256).Hash -ne (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash) {throw "Public download mismatch $name"}
  Write-Output "PASS public download SHA-256 $name"
}
$x=(wsl.exe --exec wslpath -a $out).Trim()
& "$out/test-update-win.exe" --live *> "$out/updater-win.log"; $win=$LASTEXITCODE; Get-Content "$out/updater-win.log" -Tail 4
wsl.exe --exec "$x/test-update-linux" --live *> "$out/updater-linux.log"; $linux=$LASTEXITCODE; Get-Content "$out/updater-linux.log" -Tail 4
if ($win -ne 0 -or $linux -ne 0 -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.2 asset=MiniSecureSSHClient-1.7.2-win-x64-setup.exe digest=64' "$out/updater-win.log") -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.2 asset=MiniSecureSSHClient-1.7.2-linux-x64.tar.gz digest=64' "$out/updater-linux.log")) {throw 'Updater results not current'}
# Remove only the previous release after successful checks
$rid=[int](Get-Content "$out/new-release-id.txt")
$latest = gh api "repos/$slug/releases/latest" | ConvertFrom-Json
$previous = gh api "repos/$slug/releases/502342300" | ConvertFrom-Json
if($latest.id -ne $rid -or $latest.tag_name -ne 'v1.7.2' -or $latest.assets.Count -ne 3 -or $previous.id -ne 502342300 -or $previous.tag_name -ne 'v1.7.1' -or $previous.draft){throw 'Wrong release identity'}
foreach ($asset in $latest.assets) {
 $path=Join-Path "$out/public-download" $asset.name
 if(('sha256:'+(Get-FileHash $path -Algorithm SHA256).Hash.ToLowerInvariant()) -ne $asset.digest){throw 'Download verification missing'}
}
gh api --method DELETE "repos/$slug/releases/502342300"
if($LASTEXITCODE){throw 'Retiring previous release failed'}
$remaining=@(gh api --paginate "repos/$slug/releases?per_page=100" --jq '.[].tag_name')
if($LASTEXITCODE -ne 0 -or $remaining.Count -ne 1 -or $remaining[0] -cne 'v1.7.2'){throw "Unexpected release list $remaining"}
Write-Output "Release list: $remaining"
$tagsNow=git ls-remote --tags --refs origin
if($LASTEXITCODE -ne 0){throw 'Cannot check tags'}
$tagsBefore=Get-Content "$out/tags-before.txt"
foreach ($t in $tagsBefore) {if ($tagsNow -cnotcontains $t){throw "Tag has changed: $t"}}
Write-Output "Unchanged tags: $($tagsBefore.Count)"
git ls-remote origin refs/heads/main refs/tags/v1.7.2 'refs/tags/v1.7.2^{}'
git status -sb
```

## 2026-12-29 — GitHub overview for Windows and Linux

The repository description names both platforms. Topics now include Linux
and SFTP alongside Windows. The latest release listed both x64 packages
and the checksum file. The English README links to the stable latest
release page so the link stays current.

Captured the Windows terminal, tab access, unlock, profiles and profile
editor with the packed v1.7.2 build and the local loopback peer. Captured
the Linux profile list and global permissions with the downloaded v1.7.2
archive on Ubuntu 24.04 under WSL and Xvfb. Both runs used isolated
application data. The Linux profiles use documentation addresses.
The existing transfer statistics and host-key images were retained.

GitHub's Markdown renderer returned twelve images including the logo and
six tables. All local targets and section links resolved. The Linux MCP
example compiled with MiniLang 1.3.46 and passed. The local gallery drivers
are based on the Windows screenshot helper and the preceding GTK smoke
test. The temporary markup checker validates PNG signatures and local links.

```powershell
$rel="$env:TEMP\msssh-release-172-9f22"
$shots="$env:TEMP\msssh-home-172-24a4"
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$slug="MiniLangProject/MiniSecureSSHClient"
$repo=gh api "repos/$slug" | ConvertFrom-Json
if($repo.description -notlike '*Windows and Linux*' -or 'linux' -notin $repo.topics -or 'windows' -notin $repo.topics -or 'sftp' -notin $repo.topics){throw 'Metadata mismatch'}
gh api "repos/$slug/releases/latest" --jq '[.tag_name, .assets[].name]'
powershell.exe -NoProfile -File "$shots/demo.ps1" -Exe "$rel/win-build/msssh.exe" -OutDir "$shots/windows" -Port 2223
if($LASTEXITCODE){throw 'Windows gallery failed'}
$pkg=(wsl.exe --exec wslpath -a "$rel/public-download/MiniSecureSSHClient-1.7.2-linux-x64.tar.gz").Trim()
wsl.exe --cd "$shots/linux" --exec tar -xzf $pkg
if($LASTEXITCODE){throw 'Failed to extract'}
wsl.exe --cd "$shots/linux" --exec xvfb-run -a -s '-screen 0 1440x1100x24' dbus-run-session -- python3 demo.py
if($LASTEXITCODE){throw 'Linux gallery failed'}
foreach($name in 'terminal','profiles','unlock','profile','tab-access'){Copy-Item -LiteralPath "$shots/windows/$name.png" -Destination "docs/images/$name.png"}
foreach($name in 'global-linux','profiles-linux'){Copy-Item -LiteralPath "$shots/linux/$name.png" -Destination "docs/images/$name.png"}
$cRoot=Join-Path (Split-Path $gui -Parent) 'MiniLangCompilerML'
New-Item -ItemType Directory -Path "$shots/example/tests","$shots/example/compiler/build" | Out-Null
Copy-Item "$cRoot/build/mlc_linux_x64" "$shots/example/compiler/build"
Copy-Item "$cRoot/std" "$shots/example/compiler" -Recurse
Copy-Item -LiteralPath src -Recurse -Destination "$shots/example"
Copy-Item "tests/test_mcp.ml" "$shots/example/tests"
wsl.exe --cd "$shots/example" --exec bash -c 'set -eo pipefail; cc="$PWD/compiler"; "$cc/build/mlc_linux_x64" --version; mkdir -p build; "$cc/build/mlc_linux_x64" tests/test_mcp.ml build/test_mcp --target linux-x64 -I src -I "$cc" > build/compile.log; ./build/test_mcp | tail -n 2'
if($LASTEXITCODE){throw 'Linux example failed'}
gh api --method POST markdown -F text=@README.md -f mode=gfm -f "context=$slug" > "$shots/readme.html"
if($LASTEXITCODE){throw 'GitHub Markdown check failed'}
py -3.14 -X utf8 "$shots/check.py"
git diff --check
```

## 2026-12-29 — Monitor-centred windows (unreleased)

Client working tree based on `7129931` and MiniGui based on `7d242c4`.
On Windows, the v1.7.2 reference build opened the 600×668 profile form
at (1960,724) with a maximized frame starting at (−8,−8). The new build
placed it at (980,386) on the 2560×1440 monitor and (2860,626) on the
1200×1920 monitor starting at (2560,0). The client tests checked startup,
the profile editor, global AI access, settings, SSH keys, a nested key form
and the import chooser. Moving the restored main window off centre kept the
profile editor centred on the same monitor. The Windows unlock midpoint
had zero offset.

GTK tests under Xvfb at 2560×1440 and 1920×1080 passed for login,
startup, the same dialogs and the file picker with a moved and a
screen-sized parent. Separate MiniGui probes on both platforms measured
a modeless window using the Statistics placement path, a question, an
error, and Open and Save dialogs. These probes did not need a live SSH
connection. Native Wayland and different per-monitor DPI settings were
not tested. The Windows placement tests and modal recovery on both
platforms passed. Local previews contain the tested executables and
platform runtime files.

Commands used PowerShell from the client root, MiniLang 1.3.46,
temporary local UI drivers and disposable synthetic vault copies.
The reference run intentionally reports placement errors. Each driver
run uses its own working directory. The GTK driver uses xdotool and the
Windows driver reads native bounds for the new process.

```powershell
$ccRoot="$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc="$ccRoot\mlc.exe"
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$rel="$env:TEMP\msssh-release-172-9f22"
$out="$env:TEMP\msssh-center-172-24b1"
powershell.exe -NoProfile -File "$out/measure.ps1" -Exe "$rel/win-build/msssh.exe" -Work "$out/original-win" -ExpectOffscreen

$bin='msssh-b.exe'; & $cc src/app/main.ml "$out/$bin" -I src -I $gui -I $ccRoot --subsystem windows *> "$out/$bin.build.log"; $rc=$LASTEXITCODE; Get-Content "$out/$bin.build.log" -Tail 10; if ($rc) {throw "compile failed"}
$bin='msssh-b-linux'; & $cc src/app/main.ml "$out/$bin" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline *> "$out/$bin.build.log"; $rc=$LASTEXITCODE; Get-Content "$out/$bin.build.log" -Tail 10; if ($rc) {throw "compile failed"}
$g=(wsl.exe --exec wslpath -a $gui).Trim()
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail; cd "$1"; bash native/linux/build.sh "$2"' bash $g $x
if ($LASTEXITCODE){throw 'GTK build failed'}
powershell.exe -NoProfile -File "$out/measure.ps1" -Exe "$out/msssh-b.exe" -Work "$out/windows-b" -IncludeAi
powershell.exe -NoProfile -File "$out/measure.ps1" -Exe "$out/msssh-b.exe" -Work "$out/windows-c"
powershell.exe -NoProfile -File "$out/measure-login.ps1" -Exe "$out/msssh-b.exe" -Work "$out/windows-login" -IncludeAi
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 2560x1440x24' dbus-run-session -- python3 measure.py
wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 1920x1080x24' dbus-run-session -- python3 measure.py

& $cc "$out/native.ml" "$out/native.exe" -I $gui -I $ccRoot --no-object-pipeline
powershell.exe -NoProfile -File "$out/native.ps1" -Exe "$out/native.exe" -Work "$out/native-g"
& $cc "$out/native.ml" "$out/native-linux" -I $gui -I $ccRoot --no-object-pipeline --target linux-x64; if($LASTEXITCODE){throw 'build'}; wsl.exe --cd $out --exec xvfb-run -a -s '-screen 0 2560x1440x24' dbus-run-session -- python3 native.py

$clientRoot = Get-Location
Set-Location $gui
foreach ($test in 'minigui/dialog_placement.ml','minigui/modal_recovery.ml','presentation/window_placement.ml2') {
  $name=[IO.Path]::GetFileNameWithoutExtension($test)
  & $cc "tests/$test" "$out/$name.exe" -I $gui -I $ccRoot --no-object-pipeline
  if ($LASTEXITCODE) {throw "compile $name failed"}
  & "$out/$name.exe"
  if ($LASTEXITCODE) {throw "test $name failed $LASTEXITCODE"}
}
Set-Location $gui
& $cc tests/minigui/modal_recovery.ml "$out/modal-linux" -I $gui -I $ccRoot --no-object-pipeline --target linux-x64
if ($LASTEXITCODE) {throw "compile modal_recovery failed"}
wsl.exe --cd $out --exec xvfb-run -a ./modal-linux
if ($LASTEXITCODE) {throw "modal_recovery failed"}
Set-Location $clientRoot
$dest = "build/preview-centered"
New-Item -ItemType Directory -Path "$dest/windows","$dest/linux" | Out-Null
Copy-Item "$out/msssh-b.exe" "$dest/windows/msssh.exe"
Copy-Item "$out/minigui_desktop.dll","$out/minigui_extra.dll" "$dest/windows"
Copy-Item "$out/msssh-b-linux" "$dest/linux/msssh"
Copy-Item "$out/libminigui_gtk.so" "$dest/linux"
foreach ($folder in 'windows','linux') {Copy-Item "$out/lang" "$dest/$folder" -Recurse}
if ((Get-FileHash "$dest/windows/msssh.exe").Hash -ne (Get-FileHash "$out/msssh-b.exe").Hash) {throw "Windows preview"}
if ((Get-FileHash "$dest/linux/msssh").Hash -ne (Get-FileHash "$out/msssh-b-linux").Hash) {throw "Linux preview"}
wsl.exe --cd (Resolve-Path "$dest/linux").Path --exec bash -c 'test -x ./msssh && test -f libminigui_gtk.so && test -f lang/english.json'
if($LASTEXITCODE){throw 'Linux preview layout'}
git -C "$gui" -c core.safecrlf=false diff --check
git -c core.safecrlf=false diff --check
```

## 2026-12-29 to 2026-12-30 — v1.7.3 release builds

MiniLang 1.3.46 built the packed Windows x64 client and Linux x64 ELF.
The initial Windows chooser check with MiniGui 32d6910 intermittently
observed (948,465) instead of (680,360). A local diagnostic probe saw a
664-pixel frame before the visible 1200-pixel frame. MiniGui acd5722 waits
for visibility. Both final builds use that commit. The Linux package
includes the rebuilt GTK library.

- MiniGui placement and modal recovery passed on Windows. Modal recovery
  passed on Linux. Three packed Windows probe runs placed the modeless
  window, question, error, Open and Save dialogs at the expected coordinates.
- All eight client suites passed on both platforms. The packed Windows
  client and an upgraded copy passed the positioning checks on 2560×1440
  and 1200×1920 monitors. The profile form appeared at (980,386) and
  (2860,626), respectively.
- Inno Setup 6 produced version 1.7.3.0. Disposable per-user tests passed
  fresh installation, Finish launch, shortcuts and an upgrade from v1.7.2.
  The upgraded executable matched the release build and started three times.
  The first upgrade driver force-stopped the GUI immediately before uninstall.
  Two binaries remained. A repeat with a normal window close and process
  exit passed all checks including complete removal. Repairing the original
  disposable installation and uninstalling it left only its pre-existing
  empty directory. No administrator installation was tested.
- The archive check compared every Linux file and mode. The extracted
  build passed dependency and placement checks at 2560×1440 and 1920×1080
  using GTK under WSL and Xvfb. Native Wayland was not tested.

Package SHA-256 values before upload

```text
12cdda0567f6b71b29dc8044ca994f9ee8f75ee5936fd0a8a1d732e0c58aa233  MiniSecureSSHClient-1.7.3-linux-x64.tar.gz
43fb9cf6c26dd399dccc4b2f67b626c1b9dd4e704d5944a6b477f56fea43d127  MiniSecureSSHClient-1.7.3-win-x64-setup.exe
```

PowerShell commands from the client root, grouped by check. UI drivers
and synthetic fixtures are local to the test environment. The initial
candidate used the parent staging directory. Its temporary diagnostic
copy of MiniGui recorded the chooser width on activation and timer delivery.

```powershell
$ErrorActionPreference='Stop'
$gui="K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
$ccRoot="$env:TEMP\msssh-release-152-b5e991\compiler\MiniLangCompilerML-1.3.46-windows-x64"
$cc="$ccRoot\mlc.exe"
$center="$env:TEMP\msssh-center-172-24b1"
$rel="$env:TEMP\msssh-release-172-9f22"
$iscc=Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
$v='1.7.3'
$slug='MiniLangProject/MiniSecureSSHClient'
$out="$env:TEMP\msssh-release-173-735a"
$pilot=$out
$out="$pilot/final"
$final=$out
$out=$pilot
powershell.exe -NoProfile -File "$out/measure-login.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-gui" -IncludeAi
if ($LASTEXITCODE -ne 0) {throw 'Windows GUI check failed'}
& $cc "$out/picker.ml" "$out/pickera.exe" -I "$out/debug" -I $ccRoot --no-object-pipeline --pack; if ($LASTEXITCODE){throw "build"}; 1..2 | ForEach-Object {powershell.exe -NoProfile -File "$out/debug.ps1" -Exe "$out/pickera.exe" -Work "$out/picker-a-$_"}
$out=$final
if (Test-Path -LiteralPath $out){throw 'Stage not empty'}
foreach($folder in 'win-build/lang','linux-native','linux-build','assets','public-download','lang'){New-Item -ItemType Directory -Path "$out/$folder" | Out-Null}
git ls-remote --tags --refs origin > "$out/tags-before.txt"
if($LASTEXITCODE -or (Select-String -Quiet -SimpleMatch "refs/tags/v$v" "$out/tags-before.txt")){throw 'Check remote tags'}
gh api "repos/$slug/releases/latest" > "$out/previous-release.json"
if($LASTEXITCODE -or (Get-Content "$out/previous-release.json" -Raw | ConvertFrom-Json).id -ne 502481629){throw 'Check previous release'}
Copy-Item "$rel/win-build/minigui_desktop.dll","$rel/win-build/minigui_extra.dll" "$out/win-build"
Copy-Item "$rel/package-linux.py" "$out"
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item lang/*.json "$out/lang"
Copy-Item tests/test_mcp_http.py "$out"
$g=(wsl.exe --exec wslpath -a $gui).Trim()
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail; cd "$1"; bash native/linux/build.sh "$2/linux-native"' bash $g $x
if ($LASTEXITCODE){throw 'GTK build failed'}
if ((Get-Content VERSION -Raw).Trim() -ne $v -or !(Select-String -Quiet -SimpleMatch ('const APP_VERSION = "' + $v + '"') src/app/version.ml)) {throw 'App version mismatch'}
Copy-Item README.md,VERSION "$out/win-build"
foreach ($file in 'measure.py','measure-login.ps1') {
  $driver=[IO.File]::ReadAllText("$center/$file").Replace('1.7.2',$v).Replace('msssh-b-linux',"MiniSecureSSHClient-$v-linux-x64/msssh")
  [IO.File]::WriteAllText("$out/$file",$driver,[Text.UTF8Encoding]::new($file.EndsWith('.ps1')))
}
Copy-Item "$rel/upgrade-test" "$out" -Recurse
Copy-Item VERSION "$out/upgrade-test" -Force
Copy-Item installer/MiniSecureSSHClient.iss,installer/msssh.ico "$out/upgrade-test/installer" -Force
Copy-Item "$out/measure-login.ps1" "$out/gui.ps1"
$file="$out/upgrade-test/tools/test-upgrade.ps1"
$script=[IO.File]::ReadAllText($file).Replace('1.7.2','1.7.3').Replace('1.7.1','1.7.2').Replace('msssh-release-171-c9ab','msssh-release-172-9f22')
[IO.File]::WriteAllText($file,$script,[Text.UTF8Encoding]::new($true))
Copy-Item "$out/win-build/*.dll" "$out"
Push-Location $gui
try {
 foreach ($test in 'minigui/dialog_placement.ml','minigui/modal_recovery.ml','presentation/window_placement.ml2') {
   $name=[IO.Path]::GetFileNameWithoutExtension($test)
   & $cc "tests/$test" "$out/$name.exe" -I $gui -I $ccRoot --no-object-pipeline
   if ($LASTEXITCODE) {throw "compile $name failed"}
   & "$out/$name.exe"
   if ($LASTEXITCODE) {throw "test $name failed $LASTEXITCODE"}
 }
 & $cc tests/minigui/modal_recovery.ml "$out/linux-native/modal-linux" -I $gui -I $ccRoot --no-object-pipeline --target linux-x64
 if ($LASTEXITCODE) {throw 'compile modal_recovery failed'}
 wsl.exe --cd "$out/linux-native" --exec xvfb-run -a ./modal-linux
 if ($LASTEXITCODE) {throw 'modal_recovery failed'}
} finally {Pop-Location}
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $ccRoot --subsystem windows --pack *> "$out/build-win.log"
Get-Content "$out/build-win.log" -Tail 4; if ($LASTEXITCODE){throw 'Windows compile failed'}
& $iscc "/DAppVersion=$v" "/DAppVersionInfo=$v.0" "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss" *> "$out/iscc.log"
Get-Content "$out/iscc.log" -Tail 5; if ($LASTEXITCODE){throw 'ISCC failed'}
(Get-Item "$out/assets/MiniSecureSSHClient-$v-win-x64-setup.exe").VersionInfo | Select-Object ProductVersion,FileVersion
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $ccRoot --target linux-x64 --no-object-pipeline *> "$out/build-linux.log"
Get-Content "$out/build-linux.log" -Tail 4; if ($LASTEXITCODE){throw 'Linux compile failed'}
py -3.14 "$out/package-linux.py" $PWD.Path $gui $out
if ($LASTEXITCODE){throw 'Package failed'}
foreach($test in 'test_logcatalog','test_update','test_mcp','test_mcp_http','test_i18n','test_storage','test_sessionlog','test_publishfile') {
  $base=$test.Replace('_','-')
  foreach ($target in 'win','linux'){
    $binary="$base-win.exe"; $extra=@()
    if($target -eq 'linux'){$binary="$base-linux"; $extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" "$out/$binary" -I src -I $gui -I $ccRoot @extra --no-object-pipeline *> "$out/$binary.build.log"
    if($LASTEXITCODE -ne 0){Get-Content "$out/$binary.build.log" -Tail 10; Write-Output "BUILD FAILED $binary"; throw 'test failed'}
    $params=@()
    if($test -eq 'test_logcatalog'){$params=@("./$target-fixture")}
    if($test -eq 'test_publishfile'){New-Item -ItemType Directory -Path "$out/$target-pub" | Out-Null; $params=@("./$target-pub")}
    if($test -in 'test_sessionlog','test_storage','test_vault','test_sqlite'){$params=@("./$base-$target.db")}
    Push-Location $out
    try {
      if($test -eq 'test_mcp_http'){
        if ($target -eq 'win'){py -3.14 test_mcp_http.py "./$binary" *> "$binary.log"}
        else {wsl.exe --cd $out --exec python3 test_mcp_http.py "./$binary" *> "$binary.log"}
      } elseif($target -eq 'win'){& "./$binary" @params *> "$binary.log"}
      else {wsl.exe --cd $out --exec "./$binary" @params *> "$binary.log"}
      if($LASTEXITCODE -ne 0 -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$binary.log")){Get-Content "$binary.log" -Tail 10; Write-Output "FAIL $binary"; throw 'test failed'}
      Write-Output "PASS $binary $(Get-Content "$binary.log" -Tail 1)"
    } finally {Pop-Location}
  }
}
& $cc "$center/native.ml" "$out/native.exe" -I $gui -I $ccRoot --no-object-pipeline --pack
if ($LASTEXITCODE){throw 'native check build failed'}
foreach ($i in 1,2,3) {
  powershell.exe -NoProfile -File "$center/native.ps1" -Exe "$out/native.exe" -Work "$out/native-$i"
  if ($LASTEXITCODE){throw "native UI check $i failed"}
}
$x=(wsl.exe --exec wslpath -a $out).Trim()
wsl.exe --exec bash -c 'set -euo pipefail
root=$(mktemp -d /tmp/msssh-173-package.XXXXXX)
echo "$root" > "$1/linux-test-dir"
name="MiniSecureSSHClient-$2-linux-x64"
tar -xzf "$1/assets/$name.tar.gz" -C "$root"
cp -r "$1/linux-fixture" "$1/measure.py" "$root/"
cd "$root"
test "$(tr -d "\r\n" < "$name/VERSION")" = "$2"
file "$name/msssh"
ldd "$name/msssh" > linux-dependencies.log
ldd "$name/libminigui_gtk.so" >> linux-dependencies.log
if grep -F "not found" linux-dependencies.log; then exit 1; fi
for size in 2560x1440 1920x1080; do xvfb-run -a -s "-screen 0 $size"x24 dbus-run-session -- python3 measure.py; done' bash $x $v
if ($LASTEXITCODE) {throw 'Linux package checks failed'}
powershell.exe -NoProfile -File "$out/measure-login.ps1" -Exe "$out/win-build/msssh.exe" -Work "$out/win-gui" -IncludeAi
if ($LASTEXITCODE -ne 0) {throw 'Windows GUI check failed'}
powershell.exe -NoProfile -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/installer-check" *> "$out/install-check.log"
Get-Content "$out/install-check.log" -Tail 10; if ($LASTEXITCODE -ne 0) {throw 'Windows setup rehearsal failed'}
powershell.exe -NoProfile -File "$out/upgrade-test/tools/test-upgrade.ps1" -PublishDir "$out/win-build" -WorkDir "$out/upgrade-check" *> "$out/upgrade-check.log"
Get-Content "$out/upgrade-check.log" -Tail 24; if ($LASTEXITCODE -ne 0) {throw 'Windows upgrade rehearsal failed'}
$file="$out/gui.ps1"
$close=@'
  if ($proc -and -not $proc.HasExited) {
    if ($main -and [S]::Pid($main) -eq $proc.Id) { [S]::Post($main,0x10,[IntPtr]::Zero,[IntPtr]::Zero) }
    if (!$proc.WaitForExit(12000)) { Stop-Process -InputObject $proc -Force; throw 'Client did not close normally' }
    if ($proc.ExitCode -ne 0) {throw 'Client shutdown failed'}
    Write-Output 'Client exited normally before uninstall'
  }
'@
$script=[IO.File]::ReadAllText($file).Replace('  if ($proc -and -not $proc.HasExited) { Stop-Process -InputObject $proc -Force }',$close)
[IO.File]::WriteAllText($file,$script,[Text.UTF8Encoding]::new($true))
powershell.exe -NoProfile -File "$out/upgrade-test/tools/test-upgrade.ps1" -PublishDir "$out/win-build" -WorkDir "$out/upgrade-clean" *> "$out/upgrade-clean.log"
Get-Content "$out/upgrade-clean.log" -Tail 23; if ($LASTEXITCODE -ne 0) {throw 'Windows upgrade rehearsal failed'}
$testId='55B69107-CA49-4C7F-84C6-F75F67F51945'
$testDir=Join-Path $env:LOCALAPPDATA "MiniSecureSSHClientVerify-$testId"
$testKey="HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{$testId}_is1"
$testSetup="$out/upgrade-check/MiniSecureSSHClient-verify-setup.exe"
if (!(Select-String -Quiet -SimpleMatch "$testDir\msssh.exe" "$out/upgrade-check.log") -or (Test-Path $testKey)) {throw 'Expected isolated upgrade fixture'}
if (@(Get-ChildItem -LiteralPath $testDir -Force).Count -ne 2) {throw 'Unexpected contents'}
foreach($name in 'msssh.exe','minigui_extra.dll'){
  if ((Get-FileHash -LiteralPath "$testDir/$name").Hash -ne (Get-FileHash -LiteralPath "$out/win-build/$name").Hash) {throw 'Unexpected test file'}
}
$env:APPDATA="$out\upgrade-check\appdata-$testId"
$flags=@('/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART','/SP-')
$p=Start-Process -FilePath $testSetup -ArgumentList ($flags+@('/DIR="'+$testDir+'"')) -WindowStyle Hidden -Wait -PassThru
if ($p.ExitCode -or (Get-ItemProperty $testKey).InstallLocation.TrimEnd('\') -ne $testDir -or (Get-ItemProperty $testKey).DisplayVersion -ne $v) {throw 'Verify repair install'}
$p=Start-Process -FilePath "$testDir\unins000.exe" -ArgumentList $flags -WindowStyle Hidden -Wait -PassThru
if ($p.ExitCode){throw 'Isolated repair uninstall failed'}
for ($i=0; $i -lt 40 -and (Test-Path -LiteralPath $testDir); $i++){Start-Sleep -Milliseconds 250}
if ((Test-Path -LiteralPath $testDir) -or (Test-Path $testKey)) {throw 'Repair fixture still present'}
Write-Output 'Disposable repair and uninstall passed'
$id='55B69107-CA49-4C7F-84C6-F75F67F51945'
$dir=Join-Path $env:LOCALAPPDATA "MiniSecureSSHClientVerify-$id"
if ((Test-Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{$id}_is1") -or @(Get-ChildItem -LiteralPath $dir -Force).Count) {throw 'Unexpected repair files'}
Write-Output 'No files or uninstall registration left in the original fixture'
$sha = foreach($name in 'MiniSecureSSHClient-1.7.3-linux-x64.tar.gz','MiniSecureSSHClient-1.7.3-win-x64-setup.exe'){
  (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $name
}
[IO.File]::WriteAllText("$out/assets/SHA256SUMS.txt",($sha -join "`n")+"`n",[Text.Encoding]::ASCII)
Get-Content "$out/assets/SHA256SUMS.txt"
git -C "$gui" -c core.safecrlf=false diff --check; if ($LASTEXITCODE){throw 'GUI whitespace'}
git -c core.safecrlf=false diff --check; if ($LASTEXITCODE){throw 'Client whitespace'}
```

## 2026-12-30 — v1.7.3 public release verification

Annotated tag `v1.7.3` points to `113bc81f266c7eb5bbc7fdd9a99913070d4ac470`.
The GitHub draft matched the local sizes and SHA-256 digests for both
packages and the checksum list. All three public downloads matched before
and after replacement. The first Windows update request still returned
v1.7.2. The retry selected v1.7.3 with a 64-character digest on Windows
and Linux. Only then was the v1.7.2 release removed. The final inventory
contained only v1.7.3 and all ten earlier tag object IDs were unchanged.

One-time release operations and checks from the client root. The live
check ran again before removing v1.7.2. The public download and live
checks ran again after the inventory check.

```powershell
$ErrorActionPreference='Stop'
$slug='MiniLangProject/MiniSecureSSHClient'
$out="$env:TEMP\msssh-release-173-735a/final"
$target=(git rev-parse HEAD).Trim()
git tag -a v1.7.3 $target -m "MiniSecureSSHClient 1.7.3"
if ($LASTEXITCODE){throw 'Tag failed'}
git push origin refs/tags/v1.7.3
if ($LASTEXITCODE){throw 'Tag push failed'}
gh release create v1.7.3 "$out/assets/MiniSecureSSHClient-1.7.3-win-x64-setup.exe" "$out/assets/MiniSecureSSHClient-1.7.3-linux-x64.tar.gz" "$out/assets/SHA256SUMS.txt" --repo $slug --verify-tag --draft --title "MiniSecureSSHClient 1.7.3" --notes-file "$out/release-notes.md" --target $target
if ($LASTEXITCODE){throw 'Draft creation failed'}
# Checks before and after publication
$meta = gh release view v1.7.3 --repo $slug --json databaseId,isDraft,tagName | ConvertFrom-Json
if (!$meta.isDraft -or $meta.tagName -ne 'v1.7.3') {throw 'Unexpected draft state'}
$r = gh api "repos/$slug/releases/$($meta.databaseId)" | ConvertFrom-Json
if ($r.assets.Count -ne 3 -or $r.tag_name -ne 'v1.7.3' -or $r.prerelease -or !$r.draft) {throw 'Unexpected release metadata'}
foreach ($name in 'MiniSecureSSHClient-1.7.3-linux-x64.tar.gz','MiniSecureSSHClient-1.7.3-win-x64-setup.exe','SHA256SUMS.txt') {
  $asset = $r.assets | Where-Object name -eq $name
  $local = Get-Item "$out/assets/$name"
  $hash=(Get-FileHash $local.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($asset.state -ne 'uploaded' -or $asset.size -ne $local.Length -or $asset.digest -ne ('sha256:'+$hash)) {throw "GitHub digest, state or size mismatch for $name"}
  Write-Output "Verified $name $hash"
}
$r.id | Set-Content "$out/new-release-id.txt"
Write-Output "Verified draft $($r.id) [$($r.name)]"
gh release edit v1.7.3 --repo $slug --draft=false --latest
if($LASTEXITCODE){throw 'Publication failed'}
$rid=[int](Get-Content "$out/new-release-id.txt")
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if ($latest.id -ne $rid -or $latest.tag_name -ne 'v1.7.3' -or $latest.draft -or $latest.prerelease -or $latest.assets.Count -ne 3) {throw 'Not latest'}
Write-Output "Latest release $($latest.html_url)"
foreach ($name in 'MiniSecureSSHClient-1.7.3-win-x64-setup.exe','MiniSecureSSHClient-1.7.3-linux-x64.tar.gz','SHA256SUMS.txt') {
  curl.exe --fail --silent --show-error --location --retry 2 --max-time 50 --output "$out/public-download/$name" "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.7.3/$name"
  if ($LASTEXITCODE -ne 0 -or (Get-FileHash "$out/public-download/$name" -Algorithm SHA256).Hash -ne (Get-FileHash "$out/assets/$name" -Algorithm SHA256).Hash) {throw "Public download mismatch $name"}
  Write-Output "PASS public download SHA-256 $name"
}
$x=(wsl.exe --exec wslpath -a $out).Trim()
& "$out/test-update-win.exe" --live *> "$out/updater-win.log"; $win=$LASTEXITCODE; Get-Content "$out/updater-win.log" -Tail 4
wsl.exe --exec "$x/test-update-linux" --live *> "$out/updater-linux.log"; $linux=$LASTEXITCODE; Get-Content "$out/updater-linux.log" -Tail 4
if ($win -ne 0 -or $linux -ne 0 -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.3 asset=MiniSecureSSHClient-1.7.3-win-x64-setup.exe digest=64' "$out/updater-win.log") -or !(Select-String -Quiet -SimpleMatch -Pattern 'live release 1.7.3 asset=MiniSecureSSHClient-1.7.3-linux-x64.tar.gz digest=64' "$out/updater-linux.log")) {throw 'Updater results not current'}
$rid=[long](Get-Content "$out/new-release-id.txt")
$latest = gh api "repos/$slug/releases/latest" | ConvertFrom-Json
$previous = gh api "repos/$slug/releases/502481629" | ConvertFrom-Json
if ($latest.id -ne $rid -or $latest.tag_name -ne 'v1.7.3' -or $latest.draft -or $latest.prerelease -or $latest.assets.Count -ne 3) {throw 'Latest release changed'}
if ($previous.tag_name -ne 'v1.7.2' -or $previous.id -ne 502481629 -or $previous.draft -or $previous.prerelease) {throw 'Previous release changed'}
gh api --method DELETE "repos/$slug/releases/502481629"
if ($LASTEXITCODE){throw 'Previous release removal failed'}
$rid=[long](Get-Content "$out/new-release-id.txt")
$ids=@(gh api --paginate "repos/$slug/releases?per_page=100" --jq '.[].id')
if ($LASTEXITCODE -or $ids.Count -ne 1 -or [long]$ids[0] -ne $rid){throw 'Check release inventory'}
gh release list --repo $slug --limit 10
$before=@(Get-Content "$out/tags-before.txt")
$after=@(git ls-remote --tags --refs origin)
if ($LASTEXITCODE -or $after.Count -ne ($before.Count+1) -or (Compare-Object $before @($after | Where-Object {$_ -notlike '*refs/tags/v1.7.3'}))) {throw 'Check tag inventory'}
Write-Output "Preserved $($before.Count) previous tags"
$tag = (git rev-list -n 1 v1.7.3).Trim()
if ((gh api "repos/$slug/commits/v1.7.3" --jq .sha) -ne $tag) {throw 'Unexpected remote tag commit'}
Write-Output "Checked v1.7.3 commit $tag"
```

## 2026-12-31 - MinUX x64 terminal client

Windows checkout `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniSecureSSHClient`,
sibling `MiniLangCompilerOptimization` with MiniLang 1.3.49 (ML 7ad62d3f,
Py f04dcf5f, MiniGui b549ad1f). Both local std/net.ml copies include the
subsecond timeval fix (SHA256 e3273addb8084a4e0bac1925dee690d964a1faf4effc6e822e9a69f44e70a914).
The original desktop entry failed to link for MinUX due to conflicting
localtime_r imports. MiniGui surface and SQLite also lack a MinUX backend.
MinUX now selects the terminal entry in src/app/main.ml.

The previous timeval calculation passed fractional seconds to the integer
encoder and intermittently produced error 1200 on a live SSH deadline.
Both libraries now split the milliseconds before division. The client also
avoids an import alias collision between std.crypto and local crypto.*
modules in the Python compiler.

### Builds from the client directory in PowerShell

```powershell
$base='../MiniLangCompilerOptimization'
$out='build/minux-x64'
New-Item -ItemType Directory -Force $out | Out-Null
# Initial attempt with the desktop entry, before introducing the terminal port
& "$base/MiniLangCompilerPy/build/minux-audit/checked.exe" src/app/main.ml "$out/msssh" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --target minux-x64 --no-object-pipeline --pack > "$out/msssh.compile.log"
# Current port
python tools/build-minux.py --compiler "$base/MiniLangCompilerPy/mlc_win64.py" --stdlib "$base/MiniLangCompilerPy" --out build/minux-x64/bootstrap *> build/minux-x64/bootstrap.log
Get-Content build/minux-x64/bootstrap.log -TotalCount 10
$base='../MiniLangCompilerOptimization'
python tools/build-minux.py
if ($LASTEXITCODE) {throw 'packaging failed'}
python tools/build-minux.py --object-pipeline --out build/minux-x64/mlo *> build/minux-x64/mlo.log
if ($LASTEXITCODE) {throw 'object build failed'}
Get-FileHash build/minux-x64/msssh,build/minux-x64/mlo/msssh,build/minux-x64/bootstrap/msssh | Format-Table -Property Hash
$base='../MiniLangCompilerOptimization'
$out='build/minux-x64'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
& $cc src/app/main.ml "$out/windows-check.exe" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --no-object-pipeline --subsystem windows --pack > "$out/windows-check.log"
if($LASTEXITCODE){Get-Content "$out/windows-check.log" -Tail 6; throw 'Windows build failed'}
Get-Content "$out/windows-check.log" -Tail 2
& $cc src/app/main.ml "$out/linux-check" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --no-object-pipeline --target linux-x64 --pack > "$out/linux-check.log"
if($LASTEXITCODE){Get-Content "$out/linux-check.log" -Tail 6; throw 'Linux build failed'}
Get-Content "$out/linux-check.log" -Tail 2
```

All three MinUX builds produced the same 1,912,943-byte packed ELF
(SHA256 fbae46db0af5ee4ba993fa35f84b323255a45d2e5e0831c71eac9234382a67bd).
The default compiler was MiniLangCompilerOptimization/MiniLangCompilerPy/build/minux-audit/checked.exe
(SHA256 0d49d5a4d25ac26510165a89f9135dc22a2ac2a05130130835f69bf8622916b8).
Windows and Linux desktop builds were checked for compilation only.

### Runtime checks in WSL Ubuntu

From the MiniLangCompilerOptimization directory, using the sibling MinUX
checkout with its built SDK and MinUX_disk.img. The guest runner stages a
copy. The local virtual environment contained Paramiko 4.0.0.

```sh
python3 -m venv --system-site-packages /tmp/msssh-minux-tests-1231
/tmp/msssh-minux-tests-1231/bin/pip install --disable-pip-version-check "paramiko>=3.5,<5"
(cd MiniLangCompilerPy && python3 tests/check_minux_network.py --minux-root ../../MinUX --native-libraries build/minux-audit/native --work /tmp/msssh-netcheck-1231)
cd ../MiniSecureSSHClient
sha256sum build/minux-x64/{,mlo/,bootstrap/}*.tar.gz
dest=$(mktemp -d /tmp/msssh-package-XXXXXX) && \
    echo "$dest" && \
    tar -xzf build/minux-x64/bootstrap/MiniSecureSSHClient-minux-x64.tar.gz -C "$dest" && \
    (cd "$dest" && \
    sha256sum -c SHA256SUMS && \
    test -x msssh && \
    readelf -d msssh | grep NEEDED) && \
    /tmp/msssh-minux-tests-1231/bin/python -B tests/interop/minux_guest.py --work /tmp/msssh-checks-1231 --client "$dest/msssh" --native "$dest"
```

The three archives had SHA256
40b58d31c3a2d4a2b79ceb9a762da9b68bb553438c936080277f6c80ebc07bca.
All six packaged checksums passed. The executable bit was set and the
ELF needed libc.so.1 and libminilang_minux.so. The compiler network
suite passed TCP, HTTP, UDP and TLS checks including send and receive
timeouts of 14,999 and 14,997 ms.

The extracted client and its bundled shared library passed in QEMU
(MinUX x64, ordinary user, guest log
`/tmp/msssh-checks-1231/msssh-19xn2eap/guest/driver.log`).
The driver exited 37 as expected. The loopback peer used a new ECDSA
P-256 host key and an echo-only test shell. A mismatched SHA256 pin
caused no password prompt and zero authentication attempts. A correct
pin allowed hidden password input, interactive PTY traffic and normal
exit. A separate refusal reported authentication failure and opened no
channel. Ctrl+] disconnected a second shell. Terminal attributes were
restored after exit. SFTP downloaded a binary file, refused a second
download to that path and uploaded the first file intact (66,307 bytes
compared on the host). No external SSH server or production credentials
were used. These checks cover the terminal build only.

## 2026-12-31 - MinUX desktop, SSH tabs and SFTP

The sibling workspace was
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization`.
Commands below start in MiniSecureSSHClient. Both compilers reported
1.3.49. The self-hosted build used
`../MiniLangCompilerOptimization/MiniLangCompilerPy/build/minux-audit/checked.exe`
and `../MiniLangCompilerOptimization/MiniLangCompilerML` as its standard
library. The native MiniLang runtime came from the same audit directory.

```sh
(cd ../MiniLangCompilerOptimization/MiniGui && python3 tools/build_minux_native.py --minux-root ../../MinUX)
```

```powershell
python tools/build-minux.py
$base='../MiniLangCompilerOptimization'
python tools/build-minux.py --compiler "$base/MiniLangCompilerPy/mlc_win64.py" --stdlib "$base/MiniLangCompilerPy" --out build/minux-x64/gui-bootstrap *> build/minux-x64/gui-bootstrap.log
$base='../MiniLangCompilerOptimization'
$out='build/minux-x64'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
& $cc src/app/main.ml "$out/windows-check.exe" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --no-object-pipeline --subsystem windows --pack > "$out/windows-check.log"
if($LASTEXITCODE){Get-Content "$out/windows-check.log" -Tail 6; throw 'Windows build failed'}
Get-Content "$out/windows-check.log" -Tail 2
& $cc src/app/main.ml "$out/linux-check" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --no-object-pipeline --target linux-x64 --pack > "$out/linux-check.log"
if($LASTEXITCODE){Get-Content "$out/linux-check.log" -Tail 6; throw 'Linux build failed'}
Get-Content "$out/linux-check.log" -Tail 2
```

The Windows and Linux builds compiled and packed. They were not launched.
The two MinUX compilers produced identical archives, SHA256
`4d68e810de3671625687b7f3c105045b44cda207a4663c1727cd3de1452e48a1`.
The packed GUI ELF was 2,960,551 bytes.

```sh
sha256sum build/minux-x64/{,gui-bootstrap/}*.tar.gz
dest=$(mktemp -d /tmp/msssh-gui-package-XXXXXX) && echo "$dest" && tar -xzf build/minux-x64/MiniSecureSSHClient-minux-x64.tar.gz -C "$dest" && (cd "$dest" && sha256sum -c SHA256SUMS && test -x msssh && test -x msssh-gui && readelf -d msssh-gui | grep NEEDED && readelf -d libminigui_minux.so | grep NEEDED)
dest=/tmp/msssh-gui-package-htkoL3 && /tmp/msssh-minux-tests-1231/bin/python -B tests/interop/minux_guest.py --work /tmp/msssh-checks-1231 --client "$dest/msssh" --native "$dest"
python3 tools/stage-minux.py
sha256sum build/minux-x64/MinUX-SSH.img
```

All eleven checksums and both executable flags passed. The desktop ELF
depends on libc.so.1, libminilang_minux.so and libminigui_minux.so.
MiniGui depends on libc.so.1. The extracted console client passed the
guest regression including pin refusal, hidden input, PTY interaction,
disconnect, SFTP round trip, existing destination protection and refused
login. The log was `/tmp/msssh-checks-1231/msssh-5lnd2a25/guest/driver.log`.
The staged image passed the installer readback and e2fsck. Its SHA256 was
`6ee63fb79fed9d57404940d94f5ec197846a0e6581e4f567543e6d1eb082b465`.

### Desktop test in WSL Ubuntu

The QEMU guest used user-mode networking. The only SSH peer was a local
Paramiko 4.0.0 fixture with an ephemeral host key, an echo-only shell and
in-memory files. The first runs used a temporary wrapper around
`tests/interop/minux_guest.py` and `paramiko_server.serve_shell`. No
production credentials or network servers were involved.

```sh
# First test peer, run from MiniLangCompilerOptimization in a separate shell
WS=$PWD
cd /tmp/msssh-gui-SnNOrC
/tmp/msssh-minux-tests-1231/bin/python -Bu peer.py "$WS" > peer.log 2>&1
```

```sh
# Launch from MiniLangCompilerOptimization in a second shell
WS=$PWD
cd /tmp/msssh-gui-SnNOrC
# Temporary 1280x800 test copy with four public connection fields
cat head.py tail.py > stage.py
python3 stage.py "$WS" msssh-gui && bash desk.sh gui
# Fresh 1600x900 image from the package, after stopping the first VM
cp "$WS/../MiniSecureSSHClient/build/minux-x64/MinUX-SSH.img" stock.img && bash desk.sh stock
```

The stock command expanded to

```sh
qemu-system-x86_64 -cpu qemu64,+rdrand -m 3072 -smp 4 -display none -monitor none -serial file:stock.log -qmp unix:stock.sock,server=on,wait=off -no-reboot -snapshot -drive file=stock.img,format=raw,if=ide -netdev user,id=net0 -device e1000,netdev=net0 -vga none -device virtio-vga,id=gpu0 -device qemu-xhci,id=xhci -device usb-kbd,bus=xhci.0 -device usb-mouse,bus=xhci.0 -audiodev none,id=a0 -device sb16,audiodev=a0
```

QMP sent keyboard and pointer events and captured PNGs using screendump.
The first desktop tests exercised the following interactions.

- Open SSH and change one character in the host key fingerprint. The
  mismatch ended the connection before prompting and the peer counted
  zero login requests. Canceling a verified prompt also sent no password.
  The password field displayed stars. A rejected login opened no shell.
- Open a shell, download /sample.bin, upload to /copy.bin, open a second
  shell using Recent Hosts and switch back. Each tab showed its own echo.
  The peer compared the returned bytes with the original 66,307-byte file.
- An early revision closed on window growth. After correcting the MinUX
  shared paint release request, resize the form to 1112x666 and the active
  shell to 1168x691. Both repainted and the shell echoed two more lines.
  Disconnect closed the tab and returned to Connections.

On the final stock image the SSH icon launched /bin/msssh-gui as the
ordinary desktop user. The form was empty apart from port 22. With the
stock German keyboard layout, Tab and Backspace, enter the public host,
port, username and fingerprint, then sign in. The shell echoed
`Hallo von MinUX`. With that tab open, download /sample.bin to
/home/user/sample.bin, then upload it as /verified.bin. The peer verified
all 66,307 bytes. The shell still echoed text after switching back.
Sending `exit` showed the remote farewell and a closed tab.

To repeat the desktop check without any temporary wrappers, use the
QEMU example in MINUX.md and launch the following fixture in another
terminal from the client checkout.

```sh
/tmp/msssh-minux-tests-1231/bin/python -Bu tests/interop/minux_desktop_peer.py
```

The test peer binds only to 127.0.0.1 and prints the guest-facing address,
port and fresh fingerprint. Use tester and the synthetic test password
from Peer in tests/interop/minux_guest.py. Enter it only into the verified
prompt. Download /sample.bin once to a new path and upload the result as
/returned.bin. Open SSH, send a line and disconnect. Change one character
of the fingerprint and reconnect. Stop the fixture with Ctrl+C.

I repeated the upload on the staged guest using the file already downloaded,
then opened a shell, disconnected, and tried the modified fingerprint.
The repository fixture reported an identical 66,307-byte upload, one
password request for the shell and zero for the mismatched pin. Screenshots
and the disk image are local build outputs, excluded from version control.

Closing the window via its title bar returned to the desktop. On that
last close the MinUX desktop logged one `paint-error` for the retired
surface (pid 0) immediately after delivering CLOSE. No such entry appeared
during the interactive session. The last screenshot showed the desktop
with no residual client window. Check in the same WSL work directory with
`grep -c 'paint-error' stock.log` and `tail -4 stock.log`.

## 2026-12-31 - Shared MiniGui desktop on MinUX

Supersedes the provisional MinUX-specific desktop described above.
Client 1.7.3, client base 9eee14c, MiniGui base b549ad1 with the local
changes. These checks used the self-hosted MiniLang compiler 1.3.49.
The desktop builds src/app/main.ml without a target-specific UI switch.
Only the console binary defines MSSSH_TERMINAL.

From the client checkout on WSL Ubuntu, with the MinUX SDK built in
../MinUX, python3-pil and fonts-roboto-unhinted installed, the native
build used the following inputs. The temporary directory was local to
this test. The SQLite script checks the archive digest before compilation.

```sh
T=/tmp/msssh-common-6Mk3mI
curl -fsSL https://www.sqlite.org/2026/sqlite-amalgamation-3530400.zip -o "$T/sqlite.zip"
python3 -B tools/build-minux-sqlite.py "$T/sqlite.zip"
(cd ../MiniLangCompilerOptimization/MiniGui && python3 -B tools/build_minux_native.py --minux-root ../../MinUX --output /dev/shm/sshg-OeaIYk/bridge && cp /dev/shm/sshg-OeaIYk/bridge/libminigui_minux.so build/native/minux-x64/)
```

The notices in build/native/minux-x64 came from the same builder with
its default output directory. SQLite 3.53.4 produced libsqlite3.so.0,
SHA256 29b19fa36951b1242f6d81830ad04ef29715abae2cd2698fa4d68d3777f674cf.
The default Unix VFS failed with an I/O error because MinUX libc rejects
fcntl record locks. The stock unix-dotfile suffix collided with the
desktop's already-open vault.db.lock. The packaged VFS uses .dblk and
the application still holds its own exclusive lock.

PowerShell from the client checkout:

```powershell
$base='../MiniLangCompilerOptimization'
$out='build/minux-x64'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
python tools/build-minux.py
& $cc tests/interop/minux_vault.ml "$out/vault-check" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --target minux-x64 --no-object-pipeline --pack
& $cc tests/test_vault.ml "$out/windows-vault.exe" -I src -I "$base/MiniLangCompilerML" --no-object-pipeline --pack
& "$out/windows-vault.exe" "$out/vault-$([guid]::NewGuid()).db"
& $cc src/app/main.ml "$out/windows-check.exe" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --no-object-pipeline --subsystem windows --pack
& $cc src/app/main.ml "$out/linux-check" -I src -I "$base/MiniGui" -I "$base/MiniLangCompilerML" --no-object-pipeline --target linux-x64 --pack
```

The Windows vault test passed all 14 checks including wrong-password
rejection, secret persistence and refusal to recreate an existing vault.
A separate MinUX test held the application lock while creating, closing
and reopening the database. It read back the stored setting and verified
that no .dblk directory remained. The compiler guest driver reported
MINILANG_STATUS=0 EXPECTED=0 and MINILANG_GUEST_PROGRAM_PASSED.
The driver used a private copy of the earlier MinUX-SSH.img as its base
and replaced the native libraries in its working copy. From WSL:

```sh
T=/tmp/msssh-common-6Mk3mI
W=../MiniLangCompilerOptimization
mkdir -p "$T/ntest"
cp "$W/MiniLangCompilerPy/build/minux-audit/native/libminilang_minux.so" "$W/MiniGui/build/native/minux-x64/libminigui_minux.so" build/minux-x64/native/libsqlite3.so.0 "$T/ntest/"
python3 -B "$W/MiniLangCompilerPy/tests/run_minux_guest.py" --minux-root ../MinUX --image /tmp/msssh-gui-SnNOrC/stock.img --work "$T/probe6" --image-size-mib 128 --native-libraries "$T/ntest" --expected-exit 0 build/minux-x64/vault-check
/tmp/msssh-minux-tests-1231/bin/python -B tests/interop/minux_guest.py --work "$T/cli-test"
```

The separate msssh console test passed pin and authentication rejection,
hidden input, shell, disconnect and SFTP no-replace checks with a
66,307-byte payload. During desktop testing the original echo fixture
returned SFTP status 8 for OPENDIR. The desktop fixture now lists its
in-memory root directory as well.

The Windows and Linux GUI builds also completed successfully. The Linux
vault test passed the same checks from WSL. In PowerShell:

```powershell
$base='../MiniLangCompilerOptimization'
$out='build/minux-x64'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
& $cc tests/test_vault.ml "$out/linux-vault" -I src -I "$base/MiniLangCompilerML" --no-object-pipeline --target linux-x64 --pack
if($LASTEXITCODE){throw 'Test build failed'}
wsl.exe -d Ubuntu --exec ./build/minux-x64/linux-vault "/tmp/msssh-common-6Mk3mI/vault-$([guid]::NewGuid()).db"
exit $LASTEXITCODE
```

Desktop acceptance used QEMU in WSL with the following options. Run from
the client directory. The test scripts and captured screens were kept
outside source control. The only server was the loopback test fixture.
Use a fresh guest image, never an existing vault.

```sh
T=/tmp/msssh-common-6Mk3mI
python3 -B tools/stage-minux.py --out build/minux-x64/MinUX-Desktop.img
cp build/minux-x64/MinUX-Desktop.img "$T/end.img"
# In a separate terminal, from the client directory
/tmp/msssh-minux-tests-1231/bin/python -Bu tests/interop/minux_desktop_peer.py
# In the first terminal
cd "$T"
mode=end
qemu-system-x86_64 -cpu qemu64,+rdrand -m 3072 -smp 4 -display none -monitor none \
  -serial file:$mode.log -qmp unix:$mode.sock,server=on,wait=off -no-reboot \
  -snapshot -drive file=$mode.img,format=raw,if=ide -netdev user,id=net0 \
  -device e1000,netdev=net0 -vga none -device virtio-vga,id=gpu0 \
  -device qemu-xhci,id=xhci -device usb-kbd,bus=xhci.0 -device usb-mouse,bus=xhci.0 \
  -audiodev none,id=a0 -device sb16,audiodev=a0
```

QMP input and screendump on the first shared desktop archive
(114e25cc4061e5ecc70bf4631f3e61f9baae7660452f522bdb05e089416db360)
showed the actual guest desktop. Double-click SSH, submit the initial
unlock form, create a test vault, save MinUX-Testserver with the printed
host and port, user tester and an empty password field. Compare the full
ECDSA SHA256 fingerprint in the confirmation dialog to the fixture output.
After accepting, enter the fixture password in the masked prompt. The
terminal returned `echo:Hallo von MinUX`. The SFTP dialog listed sample.bin.
Download to /home/user/returned.bin, then upload it. The fixture reported
`SFTP round trip 66307 bytes, identical True`. Statistics showed both
transfer spikes and the live ping. Close Statistics, disconnect and exit.
Opening the client again in the same VM and unlocking showed the saved
profile, last connection time and fingerprint. The edit form had the same
host, port and user. On one of two exits the MinUX desktop logged a single
`paint-error` for pid 0 after retiring the window. No such error appeared
during use. Inspect with `grep -nE 'CLOSE|paint-error' end.log`.

The 880-pixel Settings form initially extended below the 741-pixel owner.
The final MiniGui build fits oversized dialogs into the owner and uses
the same bounds for painting and hit testing.

The final build repeated the MiniGui native and package commands above.
From WSL, in the client checkout, the test used a fresh image and a copy
of it as build/minux-x64/MinUX-Desktop.img. QEMU used mode=ship with the
same options and snapshot mode as above.

```sh
T=/tmp/msssh-common-6Mk3mI
python3 -B tools/stage-minux.py --out "$T/ship.img"
cp "$T/ship.img" build/minux-x64/MinUX-Desktop.img
sha256sum build/minux-x64/MinUX-Desktop.img "$T/ship.img"
mkdir -p "$T/vs"
tar -xzf build/minux-x64/MiniSecureSSHClient-minux-x64.tar.gz -C "$T/vs"
(cd "$T/vs" && sha256sum --check SHA256SUMS)
```

All 14 archive members passed verification. The two desktop packages
contain identical executables. Only the MiniGui library, guide and
manifest changed (compare the two extracted directories with
`diff -qr "$T/verify" "$T/vs"`). Final SHA256 values:

- MiniSecureSSHClient-minux-x64.tar.gz: ccc310e77f7747035886417004188f30ef75b8111aec7961f0769b38f2253b42
- MinUX-Desktop.img: 46174ba4f8b2d038d5b08951e1070e9bbd588049f3ba127e4d98be0dce76394c
- msssh-gui: 6d52e5a1f408d1a353695bb2dd47d439bc47900c796f320e9bc18bc4f00a6c59

On the final image, launch SSH as the standard desktop user and create
a new vault. The full Settings form, language dropdown, Save and Cancel
buttons fit at the original 1184 by 741 content size. Selecting English
and clicking Save translated the shell. Repeating the profile and host
verification check gave a working terminal (echo:MiniGui on MinUX).
With the same in-memory server, download sample.bin to /home/user/verify.bin
and upload that path. The directory then contained verify.bin with 66,307
bytes. Statistics showed the ping and both SFTP transfers. Cancel in
Settings dismissed the dialog. After disconnect and a relaunch, English
persisted. An empty password was rejected. The test password unlocked the
saved server, fingerprint, last connection time and read-only session log.
Opening the log showed connect, SFTP open/close and disconnect entries.

Both closes returned to the desktop. As in the previous test,
`grep -nE 'CLOSE|paint-error' "$T/ship.log"` showed one paint-error with
pid 0 after the first CLOSE and none during use. The MinUX compositor
still occasionally attempts to paint an already retired surface.
Local QEMU screen captures are in build/minux-x64/screenshots under
minux-desktop-*. The additional *-de.png captures of profile, terminal
and statistics views come from the earlier German end.img run.

No external SSH host or existing user data was used. This is a functional
and visual guest check, not a pixel comparison of every screen. MinUX uses
a different outer frame, font rasterization, inline dialogs and text-based
file prompts. The shared agent option has no MinUX transport. Tray and
automatic updates are unavailable. The commands above used checked.exe.
An exploratory Python compiler build stopped on the vault import alias in
src/log/passwordchange.ml. It was not used for the desktop package.

## 2026-12-31 - 1.8.0 packages for Windows, Linux and MinUX

The native bridges were rebuilt for MiniGui 0.7.0 (b062091). The commands
below start in MiniLangCompilerOptimization. Each block uses a fresh shell.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File MiniGui/native/windows/build.ps1
```

```bash
cd MiniGui && bash native/linux/build.sh && python3 -B tools/build_minux_native.py --minux-root ../../MinUX && sha256sum build/native/{minux-x64/libminigui_minux.so,linux-x64/libminigui_gtk.so}
```

```powershell
Set-Location MiniGui; $mlc=(Resolve-Path ../MiniLangCompilerPy/build/minux-audit/checked.exe).Path; ./tools/package-release.ps1 -Compiler $mlc -IncludeLinux -IncludeMinux
@'
from pathlib import Path
import hashlib,json,zipfile,subprocess
path=Path("dist/MiniGui-0.7.0.zip")
assert hashlib.sha256(path.read_bytes()).hexdigest()==path.with_suffix(".zip.sha256").read_text().split()[0]
tracked=set(subprocess.check_output(["git","ls-files"],text=True).splitlines())
with zipfile.ZipFile(path) as z:
 assert not z.testzip()
 names={n.replace(chr(92),"/"):n for n in z.namelist() if not n.endswith(("/",chr(92)))}
 data=lambda f:z.read(names[f])
 info=json.loads(data("BUILD_INFO.json"))
 assert info["version"]=="0.7.0" and info["sourceRevision"]==subprocess.check_output(["git","rev-parse","HEAD"],text=True).strip()
 for name,digest in info["runtimeSha256"].items():
  assert hashlib.sha256(data(name)).hexdigest()==digest,name
 for tool in ["tools/minigui","tools/minigui-minux","tools/minigui.exe","tools/minux_font.py","tools/build_minux_native.py","MiniGuiLib/surface_minux.ml2"]:
  assert data(tool)
 extra=set(names)-tracked-set(info["runtimeSha256"])-{"BUILD_INFO.json","tools/minigui","tools/minigui-minux","tools/minigui.exe"}
 print("files",len(names),"native hashes",len(info["runtimeSha256"]),"unexpected",list(extra)[:10])
 assert not extra
 assert not set(f for f in tracked if f.startswith(("native/","MiniGuiLib/")))-set(names)
'@ | python -
Set-Location dist/MiniGui-0.7.0
./tools/minigui.exe validate examples/hello-gui/app.mson
```

```bash
cd MiniGui/dist/MiniGui-0.7.0 && ./tools/minigui validate examples/hello-gui/app.mson
```

The ZIP contained 517 files. Its revision and six native runtime hashes
matched. Both host CLIs validated the hello-gui example. The guest SDK CLI
printed usage and returned 2 as expected (guest command below).

The application used self-hosted compiler 1.3.49 and the MinUX-enabled
standard library at MiniLangCompilerML 57ccf4a. From MiniSecureSSHClient
in PowerShell, with the local Linux packager from 1.7.3 and the SQLite
bridge built in the previous check, the release commands were

```powershell
$ErrorActionPreference='Stop'
$root=(Resolve-Path ../MiniLangCompilerOptimization).Path
$cc="$root/MiniLangCompilerPy/build/minux-audit/checked.exe"
$gui="$root/MiniGui"
$std="$root/MiniLangCompilerML"
$out="$PWD/build/release-180"
$v=(Get-Content VERSION -Raw).Trim()
if ($v -ne '1.8.0' -or !(Select-String -Quiet -SimpleMatch ('const APP_VERSION = "'+$v+'"') src/app/version.ml)) {throw 'App version mismatch'}
foreach($dir in @('assets','win-build/lang','linux-build','linux-native','checks','minux','public')){ New-Item -ItemType Directory -Path "$out/$dir" | Out-Null }
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item README.md,VERSION "$out/win-build"
Copy-Item "$env:TEMP/msssh-release-173-735a/final/package-linux.py" "$out"
Copy-Item "$gui/build/native/linux-x64/libminigui_gtk.so" "$out/linux-native"
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $std --subsystem windows --no-object-pipeline --pack *> "$out/build-win.log"
Get-Content "$out/build-win.log" -Tail 4; if ($LASTEXITCODE){throw 'Windows compile failed'}
Copy-Item "$gui/build/native/windows-x64/*.dll" "$out/win-build"
$iscc=Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
& $iscc "/DAppVersion=$v" "/DAppVersionInfo=$v.0" "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss" *> "$out/iscc.log"
Get-Content "$out/iscc.log" -Tail 6; if ($LASTEXITCODE){throw 'Installer failed'}
(Get-Item "$out/assets/MiniSecureSSHClient-$v-win-x64-setup.exe").VersionInfo | Select-Object ProductVersion,FileVersion
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $std --target linux-x64 --no-object-pipeline *> "$out/build-linux.log"
Get-Content "$out/build-linux.log" -Tail 4; if ($LASTEXITCODE){throw 'Linux compile failed'}
python -B "$out/package-linux.py" $PWD.Path $gui $out
if ($LASTEXITCODE){throw 'Package failed'}
python -B tools/build-minux.py --out "$out/minux" *> "$out/build-minux.log"
Get-Content "$out/build-minux.log" -Tail 6; if ($LASTEXITCODE){throw 'MinUX compile failed'}
Copy-Item "$out/minux/MiniSecureSSHClient-minux-x64.tar.gz" "$out/assets/MiniSecureSSHClient-$v-minux-x64.tar.gz"
foreach($target in 'win','linux'){
  $file="$out/checks/update-$target"
  $extra=@()
  if($target -eq 'win'){$file+='.exe'}else{$extra=@('--target','linux-x64')}
  & $cc tests/test_update.ml $file -I src -I $gui -I $std --no-object-pipeline @extra
  if($LASTEXITCODE){throw 'build failed'}
  if($target -eq 'win'){& $file > "$file.log"}else{wsl.exe -d Ubuntu --exec ./build/release-180/checks/update-linux > "$file.log"}
  if($LASTEXITCODE -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$file.log")){Get-Content "$file.log" -Tail 4; throw 'updater test'}
  Get-Content "$file.log" -Tail 1
}
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/checks/installer" *> "$out/checks/installer.log"
$result=$LASTEXITCODE; Get-Content "$out/checks/installer.log" -Tail 24;exit $result
```

The unsigned Inno Setup build reported product version 1.8.0 and file
version 1.8.0.0. The isolated test installer passed install, launch,
upgrade, relaunch and uninstall. Both offline updater suites passed.
The Linux packager checked each file and its mode.

These WSL commands start in MiniLangCompilerOptimization. They use the
same temporary QEMU workspace and desktop launcher as the previous check.

```bash
(cd ../MiniSecureSSHClient/build/release-180/assets && sha256sum MiniSecureSSHClient-1.8.0-* > SHA256SUMS.txt && sha256sum --check SHA256SUMS.txt && cat SHA256SUMS.txt)
WS=$PWD
T=/tmp/msssh-common-6Mk3mI
cd "$T"
(
set -e
mkdir -p "$T/linux180"
cd "$T/linux180"
tar -xzf "$WS/../MiniSecureSSHClient/build/release-180/assets/MiniSecureSSHClient-1.8.0-linux-x64.tar.gz"
cd MiniSecureSSHClient-1.8.0-linux-x64
XDG_DATA_HOME="$T/linux180/appdata" GDK_BACKEND=x11 GSETTINGS_BACKEND=memory xvfb-run -a bash -c '
 ./msssh > ../launch.log 2>&1 &
 app=$!
 trap "kill $app 2>/dev/null || true" EXIT
 for i in {1..100}; do
   if xdotool search --onlyvisible --name "MiniSecureSSHClient 1\.8\.0" getwindowname; then
     xdotool search --onlyvisible --name "MiniSecureSSHClient" getwindowname %@
     exit 0
   fi
   kill -0 "$app" || break
   sleep 0.15
 done
 tail -5 ../launch.log
 exit 1'
)
(set -e; dir="$WS/../MiniSecureSSHClient/build/release-180"; mkdir -p minux180; cd minux180; bundle="$dir/assets/MiniSecureSSHClient-1.8.0-minux-x64.tar.gz"; tar -xzf "$bundle"; sha256sum --check SHA256SUMS; test "$(cat VERSION)" = 1.8.0; python3 -B stage-minux.py --base "$WS/../MinUX/MinUX_disk.img" --bundle "$bundle" --out "$T/rel.img"; cp "$T/rel.img" "$dir/MinUX-Desktop-1.8.0.img")
mkdir -p n180 && cp minux180/libminilang_minux.so n180/ && python3 -B "$WS/MiniLangCompilerPy/tests/run_minux_guest.py" --minux-root "$WS/../MinUX" --work "$T/sdk-guest-070" --native-libraries "$T/n180" --expected-exit 2 "$WS/MiniGui/dist/MiniGui-0.7.0/tools/minigui-minux"
bash desk.sh rel
```

All three outer hashes and the MinUX archive's inner manifest passed.
The extracted Linux application displayed MiniSecureSSHClient 1.8.0
in Xvfb. The bundled MinUX installer staged both programs on a disk copy.
In the QEMU snapshot, desktop login and double-clicking SSH opened
MiniSecureSSHClient 1.8.0. Creating a disposable vault opened the profile
dialog. Local captures are in build/release-180/checks/rel180.png and
rel180-profile.png. The disk is kept local because it inherits account
data from the input disk.

In the same WSL workspace after closing the desktop, the extracted
console executable passed the local guest suite, including host pin and
authentication rejection, echo-free login, PTY shell, disconnect, SFTP
no-replace and a 66,307-byte transfer.

```bash
(cd "$WS/../MiniSecureSSHClient" && /tmp/msssh-minux-tests-1231/bin/python -B tests/interop/minux_guest.py --client "$T/minux180/msssh" --work "$T/cli180" > "$T/cli180.log" 2>&1); rc=$?; tail -4 cli180.log; exit $rc
```

## 2026-12-31 - Public downloads and live update checks for 1.8.0

GitHub reported v1.8.0 (c146096) and MiniGui v0.7.0 (b062091) as the latest
releases. The Windows and Linux updater tests each selected the matching
1.8.0 asset and read a 64-character digest. From MiniSecureSSHClient in
PowerShell, the checks were

```powershell
gh release view v1.8.0 --json name,url,isDraft,isPrerelease,assets --jq '{name,url,isDraft,isPrerelease,assets:[.assets[]|{name,size,state,digest}]}'
gh api repos/MiniLangProject/MiniSecureSSHClient/releases/latest --jq .html_url
gh api repos/MiniLangProject/MiniGui/releases/latest --jq .html_url
gh release download v0.7.0 -R MiniLangProject/MiniGui --dir build/release-180/public/sdk
gh release download v1.8.0 --dir build/release-180/public
& ./build/release-180/checks/update-win.exe --live
if($LASTEXITCODE){exit $LASTEXITCODE}
wsl.exe -d Ubuntu --exec ./build/release-180/checks/update-linux --live
```

All three downloaded application packages matched the original manifest.
The MiniGui ZIP matched the published checksum and the local build
(a945110f9bc75930cceabf54d204cc196cba706fb30f5c8d8356bbc9df583fbc).
Unauthenticated downloads of all six files matched the GitHub CLI copies
byte for byte. Run each WSL block from MiniLangCompilerOptimization.

```bash
cd ../MiniSecureSSHClient/build/release-180/public && cmp SHA256SUMS.txt ../assets/SHA256SUMS.txt && sha256sum --check SHA256SUMS.txt && cd sdk && sha256sum --check MiniGui-0.7.0.zip.sha256 && sha256sum MiniGui-0.7.0.zip
```

```bash
set -euo pipefail
cd ../MiniSecureSSHClient/build/release-180/public
for file in MiniSecureSSHClient-1.8.0-* SHA256SUMS.txt; do
  curl -fsSL --retry 2 "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.8.0/$file" | cmp - "$file"
  echo "$file OK"
done
for file in MiniGui-0.7.0.zip MiniGui-0.7.0.zip.sha256; do
  curl -fsSL --retry 2 "https://github.com/MiniLangProject/MiniGui/releases/download/v0.7.0/$file" | cmp - "sdk/$file"
  echo "$file OK"
done
```

## 2027-01-01 - MinUX update discovery and 1.8.1 release checks

The checks directory was created under build/release-181 for test output.
The builds used the 1.3.49 self-hosted compiler, standard library at
57ccf4a and MiniGui 0.7.0 from the 1.8.0 validation. Run the PowerShell
commands in MiniSecureSSHClient. The local packaging helper is the same
one used for 1.8.0. The live test define enables the network path only in
the test executable because the guest harness passes no arguments.

```powershell
$ErrorActionPreference='Stop'
$root=(Resolve-Path ../MiniLangCompilerOptimization).Path
$cc="$root/MiniLangCompilerPy/build/minux-audit/checked.exe"
$gui="$root/MiniGui"
$std="$root/MiniLangCompilerML"
$out="$PWD/build/release-181"
$v=(Get-Content VERSION -Raw).Trim()
if ($v -ne '1.8.1' -or !(Select-String -Quiet -SimpleMatch ('const APP_VERSION = "'+$v+'"') src/app/version.ml)) {throw 'App version mismatch'}
New-Item -ItemType Directory -Path "$out/checks" -Force | Out-Null
foreach($dir in @('assets','win-build/lang','linux-build','linux-native','minux','public')){ New-Item -ItemType Directory -Path "$out/$dir" | Out-Null }
Copy-Item lang/*.json "$out/win-build/lang"
Copy-Item README.md,VERSION "$out/win-build"
Copy-Item build/release-180/package-linux.py "$out"
Copy-Item "$gui/build/native/linux-x64/libminigui_gtk.so" "$out/linux-native"
& $cc src/app/main.ml "$out/win-build/msssh.exe" -I src -I $gui -I $std --subsystem windows --no-object-pipeline --pack
if ($LASTEXITCODE){throw 'Windows compile failed'}
Copy-Item "$gui/build/native/windows-x64/*.dll" "$out/win-build"
$iscc=Join-Path $env:LOCALAPPDATA 'Programs/Inno Setup 6/ISCC.exe'
& $iscc "/DAppVersion=$v" "/DAppVersionInfo=$v.0" "/DSourceDir=$out/win-build" "/DOutputDir=$out/assets" "$PWD/installer/MiniSecureSSHClient.iss" *> "$out/iscc.log"
Get-Content "$out/iscc.log" -Tail 4; if ($LASTEXITCODE){throw 'Installer failed'}
(Get-Item "$out/assets/MiniSecureSSHClient-$v-win-x64-setup.exe").VersionInfo | Select-Object ProductVersion,FileVersion
& $cc src/app/main.ml "$out/linux-build/msssh" -I src -I $gui -I $std --target linux-x64 --no-object-pipeline
if ($LASTEXITCODE){throw 'Linux compile failed'}
python -B "$out/package-linux.py" $PWD.Path $gui $out
if ($LASTEXITCODE){throw 'Package failed'}
python -B tools/build-minux.py --out "$out/minux"
if ($LASTEXITCODE){throw 'MinUX compile failed'}
Copy-Item "$out/minux/MiniSecureSSHClient-minux-x64.tar.gz" "$out/assets/MiniSecureSSHClient-$v-minux-x64.tar.gz"
foreach($target in 'win','linux','minux'){
  $file="$out/checks/update-$target"
  $extra=@()
  if($target -eq 'win'){$file+='.exe'}else{$extra=@('--target',"$target-x64")}
  & $cc tests/test_update.ml $file -I src -I $gui -I $std --no-object-pipeline @extra
  if($LASTEXITCODE){throw 'build failed'}
  if($target -eq 'minux'){continue}
  if($target -eq 'win'){& $file > "$file.log"}else{wsl.exe -d Ubuntu --exec ./build/release-181/checks/update-linux > "$file.log"}
  if($LASTEXITCODE -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$file.log")){Get-Content "$file.log" -Tail 4; throw 'updater test'}
  Get-Content "$file.log" -Tail 1
}
& $cc tests/test_update.ml "$out/checks/update-live" -I src -I $gui -I $std --no-object-pipeline --target minux-x64 --pack -DMSSSH_TEST_LIVE
Copy-Item src "$out/checks/oldsrc" -Recurse
$versionFile="$out/checks/oldsrc/app/version.ml"
[IO.File]::WriteAllText($versionFile,[IO.File]::ReadAllText($versionFile).Replace('1.8.1','1.7.3'))
& $cc "$out/checks/oldsrc/app/main.ml" "$out/checks/msssh-gui-old" -I "$out/checks/oldsrc" -I $gui -I $std --target minux-x64 --no-object-pipeline --pack
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tools/verify-installer.ps1 -PublishDir "$out/win-build" -WorkDir "$out/checks/installer" *> "$out/checks/installer.log"
$result=$LASTEXITCODE; Get-Content "$out/checks/installer.log" -Tail 8;exit $result
```

The offline Windows and Linux test suites passed, as did the isolated
installer test including launch, upgrade and removal. The unsigned installer
reported product version 1.8.1 and file version 1.8.1.0. Both languages
have the same keys and all four update placeholders. A mismatched CA
bundle stopped the packager before compilation. Run this in another shell
using the same PowerShell variables.

```powershell
python -B -c "import json,pathlib,re; langs=[json.loads(pathlib.Path(f'lang/{x}.json').read_text(encoding='utf-8-sig')) for x in ('english','german')]; assert langs[0].keys()==langs[1].keys(); assert all(sorted(re.findall(r'{[0-9]}',x['update.minux']))==['{0}','{1}','{2}','{3}'] for x in langs)"
if($LASTEXITCODE){throw 'language mismatch'}
New-Item -ItemType Directory -Path "$out/checks/bad-native" -Force | Out-Null
Set-Content "$out/checks/bad-native/ca-certificates.crt" 'deliberately invalid fixture'
python -B tools/build-minux.py --native "$out/checks/bad-native" --out "$out/checks/bad-build" 2> "$out/checks/ca-guard.log"
if($LASTEXITCODE -ne 2 -or !(Select-String -Quiet -SimpleMatch 'Expected the pinned' "$out/checks/ca-guard.log")){throw 'bad bundle test failed'}
Get-Content "$out/checks/ca-guard.log" -Tail 1
exit 0
```

The following commands ran in Ubuntu WSL, starting in MiniSecureSSHClient.
The temporary directory retains the desktop helper scripts and the local
1.8.0 image rel.img from the preceding checks. The outer and inner
checksums passed. The stock disk copy contained the toolchain CA bundle
owned by root with mode 0644. The MinUX offline and live suites passed.
The live check selected MiniSecureSSHClient-1.8.0-minux-x64.tar.gz with
a 64-character digest and rejected a response over the test limit of
64 bytes. A second disk copy retained a pre-existing empty CA file and
its mode 0600. The same live test then failed closed with TLS error 267
and the expected exit code 1. The Linux package launched in Xvfb with
the 1.8.1 title.

```bash
WS=$PWD
T=/tmp/msssh-common-6Mk3mI
cd "$T"
set -e
py="$WS/../MiniLangCompilerOptimization/MiniLangCompilerPy"
out="$WS/build/release-181"
(cd "$out/assets"; sha256sum MiniSecureSSHClient-1.8.1-* > SHA256SUMS.txt; sha256sum -c SHA256SUMS.txt; cat SHA256SUMS.txt)
bundle="$out/assets/MiniSecureSSHClient-1.8.1-minux-x64.tar.gz"
base="$WS/../MinUX/MinUX_disk.img"
mkdir -p minux181
(cd minux181; tar -xzf "$bundle"; sha256sum -c SHA256SUMS; test "$(cat VERSION)" = 1.8.1; python3 -B stage-minux.py --base "$base" --bundle "$bundle" --out "$T/rel181.img")
cp rel181.img "$out/MinUX-Desktop-1.8.1.img"
dd if=rel181.img of=rel181.ext2 bs=1M skip=1 status=none
ca=/etc/ssl/certs/ca-certificates.crt
debugfs -R "cat $ca" rel181.ext2 | cmp - minux181/ca-certificates.crt
debugfs -R "stat $ca" rel181.ext2 | head -4
python3 -B "$py/tests/run_minux_guest.py" --minux-root "$WS/../MinUX" --work "$T/final181" --image "$T/rel181.img" --expected-exit 0 "$out/checks/update-minux" "$out/checks/update-live" >final181.log 2>&1 || { tail -18 final181.log; exit 1; }; tail -13 final181.log
bundle="$out/assets/MiniSecureSSHClient-1.8.1-minux-x64.tar.gz"
base="$WS/../MinUX/MinUX_disk.img"
ca=/etc/ssl/certs/ca-certificates.crt
dd if="$base" of=existing181.ext2 bs=1M skip=1 status=none
: > empty181
printf 'mkdir /etc/ssl\nmkdir /etc/ssl/certs\nwrite empty181 %s\nset_inode_field %s mode 0100600\n' "$ca" "$ca" | debugfs -w -f - existing181.ext2
(head -c 1048576 "$base" && cat existing181.ext2) > existing181.img
python3 -B minux181/stage-minux.py --base existing181.img --bundle "$bundle" --out keep181.img
dd if=keep181.img of=keep181.ext2 bs=1M skip=1 status=none
debugfs -R "stat $ca" keep181.ext2 | grep 'Mode:  0600'
debugfs -R "cat $ca" keep181.ext2 | cmp - empty181
python3 -B "$py/tests/run_minux_guest.py" --minux-root "$WS/../MinUX" --work "$T/reject181" --image "$T/keep181.img" --expected-exit 1 "$out/checks/update-live" >reject181.log 2>&1 || { tail -18 reject181.log; exit 1; }; tail -13 reject181.log
mkdir -p "$T/linux181"
cd "$T/linux181"
tar -xzf "$out/assets/MiniSecureSSHClient-1.8.1-linux-x64.tar.gz"
cd MiniSecureSSHClient-1.8.1-linux-x64
XDG_DATA_HOME="$T/linux181/appdata" GDK_BACKEND=x11 GSETTINGS_BACKEND=memory xvfb-run -a bash -c '
 ./msssh > ../launch.log 2>&1 &
 app=$!
 trap "kill $app 2>/dev/null || true" EXIT
 for i in {1..100}; do
   if xdotool search --onlyvisible --name "MiniSecureSSHClient 1\.8\.1" getwindowname; then exit 0; fi
   kill -0 "$app" || break
   sleep 0.15
 done
 tail -5 ../launch.log
 exit 1'
```

To check the visible notification before publication, the desktop test
used a copy of the current application source reporting 1.7.3. The only
application change in that copy was APP_VERSION. The service and the
1.8.0 release were real. The following ran from the WSL test directory
with the same variables.

```bash
dd if=rel.img of=rel-audit.ext2 bs=1M skip=1 status=none
cp "$py/build/minux-audit/native/ca-certificates.crt" roots181
cp rel-audit.ext2 probe181.ext2
printf 'mkdir /etc/ssl\nmkdir /etc/ssl/certs\nwrite roots181 /etc/ssl/certs/ca-certificates.crt\n' | debugfs -w -f - probe181.ext2
(head -c 1048576 rel.img && cat probe181.ext2) > probe181.img
cp probe181.ext2 demo181.ext2
cp "$out/checks/msssh-gui-old" old181
cp "$WS"/lang/{german,english}.json .
printf 'rm /bin/msssh-gui\nwrite old181 /bin/msssh-gui\nset_inode_field /bin/msssh-gui mode 0100755\nrm /usr/share/msssh/lang/german.json\nwrite german.json /usr/share/msssh/lang/german.json\nrm /usr/share/msssh/lang/english.json\nwrite english.json /usr/share/msssh/lang/english.json\n' | debugfs -w -f - demo181.ext2 >/dev/null
(head -c 1048576 rel.img && cat demo181.ext2) > demo181.img
bash desk.sh demo181
```

In the local QEMU snapshot, sign in, double-click SSH, press Enter to
create a vault and supply a disposable password twice. The German update
dialog appeared without a manual check and displayed installed version
1.7.3, available version 1.8.0, the official tag URL and the exact MinUX
archive name. The local screenshot is in build/release-181/checks.
The desktop helper issues QMP input-send-event and screendump.

```bash
python3 shot.py demo181 snap:minux-update-dialog
python3 shot.py demo181 key:ret sleep:0.6 quit
```

The packaged desktop was also started from rel181.img. After login,
launching SSH and creating a disposable vault, the title showed 1.8.1 and
there was no prompt for the older 1.8.0 release. The image stays local.

```bash
bash desk.sh rel181
# In a separate shell in the same directory
python3 shot.py rel181 login
for i in {1..100}; do if grep -q 'desktop main start' rel181.log; then break; fi; sleep .4; done
python3 shot.py rel181 sleep:1 move:155,452 click click
for i in {1..100}; do if grep -q 'registered id=' rel181.log; then break; fi; sleep .4; done
tail -6 rel181.log
python3 shot.py rel181 sleep:3 key:ret sleep:2
python3 - <<'PY'
import sys,secrets
value=secrets.token_hex(6)
sys.argv=["shot.py","rel181","write:"+value,"key:tab","write:"+value,"key:ret"]
exec(open('shot.py').read())
PY
python3 shot.py rel181 snap:rel181-ready
python3 shot.py rel181 quit
```

## 2027-01-01 - Published 1.8.1 and live discovery on all three platforms

The latest stable release was v1.8.1 at cf048dd. On the first live run
Windows still received 1.8.0. On repeat, Windows and Linux both selected
the correct 1.8.1 packages with 64-character digests. The GitHub project
description and topics include MinUX. From MiniSecureSSHClient in PowerShell

```powershell
gh release view v1.8.1 --json name,url,isDraft,isPrerelease,assets --jq '{name,url,isDraft,isPrerelease,assets:[.assets[]|{name,size,state,digest}]}'
gh api repos/MiniLangProject/MiniSecureSSHClient/releases/latest --jq .html_url
gh repo view MiniLangProject/MiniSecureSSHClient --json description,repositoryTopics,url
& ./build/release-181/checks/update-win.exe --live
if($LASTEXITCODE){exit $LASTEXITCODE}
wsl.exe -d Ubuntu --exec ./build/release-181/checks/update-linux --live
& ./build/release-181/checks/update-win.exe --live | Select-Object -Last 4
if($LASTEXITCODE){exit $LASTEXITCODE}
wsl.exe -d Ubuntu --exec ./build/release-181/checks/update-linux --live | Select-Object -Last 5
if($LASTEXITCODE){exit $LASTEXITCODE}
```

The MinUX guest selected MiniSecureSSHClient-1.8.1-minux-x64.tar.gz with
a 64-character digest and rejected the oversized test response. All four
anonymous downloads matched the local files and the three package hashes
verified. In Ubuntu WSL from MiniSecureSSHClient

```bash
WS=$PWD
T=/tmp/msssh-common-6Mk3mI
cd "$T"
set -e
py="$WS/../MiniLangCompilerOptimization/MiniLangCompilerPy"
out="$WS/build/release-181"
python3 -B "$py/tests/run_minux_guest.py" --minux-root "$WS/../MinUX" --work "$T/public181" --image "$T/rel181.img" --expected-exit 0 "$out/checks/update-live" >public181.log 2>&1 || { tail -18 public181.log; exit 1; }; tail -13 public181.log
cd "$out/public"
for file in MiniSecureSSHClient-1.8.1-win-x64-setup.exe MiniSecureSSHClient-1.8.1-linux-x64.tar.gz MiniSecureSSHClient-1.8.1-minux-x64.tar.gz SHA256SUMS.txt; do
  curl -fsSL --retry 2 "https://github.com/MiniLangProject/MiniSecureSSHClient/releases/download/v1.8.1/$file" -o "$file"
  cmp "../assets/$file" "$file"
done
sha256sum --check SHA256SUMS.txt
curl -fsSL --retry 2 "https://raw.githubusercontent.com/MiniLangProject/MiniSecureSSHClient/main/README.md" | grep 'Starting with 1.8.1'
```

The same 1.7.3 version override as in the previous test produced the
[MinUX update notification](images/minux-update-181.png) using the
published release. The screenshot shows the official v1.8.1 tag and the
correct MinUX package. The title identifies the simulated older version.
In the WSL test directory, using the local QMP helper from the desktop check

```bash
bash desk.sh demo181
# In a separate shell in the same directory
for i in {1..100}; do if grep -q 'graphical frontend ready' demo181.log; then break; fi; sleep .4; done
python3 shot.py demo181 login
for i in {1..100}; do if grep -q 'desktop main start' demo181.log; then break; fi; sleep .4; done
python3 shot.py demo181 sleep:1 move:155,452 click click
for i in {1..100}; do if grep -q 'registered id=' demo181.log; then break; fi; sleep .4; done
tail -6 demo181.log
python3 shot.py demo181 sleep:3 key:ret sleep:2
python3 - <<'PY'
import sys,secrets
value=secrets.token_hex(6)
sys.argv=["shot.py","demo181","write:"+value,"key:tab","write:"+value,"key:ret"]
exec(open('shot.py').read())
PY
# After the vault opens and the check finishes
python3 shot.py demo181 sleep:2 snap:minux-update-181
python3 shot.py demo181 key:ret sleep:1 quit
```

## 2027-01-01 — MiniDoc 0.5.0 for the v1.8.1 desktop sources

The previous reference was generated by MiniDoc 0.4.7 and last changed
in 1573c07. The new references use client revision e66711831eae,
MiniLangCompilerML 57ccf4a and MiniGui b062091. Each target includes all
55 client source files, including files outside the entry point's import
graph. The MinUX entry uses the desktop build without MSSSH_TERMINAL.

| Target | Project symbols | Missing summaries | Missing parameter docs | Missing return docs |
| --- | ---: | ---: | ---: | ---: |
| Windows x64 | 1,449 | 450 | 450 | 43 |
| Linux x64 | 1,455 | 464 | 467 | 51 |
| MinUX x64 | 1,445 | 456 | 460 | 47 |

The three generation runs exited successfully with the warnings listed
above. The local verification script compared the six output manifests
with the generated trees, matched the source inventories, parsed the SVG
assets and checked 33,589 local HTML and Markdown references, including
fragment targets. It found no missing links. External URLs were outside
the check. The commands below run in PowerShell from the client root.
The check-only runs preceded the project description and revision update.

```powershell
$ErrorActionPreference='Stop'
$toolsRoot=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $toolsRoot 'MiniGui'
$compiler=Join-Path $toolsRoot 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh-minidoc-181-102a'
git log -3 --format="%h %ad %s" --date=short -- docs/api
git log -1 --format=%H
git -C "$gui" rev-parse HEAD
git -C "$compiler" rev-parse HEAD
New-Item -ItemType Directory -Path "$work" | Out-Null
gh release download v0.5.0 -R MiniLangProject/MiniDoc -p "MiniDoc-0.5.0-windows-x64.zip*" -D $work
if ($LASTEXITCODE){throw 'MiniDoc download failed'}
$zip="$work\MiniDoc-0.5.0-windows-x64.zip"
$sha=(Get-FileHash $zip -Algorithm SHA256).Hash.ToLowerInvariant()
if ($sha -ne '8422bb20e936d2deab4c2959f6e7545b51daeeb8112c531cf600db706a66d527' -or ($sha -ne (Get-Content "$zip.sha256" -Raw).Split(' ')[0])){throw 'SHA-256 mismatch'}
Expand-Archive -LiteralPath $zip -DestinationPath $work
$exe=(Get-ChildItem "$work" -Recurse -Filter minidoc.exe).FullName
Write-Output $exe
& $exe --version
foreach($os in 'windows','linux','minux'){
  & $exe --config minidoc.toml -I $compiler -I $gui --target "$os-x64" --check *> "$work/$os-check.log"
  $rc=$LASTEXITCODE; Write-Output "$os exit $rc"
  Get-Content "$work/$os-check.log" -First 4; Get-Content "$work/$os-check.log" -Tail 2
}
foreach($os in 'windows','linux','minux'){
  $extra=@()
  if($os -ne 'windows'){$extra=@('--html-out',"docs/api/$os/html",'--md-out',"docs/api/$os/markdown")}
  & $exe --config minidoc.toml -I $compiler -I $gui --target "$os-x64" @extra *> "$work/$os-build.log"
  $rc=$LASTEXITCODE
  Get-Content "$work/$os-build.log" -Tail 3
  if ($rc -ne 0) {throw "MiniDoc failed for $os ($rc)"}
}
py -3.14 -X utf8 "$work/check-docs.py"
if($LASTEXITCODE){throw 'Generated documentation check failed'}
git -c core.safecrlf=false add -- minidoc.toml README.md docs/api
git diff --cached --check
```

## 2027-01-01 — Full English API reference coverage

MiniDoc 0.5.0 generated HTML and Markdown from `f5d41a0b5e03` in strict
mode. Each target includes all 55 project files. Each category in Metrics
kept its original item count from `c235a47`. The generator checks the raw
documented and total counts to catch a percentage rounded up to 100%.

| Desktop | Previous coverage | Documented / total | Coverage | Warnings | Public signatures |
| --- | ---: | ---: | ---: | ---: | ---: |
| Windows x64 | 32.07% | 2,925 / 2,925 | 100% | 0 | 1,449 |
| Linux x64 | 31.03% | 2,926 / 2,926 | 100% | 0 | 1,455 |
| MinUX x64 | 31.56% | 2,887 / 2,887 | 100% | 0 | 1,445 |

The local comparison script checked public signatures in the file and
type pages against the previous reference. They all matched. It also
compared the original and updated source trees after skipping comment
lines and normalizing the grouped fields in `ui/logs.ml`. The code and
field order matched. A second local script checked the six output
manifests, source inventories, revision labels, SVG syntax and 33,589
local links including fragments. It found no errors. External URLs were
outside this check.

MiniLang 1.3.49 compiled the Windows and Linux clients. The unpacked
MinUX image exceeded the loader's 16 MiB limit. Repeating the build with
the project's standard `--pack` option succeeded at 6,289,366 bytes.
These checks did not launch the clients.

The PowerShell commands below use the temporary source snapshot and
comparison scripts from this run. The first generation used a temporary
output directory. The final generation followed the source commit.

```powershell
$ErrorActionPreference='Stop'
$toolsRoot=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $toolsRoot 'MiniGui'
$compiler=Join-Path $toolsRoot 'MiniLangCompilerML'
$prev=Join-Path $env:TEMP 'msssh-minidoc-181-102a'
$exe="$prev\minidoc.exe"
$work=Join-Path $env:TEMP 'msssh-docs-100-860d'
$cc="$toolsRoot/MiniLangCompilerPy/build/minux-audit/checked.exe"
& $exe --version
& $cc --version
pwsh -NoProfile -File tools/generate-minidoc.ps1 -MiniDoc $exe -CompilerRoot $compiler -MiniGuiRoot $gui -OutputRoot "$work/reference"
if ($LASTEXITCODE) {throw 'Reference generation failed'}
py -3.14 -X utf8 "$work/verify.py" "$work/reference" docs/api
if($LASTEXITCODE){throw 'Source or documentation mismatch'}
& $cc src/app/main.ml "$work/client-windows.exe" -I src -I $gui -I $compiler --subsystem windows --no-object-pipeline *> "$work/windows.build.log"
$rc=$LASTEXITCODE; Get-Content "$work/windows.build.log" -Tail 4; if ($rc){throw 'Compile failed'}
& $cc src/app/main.ml "$work/client-linux" -I src -I $gui -I $compiler --target linux-x64 --no-object-pipeline *> "$work/linux.build.log"
$rc=$LASTEXITCODE; Get-Content "$work/linux.build.log" -Tail 4; if ($rc){throw 'Compile failed'}
# The unpacked MinUX check exited with the loader size diagnostic.
& $cc src/app/main.ml "$work/client-minux" -I src -I $gui -I $compiler --target minux-x64 --no-object-pipeline *> "$work/minux.build.log"
Get-Content "$work/minux.build.log" -Tail 4
& $cc src/app/main.ml "$work/client-minux-packed" -I src -I $gui -I $compiler --target minux-x64 --no-object-pipeline --pack *> "$work/minux-packed.build.log"
$rc=$LASTEXITCODE; Get-Content "$work/minux-packed.build.log" -Tail 4; if ($rc){throw 'Compile failed'}
(Get-Item "$work/client-minux-packed").Length
pwsh -NoProfile -File tools/generate-minidoc.ps1 -MiniDoc $exe -CompilerRoot $compiler -MiniGuiRoot $gui
if ($LASTEXITCODE) {throw 'MiniDoc failed'}
git archive --format=zip -o "$work/baseline.zip" c235a47 docs/api
if ($LASTEXITCODE) {throw 'Failed to read the old API reference'}
py -3.14 -m zipfile -e "$work/baseline.zip" "$work/baseline"
if ($LASTEXITCODE) {throw 'Could not extract old documentation'}
py -3.14 -X utf8 "$work/verify.py" docs/api "$work/baseline/docs/api"
if($LASTEXITCODE){throw 'Source or documentation mismatch'}
py -3.14 -X utf8 "$work/links.py" (git rev-parse HEAD)
if($LASTEXITCODE){throw 'Generated documentation check failed'}
git -c core.safecrlf=false diff --check
if($LASTEXITCODE){throw 'Whitespace errors'}
git -c core.safecrlf=false add -- docs/api docs/VALIDATION.md
git diff --cached --check
```

## 2027-01-01 — 1.9.0 local preview

Tested the working tree based on `dfed6fb` with MiniLang 1.3.49,
the standard library at `57ccf4a` and MiniGui 0.7.0. The PowerShell
working directory was
`K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniSecureSSHClient`.
The matching WSL Ubuntu checkout was mounted under `/mnt/k`. The two
command blocks group interleaved runs by shell. The native builds ran
before compiling the clients. The key-file harness ran again after
PuTTYgen created its independent fixture. All profiles, passphrases,
keys, loopback peers and guest disks were disposable test data.

- Packed Windows, Linux and MinUX clients compiled. The modern-key test
  passed on Windows, Linux and a MinUX QEMU guest. It covers Ed25519
  signatures and Ed25519 and P-256 file round trips.
- All 77 Windows key-file checks passed, including independent parsing
  of protected OpenSSH, import of a PuTTYgen-generated PPK v3, rejection
  of invalid passwords and modified metadata, and key derivation limits.
  PuTTYgen 0.81 from an unpacked Ubuntu putty-tools package converted
  the six plain and protected PPK v3 exports for Ed25519, RSA and P-256,
  plus the Windows encrypted PPK v2 RSA export. The corresponding public
  lines from ssh-keygen matched.
- The Windows and Linux forwarding harnesses authenticated to a local
  Paramiko peer with Ed25519. Both passed channel refusal, four concurrent
  streams (0, 512, 220000 and 1000000 bytes), half-close, window updates,
  channel reuse and shutdown with a connection still open.
- In the MinUX guest, TCP bind to 127.0.0.1 failed with error 22 for both
  an ephemeral port and port 38216. The final guest test on the staged
  image passed Ed25519 login and refusal of forwarding when the loopback
  bind is unavailable. Successful forwarding on MinUX remains unverified
  and is unavailable on this kernel.
- The isolated Windows installer test passed install, upgrade, startup
  and removal. The local setup is unsigned. The unpacked Linux preview
  passed the Xvfb desktop run for Ed25519 generation, encrypted PuTTY
  import, encrypted OpenSSH export checked with Python cryptography,
  forwarding through a test tab and listener shutdown on disconnect.
  GTK emitted file chooser warnings during synthetic input on an earlier
  pass. The import completed. The MinUX bundle passed its internal hashes,
  translation comparisons and staging on a copy of the stock disk.
  All three preview package hashes passed an independent sha256sum check.
- MiniDoc regenerated English HTML and Markdown for 57 source files on
  each target at revision `1.9.0-dev`. Coverage was 2997/2997 for Windows,
  2998/2998 for Linux and 2960/2960 for MinUX, with no warnings. The local
  checker found no manifest, SVG or local link errors across the six
  output trees. The whitespace check passed.

The MiniDoc checker and Xvfb shell drivers in the commands below were
temporary local helpers. The forwarding and key test programs are in
`tests/`. No real SSH accounts or production servers were used.

### Windows PowerShell

```powershell
$ErrorActionPreference='Stop'
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh19-c859'
$doc=Join-Path $env:TEMP 'msssh-minidoc-181-102a/minidoc.exe'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
Copy-Item build/windows-x64/native/msssh_keys.dll $work
& $cc src/app/main.ml "$work/client-windows.exe" -I src -I $std -I $gui --subsystem windows --pack --no-object-pipeline *> "$work/client-windows.log"
& $cc tests/test_modern_keys.ml "$work/modern-windows.exe" -I src -I $std --pack --no-object-pipeline *> "$work/modern-windows.log"
& $cc tests/test_forward.ml "$work/forward-windows.exe" -I src -I $std --no-object-pipeline *> "$work/forward-windows.log"
& $cc src/app/main.ml "$work/client-linux" -I src -I $std -I $gui --target linux-x64 --pack --no-object-pipeline *> "$work/client-linux.log"
& $cc tests/test_modern_keys.ml "$work/modern-linux" -I src -I $std --target linux-x64 --pack --no-object-pipeline *> "$work/modern-linux.log"
& $cc tests/test_forward.ml "$work/forward-linux" -I src -I $std --target linux-x64 --no-object-pipeline *> "$work/forward-linux.log"
& $cc src/app/main.ml "$work/client-minux" -I src -I $std -I $gui --target minux-x64 --pack --no-object-pipeline *> "$work/client-minux.log"
& $cc tests/test_modern_keys.ml "$work/modern-minux" -I src -I $std --target minux-x64 --pack --no-object-pipeline *> "$work/modern-minux.log"
& $cc tests/test_forward.ml "$work/forward-minux" -I src -I $std --target minux-x64 --no-object-pipeline *> "$work/forward-minux.log"
py -3.14 -X utf8 tests/test_forward.py "$work/forward-windows.exe"
& "$work/modern-windows.exe"
& $cc tests/test_keyfile.ml "$work/test_keyfile.exe" -I src -I $std --no-object-pipeline *> "$work/test_keyfile.log"

$env:MSSSH_KEYFILE_TEST="$work/test_keyfile.exe"
py -3.14 -X utf8 tests/test_keyfile.py "$work/fixtures" *> "$work/keys.log"
foreach($os in 'windows','linux','minux'){
  $extra=@()
  if($os -ne 'windows'){$extra=@('--html-out',"docs/api/$os/html",'--md-out',"docs/api/$os/markdown")}
  & $doc --config minidoc.toml -I $std -I $gui --target "$os-x64" --revision "1.9.0-dev" @extra
  if ($LASTEXITCODE) {throw "MiniDoc failed for $os"}
}
$check = Join-Path $env:TEMP 'msssh-minidoc-181-102a/check-docs.py'
(Get-Content -Raw $check).Replace('e66711831eae','1.9.0-dev') | Set-Content -Encoding utf8 "$work/check-docs.py"
py -3.14 -X utf8 "$work/check-docs.py"
if($LASTEXITCODE){throw 'Broken local links'}
foreach($p in 'docs/api/markdown','docs/api/linux/markdown','docs/api/minux/markdown'){
  $row=(Get-Content "$p/Metrics.md" | Select-String '\| Overall').Line
  if ($row -notmatch '^\| Overall \| (\d+) \| (\d+) \| 100% \|' -or $Matches[1] -ne $Matches[2]) {throw $row}
  Write-Output $row
}
git -c core.safecrlf=false diff --check
New-Item -ItemType Directory -Force build/preview-190 | Out-Null
$preview = Join-Path $PWD 'build/preview-190'
py -3.14 -B tools/build-minux.py --out "$work/minux-dist" *> "$work/pack-minux.log"
$rc=$LASTEXITCODE; Get-Content "$work/pack-minux.log" -Tail 6
if($rc){throw 'MinUX package failed'}
Copy-Item "$work/minux-dist/MiniSecureSSHClient-minux-x64.tar.gz" "$preview/MiniSecureSSHClient-1.9.0-minux-x64.tar.gz"
$preview = Join-Path $PWD 'build/preview-190'
$win = Join-Path $work 'win-package'
New-Item -ItemType Directory -Force $win | Out-Null
Copy-Item "$work/client-windows.exe" "$win/msssh.exe"
Copy-Item -LiteralPath 'lang' -Destination $win -Recurse -Force
Copy-Item -LiteralPath "VERSION","README.md","$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll","build/windows-x64/native/msssh_keys.dll","build/windows-x64/native/KeyFormats-NOTICES.txt" -Destination $win
& "$env:LOCALAPPDATA/Programs/Inno Setup 6/ISCC.exe" /Qp /DAppVersion=1.9.0 /DAppVersionInfo=1.9.0.0 "/DSourceDir=$win" "/DOutputDir=$preview" installer/MiniSecureSSHClient.iss *> "$work/pack-windows.log"
if ($LASTEXITCODE) {Get-Content "$work/pack-windows.log" -Tail 4; throw 'Inno Setup error'}
Get-ChildItem "$preview/*.exe" | Select-Object Name,Length
pwsh -NoProfile -File tools/verify-installer.ps1 -PublishDir "$work/win-package" -WorkDir "$work/installer-check" *> "$work/installer-check.log"
$rc=$LASTEXITCODE
Get-Content "$work/installer-check.log" -Tail 7
if($rc){throw 'Setup failed'}
$preview = Join-Path $PWD 'build/preview-190'
$packages = Get-ChildItem -LiteralPath $preview -File -Filter 'MiniSecureSSHClient-1.9.0-*'
if($packages.Count -ne 3){throw 'Expected three preview packages'}
$packages | Sort-Object Name | ForEach-Object { (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $_.Name } | Set-Content -Encoding ascii "$preview/SHA256SUMS"
Get-Content "$preview/SHA256SUMS"
"Pass count "+ @(Select-String '^PASS' -Path "$work/keys.log").Count
```

### WSL Ubuntu

```bash
set -eu
# From the client checkout with the pinned archives in a local cache.
winwork=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh19-c859
d=/tmp/msssh19-c859
for target in windows linux minux; do
  python3 tools/build-keyformats.py "$target" --cache "$d"
done
d=/tmp/msssh19-c859
cp "$winwork"/modern-{linux,minux} "$d/"
cp build/linux-x64/native/libmsssh_keys.so "$d/"
chmod +x "$d"/modern-*
"$d/modern-linux"
py=../MiniLangCompilerOptimization/MiniLangCompilerPy
mkdir -p "$d/guest-lib"
cp "$py/build/minux-audit/native/libminilang_minux.so" build/minux-x64/native/libmsssh_keys.so "$d/guest-lib/"
python3 -B "$py/tests/run_minux_guest.py" --work "$d/guest2" --minux-root ../MinUX --native-libraries "$d/guest-lib" --image ../MinUX/MinUX_disk.img --expected-exit 0 "$d/modern-minux" > "$d/guest.log" 2>&1 || { tail -16 "$d/guest.log"; exit 1; }
tail -10 "$d/guest.log"
d=/tmp/msssh19-c859
cp "$winwork"/forward-linux "$d/"
cp build/linux-x64/native/libmsssh_keys.so "$d/"
chmod +x "$d/forward-linux"
/tmp/msssh-minux-tests-1231/bin/python tests/test_forward.py "$d/forward-linux"
(
umask 077
cd /tmp/msssh19-c859
fixtures="$winwork"/fixtures
python3 - <<'PY'
from pathlib import Path
import re
source=next(Path('/mnt/k/KI-Projekte').glob('*/MiniSecureSSHClient/tests/test_keyfile.py')).read_text()
Path('pass').write_text(re.search('PASS = "([^"]+)"',source)[1]+'\n')
PY
for type in ssh-rsa ssh-ed25519 ecdsa-sha2-nistp256; do
  for ext in .ppk -plain.ppk; do
    key="$fixtures/out/$type$ext"
    old=pass
    if [ "$ext" = "-plain.ppk" ]; then old=/dev/null; fi
    putty/usr/bin/puttygen "$key" -O private-openssh-new --old-passphrase "$old" --new-passphrase /dev/null -o "converted.key"
    ssh-keygen -y -f converted.key | cut -d' ' -f1,2 > "$type$ext.pub"
    echo "Verified $type$ext"
  done
  cmp "$type.ppk.pub" "$type-plain.ppk.pub"
done
putty/usr/bin/puttygen fixture.ppk -P --old-passphrase /dev/null --new-passphrase pass -O private -o "$fixtures/puttygen.ppk"
putty/usr/bin/puttygen fixture.ppk -L > "$fixtures/puttygen.ppk.pub"
putty/usr/bin/puttygen "$fixtures/out/out_rsa_ppk2_enc.ppk" -O private-openssh-new --old-passphrase pass --new-passphrase /dev/null -o converted.key
ssh-keygen -y -f converted.key | cut -d' ' -f1,2 > converted.pub
cmp converted.pub ssh-rsa.ppk.pub
echo "PPK v2 accepted"
)
cp "$winwork"/client-linux /tmp/msssh19-c859/linux/msssh; chmod +x /tmp/msssh19-c859/linux/msssh
name=MiniSecureSSHClient-1.9.0-linux-x64
d=/tmp/msssh19-c859
app="$d/$name"
mkdir -p "$app"
cp "$d/linux/msssh" "$d/linux/libminigui_gtk.so" build/linux-x64/native/{libmsssh_keys.so,KeyFormats-NOTICES.txt} "$app/"
cp README.md LICENSE VERSION "$app/"
cp ../MiniLangCompilerOptimization/MiniGui/LICENSE "$app/MiniGui-LICENSE"
cp ../MiniLangCompilerOptimization/MiniLangCompilerML/THIRD_PARTY_NOTICES.md "$app/MiniLang-NOTICES.md"
cp -R lang "$app/"
tar -czf "build/preview-190/$name.tar.gz" -C "$d" "$name"
tar -tzf "build/preview-190/$name.tar.gz" | grep -E 'libmsssh|NOTICES.txt|msssh$'
d=/tmp/msssh19-c859
bundle=build/preview-190/MiniSecureSSHClient-1.9.0-minux-x64.tar.gz
mkdir -p "$d/check-minux"
tar -xzf "$bundle" -C "$d/check-minux"
(cd "$d/check-minux" && sha256sum --check SHA256SUMS)
cmp "$d/check-minux/german.json" lang/german.json
cmp "$d/check-minux/english.json" lang/english.json
python3 -B "$d/check-minux/stage-minux.py" --base ../MinUX/MinUX_disk.img --bundle "$bundle" --out "$d/final190.img"
d=/tmp/msssh19-c859
cp "$winwork"/forward-minux "$d/"
/tmp/msssh-minux-tests-1231/bin/python -B tests/test_forward.py "$d/forward-minux" --minux ../MiniLangCompilerOptimization/MiniLangCompilerPy/tests/run_minux_guest.py ../MinUX "$d/final190.img" > "$d/forward.log" 2>&1 || { tail -23 "$d/forward.log"; exit 1; }
tail -10 "$d/forward.log"
(cd build/preview-190 && sha256sum --check SHA256SUMS)
d=/tmp/msssh19-c859
cd "$d"
mkdir -p inspect-linux
tar -xzf "/mnt/k/KI-Projekte/Anwendungsentwicklung mit KI/MiniSecureSSHClient/build/preview-190/MiniSecureSSHClient-1.9.0-linux-x64.tar.gz" -C inspect-linux
for file in generate.sh import.sh export.sh gui-peer.py tunnel.sh verify-gui.sh; do
  sed -i 's|msssh19-c859/linux;|msssh19-c859/inspect-linux/MiniSecureSSHClient-1.9.0-linux-x64;|g; s|gui-data|fresh-data|g; s|exported-test|exported-final|g' "$file"
done
cp phrase inspect-linux/phrase
cp pass inspect-linux/pass
cp gui-peer.py inspect-linux/gui-peer.py
for script in generate import export tunnel verify-gui; do
  bash "$script.sh"
done
```

## 2027-01-01 — MiniSecureSSHClient 1.9.0 release packages

The release uses the tested preview binaries. The packaged guides now refer
to 1.9.0. The archive comparison below checks every file except the updated
guides and the recalculated MinUX manifest against the previews. All three
preview hashes matched before repackaging. The new Windows setup reports
version 1.9.0. Its isolated installer test passed launch, upgrade and removal.
Linux and Windows passed the offline update tests. The MinUX archive passed
the internal hashes and installed on a new copy of the stock disk. All three
release files passed the external SHA-256 check.

MiniDoc 0.5.0 generated the reference with the release tag `v1.9.0`.
All three targets retained 100% coverage and zero warnings. The local
reference checker found zero errors. The commands below use the same
compiler checkout and temporary workspace as the preview.

```powershell
$ErrorActionPreference='Stop'
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh19-c859'
$stage=Join-Path $work 'release-190'
$out=Join-Path $PWD 'build/release-190'
$slug='MiniLangProject/MiniSecureSSHClient'
$tag='v1.9.0'

New-Item -ItemType Directory -Path $stage,$out | Out-Null
$arc=Join-Path $env:TEMP 'msssh-minidoc-181-102a/MiniDoc-0.5.0-windows-x64.zip'
if ((Get-FileHash $arc).Hash -ne (Get-Content "$arc.sha256").Split(' ')[0]) {throw 'MiniDoc checksum mismatch'}
tar -xf $arc -C $stage minidoc.exe
if ($LASTEXITCODE) {throw 'MiniDoc extraction failed'}
& "$stage/minidoc.exe" --version
foreach($line in Get-Content build/preview-190/SHA256SUMS){
  $digest,$name = $line -split '  '
  if ((Get-FileHash "build/preview-190/$name").Hash -ne $digest) {throw $name}
  Write-Output "Verified preview $name"
}
if ((Get-Content VERSION) -ne '1.9.0' -or !(Select-String -Quiet -SimpleMatch 'const APP_VERSION = "1.9.0"' src/app/version.ml)) {throw 'Version mismatch'}

foreach($os in 'windows','linux','minux'){
  $extra=@()
  if($os -ne 'windows'){$extra=@('--html-out',"docs/api/$os/html",'--md-out',"docs/api/$os/markdown")}
  & "$stage/minidoc.exe" --config minidoc.toml -I $std -I $gui --target "$os-x64" --revision $tag @extra *> "$stage/$os.log"
  Get-Content "$stage/$os.log" -Tail 4
  if ($LASTEXITCODE) {throw "MiniDoc failed for $os"}
}
(Get-Content -Raw "$work/check-docs.py").Replace('1.9.0-dev',$tag) | Set-Content -Encoding utf8 "$stage/check-docs.py"
py -3.14 -X utf8 "$stage/check-docs.py"
if($LASTEXITCODE){throw 'Broken local links'}
foreach($p in 'docs/api/markdown','docs/api/linux/markdown','docs/api/minux/markdown'){
  $row=(Get-Content "$p/Metrics.md" | Select-String '\| Overall').Line
  if ($row -notmatch '^\| Overall \| (\d+) \| (\d+) \| 100% \|' -or $Matches[1] -ne $Matches[2]) {throw $row}
  Write-Output $row
}

$win=Join-Path $stage 'windows'
Copy-Item -Recurse -LiteralPath "$work/win-package" -Destination $win
Copy-Item README.md $win -Force
foreach ($p in 'VERSION','lang/english.json','lang/german.json','README.md'){
  if ((Get-FileHash "$win/$p").Hash -ne (Get-FileHash $p).Hash){throw $p}
}
foreach ($p in 'msssh.exe','msssh_keys.dll','minigui_desktop.dll','minigui_extra.dll','KeyFormats-NOTICES.txt'){
  if ((Get-FileHash "$win/$p").Hash -ne (Get-FileHash "$work/win-package/$p").Hash){throw $p}
}
& "$env:LOCALAPPDATA/Programs/Inno Setup 6/ISCC.exe" /Qp /DAppVersion=1.9.0 /DAppVersionInfo=1.9.0.0 "/DSourceDir=$win" "/DOutputDir=$out" installer/MiniSecureSSHClient.iss *> "$stage/pack-windows.log"
if ($LASTEXITCODE) {Get-Content "$stage/pack-windows.log" -Tail 4; throw 'Inno Setup error'}
$setup=Get-Item "$out/MiniSecureSSHClient-1.9.0-win-x64-setup.exe"
$setup.VersionInfo | Select-Object ProductName,ProductVersion,FileVersion
pwsh -NoProfile -File tools/verify-installer.ps1 -PublishDir $win -WorkDir "$stage/installer-check" *> "$stage/installer-check.log"
$rc=$LASTEXITCODE
Get-Content "$stage/installer-check.log" -Tail 12
if($rc){throw 'Setup failed'}

@'
from pathlib import Path
import hashlib, io, runpy, tarfile, tempfile
preview, out = Path('build/preview-190'), Path('build/release-190')
bundle = runpy.run_path('tools/build-minux.py')['bundle']
for platform in ('linux', 'minux'):
    name = f'MiniSecureSSHClient-1.9.0-{platform}-x64'
    filename = name + '.tar.gz'
    prefix = name + '/' if platform == 'linux' else ''
    readme = Path('README.md' if platform == 'linux' else 'docs/MINUX.md')
    with tarfile.open(preview/filename) as old:
        if platform == 'linux':
            with tarfile.open(out/filename, 'w:gz') as dest:
                for m in old.getmembers():
                    assert m.isfile() or m.isdir()
                    data = None
                    if m.isfile():
                        data = readme.read_bytes() if m.name == prefix+'README.md' else old.extractfile(m).read()
                        m.size = len(data)
                        data = io.BytesIO(data)
                    m.uid = m.gid = 0
                    m.uname = m.gname = 'root'
                    dest.addfile(m, data)
        else:
            with tempfile.TemporaryDirectory() as tmp:
                old.extractall(tmp, filter='data')
                files = {m.name:Path(tmp)/m.name for m in old if m.name != 'SHA256SUMS'}
                files['README.md'] = readme
                bundle(out/filename, files)
    with tarfile.open(preview/filename) as old, tarfile.open(out/filename) as new:
        assert old.getnames() == new.getnames()
        for m in new:
            if not m.isfile():
                continue
            data = new.extractfile(m).read()
            if m.name == prefix+'README.md':
                assert data == readme.read_bytes()
            elif m.name == 'SHA256SUMS':
                for line in data.decode().splitlines():
                    digest, member = line.split('  ')
                    assert hashlib.sha256(new.extractfile(member).read()).hexdigest() == digest
            else:
                assert data == old.extractfile(m.name).read(), m.name
        assert new.extractfile(prefix+'VERSION').read().strip() == b'1.9.0'
        assert new.getmember(prefix+'msssh').mode & 0o111
        for lang in ('english.json', 'german.json'):
            assert new.extractfile(prefix+('lang/' if prefix else '')+lang).read() == Path('lang',lang).read_bytes()
        if platform == 'minux':
            assert new.getmember('msssh-gui').mode & 0o111
            assert new.extractfile('stage-minux.py').read() == Path('tools/stage-minux.py').read_bytes()
        print('Verified', filename, len(new.getnames()), 'members')
'@ | py -3.14 -B -
if($LASTEXITCODE){throw 'Archive verification failed'}

$packages=Get-ChildItem -LiteralPath $out -File -Filter 'MiniSecureSSHClient-1.9.0-*' | Sort-Object Name
if($packages.Count -ne 3){throw 'Expected three release packages'}
$checks=$packages | ForEach-Object { (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $_.Name }
[IO.File]::WriteAllText("$out/SHA256SUMS.txt",($checks -join "`n")+"`n",[Text.Encoding]::ASCII)
Get-Content "$out/SHA256SUMS.txt"
wsl.exe -d Ubuntu -- bash -c 'cd build/release-190 && sha256sum --check SHA256SUMS.txt'
if($LASTEXITCODE){throw 'Release checksums failed'}

$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
foreach ($os in 'windows','linux','minux'){
  $extra=@()
  $file="$stage/update-$os"
  if($os -eq 'windows'){$file+='.exe'}else{$extra=@('--target',"$os-x64")}
  if($os -eq 'minux'){$extra+=@('--pack','-DMSSSH_TEST_LIVE')}
  & $cc tests/test_update.ml $file -I src -I $gui -I $std --no-object-pipeline @extra *> "$file.build.log"
  Get-Content "$file.build.log" -Tail 3
  if ($LASTEXITCODE){throw "Updater compilation $os"}
}

$linuxStage=(wsl.exe -d Ubuntu --exec wslpath -a ($stage -replace '\\','/')).Trim()
& "$stage/update-windows.exe" *> "$stage/windows-offline.log"
if($LASTEXITCODE){throw 'Windows test failed'}
wsl.exe -d Ubuntu --exec "$linuxStage/update-linux" *> "$stage/linux-offline.log"
if($LASTEXITCODE){throw 'Linux test failed'}
foreach ($os in 'windows','linux') {
  if (Select-String -Quiet -SimpleMatch '[FAIL]' "$stage/$os-offline.log"){throw $os}
  Get-Content "$stage/$os-offline.log" -Tail 1
}

git -c core.safecrlf=false add -- README.md VERSION docs/MINUX.md docs/ROADMAP.md docs/SPEC.md docs/VALIDATION.md docs/api installer/MiniSecureSSHClient.iss lang/english.json lang/german.json native/keyformats.c src/app/version.ml src/crypto/keyformats.ml src/ssh/auth.ml src/ssh/clientkey.ml src/ssh/forward.ml src/ssh/keyexport.ml src/ssh/keyfile.ml src/ssh/keyimport.ml src/ui/app.ml tests/test_forward.ml tests/test_forward.py tests/test_keyfile.ml tests/test_keyfile.py tests/test_modern_keys.ml tools/build-installer.ps1 tools/build-keyformats.py tools/build-minux.py tools/stage-minux.py tools/verify-installer.ps1 tools/verify-key-ui.ps1
if ($LASTEXITCODE) {throw 'Failed to stage release'}
git diff --cached --check
if ($LASTEXITCODE) {throw 'Whitespace errors'}
```

```bash
set -eu
d=/tmp/msssh19-c859/release-190
bundle=build/release-190/MiniSecureSSHClient-1.9.0-minux-x64.tar.gz
mkdir -p "$d/expanded"
tar -xzf "$bundle" -C "$d/expanded"
(cd "$d/expanded" && sha256sum --check SHA256SUMS)
python3 -B "$d/expanded/stage-minux.py" --base ../MinUX/MinUX_disk.img --bundle "$bundle" --out "$d/release.img"
```

## 2027-01-01 — Public 1.9.0 downloads and update discovery

The [v1.9.0 release](https://github.com/MiniLangProject/MiniSecureSSHClient/releases/tag/v1.9.0)
points to `d2dc3fe1d14e7c19373b96d29b96b5a3752b4c47`. GitHub returned
it as the latest stable release. The published asset digests matched
the four local files. Anonymous downloads of all three packages and
`SHA256SUMS.txt` matched the local files, and each package passed the
downloaded checksum list. The Windows, Linux and MinUX QEMU guest
updater tests each discovered 1.9.0, the correct platform filename and
a 64-character digest. These checks cover release discovery and file
integrity. Users install updates manually.

The following verification commands use the release staging directories
and test binaries from the preceding section.

```powershell
$ErrorActionPreference='Stop'
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh19-c859'
$stage=Join-Path $work 'release-190'
$out=Join-Path $PWD 'build/release-190'
$slug='MiniLangProject/MiniSecureSSHClient'
$tag='v1.9.0'
git ls-remote origin refs/heads/main 'refs/tags/v1.9.0^{}'
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if($LASTEXITCODE -or $latest.draft -or $latest.prerelease -or $latest.tag_name -ne $tag -or $latest.assets.Count -ne 4){throw 'Latest release metadata mismatch'}
Write-Output $latest.html_url
foreach($a in $latest.assets){
  $file=Get-Item -LiteralPath (Join-Path $out $a.name)
  if($a.state -ne 'uploaded' -or $a.size -ne $file.Length -or $a.digest -ne ('sha256:'+(Get-FileHash $file.FullName).Hash)){throw "Published check failed for $($a.name)"}
  Write-Output $a.browser_download_url
}

$public=Join-Path $stage 'public'
New-Item -ItemType Directory -Path $public -Force | Out-Null
foreach ($file in Get-ChildItem -LiteralPath $out -File) {
  $url="https://github.com/$slug/releases/download/$tag/$($file.Name)"
  curl.exe -fsSL --retry 3 --max-time 100 -o "$public/$($file.Name)" $url
  if ($LASTEXITCODE -or (Get-FileHash "$public/$($file.Name)").Hash -ne (Get-FileHash $file.FullName).Hash) {throw $file.Name}
  Write-Output "Verified public download $($file.Name)"
}
foreach ($line in Get-Content "$public/SHA256SUMS.txt") {
  $sha,$name=$line -split '  '
  if ((Get-FileHash "$public/$name").Hash -ne $sha){throw $name}
}

$linuxStage=(wsl.exe -d Ubuntu --exec wslpath -a ($stage -replace '\\','/')).Trim()
& "$stage/update-windows.exe" --live *> "$stage/windows-public.log"
$winExit=$LASTEXITCODE
wsl.exe -d Ubuntu --exec "$linuxStage/update-linux" --live *> "$stage/linux-public.log"
$linuxExit=$LASTEXITCODE
foreach($os in 'windows','linux'){Get-Content "$stage/$os-public.log" -Tail 5}
if($winExit -or $linuxExit){throw 'Live check failed'}
foreach ($os in 'windows','linux') {
  if ((Select-String -Quiet -SimpleMatch '[FAIL]' "$stage/$os-public.log") -or !(Select-String -Quiet -SimpleMatch 'live release 1.9.0 asset=MiniSecureSSHClient-1.9.0-' "$stage/$os-public.log")){throw $os}
}
```

```bash
set -eu
d=/tmp/msssh19-c859/release-190
py=../MiniLangCompilerOptimization/MiniLangCompilerPy
winwork=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh19-c859
cp "$winwork/release-190/update-minux" "$d/update-minux"
python3 -B "$py/tests/run_minux_guest.py" --minux-root ../MinUX --work "$d/live" --image "$d/release.img" --expected-exit 0 "$d/update-minux" > "$d/test-live.log" 2>&1 || { tail -18 "$d/test-live.log"; exit 1; }
tail -13 "$d/test-live.log"
grep -Fq 'live release 1.9.0 asset=MiniSecureSSHClient-1.9.0-minux-x64.tar.gz digest=64 chars' "$d/test-live.log"
```

## 2027-01-02 — AI connection prompts, local development build

Working tree based on `9ebac13`. MiniLang 1.3.49 compiled the packed
Windows, Linux and MinUX desktops. Windows and Linux passed the MCP
policy, loopback HTTP and language tests. The isolated Windows installer
test passed initial launch, upgrade, relaunch and removal. MiniDoc 0.5.0
reported zero warnings and 100% coverage on Windows (3026/3026), Linux
(3027/3027) and MinUX (2989/2989). The generated preview references stayed
in the temporary workspace. No MinUX runtime test was performed.

The Linux GUI test used GTK under Xvfb at 1540 by 960, an isolated copy
of a disposable test vault and two tabs on a local Paramiko test server.
A temporary xdotool driver and HTTP client exercised the following cases.

- The listener was initially off. With read access and the default prompt,
  declining initialization issued no token. Approval exposed both tabs.
- With one automatic tab, new connections saw only that tab. A read
  succeeded and closing the read-only tab was denied. A replacement client
  invalidated the previous token. Global tools and the other tab required
  separate approval. Granting just the tab did not grant global tools.
- With global automatic approval and one explicit Ask first tab, listing
  sessions omitted that tab. The local grant button admitted the current
  client only. Restoring inheritance followed the global setting.
- Explicit Denied overrode automatic approval. A single shared automatic
  tab worked with global access off and did not expose profiles or keys.
  Block all stopped the listener and restored the initial prompt.
- Always ask continued to prompt for an action on an automatic connection.
  Restoring Ask first withdrew automatic grants. Declining a replacement
  client left the current token valid.
- Both German and English dialogs were inspected. The English run also
  verified an automatic connection to one tab.

Commands are grouped by shell. The temporary GUI driver `verify.sh`
starts the local test peer, Xvfb and client and runs the fixture scripts
`mixed.py`, `more.py` and `last.py` for the German run. The temporary
directory contained the MiniGui and key format runtimes and test-only
profile data. The Windows preview was assembled after the GUI checks.

```powershell
$ErrorActionPreference='Stop'
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh-prompts-2a7f'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"

foreach($os in 'linux','windows','minux'){
  $target="$work/msssh-$os"
  $extra=@('--target',"$os-x64")
  if($os -eq 'windows'){$target+='.exe';$extra=@('--subsystem','windows')}
  & $cc src/app/main.ml $target -I src -I $std -I $gui --pack --no-object-pipeline @extra *> "$target.log"
  $rc=$LASTEXITCODE
  Get-Content "$target.log" -Tail 10
  if ($rc){throw "Build failed on $os"}
}

Copy-Item lang $work -Recurse -Force
foreach ($test in 'test_mcp','test_mcp_http','test_i18n'){
  foreach ($target in 'windows','linux'){
    $binary="$work/$test-$target"
    $extra=@()
    if($target -eq 'windows'){$binary+='.exe'}else{$extra=@('--target','linux-x64')}
    & $cc "tests/$test.ml" $binary -I src -I $std --no-object-pipeline @extra *> "$binary.log"
    if($LASTEXITCODE){Get-Content "$binary.log" -Tail 10;throw $test}
  }
}
foreach($test in 'test_mcp','test_i18n'){
  & "$work/$test-windows.exe" *> "$work/$test-windows.txt"
  if($LASTEXITCODE -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$work/$test-windows.txt")){Get-Content "$work/$test-windows.txt" -Tail 6;throw $test}
  Get-Content "$work/$test-windows.txt" -Tail 2
}
py -3.14 -X utf8 tests/test_mcp_http.py "$work/test_mcp_http-windows.exe"
if($LASTEXITCODE){throw 'HTTP'}

$arc=Join-Path $env:TEMP 'msssh-minidoc-181-102a/MiniDoc-0.5.0-windows-x64.zip'
if ((Get-FileHash $arc).Hash -ne (Get-Content "$arc.sha256").Split(' ')[0]) {throw 'MiniDoc checksum mismatch'}
tar -xf $arc -C $work minidoc.exe
if ($LASTEXITCODE) {throw 'MiniDoc extraction failed'}
foreach($os in 'windows','linux','minux'){
  & "$work/minidoc.exe" --config minidoc.toml -I $std -I $gui --target "$os-x64" --revision prompt-preview --html-out "$work/api/$os/html" --md-out "$work/api/$os/markdown" *> "$work/$os-doc.log"
  Get-Content "$work/$os-doc.log" -Tail 4
  if ($LASTEXITCODE) {throw "MiniDoc failed for $os"}
  $row=(Get-Content "$work/api/$os/markdown/Metrics.md" | Select-String '\| Overall').Line
  if ($row -notmatch '^\| Overall \| (\d+) \| (\d+) \| 100% \|' -or $Matches[1] -ne $Matches[2]) {throw $row}
  Write-Output $row
}

$preview = Join-Path $PWD 'build/ai-connection-prompts'
$win = Join-Path $preview 'windows-x64'
New-Item -ItemType Directory -Path $win -Force | Out-Null
Copy-Item "$work/msssh-windows.exe" "$win/msssh.exe"
Copy-Item -LiteralPath 'lang' -Destination $win -Recurse -Force
Copy-Item -LiteralPath 'VERSION','README.md','LICENSE',"$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll",'build/windows-x64/native/msssh_keys.dll','build/windows-x64/native/KeyFormats-NOTICES.txt' -Destination $win
Copy-Item "$gui/LICENSE" "$win/MiniGui-LICENSE"
Copy-Item "$std/THIRD_PARTY_NOTICES.md" "$win/MiniLang-NOTICES.md"
Copy-Item "$work/global-de.png","$work/tab-de.png","$work/global-en.png","$work/tab-en.png" $preview
Copy-Item lang $work -Recurse -Force
& "$work/test_i18n-windows.exe" *> "$work/i18n-final.log"
if($LASTEXITCODE -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$work/i18n-final.log")){throw 'i18n'}
Get-Content "$work/i18n-final.log" -Tail 2
pwsh -NoProfile -File tools/verify-installer.ps1 -PublishDir $win -WorkDir "$work/installer-check" *> "$work/installer-check.log"
$rc=$LASTEXITCODE
Get-Content "$work/installer-check.log" -Tail 10
if($rc){throw 'Installer test failed'}
git diff --check
```

```bash
set -eu
d=/tmp/msssh-prompts-2a7f
win=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh-prompts-2a7f
cp "$win"/test_*-linux "$d/app/"
chmod +x "$d"/app/test_*-linux
"$d/app/test_mcp-linux" > "$d/mcp.log"
"$d/app/test_i18n-linux" > "$d/i18n.log"
tail -2 "$d/mcp.log"
tail -2 "$d/i18n.log"
python3 tests/test_mcp_http.py "$d/app/test_mcp_http-linux"
cp "$win/msssh-linux" "$d/app/msssh"
chmod +x "$d/app/msssh"
cp -r lang "$d/app/"
(cd "$d" && bash verify.sh de && bash verify.sh en)
d=/tmp/msssh-prompts-2a7f
"$d/app/test_i18n-linux" > "$d/i18n-final.log"
tail -2 "$d/i18n-final.log"
cmp lang/english.json "$d/app/lang/english.json"
cmp lang/german.json "$d/app/lang/german.json"
cmp "$d/app/msssh" "$win/msssh-linux"
```

## 2027-01-02 — Windows profile drop-downs

The compact Windows combo boxes in MiniGui at `6a4bbb5` opened a
visible list window with zero client height. On that revision the new
MiniGui regression returned exit code 1. Its four test entries were
present but occupied zero visible pixels, both before and after a resize.
The same measurement in the previous Windows client preview confirmed
a zero-height key algorithm list.

With the MiniGui change, the four-entry styled list measured 104 pixels
and both standard and editable lists measured 64 pixels. All three kept
their logical 32-pixel field height after resizing. The existing native
child resize and dialog placement tests also passed.

The Windows client was rebuilt with MiniLang 1.3.49 and the modified
MiniGui source. The UI test used a new temporary APPDATA directory, a
disposable key and a loopback profile. It did not connect to a server.
The test clicked each arrow and selected rows in the actual list windows.
Login, SSH key, sudo mode and confirmation measured 78, 52, 78 and 104
pixels respectively. Saving and reopening restored all four choices.
Escape dismissed the open list without closing the editor. The key
algorithm picker and all five settings lists also passed, including
scrolling to the last of nine font sizes.

The first block used a copy of the new MiniGui test before modifying the
runtime. The DLLs were copied to the executable directory before running
the test. The second block used the updated runtime.

```powershell
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh-combo-cc31'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
Copy-Item -LiteralPath "$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll" -Destination $work
& $cc "$work/combo_dropdown.ml" "$work/before.exe" -I $gui -I $std --no-object-pipeline
if($LASTEXITCODE){throw 'compile failed'}
& "$work/before.exe"
"Exit: $LASTEXITCODE"
# Temporary client UI driver, prior to adding the Escape check.
py -3.14 -X utf8 "$work/profile.py" build/ai-connection-prompts/windows-x64/msssh.exe
```

```powershell
foreach($test in 'combo_dropdown','native_child_resize_smoke','dialog_placement'){
  & $cc "$gui/tests/minigui/$test.ml" "$work/$test.exe" -I $gui -I $std --no-object-pipeline
  if ($LASTEXITCODE){throw "Compilation failed for $test"}
  & "$work/$test.exe"
  if ($LASTEXITCODE){throw "$test failed: $LASTEXITCODE"}
  Write-Output "Pass $test"
}
$out=Join-Path $PWD 'build/profile-dropdown/windows-x64'
New-Item -ItemType Directory -Force -Path $out | Out-Null
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $std -I $gui --subsystem windows --pack --no-object-pipeline *> "$work/client.log"
$rc=$LASTEXITCODE
Get-Content "$work/client.log" -Tail 6
if ($rc){throw 'Windows build failed'}
Copy-Item -LiteralPath 'lang' -Destination $out -Recurse -Force
Copy-Item -LiteralPath 'VERSION','README.md','LICENSE',"$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll",'build/windows-x64/native/msssh_keys.dll','build/windows-x64/native/KeyFormats-NOTICES.txt' -Destination $out
Copy-Item "$gui/LICENSE" "$out/MiniGui-LICENSE"
Copy-Item "$std/THIRD_PARTY_NOTICES.md" "$out/MiniLang-NOTICES.md"
py -3.14 -X utf8 tools/verify-profile-dropdowns.py build/profile-dropdown/windows-x64/msssh.exe
git -c core.safecrlf=false diff --check
git -C $gui -c core.safecrlf=false diff --check
```

## 2027-01-02 — AI settings stay open

Built packed Windows, Linux and MinUX desktops with MiniLang 1.3.49.
MinUX was compile-only. The Windows preview used a disposable vault.
The first attempt to enable read access while port 42871 was occupied
did not change the mode. The normal executable passed the prompt,
reset, close and Escape checks with AI off. A second build using only
a different loopback port for testing passed the remaining global
permission checks, including the subtitle, unchanged window handle,
reopening and toolbar text. No running client was stopped.

On Linux, two Xvfb runs in German and English used a local test peer,
a disposable vault and a temporary xdotool driver. The checks compared
window IDs and both highlighted choices after successive clicks. They
covered global and tab access, connection choices, the current-client
grant, restored inheritance, Block all, Close, Escape, and reopening.
After dismissal the test client received only the expected tab grants.
The two Windows helpers and Linux driver were temporary test files.

```powershell
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh-dialog-6fa3'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
$out=Join-Path $PWD 'build/ai-dialog/windows-x64'
New-Item -ItemType Directory -Force -Path $out | Out-Null
& $cc src/app/main.ml "$out/msssh.exe" -I src -I $std -I $gui --subsystem windows --pack --no-object-pipeline *> "$work/client.log"
$rc=$LASTEXITCODE
Get-Content "$work/client.log" -Tail 6
if ($rc){throw 'Windows build failed'}
Copy-Item -LiteralPath 'lang' -Destination $out -Recurse -Force
Copy-Item -LiteralPath 'VERSION','README.md','LICENSE',"$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll",'build/windows-x64/native/msssh_keys.dll','build/windows-x64/native/KeyFormats-NOTICES.txt' -Destination $out
Copy-Item "$gui/LICENSE" "$out/MiniGui-LICENSE"
Copy-Item "$std/THIRD_PARTY_NOTICES.md" "$out/MiniLang-NOTICES.md"
& $cc src/app/main.ml "$work/msssh-linux" -I src -I $std -I $gui --target linux-x64 --pack --no-object-pipeline *> "$work/linux.log"
$rc=$LASTEXITCODE
Get-Content "$work/linux.log" -Tail 6
if ($rc){throw 'Linux build failed'}
& $cc src/app/main.ml "$work/msssh-minux" -I src -I $std -I $gui --target minux-x64 --pack --no-object-pipeline *> "$work/minux.log"
$rc=$LASTEXITCODE
Get-Content "$work/minux.log" -Tail 6
if ($rc){throw 'MinUX build failed'}
py -3.14 -X utf8 "$work/buttons.py" build/ai-dialog/windows-x64/msssh.exe
$testOut=Join-Path $work 'isolated'
Copy-Item 'build/ai-dialog/windows-x64' $testOut -Recurse -Force
Copy-Item 'src' "$work/src" -Recurse -Force
$http=Join-Path $work 'src/mcp/http.ml'
if([System.Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners().Port -contains 42876){throw 'Test port is in use'}
[IO.File]::WriteAllText($http,[IO.File]::ReadAllText($http).Replace('const PORT = 42871','const PORT = 42876'),[Text.UTF8Encoding]::new($false))
& $cc "$work/src/app/main.ml" "$testOut/msssh.exe" -I "$work/src" -I $std -I $gui --subsystem windows --no-object-pipeline *> "$work/isolated.log"
$rc=$LASTEXITCODE
Get-Content "$work/isolated.log" -Tail 4
if ($rc){throw 'Windows test build failed'}
py -3.14 -X utf8 "$work/dialog.py" "$testOut/msssh.exe"
git diff --check
```

```bash
set -eu
d=/tmp/msssh-dialog-6fa3
win=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh-dialog-6fa3
cp "$win/msssh-linux" "$d/app/msssh"
chmod +x "$d/app/msssh"
cd "$d"
bash verify.sh de && bash verify.sh en
```

## 2027-01-02 — MiniSecureSSHClient 1.9.1 packages

Built the three x64 packages using MiniLang 1.3.49 and the archived
standard library at 57ccf4a6. MiniGui source revision 5e939448 fixes
the Windows drop-down height. The separate MiniGui reference check used
its CI library revision 0cb0022e. All 621 MiniGui HTML pages and search
indexes passed. The first client reference check detected absolute
paths from the temporary library archive. Restored the repository-relative
dependency paths and checked again. MiniDoc reported zero warnings,
100% coverage on Windows (3,041 items), Linux (3,042) and MinUX (3,004),
and the local link and manifest check reported zero errors.

The Windows and Linux MCP, HTTP, language and offline release tests passed.
MiniGui passed the Windows drop-down, resize and placement tests. The
isolated Inno Setup rehearsal used the release payload and passed initial
launch, upgrade and removal. The packaged Windows application passed
the profile, key and settings drop-down tests and kept its AI dialog
open as the selection changed. The Linux archive matched the staging
tree after extraction. Both German and English Xvfb runs passed the
global and tab dialog checks, including independent inheritance, a
single-client grant and revocation. The UI drivers used the temporary
test fixtures from the preceding entries.

All 20 MinUX bundle checksums passed. The bundled installer staged the
release on a separate disk image and the filesystem check passed.
All three outer package checksums also matched. Commands ran from the
client root in PowerShell and Ubuntu under WSL.

```powershell
$ErrorActionPreference='Stop'
$base=Join-Path (Split-Path -Parent $PWD) 'MiniLangCompilerOptimization'
$gui=Join-Path $base 'MiniGui'
$std=Join-Path $base 'MiniLangCompilerML'
$work=Join-Path $env:TEMP 'msssh-release-191-8d9f'
$cc="$base/MiniLangCompilerPy/build/minux-audit/checked.exe"
$out=Join-Path $PWD 'build/release-191'
$slug='MiniLangProject/MiniSecureSSHClient'
$tag='v1.9.1'
New-Item -ItemType Directory -Path $work,$out | Out-Null
$arc=Join-Path $env:TEMP 'msssh-minidoc-181-102a/MiniDoc-0.5.0-windows-x64.zip'
if ((Get-FileHash $arc).Hash -ne '8422bb20e936d2deab4c2959f6e7545b51daeeb8112c531cf600db706a66d527'){throw 'MiniDoc mismatch'}
tar -xf $arc -C $work minidoc.exe
if ($LASTEXITCODE) {throw 'MiniDoc extraction failed'}
& "$work/minidoc.exe" --version
& $cc --version
git -C $std rev-parse HEAD
git -C $std status --short -- std
git -C $std rev-parse '0cb0022e14bf32a407513b4bfd2b4e463d2e55ce^{commit}'
foreach($ref in '57ccf4a6ad1574f28f1127feba95377cce3d3e63','0cb0022e14bf32a407513b4bfd2b4e463d2e55ce'){
  git -C $std archive --format=zip -o "$work/$ref.zip" $ref std THIRD_PARTY_NOTICES.md
  if ($LASTEXITCODE){throw 'Could not archive std'}
  py -3.14 -m zipfile -e "$work/$ref.zip" "$work/$ref"
  if ($LASTEXITCODE){throw 'Extraction failed'}
}
$std="$work/57ccf4a6ad1574f28f1127feba95377cce3d3e63"
$ciStd="$work/0cb0022e14bf32a407513b4bfd2b4e463d2e55ce"
Push-Location $gui
try {
  py -3.14 -B tools/api_docs.py --minidoc "$work/minidoc.exe" --compiler-root $ciStd --target all *> "$work/gui-docs.log"
  $rc=$LASTEXITCODE
  Get-Content "$work/gui-docs.log" -Tail 10
  if ($rc){throw 'Generate MiniGui docs failed'}
  py -3.14 -B tools/api_docs.py --minidoc "$work/minidoc.exe" --compiler-root $ciStd --target all --check *> "$work/gui-check.log"
  $rc=$LASTEXITCODE
  Get-Content "$work/gui-check.log" -Tail 10
  if ($rc){throw 'Check MiniGui docs failed'}
  py -3.14 -B tools/build_pages.py "$work/gui-site" *> "$work/pages.log"
  $rc=$LASTEXITCODE
  Get-Content "$work/pages.log" -Tail 4
  if ($rc){throw 'Site check failed'}
} finally {Pop-Location}
foreach($os in 'windows','linux','minux'){
  $extra=@()
  if($os -ne 'windows'){$extra=@('--html-out',"docs/api/$os/html",'--md-out',"docs/api/$os/markdown")}
  & "$work/minidoc.exe" --config minidoc.toml -I $std -I $gui --target "$os-x64" --revision $tag @extra *> "$work/doc-$os.log"
  Get-Content "$work/doc-$os.log" -Tail 4
  if ($LASTEXITCODE) {throw "MiniDoc failed for $os"}
}
@'
from pathlib import Path
import os
std=(Path(os.environ['TEMP'])/'msssh-release-191-8d9f'/'57ccf4a6ad1574f28f1127feba95377cce3d3e63').as_posix().encode()
for f in Path("docs/api").rglob("*"):
    if f.is_file():
        s=f.read_bytes()
        if std in s: f.write_bytes(s.replace(std,b"../MiniLangCompilerOptimization/MiniLangCompilerML"))
'@ | py -3.14 -
(Get-Content -Raw "$env:TEMP/msssh19-c859/check-docs.py").Replace('1.9.0-dev',$tag) | Set-Content -Encoding utf8 "$work/check-docs.py"
py -3.14 -X utf8 "$work/check-docs.py"
if($LASTEXITCODE){throw 'Broken local links'}
foreach($p in 'docs/api/markdown','docs/api/linux/markdown','docs/api/minux/markdown'){
  $row=(Get-Content "$p/Metrics.md" | Select-String '\| Overall').Line
  if ($row -notmatch '^\| Overall \| (\d+) \| (\d+) \| 100% \|' -or $Matches[1] -ne $Matches[2]) {throw $row}
  Write-Output $row
}
& $cc src/app/main.ml "$work/msssh.exe" -I src -I $std -I $gui --subsystem windows --pack --no-object-pipeline *> "$work/client.log"
$rc=$LASTEXITCODE
Get-Content "$work/client.log" -Tail 6
if ($rc){throw 'Windows build failed'}
& $cc src/app/main.ml "$work/msssh-linux" -I src -I $std -I $gui --target linux-x64 --pack --no-object-pipeline *> "$work/linux.log"
$rc=$LASTEXITCODE
Get-Content "$work/linux.log" -Tail 6
if ($rc){throw 'Linux build failed'}
py -3.14 -B tools/build-minux.py --compiler $cc --stdlib $std --out "$work/minux" *> "$work/pack-minux.log"
$rc=$LASTEXITCODE
Get-Content "$work/pack-minux.log" -Tail 8
if($rc){throw 'MinUX package failed'}
Copy-Item "$work/minux/MiniSecureSSHClient-minux-x64.tar.gz" "$out/MiniSecureSSHClient-1.9.1-minux-x64.tar.gz"
Copy-Item -LiteralPath "$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll" -Destination $work
Copy-Item -LiteralPath 'lang' -Destination $work -Recurse -Force
foreach($test in 'test_mcp','test_mcp_http','test_i18n','test_update'){
  & $cc "tests/$test.ml" "$work/$test-windows.exe" -I src -I $std -I $gui --no-object-pipeline
  if ($LASTEXITCODE){throw "Windows $test"}
  & $cc "tests/$test.ml" "$work/$test-linux" -I src -I $std -I $gui --target linux-x64 --no-object-pipeline
  if ($LASTEXITCODE){throw "Linux $test"}
}
& $cc tests/test_update.ml "$work/update-minux" -I src -I $gui -I $std --target minux-x64 --pack --no-object-pipeline -DMSSSH_TEST_LIVE
if ($LASTEXITCODE){throw 'MinUX test build'}
foreach($test in 'test_mcp','test_i18n','test_update'){
  & "$work/$test-windows.exe" *> "$work/$test.log"
  $rc=$LASTEXITCODE
  Get-Content "$work/$test.log" -Tail 3
  if ($rc -or (Select-String -Path "$work/$test.log" -SimpleMatch '[FAIL]')){throw "$test failed"}
}
py -3.14 -X utf8 tests/test_mcp_http.py "$work/test_mcp_http-windows.exe"
if ($LASTEXITCODE){throw 'HTTP test failed'}
foreach($test in 'combo_dropdown','native_child_resize_smoke','dialog_placement'){
  & $cc "$gui/tests/minigui/$test.ml" "$work/$test.exe" -I $gui -I $std --no-object-pipeline
  if ($LASTEXITCODE){throw "Compilation failed for $test"}
  & "$work/$test.exe"
  if ($LASTEXITCODE){throw "$test failed: $LASTEXITCODE"}
  Write-Output "Pass $test"
}
$win=Join-Path $work 'win-package'
New-Item -ItemType Directory -Force $win|Out-Null
Copy-Item "$work/msssh.exe" "$win/msssh.exe"
Copy-Item -LiteralPath 'lang' -Destination $win -Recurse -Force
Copy-Item -LiteralPath "VERSION","README.md","$gui/build/native/windows-x64/minigui_desktop.dll","$gui/build/native/windows-x64/minigui_extra.dll","build/windows-x64/native/msssh_keys.dll","build/windows-x64/native/KeyFormats-NOTICES.txt" -Destination $win
& "$env:LOCALAPPDATA/Programs/Inno Setup 6/ISCC.exe" /Qp /DAppVersion=1.9.1 /DAppVersionInfo=1.9.1.0 "/DSourceDir=$win" "/DOutputDir=$out" installer/MiniSecureSSHClient.iss *> "$work/setup.log"
if($LASTEXITCODE){throw 'Inno Setup error'}
(Get-Item "$out/*.exe").VersionInfo | Select-Object ProductName,ProductVersion,FileVersion
pwsh -NoProfile -File tools/verify-installer.ps1 -PublishDir $win -WorkDir "$work/installer-check" *> "$work/installer.log"
$rc=$LASTEXITCODE
Get-Content "$work/installer.log" -Tail 7
if($rc){throw 'isolated setup failed'}
py -3.14 -X utf8 tools/verify-profile-dropdowns.py "$win/msssh.exe"
if($LASTEXITCODE){throw 'dropdown test failed'}
py -3.14 -X utf8 "$env:TEMP/msssh-dialog-6fa3/buttons.py" "$win/msssh.exe"
if($LASTEXITCODE){throw 'dialog test failed'}
```

```bash
d=/tmp/msssh-release-191-8d9f
win=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh-release-191-8d9f
mkdir -p "$d"
cp "$win"/test_*-linux "$d/"
cp -R lang "$d/"
chmod +x "$d"/test_*-linux
for t in test_mcp test_i18n test_update; do
  "$d/$t-linux" > "$d/$t.log"
  tail -2 "$d/$t.log"
  if grep -F '[FAIL]' "$d/$t.log"; then exit 1; fi
done
python3 tests/test_mcp_http.py "$d/test_mcp_http-linux"
d=/tmp/msssh-release-191-8d9f
bundle=build/release-191/MiniSecureSSHClient-1.9.1-minux-x64.tar.gz
mkdir -p "$d/check-minux"
tar -xzf "$bundle" -C "$d/check-minux"
(cd "$d/check-minux" && sha256sum --check SHA256SUMS)
cmp "$d/check-minux/german.json" lang/german.json
cmp "$d/check-minux/english.json" lang/english.json
cmp "$d/check-minux/VERSION" VERSION
python3 -B "$d/check-minux/stage-minux.py" --base ../MinUX/MinUX_disk.img --bundle "$bundle" --out "$d/release.img"
d=/tmp/msssh-release-191-8d9f
win=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh-release-191-8d9f
mkdir -p "$d"
name=MiniSecureSSHClient-1.9.1-linux-x64
app="$d/$name"
mkdir -p "$app"
cp "$win/msssh-linux" "$app/msssh"
cp ../MiniLangCompilerOptimization/MiniGui/build/native/linux-x64/libminigui_gtk.so build/linux-x64/native/{libmsssh_keys.so,KeyFormats-NOTICES.txt} "$app/"
cp README.md LICENSE VERSION "$app/"
cp ../MiniLangCompilerOptimization/MiniGui/LICENSE "$app/MiniGui-LICENSE"
cp "$win/57ccf4a6ad1574f28f1127feba95377cce3d3e63/THIRD_PARTY_NOTICES.md" "$app/MiniLang-NOTICES.md"
cp -R lang "$app/"
chmod 755 "$app" "$app/lang"
find "$app" -type f -exec chmod 644 {} +
chmod 755 "$app/msssh"
tar --owner=0 --group=0 -czf "build/release-191/$name.tar.gz" -C "$d" "$name"
mkdir -p "$d/inspect"
tar -xzf "build/release-191/$name.tar.gz" -C "$d/inspect"
diff -r "$app" "$d/inspect/$name"
cp -R "$d/inspect/$name/." /tmp/msssh-dialog-6fa3/app/
cd /tmp/msssh-dialog-6fa3
bash verify.sh de
bash verify.sh en
```

```powershell
$packages=Get-ChildItem -LiteralPath $out -File -Filter 'MiniSecureSSHClient-1.9.1-*' | Sort-Object Name
if($packages.Count -ne 3){throw 'Expected three release packages'}
$checks=$packages | ForEach-Object { (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + $_.Name }
[IO.File]::WriteAllText("$out/SHA256SUMS.txt",($checks -join "`n")+"`n",[Text.Encoding]::ASCII)
Get-Content "$out/SHA256SUMS.txt"
wsl.exe -d Ubuntu -- bash -c 'cd build/release-191 && sha256sum --check SHA256SUMS.txt'
if ($LASTEXITCODE){throw 'Digest check failed'}
```

## 2027-01-02 — 1.9.1 public release verification

Tag `v1.9.1` points to client commit `908ea8b66fd8ce70e53261de0f5c069b48459fe0`.
GitHub marked it as the latest stable release. The four asset sizes
and SHA-256 digests matched the local files. Anonymous downloads of all
three packages and SHA256SUMS.txt matched the originals. The first
Windows update request still returned 1.9.0 just after publication.
The public API then returned 1.9.1. Repeating the check succeeded on
Windows and Linux. The MinUX guest updater also found the correct 1.9.1
asset and 64-character digest and exited with status 0. This guest test
covered the updater only.

After retirement of the four earlier client releases, the release list
contained only v1.9.1 and all five Git tags remained available. MiniGui
workflow 53303619854 completed verification and publication. The commands
below reuse the paths, staged image and test binaries in the preceding
entry.

```powershell
$latest=gh api "repos/$slug/releases/latest" | ConvertFrom-Json
if ($LASTEXITCODE -or $latest.tag_name -ne $tag -or $latest.draft -or $latest.prerelease -or $latest.assets.Count -ne 4 -or $latest.target_commitish -ne (git rev-parse "$tag^{}")){throw 'Latest release mismatch'}
$latest.html_url
foreach($a in $latest.assets){
  $file=Get-Item -LiteralPath (Join-Path $out $a.name)
  if($a.state -ne 'uploaded' -or $a.size -ne $file.Length -or $a.digest -ne ('sha256:'+(Get-FileHash $file.FullName).Hash)){throw $a.name}
  Write-Output "Published $($file.Name) $($a.size)"
}
$public=Join-Path $work 'public'
New-Item -ItemType Directory -Path $public -Force|Out-Null
foreach($file in Get-ChildItem -LiteralPath $out -File){
  $url="https://github.com/$slug/releases/download/$tag/$($file.Name)"
  curl.exe -fsSL --retry 3 --max-time 100 -o "$public/$($file.Name)" $url
  if ($LASTEXITCODE -or (Get-FileHash "$public/$($file.Name)").Hash -ne (Get-FileHash $file.FullName).Hash){throw $file.Name}
  Write-Output "Verified $($file.Name)"
}
curl.exe -fsSL -D "$work/latest.headers" -o "$work/latest.json" "https://api.github.com/repos/$slug/releases/latest"
if($LASTEXITCODE){throw 'Public metadata unavailable'}
(Get-Content -Raw "$work/latest.json" | ConvertFrom-Json).tag_name
Get-Content "$work/latest.headers" | Select-String 'cache-control:|^age:|^date:|^last-modified:|^expires:'
foreach($os in 'windows','linux'){
  if($os -eq 'windows'){
    & "$work/test_update-windows.exe" --live *> "$work/$os-public.log"
    $asset='win-x64-setup.exe'
  }else{
    wsl.exe -d Ubuntu --exec '/tmp/msssh-release-191-8d9f/test_update-linux' --live *> "$work/$os-public.log"
    $asset='linux-x64.tar.gz'
  }
  $rc=$LASTEXITCODE
  Get-Content "$work/$os-public.log" -Tail 6
  if($rc -or (Select-String -Quiet -SimpleMatch '[FAIL]' "$work/$os-public.log") -or !(Select-String -Quiet -SimpleMatch "live release 1.9.1 asset=MiniSecureSSHClient-1.9.1-$asset digest=64 chars" "$work/$os-public.log")){throw $os}
}
```

```bash
d=/tmp/msssh-release-191-8d9f
win=$(wslpath "$(powershell.exe -NoProfile -Command '$env:TEMP' </dev/null | tr -d '\r')")/msssh-release-191-8d9f
mkdir -p "$d"
py=../MiniLangCompilerOptimization/MiniLangCompilerPy
cp "$win/update-minux" "$d/update-minux"
python3 -B "$py/tests/run_minux_guest.py" --minux-root ../MinUX --work "$d/live" --image "$d/release.img" --expected-exit 0 "$d/update-minux" > "$d/test-live.log" 2>&1 || { tail -18 "$d/test-live.log"; exit 1; }
tail -13 "$d/test-live.log"
grep -Fq 'live release 1.9.1 asset=MiniSecureSSHClient-1.9.1-minux-x64.tar.gz digest=64 chars' "$d/test-live.log"
```

```powershell
$remaining=@(gh api "repos/$slug/releases?per_page=100" --paginate --jq '.[].tag_name')
if($LASTEXITCODE -or $remaining.Count -ne 1 -or $remaining[0] -ne $tag){throw "Unexpected releases $remaining"}
Write-Output "Only release $remaining"
$tags=@(git ls-remote origin refs/tags/v1.9.0 refs/tags/v1.8.1 refs/tags/v1.8.0 refs/tags/v1.7.3 "refs/tags/$tag")
if($LASTEXITCODE -or $tags.Count -ne 5){throw 'Check tags'}
$tags
gh run view 53303619854 --repo MiniLangProject/MiniGui --json jobs,conclusion --jq '.conclusion, (.jobs[]|[.name,.status,.conclusion])'
```
