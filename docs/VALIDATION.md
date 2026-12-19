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

## Not yet verified

| Item | Why it matters | When |
| --- | --- | --- |
| Ed25519 and RSA signing/key generation for client keys | not required for v1, ECDSA P-256 covers the requirement | not planned |
| SSH rekeying and key re-exchange | long sessions | M2 |
| SSH against OpenSSH (not only paramiko) | interop beyond one implementation | M2 |
| Session log rotation and a log browser UI | long-lived installations | M5 follow-up |
| Log coverage for MCP tool calls | M6 | M6 |
