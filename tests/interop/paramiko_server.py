#!/usr/bin/env python3
"""Local SSH server for MiniSecureSSHClient interop tests.

Not production code: it accepts a fixed password and (optionally) any public
key, so the MiniLang client can be exercised against a real SSH-2 peer without
installing an OpenSSH server.

Usage: python paramiko_server.py --port 2222 --host-key <file>
Prints "READY <port>" once listening.
"""
import argparse
import os
import socket
import sys
import threading
import time

import paramiko
from paramiko.common import cMSG_CHANNEL_WINDOW_ADJUST
from paramiko.message import Message


class Server(paramiko.ServerInterface):
    GRANT = 2 * 1024 * 1024

    def __init__(self, password, authorized_fingerprint):
        self.password = password
        self.authorized_fingerprint = authorized_fingerprint
        self.event = threading.Event()
        self.shell_event = threading.Event()

    def _grant_window(self, channel):
        """Grants send credit the way OpenSSH does.

        OpenSSH confirms a session channel with an initial window of 0 and
        sends the real credit with the pty request. A client that drops that
        adjust can never write anything - which is exactly the bug this peer
        has to reproduce.
        """
        amount = self.GRANT
        message = Message()
        message.add_byte(cMSG_CHANNEL_WINDOW_ADJUST)
        message.add_int(channel.remote_chanid)
        message.add_int(amount)
        channel.transport._send_user_message(message)
        channel.in_window_size += amount
        channel.in_window_threshold = channel.in_window_size // 10

    def check_auth_password(self, username, password):
        if username in ("tester", "root") and password == self.password:
            return paramiko.AUTH_SUCCESSFUL
        return paramiko.AUTH_FAILED

    def check_auth_publickey(self, username, key):
        if username not in ("tester", "root"):
            return paramiko.AUTH_FAILED
        if self.authorized_fingerprint:
            return (
                paramiko.AUTH_SUCCESSFUL
                if key.get_fingerprint().hex() == self.authorized_fingerprint
                else paramiko.AUTH_FAILED
            )
        return paramiko.AUTH_SUCCESSFUL

    def get_allowed_auths(self, username):
        return "password,publickey"

    def check_channel_request(self, kind, chanid):
        if kind == "session":
            return paramiko.OPEN_SUCCEEDED
        return paramiko.OPEN_FAILED_ADMINISTRATIVELY_PROHIBITED

    def check_channel_pty_request(self, channel, term, width, height, pixelwidth, pixelheight, modes):
        # OpenSSH grants the channel window between the pty and shell answers.
        self._grant_window(channel)
        return True

    def check_channel_shell_request(self, channel):
        self.shell_event.set()
        return True

    def check_channel_exec_request(self, channel, command):
        def run():
            text = command.decode("utf-8", "replace")
            channel.send(("exec:%s\n" % text).encode())
            channel.send_stderr(("stderr:%s\n" % text).encode())
            channel.send_exit_status(0)
            channel.close()

        threading.Thread(target=run, daemon=True).start()
        return True


def serve_shell(channel, rekey=False):
    if rekey:
        channel.transport.renegotiate_keys()
    channel.send(b"welcome\r\n$ ")
    buffer = b""
    while True:
        data = channel.recv(4096)
        if not data:
            break
        buffer += data
        # A real terminal sends CR for Enter; be liberal and accept CR, LF and
        # CRLF so the peer behaves like a line-oriented shell.
        while True:
            index = -1
            for terminator in (b"\r\n", b"\r", b"\n"):
                found = buffer.find(terminator)
                if found != -1 and (index == -1 or found < index):
                    index = found
                    length = len(terminator)
            if index == -1:
                break
            line = buffer[:index]
            buffer = buffer[index + length:]
            command = line.decode("utf-8", "replace").strip()
            if command in ("exit", "quit"):
                channel.send(b"bye\r\n")
                channel.send_exit_status(0)
                channel.close()
                return
            channel.sendall(("echo:%s\r\n$ " % command).encode())


def serve_client(conn, host_key, password, authorized_fingerprint, window_size, rekey):
    # window_size=0 mimics OpenSSH: the channel is confirmed with no credit and
    # the real window arrives with the pty request.
    transport = paramiko.Transport(conn, default_window_size=window_size)
    transport.add_server_key(host_key)
    server = Server(password, authorized_fingerprint)
    try:
        transport.start_server(server=server)
        channel = transport.accept(20)
        if channel is None:
            return
        # The accept() call returns before the shell/exec request arrives, so the
        # decision has to wait for the request itself.
        if server.shell_event.wait(10):
            serve_shell(channel, rekey)
            # Let the final channel packets and peer acknowledgments leave the
            # transport before closing the underlying TCP connection.
            time.sleep(0.2)
        else:
            # exec mode: the request handler writes the output in its own thread
            while channel.active:
                if not channel.recv(4096):
                    break
            # Give the exec thread's final packets time to leave the transport.
            time.sleep(0.3)
    except Exception as exc:  # noqa: BLE001 - test server
        print("client error: %s" % exc, file=sys.stderr)
    finally:
        try:
            transport.close()
        except Exception:
            pass


def main():
    if os.environ.get("MSSH_INTEROP_DEBUG") == "1":
        paramiko.util.log_to_file("paramiko_debug.log", level="DEBUG")
    parser = argparse.ArgumentParser()
    parser.add_argument("--port", type=int, default=2222)
    parser.add_argument("--password", default="testpass")
    parser.add_argument("--host-key", default="")
    parser.add_argument("--host-key-type", default="ecdsa", choices=("ecdsa", "rsa", "ed25519"))
    parser.add_argument("--authorized-fingerprint", default="")
    parser.add_argument("--rekey-on-shell", action="store_true", help="complete a server-initiated rekey before the shell prompt")
    parser.add_argument(
        "--window-size",
        type=int,
        default=0,
        help="initial channel window; 0 (default) mimics OpenSSH and grants "
        "credit with the pty request",
    )
    args = parser.parse_args()

    if args.host_key:
        if args.host_key_type == "rsa":
            host_key = paramiko.RSAKey(filename=args.host_key)
        elif args.host_key_type == "ed25519":
            host_key = paramiko.Ed25519Key(filename=args.host_key)
        else:
            host_key = paramiko.ECDSAKey(filename=args.host_key)
    elif args.host_key_type == "rsa":
        host_key = paramiko.RSAKey.generate(2048)
    elif args.host_key_type == "ed25519":
        import subprocess
        import tempfile

        folder = tempfile.mkdtemp(prefix="mss-hostkey-")
        path = os.path.join(folder, "ed25519")
        subprocess.run(["ssh-keygen", "-q", "-t", "ed25519", "-N", "", "-f", path], check=True)
        host_key = paramiko.Ed25519Key(filename=path)
    else:
        host_key = paramiko.ECDSAKey.generate()

    listener = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    listener.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    listener.bind(("127.0.0.1", args.port))
    listener.listen(8)
    print("READY %d" % args.port, flush=True)
    print("FINGERPRINT %s" % host_key.get_fingerprint().hex(), flush=True)

    while True:
        conn, _ = listener.accept()
        threading.Thread(
            target=serve_client,
            args=(conn, host_key, args.password, args.authorized_fingerprint, args.window_size, args.rekey_on_shell),
            daemon=True,
        ).start()


def _install_debug_hooks():
    """Opt-in wire/key tracing: only active with MSSH_INTEROP_DEBUG=1."""
    if os.environ.get("MSSH_INTEROP_DEBUG") != "1":
        return
    original = paramiko.Transport._compute_key

    def debug_compute_key(self, key_id, nbytes):
        value = original(self, key_id, nbytes)
        print("KEY %s %d %s" % (key_id, nbytes, value.hex()), flush=True)
        return value

    paramiko.Transport._compute_key = debug_compute_key

    original_write = paramiko.packet.Packetizer.write_all

    def debug_write(self, data):
        print("WIRE OUT %d %s" % (len(data), data.hex()), flush=True)
        return original_write(self, data)

    paramiko.packet.Packetizer.write_all = debug_write


if __name__ == "__main__":
    _install_debug_hooks()
    main()
