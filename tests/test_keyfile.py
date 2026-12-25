"""Generate SSH key file fixtures, run the MiniLang importer test and verify the
exported files with an independent implementation.

Usage: python tests\\test_keyfile.py [<fixture dir>]

The fixture keys are generated on the fly and never stored in the repository.
"""

import base64
import datetime
import hashlib
import hmac
import os
import struct
import subprocess
import sys

import paramiko

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.serialization import pkcs12
from cryptography.hazmat.primitives.asymmetric import ec, ed25519, rsa
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
from cryptography.x509.oid import NameOID

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PASS = "fixture-passphrase-42"


def ssh_string(data):
    return struct.pack(">I", len(data)) + data


def be(value):
    if value == 0:
        return b""
    return value.to_bytes((value.bit_length() + 7) // 8, "big")


def ssh_mpint(value):
    """Encodes an ssh mpint: two's complement, so a set top bit needs a 0x00."""
    raw = be(value)
    if raw and raw[0] & 0x80:
        raw = b"\x00" + raw
    return ssh_string(raw)


def rsa_public_blob(key):
    pub = key.public_key().public_numbers()
    return ssh_string(b"ssh-rsa") + ssh_mpint(pub.e) + ssh_mpint(pub.n)


def ec_public_blob(key):
    pub = key.public_key().public_numbers()
    point = b"\x04" + pub.x.to_bytes(32, "big") + pub.y.to_bytes(32, "big")
    return ssh_string(b"ecdsa-sha2-nistp256") + ssh_string(b"nistp256") + ssh_string(point)


def write_file(path, data):
    mode = "wb" if isinstance(data, bytes) else "w"
    with open(path, mode) as handle:
        handle.write(data)


def write_pub(path, key, kind):
    """Writes the OpenSSH public key line in the canonical OpenSSH encoding.

    cryptography's PublicFormat.OpenSSH omits the leading zero byte of an mpint
    whose top bit is set, while OpenSSH itself (and paramiko) include it, so the
    blob is built here instead.
    """
    if kind == "rsa":
        blob = rsa_public_blob(key)
        algorithm = "ssh-rsa"
    else:
        blob = ec_public_blob(key)
        algorithm = "ecdsa-sha2-nistp256"
    line = algorithm + " " + base64.b64encode(blob).decode() + "\n"
    write_file(path, line)


def ppk_encrypt(plain, passphrase):
    pad = (-len(plain)) % 16
    padded = plain + b"\x00" * pad
    seed = passphrase.encode()
    material = hashlib.sha1(struct.pack(">I", 0) + seed).digest()
    material += hashlib.sha1(struct.pack(">I", 1) + seed).digest()
    encryptor = Cipher(algorithms.AES(material[:32]), modes.CBC(b"\x00" * 16)).encryptor()
    return encryptor.update(padded) + encryptor.finalize()


def write_ppk(path, algorithm, comment, public_blob, private_plain, passphrase=None):
    encryption = "none"
    stored = private_plain
    if passphrase:
        encryption = "aes256-cbc"
        stored = ppk_encrypt(private_plain, passphrase)
    mac_key = hashlib.sha1(
        b"putty-private-key-file-mac-key" + (passphrase.encode() if passphrase else b"")
    ).digest()
    mac_data = (
        ssh_string(algorithm.encode())
        + ssh_string(encryption.encode())
        + ssh_string(comment.encode())
        + ssh_string(public_blob)
        + ssh_string(stored)
    )
    mac = hmac.new(mac_key, mac_data, hashlib.sha1).hexdigest()
    public_b64 = base64.b64encode(public_blob).decode()
    stored_b64 = base64.b64encode(stored).decode()
    lines = [
        "PuTTY-User-Key-File-2: " + algorithm,
        "Encryption: " + encryption,
        "Comment: " + comment,
        "Public-Lines: " + str((len(public_b64) + 63) // 64),
    ]
    lines += [public_b64[i:i + 64] for i in range(0, len(public_b64), 64)]
    lines.append("Private-Lines: " + str((len(stored_b64) + 63) // 64))
    lines += [stored_b64[i:i + 64] for i in range(0, len(stored_b64), 64)]
    lines.append("Private-MAC: " + mac)
    write_file(path, "\n".join(lines) + "\n")


def rsa_private_plain(key):
    numbers = key.private_numbers()
    return (
        ssh_mpint(numbers.d)
        + ssh_mpint(numbers.p)
        + ssh_mpint(numbers.q)
        + ssh_mpint(numbers.iqmp)
    )


def ec_private_plain(key):
    return ssh_mpint(key.private_numbers().private_value)


def make_certificate(key, name):
    subject = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, name)])
    now = datetime.datetime.now(datetime.timezone.utc)
    return (
        x509.CertificateBuilder()
        .subject_name(subject)
        .issuer_name(subject)
        .public_key(key.public_key())
        .serial_number(x509.random_serial_number())
        .not_valid_before(now - datetime.timedelta(days=1))
        .not_valid_after(now + datetime.timedelta(days=365))
        .sign(key, hashes.SHA256())
    )


def generate(directory):
    os.makedirs(directory, exist_ok=True)
    out = os.path.join(directory, "out")
    os.makedirs(out, exist_ok=True)

    rsa_key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
    ec_key = ec.generate_private_key(ec.SECP256R1())
    ed_key = ed25519.Ed25519PrivateKey.generate()

    def rsa_private(fmt, encryption):
        return rsa_key.private_bytes(
            serialization.Encoding.PEM, fmt, encryption
        )

    write_file(os.path.join(directory, "rsa_openssh.key"),
               rsa_key.private_bytes(serialization.Encoding.PEM,
                                     serialization.PrivateFormat.OpenSSH,
                                     serialization.NoEncryption()))

    write_file(os.path.join(directory, "rsa_openssh_enc.key"),
               rsa_key.private_bytes(serialization.Encoding.PEM,
                                     serialization.PrivateFormat.OpenSSH,
                                     serialization.BestAvailableEncryption(PASS.encode())))

    write_file(os.path.join(directory, "rsa_pkcs1.pem"),
               rsa_key.private_bytes(serialization.Encoding.PEM,
                                     serialization.PrivateFormat.TraditionalOpenSSL,
                                     serialization.NoEncryption()))

    write_file(os.path.join(directory, "rsa_pkcs8.pem"),
               rsa_key.private_bytes(serialization.Encoding.PEM,
                                     serialization.PrivateFormat.PKCS8,
                                     serialization.NoEncryption()))

    write_file(os.path.join(directory, "rsa_pkcs8_enc.pem"),
               rsa_key.private_bytes(serialization.Encoding.PEM,
                                     serialization.PrivateFormat.PKCS8,
                                     serialization.BestAvailableEncryption(PASS.encode())))

    write_file(os.path.join(directory, "rsa_legacy_enc.pem"),
               rsa_key.private_bytes(serialization.Encoding.PEM,
                                     serialization.PrivateFormat.TraditionalOpenSSL,
                                     serialization.BestAvailableEncryption(PASS.encode())))

    write_file(os.path.join(directory, "rsa_der.pk8"),
               rsa_key.private_bytes(serialization.Encoding.DER,
                                     serialization.PrivateFormat.PKCS8,
                                     serialization.NoEncryption()))

    write_ppk(os.path.join(directory, "rsa_ppk2.ppk"), "ssh-rsa", "rsa ppk plain",
              rsa_public_blob(rsa_key), rsa_private_plain(rsa_key))

    write_ppk(os.path.join(directory, "rsa_ppk2_enc.ppk"), "ssh-rsa", "rsa ppk encrypted",
              rsa_public_blob(rsa_key), rsa_private_plain(rsa_key), PASS)

    write_file(os.path.join(directory, "rsa_ppk3.ppk"),
               "PuTTY-User-Key-File-3: ssh-rsa\n"
               "Encryption: aes256-cbc\n"
               "Comment: argon2\n"
               "Key-Derivation: Argon2id\n"
               "Argon2-Memory: 8192\n"
               "Argon2-Passes: 13\n"
               "Argon2-Parallelism: 1\n"
               "Argon2-Salt: 00112233445566778899aabbccddeeff\n"
               "Public-Lines: 1\nAAAA\nPrivate-Lines: 1\nAAAA\nPrivate-MAC: 00\n")

    certificate = make_certificate(rsa_key, "MiniSecureSSHClient fixture")
    write_file(os.path.join(directory, "rsa.pfx"),
               pkcs12.serialize_key_and_certificates(
                   b"fixture", rsa_key, certificate, None,
                   serialization.BestAvailableEncryption(PASS.encode())))
    write_file(os.path.join(directory, "rsa_nopass.pfx"),
               pkcs12.serialize_key_and_certificates(
                   b"fixture", rsa_key, certificate, None, serialization.NoEncryption()))

    write_file(os.path.join(directory, "ec_openssh.key"),
               ec_key.private_bytes(serialization.Encoding.PEM,
                                    serialization.PrivateFormat.OpenSSH,
                                    serialization.NoEncryption()))

    write_file(os.path.join(directory, "ec_sec1.pem"),
               ec_key.private_bytes(serialization.Encoding.PEM,
                                    serialization.PrivateFormat.TraditionalOpenSSL,
                                    serialization.NoEncryption()))

    write_file(os.path.join(directory, "ec_pkcs8.pem"),
               ec_key.private_bytes(serialization.Encoding.PEM,
                                    serialization.PrivateFormat.PKCS8,
                                    serialization.NoEncryption()))

    write_ppk(os.path.join(directory, "ec_ppk2.ppk"), "ecdsa-sha2-nistp256", "ec ppk plain",
              ec_public_blob(ec_key), ec_private_plain(ec_key))

    write_file(os.path.join(directory, "ed25519_openssh.key"),
               ed_key.private_bytes(serialization.Encoding.PEM,
                                    serialization.PrivateFormat.OpenSSH,
                                    serialization.NoEncryption()))

    write_file(os.path.join(directory, "garbage.bin"), b"this is not a key file\n")

    for name in ("rsa_openssh.key", "rsa_pkcs1.pem", "rsa_pkcs8.pem", "rsa_pkcs8_enc.pem",
                 "rsa_der.pk8", "rsa_ppk2.ppk", "rsa_ppk2_enc.ppk", "rsa.pfx", "rsa_nopass.pfx"):
        write_pub(os.path.join(directory, name + ".pub"), rsa_key, "rsa")
    for name in ("ec_openssh.key", "ec_sec1.pem", "ec_pkcs8.pem", "ec_ppk2.ppk"):
        write_pub(os.path.join(directory, name + ".pub"), ec_key, "ec")

    return {"rsa": rsa_key, "ec": ec_key}


def parse_ppk(path, passphrase=None):
    with open(path, "r") as handle:
        lines = [line.strip() for line in handle.read().splitlines()]
    algorithm = ""
    encryption = ""
    comment = ""
    public_lines = 0
    private_lines = 0
    for index, line in enumerate(lines):
        if line.startswith("PuTTY-User-Key-File-2: "):
            algorithm = line[len("PuTTY-User-Key-File-2: "):]
        elif line.startswith("Encryption: "):
            encryption = line[len("Encryption: "):]
        elif line.startswith("Comment: "):
            comment = line[len("Comment: "):]
        elif line.startswith("Public-Lines: "):
            public_lines = int(line[len("Public-Lines: "):])
            public_start = index + 1
        elif line.startswith("Private-Lines: "):
            private_lines = int(line[len("Private-Lines: "):])
            private_start = index + 1
        elif line.startswith("Private-MAC: "):
            mac_hex = line[len("Private-MAC: "):]
    public_blob = base64.b64decode("".join(lines[public_start:public_start + public_lines]))
    stored = base64.b64decode("".join(lines[private_start:private_start + private_lines]))
    # The MAC covers the private blob as stored, i.e. still encrypted.
    mac_key = hashlib.sha1(
        b"putty-private-key-file-mac-key" + (passphrase.encode() if passphrase else b"")
    ).digest()
    mac_data = (
        ssh_string(algorithm.encode())
        + ssh_string(encryption.encode())
        + ssh_string(comment.encode())
        + ssh_string(public_blob)
        + ssh_string(stored)
    )
    expected = hmac.new(mac_key, mac_data, hashlib.sha1).hexdigest()
    if expected != mac_hex:
        raise AssertionError("PPK MAC mismatch in " + path)
    private = stored
    if encryption == "aes256-cbc":
        seed = passphrase.encode()
        material = hashlib.sha1(struct.pack(">I", 0) + seed).digest()
        material += hashlib.sha1(struct.pack(">I", 1) + seed).digest()
        decryptor = Cipher(algorithms.AES(material[:32]), modes.CBC(b"\x00" * 16)).decryptor()
        private = decryptor.update(stored) + decryptor.finalize()
    return public_blob, private


def read_mpint(data, offset):
    length = struct.unpack(">I", data[offset:offset + 4])[0]
    body = data[offset + 4:offset + 4 + length]
    return int.from_bytes(body, "big"), offset + 4 + length


def check(name, condition, failures):
    if condition:
        print("PASS " + name)
        return 0
    print("FAIL " + name)
    return 1


def verify_exports(directory, keys):
    out = os.path.join(directory, "out")
    rsa_numbers = keys["rsa"].private_numbers()
    ec_numbers = keys["ec"].private_numbers()
    failures = 0

    pem = serialization.load_pem_private_key(
        open(os.path.join(out, "out_rsa_pkcs8.pem"), "rb").read(), None)
    numbers = pem.private_numbers()
    failures += check("export pkcs8 plain parses", numbers.d == rsa_numbers.d, failures)

    pem = serialization.load_pem_private_key(
        open(os.path.join(out, "out_rsa_pkcs8_enc.pem"), "rb").read(), PASS.encode())
    numbers = pem.private_numbers()
    failures += check("export pkcs8 encrypted parses", numbers.d == rsa_numbers.d, failures)

    pem = serialization.load_pem_private_key(
        open(os.path.join(out, "out_rsa_pkcs1.pem"), "rb").read(), None)
    numbers = pem.private_numbers()
    failures += check("export pkcs1 parses", numbers.d == rsa_numbers.d, failures)

    with open(os.path.join(out, "out_rsa_openssh.key"), "rb") as handle:
        pem = serialization.load_ssh_private_key(handle.read(), None)
    numbers = pem.private_numbers()
    failures += check("export openssh parses", numbers.d == rsa_numbers.d, failures)

    public_blob, private = parse_ppk(os.path.join(out, "out_rsa_ppk2.ppk"))
    failures += check("export ppk plain mac and blob", public_blob == rsa_public_blob(keys["rsa"]), failures)
    d, offset = read_mpint(private, 0)
    failures += check("export ppk plain private exponent", d == rsa_numbers.d, failures)

    public_blob, private = parse_ppk(os.path.join(out, "out_rsa_ppk2_enc.ppk"), PASS)
    failures += check("export ppk encrypted mac and blob", public_blob == rsa_public_blob(keys["rsa"]), failures)
    d, offset = read_mpint(private, 0)
    failures += check("export ppk encrypted private exponent", d == rsa_numbers.d, failures)

    with open(os.path.join(out, "out_ec_openssh.key"), "rb") as handle:
        pem = serialization.load_ssh_private_key(handle.read(), None)
    failures += check("export ec openssh parses",
                      pem.private_numbers().private_value == ec_numbers.private_value, failures)

    pem = serialization.load_pem_private_key(
        open(os.path.join(out, "out_ec_pkcs8.pem"), "rb").read(), None)
    failures += check("export ec pkcs8 parses",
                      pem.private_numbers().private_value == ec_numbers.private_value, failures)

    pem = serialization.load_pem_private_key(
        open(os.path.join(out, "out_ec_pkcs8_enc.pem"), "rb").read(), PASS.encode())
    failures += check("export ec pkcs8 encrypted parses",
                      pem.private_numbers().private_value == ec_numbers.private_value, failures)

    public_blob, private = parse_ppk(os.path.join(out, "out_ec_ppk2.ppk"))
    failures += check("export ec ppk mac and blob", public_blob == ec_public_blob(keys["ec"]), failures)

    failures += check("export public line matches",
                      open(os.path.join(out, "out_rsa.pub")).read().strip()
                      == "ssh-rsa " + base64.b64encode(rsa_public_blob(keys["rsa"])).decode()
                      + " exported rsa", failures)

    # paramiko is an independent OpenSSH implementation; it must recover the
    # same public key from the exported private key files.
    with open(os.path.join(out, "out_rsa_openssh.key")) as handle:
        paramiko_key = paramiko.RSAKey.from_private_key(handle)
    failures += check("export openssh loads in paramiko",
                      paramiko_key.get_base64()
                      == base64.b64encode(rsa_public_blob(keys["rsa"])).decode(), failures)

    with open(os.path.join(out, "out_ec_openssh.key")) as handle:
        paramiko_ec = paramiko.ECDSAKey.from_private_key(handle)
    failures += check("export ec openssh loads in paramiko",
                      paramiko_ec.get_base64()
                      == base64.b64encode(ec_public_blob(keys["ec"])).decode(), failures)
    return failures


def main():
    directory = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, "build", "keyfile-fixtures")
    directory = os.path.abspath(directory)
    keys = generate(directory)

    exe = os.path.join(ROOT, "build", "test_keyfile.exe")
    if not os.path.exists(exe):
        print("missing " + exe + "; build it first")
        return 2

    result = subprocess.run([exe, directory], cwd=ROOT, capture_output=True, text=True)
    sys.stdout.write(result.stdout)
    sys.stdout.write(result.stderr)
    if result.returncode != 0:
        print("test_keyfile.exe failed with " + str(result.returncode))
        return 1

    failures = verify_exports(directory, keys)
    if failures:
        print("FAILURES " + str(failures))
        return 1
    print("ALL PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
