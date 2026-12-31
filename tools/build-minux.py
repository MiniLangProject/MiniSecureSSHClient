# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Build a MinUX x64 terminal client and bundle its matching native runtime."""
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


def bundle(path, files):
    checksums = []
    with path.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as zipped:
        with tarfile.open(fileobj=zipped, mode="w", format=tarfile.USTAR_FORMAT) as archive:
            for name, source in files.items():
                data = source.read_bytes()
                checksums.append(f"{hashlib.sha256(data).hexdigest()}  {name}\n")
                info = tarfile.TarInfo(name)
                info.mode = 0o755 if name == "msssh" else 0o644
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
    parser.add_argument("--out", type=Path, default=ROOT / "build/minux-x64")
    parser.add_argument("--object-pipeline", action="store_true")
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    client = args.out / "msssh"
    command = [args.compiler.resolve()]
    if args.compiler.suffix == ".py":
        command.insert(0, sys.executable)
    subprocess.run([*command, ROOT / "src/app/main.ml", client, "-I", ROOT / "src",
                    "-I", args.stdlib, "--target", "minux-x64",
                    "--object-pipeline" if args.object_pipeline else "--no-object-pipeline",
                    "--pack"], check=True)
    bundle(args.out / "MiniSecureSSHClient-minux-x64.tar.gz", {
        "msssh": client,
        "libminilang_minux.so": args.native / "libminilang_minux.so",
        "README.md": ROOT / "docs/MINUX.md",
        "LICENSE": ROOT / "LICENSE",
        "MiniLang-NOTICES.md": args.stdlib / "THIRD_PARTY_NOTICES.md",
        "Mbed-TLS-3.6.5-LICENSE": args.native / "licenses/Mbed-TLS-3.6.5-LICENSE",
    })


if __name__ == "__main__":
    main()
