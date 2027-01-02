# MiniSecureSSHClient for MinUX x64

The desktop client (msssh-gui) builds the same MiniGui application as
Windows and Linux. It uses the same views, event handlers, SQLite profile
store, encrypted vault, terminal and SFTP code. The optional console client
(msssh) uses the SSH and SFTP modules without a GUI or saved credentials.

## Start with a MinUX disk copy

On Linux or WSL with e2fsprogs, create a local bootable copy of a stock
graphical MinUX x64 disk. For a release download, verify the archive
against the release SHA256SUMS.txt. Extract the archive in an empty
directory and run the bundled installer with explicit paths, for example

    sha256sum --check SHA256SUMS
    python3 stage-minux.py --base /path/to/MinUX_disk.img \
      --bundle ../MiniSecureSSHClient-1.9.1-minux-x64.tar.gz --out MinUX-SSH.img

From the source checkout, after building the package, run

    python3 tools/stage-minux.py

The default base is ../MinUX/MinUX_disk.img. The script checks the bundle
members, grows the single ext2 partition in a temporary directory, installs
both executables and libraries and adds an SSH launcher. If the disk lacks
/etc/ssl/certs/ca-certificates.crt, the installer also supplies the standard
MinUX CA bundle for system-wide HTTPS verification. It preserves any existing
file at that path. It writes a new
build/minux-x64/MinUX-SSH.img and refuses to replace an existing output.
Use --base, --bundle and --out to change the paths. The disk inherits the
accounts and settings of the input image. Keep the disk local.

Boot that copy with the normal MinUX GUI configuration. Log in to the desktop
and double-click **SSH**. For a test with QEMU on Linux, run
the following, adjusting the disk path to the output file above.

    qemu-system-x86_64 -cpu qemu64,+rdrand -m 3072 -smp 4 -snapshot \
      -drive file=build/minux-x64/MinUX-SSH.img,format=raw,if=ide \
      -netdev user,id=net0 -device e1000,netdev=net0 -vga none -device virtio-vga \
      -device qemu-xhci,id=xhci -device usb-kbd,bus=xhci.0 -device usb-mouse,bus=xhci.0

Snapshot mode discards guest changes, including downloads, on shutdown.

## Manual installation

Extract the archive into an empty directory and check SHA256SUMS. The ELF
files use /lib/ld-minux.so and libc.so.1. Install msssh and msssh-gui into
/bin with execute permission and all four shared libraries into /lib. Check
compatibility before updating existing libraries. Install english.json and german.json in
/usr/share/msssh/lang and keep the license files with the distribution. A terminal-only
package needs just msssh and libminilang_minux.so.

For desktop update checks, make sure the system clock is accurate and
/etc/ssl/certs/ca-certificates.crt contains current trusted roots. On a
stock disk without a CA store, install the included ca-certificates.crt
there as a root-owned file with mode 0644. Keep CA-NOTICE.txt with the
distribution. Administrators maintain the trust store separately.

Register /bin/msssh-gui as a desktop launcher in /etc/minux.ini with the
console icon and no arguments. See launcher() in tools/stage-minux.py for
the complete desktop entry. The graphical program needs the MinUX desktop
channel on stdin and stdout. Use msssh for a text console.

## Connect

### Desktop

Create a master password for a new vault or unlock an existing one.
Add a connection profile with a host, port and username. Before accepting
a new server key, compare its full SHA256 fingerprint with one obtained
independently from the server administrator. A changed key stops the login.
Profile metadata is readable in SQLite. The master password protects
secrets, not hostnames. The default private data directory is
~/.local/share/MiniSecureSSHClient. SQLite uses its unix-dotfile backend
with an exclusive vault.db.dblk directory for transactions. This is separate
from the desktop's lifetime lock vault.db.lock. A hard shutdown during a
transaction can leave a stale .dblk directory. Never remove a lock while a
client is running.

MinUX supplies the outer window frame. MiniGui draws dialogs inside the
application window and uses Roboto for proportional text. Glyph metrics
differ slightly from Windows. Clipboard text is local to the window.
Enter an absolute path in the file prompts. Some system prompts use English.
The terminal uses the MinUX fixed-width font and accepts printable ASCII.
The local SSH agent and the system tray are unavailable on this target.
Use the desktop key manager for stored Ed25519 or ECDSA P-256 identities.
The key file provider `libmsssh_keys.so` supports encrypted OpenSSH and
PuTTY v3 files. Keep `KeyFormats-NOTICES.txt` alongside the license files.
The desktop checks whether the kernel can bind to 127.0.0.1 before opening
a forwarding connection. The tested MinUX disk rejects this bind. Local
port forwarding is unavailable there. The client never retries on a LAN
address or wildcard interface.

### Updates

Starting with 1.8.1, the desktop checks the official GitHub release metadata
once per launch after vault unlock. The check runs in the background over
HTTPS. A newer stable release needs a matching MinUX x64 archive and SHA-256
digest. The dialog shows both versions, the official address and the file
name. Offline or unverified responses leave the desktop undisturbed.
The console client does not contact GitHub.

Open the displayed address on a computer with a browser. For the first
upgrade from 1.8.0, go directly to
[GitHub Releases](https://github.com/MiniLangProject/MiniSecureSSHClient/releases/latest).
Download the MinUX archive and SHA256SUMS.txt. Verify the archive before
extracting it. Shut down the guest and back up your disk. To retain your
vault and settings, follow [manual installation](#manual-installation)
on a copy of that disk and replace the client files, including both language
catalogues. Keep the existing launcher and home directory. The staging
script is for fresh disks. The client never installs updates automatically.

### Terminal

Obtain the server's SHA256 host key fingerprint from a trusted source.
Replace HOST, PORT, USER and SHA256:PIN below. Use the full OpenSSH
fingerprint without trailing equals signs. The console client refuses
a mismatch before prompting for a password.

    ./msssh HOST PORT USER SHA256:PIN
    ./msssh HOST PORT USER SHA256:PIN get /remote/file local-file
    ./msssh HOST PORT USER SHA256:PIN put local-file /remote/file

Enter the password only at the hidden terminal prompt. The command line
has no password argument. Exit the remote shell normally or press Ctrl+]
to disconnect locally. Remote terminal output passes through to the local
terminal, so use trusted hosts. Transfers use temporary files and refuse
existing destinations. Choose a directory on a filesystem that supports
hard links for downloads. Use an absolute path for the remote file.

## Build and test from source

Use a MinUX-capable MiniLang toolchain with the millisecond socket timeout
fix in std/net.ml and a matching native runtime. From the client checkout
run the following with the sibling MiniLangCompilerOptimization workspace
and its MiniLangCompilerPy/build/minux-audit/{checked.exe,native} build.

First build the MiniGui bridge and SQLite in Linux or WSL. Install
python3-pil and fonts-roboto-unhinted for the bridge. The SQLite build
verifies the upstream archive against a pinned SHA256 digest.

    curl -fsSLo /tmp/sqlite.zip https://www.sqlite.org/2026/sqlite-amalgamation-3530400.zip
    python3 tools/build-minux-sqlite.py /tmp/sqlite.zip
    python3 tools/build-keyformats.py minux --minux-root ../MinUX

    (cd ../MiniLangCompilerOptimization/MiniGui && python3 tools/build_minux_native.py --minux-root ../../MinUX)

The desktop build expects ca-certificates.crt in the native runtime
directory. The compiler copies this from the MinUX toolchain. The packager
checks the file against the SHA-256 in [CA-NOTICE.txt](CA-NOTICE.txt).
Then build the package on the host running the compiler.

    python tools/build-minux.py

The archive and packed executables are in build/minux-x64. Use --compiler, --stdlib,
--minigui and --native for other paths. Use --terminal-only to build without MiniGui or SQLite.

With a built MinUX sibling checkout, the compiler's QEMU guest test
dependencies and Paramiko 4 in Linux or WSL, run the following command.

    python3 -B tests/interop/minux_guest.py --work /tmp/msssh-tests

The harness boots a separate copy of the MinUX disk and runs msssh as an
ordinary guest user on a pseudoterminal. The local test peer has a fresh
host key, an echo-only shell and an in-memory filesystem. No user login
data or external SSH server is needed. The work directory retains the
test image and diagnostic logs.
