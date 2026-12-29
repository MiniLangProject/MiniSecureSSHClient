# <img src="docs/images/client-logo.png" alt="" width="48" height="48" align="middle"> MiniSecureSSHClient

A deliberately small, security-focused SSH client for Windows, written in
MiniLang with MiniGui - no OpenSSH, PuTTY or third-party SSH library in the
process.

SQLite stores profile metadata in clear text. A master password protects the
stored passwords, private keys and encrypted audit logs. A connection is a single click: the vault supplies either the
password, the assigned ECDSA P-256 or RSA key, or an identity from a local SSH agent.
A rejected key leads to a visible password prompt when the server offers
password authentication. SFTP transfers use a second connection to the verified
server. The local MCP endpoint gives an approved client access to tabs according
to the global default and individual tab settings.

> **Status:** early and actively developed. Milestones M1-M12 are implemented
> and validated on Windows x64 against a local paramiko peer and WSL OpenSSH;
> packaging (M8) ships as an Inno Setup package published on GitHub Releases
> with an in-application update check. See [docs/SPEC.md](docs/SPEC.md) and
> [docs/VALIDATION.md](docs/VALIDATION.md) for the exact, dated evidence.

## Screenshots

The gallery shows MiniSecureSSHClient v1.6.1 on Windows 11 with the English
interface. It uses a temporary vault, sample profiles and a local OpenSSH test
server. Run `tools/capture-screenshots.ps1` to recreate the gallery.

<img src="docs/images/terminal.png" width="860" alt="Connected SSH terminal with SFTP, Statistics and AI access">

*An SSH session with the active profile in the tab strip and the connection
age in the status bar.*

<img src="docs/images/statistics.png" width="728" alt="SSH latency and traffic charts during an SFTP upload">

*Live SSH ping, upload and download rates, and session totals. SFTP file
traffic is shown separately while a transfer is running.*

|  |  |
|:---:|:---:|
| <img src="docs/images/unlock.png" width="360" alt="Unlock dialog"><br>**Unlock** - one master password opens the vault | <img src="docs/images/profiles.png" width="520" alt="Profile list"><br>**Profiles** - user, host, port and last connection |
| <img src="docs/images/profile.png" width="380" alt="Profile editor"><br>**Profile** - password or key, sudo rule, AI allowlist | <img src="docs/images/keys.png" width="380" alt="Key manager"><br>**Keys** - generate, import and export; only the public part is readable |
| <img src="docs/images/settings.png" width="380" alt="Settings"><br>**Settings** - font, timeout, known host keys, rekey | <img src="docs/images/hostkey.png" width="330" alt="Host key confirmation"><br>**Host key** - mandatory confirmation with fingerprint before the first connection |

## Why another SSH client?

The project optimises for a small auditable surface instead of protocol and
terminal completeness:

- **Encrypted credentials.** Passwords, private keys and audit events are protected
  with AES-256-GCM. SQLite keeps profile names, hosts, usernames and preferences
  readable as metadata.
- **Missing features instead of unsafe fallbacks.** No host-key-checking bypass,
  no legacy crypto downgrade, no silent password fallback for key profiles, no
  credentials on the command line.
- **Visible automation.** AI session actions run in the visible tab, leave an
  audit event and are subject to an explicit permission mode.
- **Honest documentation.** Implemented behaviour and planned behaviour are kept
  apart; every claimed result has a dated entry in `docs/VALIDATION.md`.

## Features

| Area | What works today |
| --- | --- |
| Vault and profiles | Create/edit/delete profiles, encrypted password and private-key storage, PBKDF2 + AES-GCM, purpose-separated HKDF subkeys, `secureZero` on lock/exit |
| Host keys | Mandatory verification, TOFU confirmation with fingerprint, changed key refuses the connection, known keys can be removed in the settings page (forces a new confirmation) |
| SSH transport | SSH-2 in MiniLang on `std.crypto`: `curve25519-sha256`, `ssh-ed25519` / `rsa-sha2-256/512` / `ecdsa-sha2-nistp256` host keys, `aes256-gcm@openssh.com`, password and publickey auth (ECDSA P-256 and RSA with `rsa-sha2-512/256`) |
| Terminal | Interactive PTY in tabs, xterm/VT subset, colours, alternate screen, resize, scrollback, clipboard with drag and double-click word selection, PuTTY-like keyboard handling |
| Key manager | Generate ECDSA P-256 keys, import OpenSSH / PPK v2 / PKCS#1 / SEC1 / PKCS#8 (PEM and DER) / PKCS#12-PFX keys, name or rename every stored key (an import proposes the key comment or the file name), show/copy the OpenSSH public line, export OpenSSH / PPK v2 / PKCS#8 (each with the encrypted variants where the format has one), assign one key per profile, deletion guard while a profile uses it; the private key stays encrypted |
| SSH agent | Ed25519 and ECDSA P-256 via one explicitly selected local agent fingerprint per profile |
| SFTP | Browse remote directories, upload and download files with progress, cancel a transfer and confirm any replacement |
| Session logs | Browse encrypted logs by local start time, filter by profile, date or file name, and read current and legacy entries in the unlocked client |
| Settings (M9) | Terminal font face/size (Consolas/Courier New, 11-22 px), connect timeout (10/15/20/30/45/60/120 s), `Tippmodus` for AI input, host-key removal, master-password change with full rekey |
| Language (M11) | German and English, switchable at runtime; catalogues are plain JSON files in `lang`, so another language is one file and no rebuild |
| AI over MCP | Fixed nine-tool catalogue over loopback HTTP, one local-client approval, global permissions inherited by every tab and optional per-tab overrides |
| sudo delegation | `manual` (default), `assist` with approval per invocation or per window and restricted console access, `nopasswd` for server-side rules; AI-only command allowlist |

SSH responds to peer-initiated rekeying. Port, agent and X11 forwarding
and a full terminal emulator remain outside the current feature
set, as do encrypted OpenSSH keys, PPK v3 and legacy encrypted PEM
(`Proc-Type: 4,ENCRYPTED`), which are refused with a specific message.

## Languages

The interface ships in German and English. `Einstellungen` -> *Darstellung* ->
*Sprache* switches immediately, and the choice is remembered in
`%APPDATA%\MiniSecureSSHClient\language.txt` (not a secret, so it is known before
the vault is unlocked). Every label comes from `lang\german.json` or
`lang\english.json`; a further language is a new `lang\<name>.json` with
`__code` and `__name` next to the translated keys, and the setup packages
whatever `lang\*.json` contains. A missing translation falls back to English and
then to the key itself. MCP tool names and results, session audit events and SSH
diagnostics stay in English on purpose.

## Security model in one screen

The full model is [section 5 of the spec](docs/SPEC.md#5-security-model). The
testable invariants are:

- No tool returns a password, private key, passphrase or derived key; no tool
  schema can carry one.
- By default, encrypted session logs include the commands accepted by `console.write`
  and the text returned by `console.read`. These can contain sensitive
  information. Manual keystrokes and server output are recorded only if
  they appear in a console snapshot read by the AI.
- A saved password stays with its host, port and username. Changing any of
  these clears it unless you enter a new password. Reconnect from the profile
  list if the target of an open tab changes.
- Host key verification is mandatory. Unknown key: explicit TOFU confirmation.
  Changed key: connection refused, no bypass.
- The master password is never stored, logged or exposed through MCP.
- A locked application holds no usable key material.
- Key auth never falls back to a stored password silently; the fallback needs a
  visible confirmation.
- A master-password change requires the current password and re-encrypts profile
  secrets, private keys, the verifier and all session logs under a fresh salt;
  live sessions block it, and an interrupted post-commit log replacement resumes
  on the next unlock.

## Install

Download the package for your platform from
[GitHub Releases](https://github.com/MiniLangProject/MiniSecureSSHClient/releases).

- **Windows x64.** Run `MiniSecureSSHClient-<version>-win-x64-setup.exe`.
  It requests administrator rights, installs to
  `%ProgramFiles%\MiniSecureSSHClient` and creates a Start menu shortcut.
  The setup is unsigned.
- **Linux x64.** Extract `MiniSecureSSHClient-<version>-linux-x64.tar.gz`
  and run `./msssh` from the extracted directory. Keep `libminigui_gtk.so` and
  `lang/` next to the executable. The release was tested on Ubuntu 24.04 x64.
  Install missing runtime packages on that distribution with

  ```bash
  sudo apt install libgtk-3-0t64 libgtksourceview-4-0 libayatana-appindicator3-1 libsqlite3-0 libssl3t64 libcurl4t64
  ```

The first start asks for a vault master password. On Windows the vault and logs
live under `%APPDATA%\MiniSecureSSHClient`. On Linux they live under
`$XDG_DATA_HOME/MiniSecureSSHClient`, defaulting to
`~/.local/share/MiniSecureSSHClient`. The Windows uninstaller keeps these files
unless you request removal. On Linux the client requests private directories
(`0700`) and files (`0600`). Use a filesystem that enforces POSIX permissions.
Profile metadata such as host, user and notes is stored in clear text in SQLite.

## Updates

A background check offers to open the GitHub release page when a newer build
for your platform is available. Run the new Windows installer or extract the
new Linux archive. The vault directory is separate from the application files.

## Requirements

- Windows 10/11 x64 uses system SQLite and the MiniGui Windows runtime.
- Linux x64 uses SQLite, OpenSSL, libcurl, and the MiniGui GTK 3 runtime.
- Build with MiniLangCompilerML 1.3.46 and MiniGui at
  [`875cb3a`](https://github.com/MiniLangProject/MiniGui/commit/875cb3afb70ec36e75db013ff802a7a1b8c9d67e).
- To regenerate the API reference: MiniDoc 0.4.7 (see [Documentation](#documentation)).
- To build the setup: Inno Setup 6 (`winget install --id JRSoftware.InnoSetup`).
- The setup installs `minigui_extra.dll` and `minigui_desktop.dll` next to
  `msssh.exe`; MiniGui loads both at startup.

## Build

```
set C=<compiler root>\MiniLangCompilerOptimization\MiniLangCompilerML
set M=<compiler root>\MiniLangCompilerOptimization\MiniGui

rem application, window subsystem, packed with the compiler's built-in LZ4
%C%\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I %M% -I %C% --subsystem windows --pack

rem unpacked image for debugging (same sources)
%C%\build\mlc_win64.exe src\app\main.ml build\msssh-debug.exe -I src -I %M% -I %C% --subsystem windows

```

`--pack` is the compiler's built-in packer and needs no external tool; it turns
the current Windows image from about 28 MiB to 6.5 MiB. Packing changes only file size and
startup decompression, not behaviour.

For a local Linux desktop build, use the same application entry point. The
MiniGui GTK build requires the development packages listed in
`native/linux/build.sh` in the MiniGui checkout.

```bash
cc=/path/to/MiniLangCompilerML
gui=/path/to/MiniGui
output="$PWD/build/linux-x64"
bash "$gui/native/linux/build.sh" "$output"
"$cc/build/mlc_linux_x64" src/app/main.ml "$output/msssh" \
    --target linux-x64 -I src -I "$gui" -I "$cc"
cp -R lang "$output/"
"$output/msssh"
```

The Windows compiler can also produce this ELF with the same `--target` and
include arguments. Keep `libminigui_gtk.so` and `lang/` next to the executable.
The Linux desktop uses `$XDG_DATA_HOME/MiniSecureSSHClient`, with
`~/.local/share/MiniSecureSSHClient` as its default.

The Windows setup comes from the same sources:

```
powershell -ExecutionPolicy Bypass -File tools\build-installer.ps1
```

It compiles the client into `artifacts\publish\win-x64`, adds the MiniGui
runtime libraries, `LICENSE` and `README.md`, and runs Inno Setup with
`installer\MiniSecureSSHClient.iss`. The setup is written to
`artifacts\installer\MiniSecureSSHClient-<version>-win-x64-setup.exe`.

`VERSION` at the repository root and `const APP_VERSION` in
`src\app\version.ml` must carry the same number: the script aborts on a
mismatch, and the released setup only updates an installed copy when its tag is
newer than that constant.

## Quick start

1. Start a server to talk to. Without any real SSH server, use the bundled test
   peer:

   ```
   powershell -ExecutionPolicy Bypass -File tools\dev-peer.ps1
   ```

   It prints `READY <port>` and the host-key fingerprint, and accepts the users
   `tester`/`root` with the password `testpass`.

2. Start `build\msssh.exe`. On the first run the unlock dialog switches to
   "Anlegen": choose a master password (at least 8 characters). The vault is
   stored in `%APPDATA%\MiniSecureSSHClient\vault.db`.

3. "Neues Profil": name `Local`, host `127.0.0.1`, port from step 1, user
   `tester`, password `testpass`.

4. "Verbinden", confirm the host-key fingerprint shown in step 1, then type in
   the terminal, e.g. `echo hallo` and Enter (`exit` ends the shell).

   `Profile` stays the first tab; every connection opens its own tab and becomes
   active. The `Trennen` action in the tab strip closes the current session, and
   the status line reports what the client is doing.

5. On **Profiles**, click **Logs** (German **Protokolle**). The newest
   sessions appear first. Use the filter to narrow the list by profile, date
   or file name. Double-click a row or select it and press **Enter** or
   **Open log**. **Overview** returns to the filtered list. Use **Refresh**
   to see new entries from a running session.

   **Log settings** lets you keep the full MCP text or record only action
   metadata. You can limit each session to 1, 16, 64 or 256 MiB. Recording
   stops at the limit. Existing content stays intact. The default has no
   size limit or automatic deletion. If you confirm a retention period
   (7, 30, 90 or 365 days), unlocking the vault permanently removes completed
   logs whose entries are all older than that period. Incomplete or damaged
   logs are kept. New logs preserve the profile name at connection time.

   The reader shows the selected log in read-only pages. It uses the
   unlocked vault and writes no decrypted copy. Each session has a
   `<profile>-<timestamp>-<suffix>.mslog` file in the application data
   directory under `logs`. The command-line reader is also available
   from a source build:

   ```
   build\logdump.exe %APPDATA%\MiniSecureSSHClient\vault.db <session>.mslog
   ```

   The reader shows connection events and each successful MCP console
   operation with its timestamp and contents. Older files show only what
   the original version recorded, which may include full transcripts or
   only event names and counts.

The settings page (`Einstellungen`, profile tab) sets the terminal font, the
connect timeout for new sessions, the `Tippmodus` for AI input and the known host
keys, and changes the master password. A password change rewrites all vault
secrets and session logs; finish or disconnect live sessions first.

## SSH agent and SFTP

Load an Ed25519 or ECDSA P-256 key into your local SSH agent. In the profile
editor, choose `SSH-Agent` and select the public fingerprint. Windows uses a
local named pipe identified by `SSH_AUTH_SOCK` or the default OpenSSH pipe
when that variable is unset. The SSH agent module also supports a Unix-domain
socket via `SSH_AUTH_SOCK` on Linux. The desktop application currently builds
for Windows.

From a connected terminal tab, open `SFTP-Dateien`. Browse remote directories
or select a file to download. Upload uses the current remote directory.
Transfers use temporary files, display progress and can be canceled. Overwrites
require confirmation. Remote replacement requires the server's
`posix-rename@openssh.com` extension. SFTP uses an independent authenticated
connection pinned to the same host key as the tab. The client can have eight
32 KiB blocks in flight. On Linux and on the remote server, new files start
with owner-only access. Replacements retain at most the previous owner's
permission bits. Group access and extended ACLs may change. On Windows,
the client requests preservation of the destination DACL on replacement.

## AI over MCP

The GUI hosts a Streamable HTTP MCP endpoint at
`http://127.0.0.1:42871/mcp`. Configure Codex with
`codex mcp add mini_secure_ssh --url http://127.0.0.1:42871/mcp`.
After unlocking, use the **AI** button on **Profiles** to set the default.
Each tab's **AI access** button shows its configured permission even before
a client connects. Choose **Denied**, **Read only** or **Read/Write** on
one tab to keep that choice across global changes. **Use global default**
makes the tab follow the default again.

For a single shared terminal, leave the default **Off** and grant access
on that tab. Connect your MCP client and approve its request in the app.
Only the shared tabs are accessible. Profiles, public keys and opening
new sessions are unavailable in this mode.

The optional `Tippmodus` (settings page) types `console.write` input character by character
with short, irregular pauses so the AI input can be watched; off, the text leaves
in one write.

Fixed catalogue: `profiles.list`, `profile.get`, `session.list`, `session.open`,
`session.close`, `console.read`, `console.write`, `keys.list`,
`key.public.get`.

The default starts **Off** at every launch. **Read only** asks before
opening or closing sessions. **Always ask** requests confirmation for
each tool call. **Read/Write** also allows opening and closing sessions
without a prompt. **Block all** clears all tab choices, turns the default
off and disconnects the AI client. See [MCP permissions](docs/MCP.md#permission-modes).

## Tests

```
build\test_storage.exe <fresh temp>\storage_check.db   # vault, keys, settings, rekey
build\test_mcp.exe                                     # JSON-RPC and tool catalogue
build\test_probe.exe                                   # banner/MOTD system detection
build\test_sudo.exe                                    # sudo policy
build\test_scrollbar.exe                               # scrollbar geometry
build\test_sessionlog.exe <temp>\sessionlog.db         # encrypted log format
build\test_logcatalog.exe <new-test-directory>         # log overview and paging
build\test_update.exe                                  # release parsing, versions, digest
build\test_update.exe --live                           # check live release metadata
build\test_i18n.exe                                    # catalogues, parity, fallback chain
build\test_vault.exe <temp>\vault_check.db             # KDF, verifier, tamper cases
build\test_cng.exe                                     # HMAC-SHA-1, PBKDF2, AES-CBC vectors
python tests\test_keyfile.py                           # key file fixtures, import/export, negative cases
build\test_ssh.exe 127.0.0.1 <port> password tester testpass
```

The package has its own checks:

```
powershell -ExecutionPolicy Bypass -File tools\build-installer.ps1
powershell -ExecutionPolicy Bypass -File tools\verify-installer.ps1
powershell -ExecutionPolicy Bypass -File tools\verify-language-ui.ps1
powershell -ExecutionPolicy Bypass -File tools\verify-key-ui.ps1
powershell -ExecutionPolicy Bypass -File tools\verify-update-ui.ps1
```

`verify-installer.ps1` compiles a lowest-privilege copy of the setup script with
a throwaway AppId, installs it into `%LOCALAPPDATA%`, checks the file list
(including `lang\german.json` and `lang\english.json`), the uninstall entry,
installs over the same directory and verifies that the old unmanaged files
survive, then uninstalls. `verify-language-ui.ps1` drives the packaged build
through a throwaway vault, switches the language in the settings dialog and
proves that `language.txt`, the next dialog and the restart follow the new
catalogue. `verify-update-ui.ps1` builds a throwaway binary that reports an older
version and checks the browser prompt. `verify-key-ui.ps1` imports a plain and an
encrypted key file through the native file dialog, names and renames the stored
key, exports it as OpenSSH and as an encrypted PPK v2, re-imports that PPK
(passphrase prompt plus the taken-name prompt), creates a new key through the
same name dialog and verifies both exported files with Python.

`tests\test_ssh.ml` also has `exec`, `key`, `rsakey`, `login` and `fallback`
modes; the interop peer is `tests\interop\paramiko_server.py`. `rsakey` imports a
key file (PKCS#1, PKCS#8, PPK v2, OpenSSH or PFX) and logs in with it. Dated
commands and outputs are in [docs/VALIDATION.md](docs/VALIDATION.md).

## Project layout

| Path | Contents |
| --- | --- |
| `src/vault` | Master key derivation, verifier, sealing, settings, password-change/rekey API |
| `src/storage` | SQLite binding, profiles, host keys, key store |
| `src/crypto` | DER, PEM, CNG helpers (AES-CBC, HMAC-SHA-1, RSA signing, PKCS#12/PFX import) |
| `src/ssh` | Wire format, transport/kex, host-key verify, auth, channels, key file parsers and writers |
| `src/terminal` | VT/xterm screen model |
| `src/ui` | MiniGui shell, tables, chrome, terminal control, dark dialogs |
| `src/i18n.ml` | Catalogue loader, language selection, formatting helpers |
| `lang` | Translation catalogues `german.json`, `english.json` (plus one file per further language) |
| `src/mcp` | loopback HTTP endpoint and tool catalogue |
| `src/log` | Encrypted session log format |
| `installer` | Inno Setup script and the application icon |
| `tools` | Build, screenshot and verification scripts |
| `tests` | Unit tests and the paramiko interop peer |
| `docs` | Spec, roadmap, MCP guide, validation report |

## Documentation

- [docs/SPEC.md](docs/SPEC.md) - authoritative behaviour, security model, data
  model and acceptance criteria
- [docs/ROADMAP.md](docs/ROADMAP.md) - decisions, milestones and shell details
- [docs/MCP.md](docs/MCP.md) - MCP architecture, client configuration, tools
- [docs/VALIDATION.md](docs/VALIDATION.md) - dated build and test evidence

The source is documented in place, and [MiniDoc](https://github.com/MiniLangProject/MiniDoc)
turns those comments into an API reference with symbols, call and import graphs
and code metrics. The rendered reference is committed under `docs/api`:

- [docs/api/markdown/README.md](docs/api/markdown/README.md) - reference as
  Markdown, rendered by GitHub
- [docs/api/html/index.html](docs/api/html/index.html) - self-contained HTML for
  local browsing or GitHub Pages

`minidoc.toml` holds the configuration. Regenerate the reference after changing
source comments:

```
minidoc.exe --config minidoc.toml -I %C% -I %M%
```

Every public declaration carries a summary plus `@param` contracts; file-local
helpers are marked `@internal`, which MiniDoc reports separately and never
presents as API surface.

## License

Licensed under the Apache License, Version 2.0 - see [LICENSE](LICENSE). Every
source file carries the short Apache-2.0 header that MiniDoc expects.
