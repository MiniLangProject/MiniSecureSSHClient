# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Interactive loopback fixture for testing the MinUX desktop through QEMU user networking."""
import socket
import threading

import paramiko

from minux_guest import MemoryFiles, PAYLOAD, Peer, serve_shell


class DesktopFiles(MemoryFiles):
    def list_folder(self, path):
        if self.canonicalize(path) != "/":
            return paramiko.SFTP_NO_SUCH_FILE
        entries = []
        for name in sorted(self.files):
            attrs = self.stat(name)
            if isinstance(attrs, paramiko.SFTPAttributes):
                attrs.filename = name.lstrip("/")
                entries.append(attrs)
        return entries


class DesktopPeer(Peer):
    def get_allowed_auths(self, username):
        return "password"

    def check_auth_publickey(self, username, key):
        return paramiko.AUTH_FAILED

    def check_auth_password(self, username, password):
        if username != "tester":
            return paramiko.AUTH_FAILED
        return super().check_auth_password(username, password)

    def check_channel_exec_request(self, channel, command):
        return False


def serve(conn, key, files):
    peer = DesktopPeer()
    transport = paramiko.Transport(conn)
    try:
        transport.add_server_key(key)
        transport.set_subsystem_handler("sftp", paramiko.SFTPServer, DesktopFiles, files)
        transport.start_server(server=peer)
        channel = transport.accept(120)
        if channel is not None:
            if peer.shell_event.wait(1):
                print("Interactive shell")
                serve_shell(channel)
            else:
                transport.join(180)
    except (EOFError, OSError, paramiko.SSHException) as exc:
        print(type(exc).__name__)
    finally:
        transport.close()
        returned = files.get("/returned.bin")
        print("Password requests", peer.logins)
        if returned is not None:
            print("SFTP round trip", len(returned), "bytes, identical", returned == PAYLOAD)


def main():
    key = paramiko.ECDSAKey.generate()
    files = {"/sample.bin": PAYLOAD}
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        listener.listen()
        print("QEMU host 10.0.2.2, port", listener.getsockname()[1], "user tester")
        print(key.fingerprint, flush=True)
        while True:
            conn, _ = listener.accept()
            threading.Thread(target=serve, args=(conn, key, files), daemon=True).start()


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
