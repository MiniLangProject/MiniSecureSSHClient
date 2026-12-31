# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Run the packed client in a throwaway MinUX guest against a loopback-only peer."""
import argparse
import io
import os
from pathlib import Path
import shutil
import socket
import stat
import subprocess
import sys
import tempfile
import threading
import time

import paramiko
from paramiko_server import Server, serve_shell

ROOT = Path(__file__).resolve().parents[2]
COMPILER = ROOT.parent / "MiniLangCompilerOptimization/MiniLangCompilerPy"
PAYLOAD = bytes(range(256)) * 259 + b"end"


class MemoryFiles(paramiko.SFTPServerInterface):
    def __init__(self, server, files):
        super().__init__(server)
        self.files = files

    def stat(self, path):
        if path not in self.files:
            return paramiko.SFTP_NO_SUCH_FILE
        attrs = paramiko.SFTPAttributes()
        attrs.st_mode = stat.S_IFREG | 0o600
        attrs.st_size = len(self.files[path])
        return attrs

    lstat = stat

    def open(self, path, flags, attr):
        handle = paramiko.SFTPHandle(flags)
        if flags & os.O_CREAT and flags & os.O_EXCL and path not in self.files:
            if attr.st_mode & 0o777 != 0o600:
                return paramiko.SFTP_PERMISSION_DENIED
            self.files[path] = b""
            handle.writefile = io.BytesIO()
            handle.close = lambda: self.files.update({path: handle.writefile.getvalue()})
        elif path in self.files and not flags & (os.O_WRONLY | os.O_RDWR):
            handle.readfile = io.BytesIO(self.files[path])
        else:
            return paramiko.SFTP_NO_SUCH_FILE
        return handle

    def rename(self, oldpath, newpath):
        if oldpath not in self.files or newpath in self.files:
            return paramiko.SFTP_FAILURE
        self.files[newpath] = self.files.pop(oldpath)
        return paramiko.SFTP_OK


class Peer(Server):
    def __init__(self, reject=False):
        super().__init__("minux-test-only", None)
        self.reject = reject
        self.logins = 0

    def check_auth_password(self, username, password):
        self.logins += 1
        if self.reject:
            return paramiko.AUTH_FAILED
        return super().check_auth_password(username, password)


def serve(listener, hostkey, files, counts, errors):
    try:
        for case in ("mismatch", "shell", "get", "no-replace", "put", "refuse", "disconnect"):
            conn, _ = listener.accept()
            peer = Peer(reject=case == "refuse")
            shell = case in ("shell", "disconnect")
            transport = paramiko.Transport(conn, default_window_size=0 if shell else 2097152)
            transport.add_server_key(hostkey)
            transport.set_subsystem_handler("sftp", paramiko.SFTPServer, MemoryFiles, files)
            try:
                transport.start_server(server=peer)
                chan = transport.accept(60)
                if case in ("mismatch", "refuse"):
                    if chan is not None:
                        raise RuntimeError("Channel opened after rejection")
                elif shell:
                    if not peer.shell_event.wait(30):
                        raise RuntimeError("Shell request missing")
                    serve_shell(chan)
                    time.sleep(0.3)
                else:
                    transport.join(60)
            finally:
                transport.close()
                counts.append(peer.logins)
    except Exception as exc:
        errors.append(exc)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--minux-root", type=Path, default=ROOT.parent / "MinUX")
    parser.add_argument("--compiler", type=Path, default=COMPILER)
    parser.add_argument("--native", type=Path, default=COMPILER / "build/minux-audit/native")
    parser.add_argument("--client", type=Path, default=ROOT / "build/minux-x64/msssh")
    parser.add_argument("--work", type=Path, required=True)
    args = parser.parse_args()
    args.work.mkdir(exist_ok=True, parents=True)
    work = Path(tempfile.mkdtemp(prefix="msssh-", dir=args.work.resolve()))
    print("Working directory", work, flush=True)
    root = args.minux_root.resolve()
    obj = work / "driver.o"
    driver = work / "driver"
    subprocess.run(["gcc", "-O2", "-std=c11", "-fPIC", "-fno-stack-protector", "-mcmodel=large",
                    "-I" + str(root / "sdk/include"), "-c", Path(__file__).with_name("minux_pty.c"),
                    "-o", obj], check=True)
    subprocess.run(["ld", "-nostdlib", "--hash-style=sysv", "-z", "now", "--build-id=none",
                    "-dynamic-linker", "/lib/ld-minux.so", "-T", root / "user/dynamic_program.ld",
                    "-o", driver, root / "obj/user/libc/dynamic_crt0.o", obj,
                    "-L" + str(root / "obj/user"), "-l:libc.so.1"], check=True)
    fixtures = work / "fixtures"
    fixtures.mkdir()
    shutil.copyfile(args.client, fixtures / "msssh")
    hostkey = paramiko.ECDSAKey.generate()
    (fixtures / "pin").write_text(hostkey.fingerprint)
    files = {"/sample.bin": PAYLOAD, "/different.bin": b"do not replace"}
    counts, errors = [], []
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        listener.listen()
        (fixtures / "port").write_text(str(listener.getsockname()[1]))
        thread = threading.Thread(target=serve, args=(listener, hostkey, files, counts, errors), daemon=True)
        thread.start()
        proc = subprocess.run([sys.executable, args.compiler / "tests/run_minux_guest.py",
                               "--minux-root", root, "--work", work / "guest", "--timeout", "240",
                               "--native-libraries", args.native, "--fixtures", fixtures, driver])
        log = work / "guest/driver.log"
        if proc.returncode and log.exists():
            print(log.read_text(errors="replace")[-1200:])
        if not proc.returncode:
            thread.join(10)
        if errors:
            raise errors[0]
        proc.check_returncode()
        if counts != [0, 1, 1, 1, 1, 1, 1] or files.get("/returned.bin") != PAYLOAD:
            raise RuntimeError(f"Unexpected auth counts {counts} or SFTP round trip failed")
    print(f"PASS: pin and auth rejection, echo-free login, PTY shell, disconnect, SFTP no-replace and {len(PAYLOAD)} bytes")


if __name__ == "__main__":
    main()
