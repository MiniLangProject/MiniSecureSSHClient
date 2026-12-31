# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Build a MinUX SQLite shared object from a pinned, unmodified upstream archive."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
# https://www.sqlite.org/2026/sqlite-amalgamation-3530400.zip
SHA256 = "1e71ddf93849c6a6ecf58b827c0692073d2dd7ee40196158068f7b29f422e87d"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("--minux-root", type=Path, default=ROOT.parent / "MinUX")
    parser.add_argument("--output", type=Path, default=ROOT / "build/minux-x64/native")
    args = parser.parse_args()
    if hashlib.sha256(args.archive.read_bytes()).hexdigest() != SHA256:
        parser.error("Expected the SQLite 3.53.4 amalgamation zip")
    with zipfile.ZipFile(args.archive) as source:
        code = source.read("sqlite-amalgamation-3530400/sqlite3.c")
    # MinUX fcntl rejects record locks. Use the built-in unix-dotfile VFS
    # (exclusive mkdir) with rollback journals. The target also does
    # not provide fchown or positioned I/O via libc, so select SQLite's
    # own seek/read/write path instead of assuming the build host ABI.
    code = code.replace(b"#define HAVE_FCHOWN 1\n", b"")
    # The shared desktop already holds <vault>.lock for the application
    # lifetime. SQLite's shorter transaction locks need their own name.
    suffix = b'#define DOTLOCK_SUFFIX ".lock"'
    if code.count(suffix) != 1:
        parser.error("Unexpected SQLite dot-file locking implementation")
    code = code.replace(suffix, b'#define DOTLOCK_SUFFIX ".dblk"')
    sdk = args.minux_root.resolve()
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=True)
    name = "libsqlite3.so.0"
    with tempfile.TemporaryDirectory() as work:
        (Path(work) / "sql.c").write_bytes(code)
        subprocess.run(["gcc", "-std=gnu11", "-U__linux__", "-DHAVE_UTIME=1", "-O2",
                        "-fPIC", "-fno-stack-protector", "-I" + str(sdk / "sdk/include"),
                        '-DSQLITE_DEFAULT_UNIX_VFS="unix-dotfile"',
                        "-DSQLITE_OMIT_LOAD_EXTENSION", "-DSQLITE_TEMP_STORE=3",
                        "-DSQLITE_MAX_MMAP_SIZE=0", "-DSQLITE_OMIT_WAL",
                        "-DSQLITE_DEFAULT_FILE_PERMISSIONS=0600", "-DSQLITE_THREADSAFE=1",
                        "-c", "sql.c", "-o", "sqlite.o"], cwd=work, check=True)
        subprocess.run(["ld", "-shared", "--build-id=none", "--hash-style=sysv", "-z",
                        "max-page-size=4096", "-soname", name, "-T", sdk / "user/shared_library.ld",
                        "-o", out / name, "sqlite.o", "-L" + str(sdk / "obj/user"),
                        "-l:libc.so.1"], cwd=work, check=True)


if __name__ == "__main__":
    main()
