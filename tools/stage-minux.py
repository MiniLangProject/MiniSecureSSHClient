# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Install the local bundle on a new copy of a stock MinUX x64 disk (Linux/WSL)."""
import argparse
import hashlib
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/minux-x64"
FILES = {
    "msssh": "/bin/msssh",
    "msssh-gui": "/bin/msssh-gui",
    "libminigui_minux.so": "/lib/libminigui_minux.so",
    "libminilang_minux.so": "/lib/libminilang_minux.so",
    "libmsssh_keys.so": "/lib/libmsssh_keys.so",
    "libsqlite3.so.0": "/lib/libsqlite3.so.0",
    "english.json": "/usr/share/msssh/lang/english.json",
    "german.json": "/usr/share/msssh/lang/german.json",
}
CA_PATH = "/etc/ssl/certs/ca-certificates.crt"
NOTICES = ("LICENSE", "KeyFormats-NOTICES.txt", "CA-NOTICE.txt", "Roboto-NOTICE.txt", "MiniGui-LICENSE", "LICENSE-MinUX-Interface.txt",
           "MiniLang-NOTICES.md", "Mbed-TLS-3.6.5-LICENSE", "README.md")


def launcher(config):
    if "session=gui" not in config.splitlines() or "/bin/msssh-gui" in config:
        raise ValueError("Expected a fresh MinUX graphical desktop image")
    index = max(int(i) for i in re.findall(r"^desktop_entry\.(\d+)\.id=", config, re.M)) + 1
    fields = dict(id="msssh", name="SSH", type="launcher", target="/bin/msssh-gui",
                  args="", workdir="/home/user", icon="console", category="System",
                  description="MiniSecureSSHClient", position="120,252", desktop=1,
                  start=1, pinned=0)
    return config.rstrip() + "\n" + "".join(
        f"desktop_entry.{index}.{key}={value}\n" for key, value in fields.items())


def install(work, bundle):
    # debugfs may return success on a failed command. Check every installed byte.
    def debug(command):
        return subprocess.check_output(["debugfs", "-R", command, "root.ext2"],
                                       cwd=work, stderr=subprocess.PIPE)

    config = debug("cat /etc/minux.ini").decode().replace("\r\n", "\n")
    (work / "minux.ini").write_text(launcher(config))
    files = dict(FILES)
    # A stock desktop disk lacks the toolchain trust store. Preserve even
    # an empty store if an administrator has already configured this disk.
    if not debug("stat " + CA_PATH):
        files["ca-certificates.crt"] = CA_PATH
    files.update({name: "/usr/share/msssh/" + name for name in NOTICES})
    with tarfile.open(bundle, "r:gz") as archive:
        def read(name):
            info = archive.getmember(name)
            if not info.isfile():
                raise ValueError(name)
            return archive.extractfile(info).read()

        sums = read("SHA256SUMS").decode().splitlines()
        for name in files:
            data = read(name)
            if f"{hashlib.sha256(data).hexdigest()}  {name}" not in sums:
                raise ValueError("Checksum mismatch for " + name)
            (work / name).write_bytes(data)

    commands = ["mkdir /usr/share/msssh", "mkdir /usr/share/msssh/lang", "rm /etc/minux.ini"]
    if "ca-certificates.crt" in files:
        for directory in ("/etc/ssl", "/etc/ssl/certs"):
            if not debug("stat " + directory):
                commands.append("mkdir " + directory)
    files["minux.ini"] = "/etc/minux.ini"
    for name, dest in files.items():
        mode = "0100755" if dest.startswith("/bin/") else "0100644"
        commands.extend([f"write {name} {dest}", f"set_inode_field {dest} mode {mode}"])
    subprocess.run(["debugfs", "-w", "-f", "-", "root.ext2"], cwd=work,
                   input="\n".join(commands) + "\n", text=True, check=True, stdout=subprocess.PIPE)
    for name, dest in files.items():
        if debug("cat " + dest) != (work / name).read_bytes():
            raise ValueError("Installation failed for " + dest)


def stage(base, bundle, output):
    if output.exists():
        raise FileExistsError(output)
    with tempfile.TemporaryDirectory() as temp, base.open("rb") as src:
        work = Path(temp)
        mbr = bytearray(src.read(512))
        start, sectors = struct.unpack_from("<II", mbr, 454)
        if (mbr[510:] != b"\x55\xaa" or mbr[450] != 0x83 or any(mbr[462:510])
                or not start or (start + sectors) * 512 != base.stat().st_size):
            raise ValueError("Expected a single Linux partition extending to the end of the disk")
        system = work / "root.ext2"
        src.seek(start * 512)
        with system.open("wb") as target:
            shutil.copyfileobj(src, target)
            target.truncate((sectors + 64 * 2048) * 512)
        check = subprocess.run(["e2fsck", "-fy", system], stdout=subprocess.PIPE)
        if check.returncode not in (0, 1):
            check.check_returncode()
        subprocess.run(["resize2fs", system], check=True)
        install(work, bundle)
        subprocess.run(["e2fsck", "-fn", system], check=True)
        struct.pack_into("<I", mbr, 458, system.stat().st_size // 512)
        src.seek(512)
        with output.open("xb") as disk, system.open("rb") as partition:
            disk.write(mbr)
            disk.write(src.read(start * 512 - 512))
            shutil.copyfileobj(partition, disk)
    print("Installed MiniSecureSSHClient on", output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base", type=Path, default=ROOT.parent / "MinUX/MinUX_disk.img")
    parser.add_argument("--bundle", type=Path, default=OUT / "MiniSecureSSHClient-minux-x64.tar.gz")
    parser.add_argument("--out", type=Path, default=OUT / "MinUX-SSH.img")
    args = parser.parse_args()
    stage(args.base, args.bundle, args.out)
