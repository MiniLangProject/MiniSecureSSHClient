"""Exercise the GUI's direct loopback MCP transport with a headless responder."""

import json
import socket
import subprocess
import sys
import urllib.error
import urllib.request


INITIALIZE = b'{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"test","version":"1"}}}'
PING = b'{"jsonrpc":"2.0","id":1,"method":"ping"}'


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
        assert post({"Host": "example.com"})[0] == 400
        assert post({"Origin": "https://example.com"})[0] == 403
        assert post({"Content-Type": "text/plain"})[0] == 415
        get = urllib.request.Request("http://127.0.0.1:42872/mcp", method="GET")
        try:
            urllib.request.urlopen(get, timeout=5)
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
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()


if __name__ == "__main__":
    main(sys.argv[1])
