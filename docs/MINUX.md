# MiniSecureSSHClient for MinUX x64

This terminal build uses the desktop client's SSH-2 transport, host signature
verification, session, channel and SFTP v3 code. It offers an interactive
shell and single-file transfers using password authentication. It does not
use profiles, a vault, saved credentials, an agent, session logs, MCP or
the desktop GUI. The target needs IPv4 and an interactive MinUX terminal.

## Install

Extract the archive into an empty directory. Check the files against
SHA256SUMS. The ELF needs MinUX's /lib/ld-minux.so, libc.so.1 and the
included libminilang_minux.so. Have the administrator install the matching
library into /lib if it is missing. Check compatibility before updating an
existing shared runtime. Copy msssh to an executable location and ensure
its executable bit is set.

## Connect

Get the server's SHA256 host key fingerprint from a trusted source, such as
the server administrator. Replace HOST, PORT, USER and SHA256:PIN below.
Use the full OpenSSH SHA256 fingerprint without trailing equals signs.
Use the fingerprint of the host key type the client negotiates. The client
fails closed on mismatch. It never learns a pin from the network.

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

    python tools/build-minux.py

The archive and packed ELF are in build/minux-x64. Use --compiler, --stdlib
and --native for other paths. The Python compiler entry mlc_win64.py is
also accepted. MiniGui and SQLite are unnecessary for this target.

With a built MinUX sibling checkout, the compiler's QEMU guest test
dependencies and Paramiko 4 in Linux or WSL, run the following command.

    python3 -B tests/interop/minux_guest.py --work /tmp/msssh-tests

The harness boots a separate copy of the MinUX disk and runs msssh as an
ordinary guest user on a pseudoterminal. The local test peer has a fresh
host key, an echo-only shell and an in-memory filesystem. No user login
data or external SSH server is needed. The work directory retains the
test image and diagnostic logs.
