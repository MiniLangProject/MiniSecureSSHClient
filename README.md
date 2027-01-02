# <img src="docs/images/client-logo.png" alt="" width="48" height="48" align="middle"> MiniSecureSSHClient

MiniSecureSSHClient is a desktop **SSH and SFTP client for Windows, Linux and MinUX**.
Connect to multiple servers in tabs, transfer files and monitor latency and
throughput. All three x64 builds use the same MiniGui interface and SSH implementation
written in MiniLang.

**[Download the latest release](https://github.com/MiniLangProject/MiniSecureSSHClient/releases/latest)** · [Installation](#install) · [Quick start](#quick-start) · [AI permissions](#ai-over-mcp)

| Platform | Download | Launch |
| --- | --- | --- |
| [Windows 10/11 x64](#windows-x64) | Installer (`-win-x64-setup.exe`) | Open MiniSecureSSHClient from the Start menu |
| [Linux x64 · GTK 3](#linux-x64) | Archive (`-linux-x64.tar.gz`) | Extract the archive and run `./msssh` |
| [MinUX x64](docs/MINUX.md) | Archive (`-minux-x64.tar.gz`) | Install on a disk copy, then double-click SSH |

A master password protects saved passwords, private keys and encrypted session
logs. Profile metadata such as hostnames and usernames stays readable in SQLite.
Sign in with a password or stored key. Windows and Linux also support a local SSH agent. AI access over MCP
is off by default. You can enable it for individual tabs.

The [MinUX x64 port](docs/MINUX.md) builds the same MiniGui desktop from
`src/app/main.ml`, including the SQLite vault, profiles and terminal tabs.
The separate text console client uses a pinned host fingerprint.

## Screenshots

The Windows and Linux desktop views below show v1.7.2 in English with sample
profiles and a local test server. Select an image for a closer look.

| Windows x64 · SSH terminal | Linux x64 · Profiles |
|:---:|:---:|
| [![Windows terminal with SFTP, Statistics and per-tab AI access](docs/images/terminal.png)](docs/images/terminal.png) | [![Linux GTK desktop with four example server profiles](docs/images/profiles-linux.png)](docs/images/profiles-linux.png) |
| **Windows · Per-tab AI access** | **Linux · Global AI permissions** |
| [![Override or inherit the AI permission for one tab](docs/images/tab-access.png)](docs/images/tab-access.png) | [![Choose the default AI permission or block all clients](docs/images/global-linux.png)](docs/images/global-linux.png) |

### MinUX update notification

<img src="docs/images/minux-update-181.png" width="800" alt="MinUX showing version 1.8.1, the GitHub release URL and the matching MinUX archive">

*The MinUX desktop discovered the published 1.8.1 release on GitHub.
For this demonstration, the test build reports 1.7.3 as its installed
version. See [Updates](#updates) for upgrade instructions.*

### Session statistics

<img src="docs/images/statistics.png" width="728" alt="SSH latency and traffic charts during an SFTP upload">

*SSH latency, upload and download rates, and session totals. The green trace
shows SFTP traffic separately from the overall connection traffic.*

<details>
<summary>More screenshots · Vault, profiles, SSH keys and settings</summary>

|  |  |
|:---:|:---:|
| <img src="docs/images/unlock.png" width="360" alt="Unlock dialog with a padlock"><br>**Unlock** | <img src="docs/images/profiles.png" width="520" alt="Profiles on Windows"><br>**Saved profiles** |
| <img src="docs/images/profile.png" width="380" alt="Profile editor"><br>**Authentication and sudo rules** | <img src="docs/images/keys.png" width="380" alt="Key manager"><br>**SSH key management** |
| <img src="docs/images/settings.png" width="380" alt="Application settings"><br>**Settings** | <img src="docs/images/hostkey.png" width="330" alt="Host key confirmation"><br>**Host key verification** |

</details>

## Why another SSH client?

MiniSecureSSHClient implements SSH in MiniLang without launching OpenSSH or
PuTTY. The project keeps the code small enough to review and focuses on
interactive terminal sessions, file transfers and visible automation.

- **Encrypted credentials.** Passwords, private keys and audit events are protected
  with AES-256-GCM. SQLite keeps profile names, hosts, usernames and preferences
  readable as metadata.
- **Connection checks.** The client requires host-key verification. If a
  server rejects a key and accepts password authentication, the client
  prompts you before trying a password.
- **Visible automation.** AI session actions run in the visible tab, leave an
  audit event and are subject to an explicit permission mode.
- **Documented tests.** The [validation log](docs/VALIDATION.md) records
  Windows and Linux test runs, including the installer and GTK desktop checks.

## Features

| Area | What works today |
| --- | --- |
| Vault and profiles | Create/edit/delete profiles, encrypted password and private-key storage, PBKDF2 + AES-GCM, purpose-separated HKDF subkeys, `secureZero` on lock/exit |
| Host keys | Mandatory verification, TOFU confirmation with fingerprint, changed key refuses the connection, known keys can be removed in the settings page (forces a new confirmation) |
| SSH transport | SSH-2 in MiniLang on `std.crypto`: `curve25519-sha256`, `ssh-ed25519` / `rsa-sha2-256/512` / `ecdsa-sha2-nistp256` host keys, `aes256-gcm@openssh.com`, password and publickey auth (Ed25519, ECDSA P-256 and RSA with `rsa-sha2-512/256`) |
| Terminal | Interactive PTY in tabs, xterm/VT subset, colours, alternate screen, resize, scrollback, clipboard with drag and double-click word selection, PuTTY-like keyboard handling |
| Key manager | Generate Ed25519 and ECDSA P-256 keys. Import and export OpenSSH and PuTTY PPK v3 files with or without a passphrase. Assign a key to each profile and copy its public line. See [key formats](#ssh-key-files) for platform-specific options. |
| Local forwarding | Windows and Linux support a loopback TCP listener for each connected tab with up to 16 simultaneous connections. The SSH server resolves the destination. |
| SSH agent | Ed25519 and ECDSA P-256 via one explicitly selected local agent fingerprint per profile |
| SFTP | Browse remote directories, upload and download files with progress, cancel a transfer and confirm any replacement |
| Session logs | Browse encrypted logs by local start time, filter by profile, date or file name, and read current and legacy entries in the unlocked client |
| Statistics | Live SSH latency and upload/download graphs, separate SFTP rates, session totals and MCP activity |
| Settings | Terminal font and size, connection timeout, typing mode for AI input, host-key removal and master-password change |
| Languages | German and English, switchable at runtime |
| AI over MCP | Fixed nine-tool catalogue over loopback HTTP. Set connection approval and access permissions independently for all tabs or for one tab. |
| sudo delegation | `manual` (default), `assist` with approval per invocation or per window and restricted console access, `nopasswd` for server-side rules; AI-only command allowlist |

SSH responds to peer-initiated rekeying. Remote, dynamic, agent and X11
forwarding, full terminal emulation and legacy encrypted PEM files
(`Proc-Type: 4,ENCRYPTED`) remain outside the current feature set.

## Languages

Choose **Settings → Appearance → Language** to switch between German and
English. The client saves the choice in `language.txt` in the
[application data directory](#application-data) so the unlock dialog can
use it before the vault opens.

The catalogues are `lang/german.json` and `lang/english.json`. To add a
language, place another JSON file with `__code`, `__name` and translated
keys in the same directory. Missing labels fall back to English, then to
the key itself. MCP tool names and results, session audit events and SSH
diagnostics stay in English.

## Security model in one screen

The full model is [section 5 of the spec](docs/SPEC.md#5-security-model). The
testable invariants are:

- The MCP catalogue has no tool for retrieving passwords, private keys,
  passphrases or derived keys from the vault.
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

Open [GitHub Releases](https://github.com/MiniLangProject/MiniSecureSSHClient/releases/latest)
and choose the x64 package for your operating system. Each release includes
`SHA256SUMS.txt` for verifying the downloads.

### Windows x64

Run `MiniSecureSSHClient-<version>-win-x64-setup.exe`. The unsigned installer
requests administrator rights, installs to `%ProgramFiles%\MiniSecureSSHClient`
and creates a Start menu shortcut.

### Linux x64

Extract `MiniSecureSSHClient-<version>-linux-x64.tar.gz` and run `./msssh`
from the extracted directory. Keep `libminigui_gtk.so`, `libmsssh_keys.so` and `lang/` next to
the executable. The client runs as a native Linux application with GTK 3.

On Ubuntu 24.04, install any missing runtime packages with

```bash
sudo apt install libgtk-3-0t64 libgtksourceview-4-0 libayatana-appindicator3-1 libsqlite3-0 libssl3t64 libcurl4t64
```

### MinUX x64

Use the [MinUX installation guide](docs/MINUX.md) to add the desktop and
console clients to a copy of a MinUX disk. Boot the copy and double-click
**SSH**. Keep the disk private because it inherits local accounts.

### Application data

The client stores `vault.db`, the `logs` directory and the language preference
in a per-user directory.

| Platform | Data directory |
| --- | --- |
| Windows | `%APPDATA%\MiniSecureSSHClient` |
| Linux | `$XDG_DATA_HOME/MiniSecureSSHClient`, normally `~/.local/share/MiniSecureSSHClient` |
| MinUX | `~/.local/share/MiniSecureSSHClient` |

The Windows uninstaller keeps these files unless you request removal.
On Linux the client requests private directories (`0700`) and files (`0600`).
Use a filesystem that enforces POSIX permissions.

## Updates

After you unlock the vault, the desktop checks GitHub once in the background.
It only reports newer stable releases with a matching package and SHA-256
digest for your platform. You choose when to download and install them.

- Windows and Linux offer to open the official release page in your browser.
- Starting with 1.8.1, MinUX shows the installed and available versions, the
  official release URL and the exact archive name. Open the URL on a device
  with a browser and follow the [MinUX upgrade instructions](docs/MINUX.md#updates).

If you use MinUX 1.8.0, [download the first update manually](https://github.com/MiniLangProject/MiniSecureSSHClient/releases/latest).
The text console client makes no update requests.

## Requirements

- Windows 10/11 x64 uses system SQLite and the MiniGui Windows runtime.
- Linux x64 uses SQLite, OpenSSL, libcurl, and the MiniGui GTK 3 runtime.
- MinUX x64 requires the graphical desktop for msssh-gui. The archive
  includes SQLite, the MiniGui bridge, the MiniLang runtime and the MinUX
  CA bundle for disks without a system trust store.
- The 1.9.1 release builds use MiniLangCompilerML 1.3.49
  ([source revision](https://github.com/MiniLangProject/MiniLangCompilerML/commit/57ccf4a))
  and [MiniGui at 5e93944](https://github.com/MiniLangProject/MiniGui/commit/5e9394489eb2f4c8cee6a4c58136d4d113c4943b)
  with the Windows drop-down fix.
- Use [MiniDoc 0.5.0](https://github.com/MiniLangProject/MiniDoc/releases/tag/v0.5.0) to regenerate the [API reference](#documentation).
- Building the Windows installer requires Inno Setup 6
  (`winget install --id JRSoftware.InnoSetup`).

## Build

### Key format library

The desktop loads a small native library for Ed25519 private operations,
bcrypt, Argon2 and PPK v3 AES-CBC. Build it on Linux or in WSL with
Python 3.12+, GCC and the x86-64 MinGW-w64 compiler for Windows. The
[build script](tools/build-keyformats.py) verifies the SHA-256 digest of
each upstream archive before extracting any code. It builds the library
and `KeyFormats-NOTICES.txt` under `build/<target>-x64/native/`.

```bash
python3 tools/build-keyformats.py windows
python3 tools/build-keyformats.py linux
# With the MinUX SDK and its built libc available
python3 tools/build-keyformats.py minux --minux-root ../MinUX
```

Build only the targets you need. The source cache defaults to
`build/key-formats-cache`. To build offline, supply `--cache` with the
pinned files named `openssh.tar.gz`, `mono.tar.gz` and `mbed.tar.gz`.
Include the generated notices when redistributing the library.

### Windows x64 client

```bat
set "C=C:\src\MiniLangCompilerML"
set "M=C:\src\MiniGui"
if not exist build mkdir build
copy build\windows-x64\native\msssh_keys.dll build\

rem application, window subsystem, packed with the compiler's built-in LZ4
"%C%\build\mlc_win64.exe" src\app\main.ml build\msssh.exe -I src -I "%M%" -I "%C%" --subsystem windows --pack

rem unpacked image for debugging (same sources)
"%C%\build\mlc_win64.exe" src\app\main.ml build\msssh-debug.exe -I src -I "%M%" -I "%C%" --subsystem windows
```

Set `C` and `M` to your compiler and MiniGui source directories. The
`--pack` flag uses the compiler's built-in LZ4 packer. Keep
`minigui_extra.dll`, `minigui_desktop.dll`, `msssh_keys.dll` and `lang/` next to `msssh.exe`.
The [Windows installer](#windows-installer) includes these files.

### Linux x64 client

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
cp "$output/native/libmsssh_keys.so" "$output/native/KeyFormats-NOTICES.txt" "$output/"
cp -R lang "$output/"
"$output/msssh"
```

The Windows compiler can also produce this ELF with the same `--target` and
include arguments. Keep `libminigui_gtk.so`, `libmsssh_keys.so` and `lang/` next to the executable.

### Windows installer

```powershell
powershell -ExecutionPolicy Bypass -File tools\build-installer.ps1
```

It compiles the client into `artifacts\publish\win-x64`, adds the MiniGui
runtime libraries, `LICENSE` and `README.md`, and runs Inno Setup with
`installer\MiniSecureSSHClient.iss`. The setup is written to
`artifacts\installer\MiniSecureSSHClient-<version>-win-x64-setup.exe`.

The installer script checks that `VERSION` and `APP_VERSION` in
`src/app/version.ml` match before building.

## Quick start

1. Open MiniSecureSSHClient from the Windows Start menu or run `./msssh`
   in the extracted Linux directory. On first launch, click **Unlock**,
   then create a vault with a master password of at least eight characters.
2. On **Profiles**, choose **New profile**. Enter a name, host, port and
   username. Choose **Password**, **Vault key** or **SSH agent**, then
   click **Save**.
3. Select the profile and click **Connect**. On the first connection,
   compare the host key fingerprint with the one supplied by your server
   administrator before accepting it.
4. Each connection opens in its own tab. Use **SFTP files** to transfer
   files, **Statistics** to monitor the connection and **AI access** to
   set permissions for that tab. **Disconnect** ends the selected session.
5. On **Profiles**, click **Logs**. The newest sessions appear first.
   Use the filter to narrow the list by profile, date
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
   directory under `logs`. Source builds can also use
   [logdump](src/tools/logdump.ml). Pass the path to `vault.db` followed by
   the path to the `.mslog` file. The tool prompts for the master password.

   The reader shows connection events and each successful MCP console
   operation with its timestamp and contents. Older files show only what
   the original version recorded, which may include full transcripts or
   only event names and counts.

Open **Settings** on the **Profiles** tab to change the terminal font,
connection timeout, typing mode, known host keys or master password.
Disconnect live sessions before changing the master password. The client
re-encrypts vault secrets and session logs during this change.

## SSH key files

Choose **SSH keys → New key** to generate an Ed25519 or ECDSA P-256
identity. Give it a label, copy the public key to the server and select
the stored key when editing your profile. The local SSH agent remains a
separate sign-in option.

Use **Import** to open an existing key. A protected file prompts for its
passphrase. **Export** defaults to password-protected OpenSSH and asks
for a new passphrase twice. An unencrypted export contains the private
key in clear text. Store it only where you control access.

| Format | Desktop support |
| --- | --- |
| [OpenSSH](https://github.com/openssh/openssh-portable/blob/master/PROTOCOL.key) | Plain or bcrypt with AES-256-CTR. Other encrypted OpenSSH cipher combinations are unsupported. |
| [PuTTY PPK v3](https://www.chiark.greenend.org.uk/~sgtatham/putty/wishlist/ppk3.html) | Plain or AES-256-CBC. Exports use Argon2id. Imports accept Argon2id, Argon2i and Argon2d within the [resource limits](docs/SPEC.md#73-key-manager). |
| Other formats | P-256 and RSA have additional PEM and DER options. PPK v2, password-protected PKCS#8, PKCS#12/PFX import and RSA private signing use Windows providers. Ed25519 file support covers OpenSSH and PPK. |

## Local port forwarding

Available on Windows and Linux. The current MinUX kernel rejects the
required loopback bind. The client checks this before opening another
SSH connection and keeps forwarding off when loopback is unavailable.

On a connected tab, select **Port forwarding**. Choose an unused local
port, enter the destination as the SSH server sees it and select **Start
forwarding**. For example, local port `15432`, host `127.0.0.1` and
target port `5432` let a local client connect to `127.0.0.1:15432` to
reach a database on the server's own loopback interface.

The listener binds to IPv4 loopback only. Other processes on this
computer can use it while it is active. The server must allow the requested
TCP destination. The button shows the active local port. Click it again
to stop the listener and close its connections. Disconnecting or closing
the tab also stops forwarding. Ports do not reopen automatically and MCP
has no forwarding tool.

## SSH agent and SFTP

Load an Ed25519 or ECDSA P-256 key into your local SSH agent. In the profile
editor, choose **SSH agent** and select the public fingerprint.

- **Windows** uses the local named pipe specified by `SSH_AUTH_SOCK` or
  the default OpenSSH pipe when that variable is unset.
- **Linux** uses the Unix domain socket specified by `SSH_AUTH_SOCK`.
  Launch the client in an environment where this variable points to
  your agent's socket.

From a connected terminal tab, open **SFTP files**. Browse remote directories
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
on that tab. Only the shared tabs are accessible. Profiles, public keys
and opening new sessions are unavailable in this mode.

Under **New AI connections**, **Ask first** is the default at every launch.
Choose **Allow automatically** to skip the connection prompt for the rest
of this run. Any local program can then connect within the selected scope.
A tab can inherit this choice or override it independently of its access
level. To share just one tab automatically, set that tab to **Read only**
or **Read/Write** and choose **Allow automatically** in its second row.

When settings differ, an automatically connected client sees only tabs
that allow it. Select **Allow current client on this tab** to share another
tab for this connection only. A direct request for a protected tab or for
protected global tools prompts for approval. **Always ask** still confirms
individual actions. See [connection approval](docs/MCP.md#connection-approval).

Enable **Typing mode** in **Settings** to watch the client type
`console.write` input character by character. With typing mode off, the
client sends the text in one write.

Fixed catalogue: `profiles.list`, `profile.get`, `session.list`, `session.open`,
`session.close`, `console.read`, `console.write`, `keys.list`,
`key.public.get`.

The default starts **Off** at every launch. **Read only** asks before
opening or closing sessions. **Always ask** requests confirmation for
each tool call. **Read/Write** also allows opening and closing sessions
without a prompt. **Block all** clears all tab choices, turns the default
off and disconnects the AI client. See [MCP permissions](docs/MCP.md#permission-modes).

## Tests

Both builds use the same [test sources](tests). See the
[validation log](docs/VALIDATION.md) for the Windows and Linux test
commands, including the GTK desktop checks under Xvfb.

### Linux test example

From the repository root, using the compiler directory from the
[Linux build](#linux-x64-client), run the MCP protocol tests with

```bash
mkdir -p build
"$cc/build/mlc_linux_x64" tests/test_mcp.ml build/test_mcp \
    --target linux-x64 -I src -I "$cc"
./build/test_mcp
```

### Windows test examples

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

### Windows installer checks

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

`tests/test_ssh.ml` also has `exec`, `key`, `rsakey`, `login` and `fallback`
modes; the interop peer is `tests/interop/paramiko_server.py`. `rsakey` imports a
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

MiniDoc follows the conditional imports and declarations for each desktop
build. Choose a target to explore its packages, symbols, dependency graphs
and code metrics. Open the Markdown reference on GitHub or open the HTML
entry point locally after cloning the repository.

| Target | Browse on GitHub | Local HTML entry point |
| --- | --- | --- |
| Windows x64 | [Windows API](docs/api/markdown/README.md) | [docs/api/html/index.html](docs/api/html/index.html) |
| Linux x64 | [Linux API](docs/api/linux/markdown/README.md) | [docs/api/linux/html/index.html](docs/api/linux/html/index.html) |
| MinUX x64 | [MinUX API](docs/api/minux/markdown/README.md) | [docs/api/minux/html/index.html](docs/api/minux/html/index.html) |

The **Metrics** page breaks down documentation coverage by declaration,
parameter, field, constant and global. **Diagnostics** lists any contract
warnings. Declarations marked `@internal` stay out of the public index.

[MiniDoc 0.5.0](https://github.com/MiniLangProject/MiniDoc/releases/tag/v0.5.0)
processes one target at a time. To rebuild all six outputs from the repository
root, run the [generator](tools/generate-minidoc.ps1) with PowerShell 7
and your local checkout paths. It applies the shared [MiniDoc settings](minidoc.toml)
to each desktop and checks that every counted item is documented.

```powershell
pwsh -File tools/generate-minidoc.ps1 -MiniDoc C:\tools\minidoc.exe -CompilerRoot C:\src\MiniLangCompilerML -MiniGuiRoot C:\src\MiniGui
```

For a single target, use the MiniDoc CLI with `--target windows-x64`,
`--target linux-x64` or `--target minux-x64`. Set `--html-out` and
`--md-out` to the corresponding directories in the table.

## License

Licensed under the Apache License, Version 2.0 - see [LICENSE](LICENSE). Every
source file carries the short Apache-2.0 header that MiniDoc expects.
