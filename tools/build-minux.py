# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Build the MinUX x64 clients and bundle their native libraries."""
import argparse
import gzip
import hashlib
import io
from pathlib import Path
import subprocess
import sys
import tarfile

ROOT = Path(__file__).resolve().parents[1]
TOOLS = ROOT.parent / "MiniLangCompilerOptimization"
AUDIT = TOOLS / "MiniLangCompilerPy/build/minux-audit"
# Match MinUX ports/toolchain/manifest.json, ca_bundle 2026-08-13.
CA_SHA256 = "f66dff1bdf8f96060b8177976f8b7d9254bc89bc4db933d769f7384d28480bc9"


def bundle(path, files):
    checksums = []
    with path.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as zipped:
        with tarfile.open(fileobj=zipped, mode="w", format=tarfile.USTAR_FORMAT) as archive:
            for name, source in files.items():
                data = source.read_bytes()
                checksums.append(f"{hashlib.sha256(data).hexdigest()}  {name}\n")
                info = tarfile.TarInfo(name)
                info.mode = 0o755 if name in ("msssh", "msssh-gui") else 0o644
                info.size = len(data)
                archive.addfile(info, io.BytesIO(data))
            data = "".join(checksums).encode()
            info = tarfile.TarInfo("SHA256SUMS")
            info.size = len(data)
            archive.addfile(info, io.BytesIO(data))
    print(path, hashlib.sha256(path.read_bytes()).hexdigest())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiler", type=Path, default=AUDIT / "checked.exe")
    parser.add_argument("--stdlib", type=Path, default=TOOLS / "MiniLangCompilerML")
    parser.add_argument("--native", type=Path, default=AUDIT / "native")
    parser.add_argument("--minigui", type=Path, default=TOOLS / "MiniGui")
    parser.add_argument("--terminal-only", action="store_true", help="Build without MiniGui")
    parser.add_argument("--sqlite", type=Path, default=ROOT / "build/minux-x64/native/libsqlite3.so.0")
    parser.add_argument("--keys", type=Path, default=ROOT / "build/minux-x64/native")
    parser.add_argument("--out", type=Path, default=ROOT / "build/minux-x64")
    parser.add_argument("--object-pipeline", action="store_true")
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    command = [args.compiler.resolve()]
    if args.compiler.suffix == ".py":
        command.insert(0, sys.executable)

    def compile_client(entry, name, includes=()):
        target = args.out / name
        subprocess.run([*command, ROOT / "src/app" / entry, target, "-I", ROOT / "src",
                        *includes, "-I", args.stdlib, "--target", "minux-x64",
                        "--object-pipeline" if args.object_pipeline else "--no-object-pipeline",
                        "--pack"], check=True)
        return target

    if not args.terminal_only:
        ca = args.native / "ca-certificates.crt"
        if not ca.is_file() or hashlib.sha256(ca.read_bytes()).hexdigest() != CA_SHA256:
            parser.error("Expected the pinned MinUX CA bundle in --native (see docs/MINUX.md)")

    files = {
        "msssh": compile_client("main.ml", "msssh", ["-DMSSSH_TERMINAL"]),
        "libminilang_minux.so": args.native / "libminilang_minux.so",
        "README.md": ROOT / "docs/MINUX.md",
        "VERSION": ROOT / "VERSION",
        "LICENSE": ROOT / "LICENSE",
        "MiniLang-NOTICES.md": args.stdlib / "THIRD_PARTY_NOTICES.md",
        "Mbed-TLS-3.6.5-LICENSE": args.native / "licenses/Mbed-TLS-3.6.5-LICENSE",
    }
    if not args.terminal_only:
        native = args.minigui / "build/native/minux-x64"
        files.update({
            "stage-minux.py": ROOT / "tools/stage-minux.py",
            "ca-certificates.crt": ca,
            "CA-NOTICE.txt": ROOT / "docs/CA-NOTICE.txt",
            "msssh-gui": compile_client("main.ml", "msssh-gui", ["-I", args.minigui]),
            "libminigui_minux.so": native / "libminigui_minux.so",
            "libsqlite3.so.0": args.sqlite,
            "libmsssh_keys.so": args.keys / "libmsssh_keys.so",
            "KeyFormats-NOTICES.txt": args.keys / "KeyFormats-NOTICES.txt",
            "german.json": ROOT / "lang/german.json",
            "Roboto-NOTICE.txt": native / "Roboto-NOTICE.txt",
            "english.json": ROOT / "lang/english.json",
            "MiniGui-LICENSE": args.minigui / "LICENSE",
            "LICENSE-MinUX-Interface.txt": native / "LICENSE-MinUX-Interface.txt",
        })
    bundle(args.out / "MiniSecureSSHClient-minux-x64.tar.gz", files)


if __name__ == "__main__":
    main()
