"""Disposable one-key Ed25519 agent for the Windows named-pipe test.

Run with a unique local pipe name as its only argument. The key stays in
memory. Stop the fixture after the agent transport and SSH login checks.
"""

import base64
import ctypes
import hashlib
import struct
import sys
from ctypes import wintypes
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat

k = ctypes.WinDLL("kernel32", use_last_error=True)
k.CreateNamedPipeW.restype = wintypes.HANDLE
k.CreateNamedPipeW.argtypes = [wintypes.LPCWSTR] + [wintypes.DWORD] * 6 + [wintypes.LPVOID]
k.ConnectNamedPipe.argtypes = [wintypes.HANDLE, wintypes.LPVOID]
k.DisconnectNamedPipe.argtypes = [wintypes.HANDLE]
k.FlushFileBuffers.argtypes = [wintypes.HANDLE]
for method in (k.ReadFile, k.WriteFile):
    method.argtypes = [wintypes.HANDLE, wintypes.LPVOID, wintypes.DWORD, ctypes.POINTER(wintypes.DWORD), wintypes.LPVOID]
pack = lambda value: struct.pack("!I", value)
unpack = lambda value: struct.unpack("!I", value)[0]
wire = lambda payload: pack(len(payload)) + payload
key = Ed25519PrivateKey.generate()
alg = b"ssh-ed25519"
blob = wire(alg) + wire(key.public_key().public_bytes(Encoding.Raw, PublicFormat.Raw))
fingerprint = "SHA256:" + base64.b64encode(hashlib.sha256(blob).digest()).decode().rstrip("=")
path = sys.argv[1]
pipe = k.CreateNamedPipeW(path, 3, 8, 1, 65536, 65536, 0, None)
if pipe == ctypes.c_void_p(-1).value:
    raise ctypes.WinError(ctypes.get_last_error())

def recv(n):
    payload = bytearray()
    while len(payload) < n:
        buffer = ctypes.create_string_buffer(n - len(payload))
        count = wintypes.DWORD()
        if not k.ReadFile(pipe, buffer, len(buffer), ctypes.byref(count), None) or count.value == 0:
            raise OSError("pipe read ended")
        payload.extend(buffer.raw[:count.value])
    return bytes(payload)

def answer(request):
    if request == b"\x0b":
        return b"\x0c" + pack(1) + wire(blob) + wire(b"disposable test identity")
    if request[:1] == b"\x0d":
        identity_len = unpack(request[1:5])
        if request[5:5 + identity_len] != blob:
            return b"\x05"
        rest = request[5 + identity_len:]
        n = unpack(rest[:4])
        return b"\x0e" + wire(wire(alg) + wire(key.sign(rest[4:4 + n])))
    return b"\x05"

print("READY " + fingerprint, flush=True)
while True:
    if not k.ConnectNamedPipe(pipe, None) and ctypes.get_last_error() != 535:
        raise ctypes.WinError(ctypes.get_last_error())
    try:
        packet = wire(answer(recv(unpack(recv(4)))))
        count = wintypes.DWORD()
        if not k.WriteFile(pipe, ctypes.create_string_buffer(packet), len(packet), ctypes.byref(count), None):
            raise ctypes.WinError(ctypes.get_last_error())
        k.FlushFileBuffers(pipe)
    except OSError as exc:
        print(str(exc), file=sys.stderr, flush=True)
    finally:
        k.DisconnectNamedPipe(pipe)
