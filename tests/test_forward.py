# Copyright 2027 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Exercise the local listener with a disposable in-process SSH echo peer."""
import base64
import concurrent.futures
import contextlib
import hashlib
import os
from pathlib import Path
import socket
import subprocess
import sys
import tempfile
import threading
import time

import paramiko


class EchoServer(paramiko.ServerInterface):
    def __init__(self, path):
        self.public = path / "identity.pub"
        self.requests = 0

    def get_allowed_auths(self, username):
        return "publickey"

    def check_auth_publickey(self, username, key):
        blob = base64.b64decode(self.public.read_text().split()[1])
        if username == "fixture" and key.get_name() == "ssh-ed25519" and key.asbytes() == blob:
            return paramiko.AUTH_SUCCESSFUL
        return paramiko.AUTH_FAILED

    def check_channel_direct_tcpip_request(self, chanid, origin, destination):
        if origin[0] != "127.0.0.1" or destination != ("localhost", 4321):
            return paramiko.OPEN_FAILED_ADMINISTRATIVELY_PROHIBITED
        self.requests += 1
        if self.requests == 1:
            return paramiko.OPEN_FAILED_CONNECT_FAILED
        return paramiko.OPEN_SUCCEEDED


def echo(channel):
    with channel:
        channel.settimeout(12)
        while chunk := channel.recv(8192):
            channel.sendall(chunk)
        if channel.closed or not channel.get_transport().is_active():
            return  # The stop test interrupts a still-open local client.
        channel.sendall(b"end")
        channel.shutdown_write()


def listen(server):
    while server.is_active():
        channel = server.accept(0.25)
        if channel is not None:
            threading.Thread(target=echo, args=(channel,), daemon=True).start()


def check_stream(address, size):
    with socket.create_connection(address, timeout=15) as client:
        payload = os.urandom(size)
        client.sendall(payload)
        client.shutdown(socket.SHUT_WR)
        response = bytearray()
        while data := client.recv(65536):
            response.extend(data)
        assert response == payload + b"end", (len(response), size)


def exercise(exe, path):
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        listener.listen()
        listener.settimeout(10)
        host = paramiko.ECDSAKey.generate()
        fingerprint = "SHA256:" + base64.b64encode(hashlib.sha256(host.asbytes()).digest()).decode().rstrip("=")
        proc = subprocess.Popen([exe, str(listener.getsockname()[1]), str(path), fingerprint])
        try:
            sock, _ = listener.accept()
            with contextlib.closing(paramiko.Transport(sock, default_window_size=65536)) as server:
                peer = EchoServer(path)
                server.add_server_key(host)
                server.start_server(server=peer)
                threading.Thread(target=listen, args=(server,), daemon=True).start()
                deadline = time.monotonic() + 10
                ready = path / "ready"
                while not ready.exists() or not ready.stat().st_size:
                    assert proc.poll() is None and time.monotonic() < deadline, "listener failed to start"
                    time.sleep(0.02)
                address = ("127.0.0.1", int(ready.read_text()))
                with socket.create_connection(address, timeout=5) as refused:
                    assert refused.recv(1) == b""
                with concurrent.futures.ThreadPoolExecutor(4) as pool:
                    list(pool.map(lambda size: check_stream(address, size), [0, 512, 220000, 1000000]))
                check_stream(address, 43)
                with socket.create_connection(address, timeout=5) as idle:
                    idle.sendall(b"hello")
                    assert idle.recv(5) == b"hello"
                    (path / "stop").touch()
                    assert proc.wait(timeout=5) == 0
                    assert idle.recv(1) == b""
                assert peer.requests == 7
                with socket.socket() as check:
                    check.settimeout(2)
                    assert check.connect_ex(address) != 0
        finally:
            if proc.poll() is None:
                proc.kill()
                proc.wait()


class GuestEcho(paramiko.ServerInterface):
    """Single echo channel, no shell or connection to a real destination."""

    def get_allowed_auths(self, username):
        return "publickey"

    def check_auth_publickey(self, username, key):
        if username == "fixture" and key.get_name() == "ssh-ed25519":
            return paramiko.AUTH_SUCCESSFUL
        return paramiko.AUTH_FAILED

    def check_channel_direct_tcpip_request(self, chanid, origin, destination):
        if origin[0] == "127.0.0.1" and destination == ("localhost", 4321):
            return paramiko.OPEN_SUCCEEDED
        return paramiko.OPEN_FAILED_ADMINISTRATIVELY_PROHIBITED


def exercise_guest(exe, path, runner, root, image):
    fixtures = path / "fixtures"
    fixtures.mkdir()
    host = paramiko.ECDSAKey.generate()
    (fixtures / "pin").write_text(host.fingerprint)
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        listener.listen()
        listener.settimeout(45)
        (fixtures / "port").write_text(str(listener.getsockname()[1]))

        def serve():
            sock, _ = listener.accept()
            with contextlib.closing(paramiko.Transport(sock)) as server:
                server.add_server_key(host)
                server.start_server(server=GuestEcho())
                channel = server.accept(10)
                if channel is None:
                    assert not server.is_active()
                    return
                echo(channel)

        with concurrent.futures.ThreadPoolExecutor(1) as pool:
            result = pool.submit(serve)
            proc = subprocess.run([sys.executable, runner, "--minux-root", root, "--image", image,
                                   "--work", path / "guest", "--fixtures", fixtures,
                                   "--expected-exit", "0", exe])
            log = path / "guest" / (Path(exe).name + ".log")
            if log.exists():
                print(log.read_text(errors="replace")[-1100:], flush=True)
            proc.check_returncode()
            result.result()


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as folder:
        if len(sys.argv) > 2 and sys.argv[2] == "--minux":
            exercise_guest(sys.argv[1], Path(folder), *sys.argv[3:])
            print("PASS MinUX guest authentication and local listener policy")
        else:
            exercise(sys.argv[1], Path(folder))
            print("PASS refusal, concurrent streams, EOF, window credit, reuse and listener cleanup")
