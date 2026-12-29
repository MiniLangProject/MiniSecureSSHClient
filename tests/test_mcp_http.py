"""Exercise the GUI's direct loopback MCP transport with a headless responder."""

import http.client
import json
import socket
import struct
import subprocess
import sys
import time
import urllib.error
import urllib.request


INITIALIZE = b'{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"test","version":"1"}}}'
PING = b'{"jsonrpc":"2.0","id":1,"method":"ping"}'
ADDRESS = ("127.0.0.1", 42872)


def check_listener():
    connection = http.client.HTTPConnection(*ADDRESS, timeout=5)
    try:
        connection.request("GET", "/")
        assert connection.getresponse().status == 404
    finally:
        connection.close()


def interrupted_requests():
    # A port check has no HTTP bytes. Truncated headers and bodies must also
    # discard only that socket, before any approval request can reach the UI.
    for data in (b"", b"POST /mcp HT", b"POST /mcp HTTP/1.1\r\nHost: 127.0.0.1:42872\r\n"
                 b"Content-Type: application/json\r\nContent-Length: 42\r\n\r\n{"):
        with socket.create_connection(ADDRESS, timeout=5) as client:
            if data:
                client.sendall(data)
        check_listener()
    with socket.create_connection(ADDRESS, timeout=5) as client:
        client.sendall(b"bad\r\n\r\n")
        assert client.recv(128).startswith(b"HTTP/1.1 400 ")
    with socket.create_connection(ADDRESS, timeout=5) as client:
        client.sendall(b"GET / HT")
        time.sleep(0.05)
        client.sendall(b"TP/1.1\r\nHost: 127.0.0.1:42872\r\n\r\n")
        assert client.recv(128).startswith(b"HTTP/1.1 404 ")
    # Leave an incomplete frame open while a second request waits.
    with socket.create_connection(ADDRESS, timeout=5) as stalled:
        stalled.sendall(b"POST /mcp HTTP/1.1\r\n")
        check_listener()


def cancel_ping(process, token):
    with socket.create_connection(ADDRESS, timeout=5) as client:
        client.sendall(
            b"POST /mcp HTTP/1.1\r\nHost: 127.0.0.1:42872\r\nContent-Type: application/json\r\n"
            + f"Mcp-Session-Id: {token}\r\nContent-Length: {len(PING)}\r\n\r\n".encode()
            + PING
        )
        assert process.stdout.readline().strip() == "DISPATCHED"
        fmt = "HH" if sys.platform == "win32" else "ii"
        client.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER, struct.pack(fmt, 1, 0))
    check_listener()


def post(headers=None, body=PING):
    request = urllib.request.Request(
        "http://127.0.0.1:42872/mcp",
        data=body,
        headers={"Content-Type": "application/json", **(headers or {})},
        method="POST",
    )
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    try:
        with opener.open(request, timeout=5) as response:
            return response.status, response.headers, response.read()
    except urllib.error.HTTPError as error:
        return error.code, error.headers, error.read()


def main(executable):
    process = subprocess.Popen([executable], stdout=subprocess.PIPE, text=True)
    try:
        assert process.stdout.readline().strip() == "READY"
        competitor = socket.socket()
        competitor.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        try:
            try:
                competitor.bind(("127.0.0.1", 42872))
                raise AssertionError("the listener must refuse a second bind")
            except OSError:
                pass
        finally:
            competitor.close()
        interrupted_requests()
        assert post({"Host": "example.com"})[0] == 400
        assert post({"Origin": "https://example.com"})[0] == 403
        assert post({"Content-Type": "text/plain"})[0] == 415
        get = urllib.request.Request("http://127.0.0.1:42872/mcp", method="GET")
        try:
            urllib.request.build_opener(urllib.request.ProxyHandler({})).open(get, timeout=5)
            raise AssertionError("GET should be rejected")
        except urllib.error.HTTPError as error:
            assert error.code == 405
        status, headers, body = post(body=INITIALIZE)
        assert status == 200
        assert json.loads(body) == {"jsonrpc": "2.0", "id": 1, "result": {}}
        token = headers.get("Mcp-Session-Id")
        assert token and len(token) == 64
        assert post()[0] == 400
        assert post({"Mcp-Session-Id": "invalid"})[0] == 404
        cancel_ping(process, token)
        assert post({"Mcp-Session-Id": token})[0] == 200
        status, headers, _ = post(body=INITIALIZE)
        assert status == 200
        replacement = headers.get("Mcp-Session-Id")
        assert replacement and replacement != token
        assert post({"Mcp-Session-Id": token})[0] == 404
        assert post({"Mcp-Session-Id": replacement})[0] == 200
        assert process.wait(timeout=5) == 0
        assert process.stdout.read().strip() == "SERVED"
        print("[OK] exclusive loopback MCP HTTP, host/origin/media validation, GET 405, session token")
        print("[OK] probes, truncated and stalled requests, reset during reply, session reuse, restart")
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()


if __name__ == "__main__":
    main(sys.argv[1])
