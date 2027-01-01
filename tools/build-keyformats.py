# Copyright 2027 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Build the key-file primitives on Linux/WSL for any desktop target."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import tarfile
import tempfile
import urllib.request

ROOT = Path(__file__).resolve().parents[1]
ARCHIVES = {
    "openssh": ("https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-10.0p1.tar.gz",
                "021a2e709a0edf4250b1256bd5a9e500411a90dddabea830ed59cef90eb9d85c"),
    "mono": ("https://monocypher.org/download/monocypher-4.0.2.tar.gz",
             "38d07179738c0c90677dba3ceb7a7b8496bcfea758ba1a53e803fed30ae0879c"),
    "mbed": ("https://codeload.github.com/Mbed-TLS/mbedtls/tar.gz/refs/tags/mbedtls-3.6.5",
             "828ed5cde86688ff0c9de511cabd1598544006336759a75aa917cb2c58f1128f"),
}


def unpack(cache, work):
    cache.mkdir(parents=True, exist_ok=True)
    for name, (url, digest) in ARCHIVES.items():
        path = cache / (name + ".tar.gz")
        if not path.exists():
            with urllib.request.urlopen(url, timeout=90) as response:
                data = response.read()
            if hashlib.sha256(data).hexdigest() != digest:
                raise ValueError(f"Unexpected download for {name}")
            path.write_bytes(data)
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f"Unexpected archive at {path}")
        with tarfile.open(path) as source:
            source.extractall(work, filter="data")


def build(args, work):
    unpack(args.cache, work)
    os_compat = work / "openssh-10.0p1/openbsd-compat"
    mono = work / "monocypher-4.0.2"
    mbed = work / "mbedtls-mbedtls-3.6.5"
    output = args.output or ROOT / "build" / (args.target + "-x64") / "native"
    output = output.resolve()
    output.mkdir(exist_ok=True, parents=True)
    # Provide only the portability definitions needed by the two OpenBSD files.
    # Bad inputs and allocation failures always return an error to MiniLang.
    (work / "includes.h").write_text("""
#pragma once
#include <sys/types.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include "mbedtls/platform_util.h"
#define HAVE_BLF_H 1
#define HAVE_STDLIB_H 1
#define u_int8_t uint8_t
#define u_int16_t uint16_t
#define u_int32_t uint32_t
#define explicit_bzero mbedtls_platform_zeroize
#define arc4random_buf mbedtls_platform_zeroize
#define freezero(ptr, n) do { explicit_bzero(ptr, n); free(ptr); } while (0)
""")
    (work / "crypto_api.h").write_text("""
#include "mbedtls/sha512.h"
#define crypto_hash_sha512_BYTES 64
#define crypto_hash_sha512(out, buf, size) mbedtls_sha512((const unsigned char *)(buf), size, out, 0)
""")
    (work / "config.h").write_text("""
#define MBEDTLS_PLATFORM_C
#define MBEDTLS_AES_C
#define MBEDTLS_CIPHER_MODE_CBC
#define MBEDTLS_SHA512_C
#define MBEDTLS_AES_ROM_TABLES
#define MBEDTLS_HAVE_ASM
#define MBEDTLS_AESNI_C
""")
    code = [ROOT / "native/keyformats.c", os_compat / "bcrypt_pbkdf.c", os_compat / "blowfish.c",
            mono / "src/monocypher.c", mono / "src/optional/monocypher-ed25519.c",
            *(mbed / "library" / f for f in ("sha512.c", "aes.c", "aesni.c", "platform_util.c"))]
    flags = ["-O2", "-std=gnu11", '-DMBEDTLS_CONFIG_FILE="config.h"',
             "-I.", "-I" + str(os_compat), "-I" + str(mono / "src"), "-I" + str(mbed / "include"),
             "-ffunction-sections", "-fdata-sections", "-Werror=implicit-function-declaration"]
    if args.target == "windows":
        subprocess.run(["x86_64-w64-mingw32-gcc", *flags, *code, "-shared", "-static-libgcc",
                        "-Wl,--no-insert-timestamp,--gc-sections", "-o", output / "msssh_keys.dll"],
                       cwd=work, check=True)
    else:
        name = "libmsssh_keys.so"
        flags += ["-fPIC", "-fvisibility=hidden"]
        if args.target == "linux":
            subprocess.run(["gcc", *flags, *code, "-shared", "-Wl,--gc-sections,-z,defs,-z,relro,-z,now",
                            "-o", output / name], cwd=work, check=True)
        else:
            sdk = args.minux_root.resolve()
            subprocess.run(["gcc", *flags, "-fno-stack-protector", "-U__linux__",
                            "-I" + str(sdk / "sdk/include"), "-c", *code], cwd=work, check=True)
            subprocess.run(["ld", "-shared", "--gc-sections", "-z", "defs", "--build-id=none",
                            "--hash-style=sysv", "-z", "max-page-size=4096", "-soname", name,
                            "-T", sdk / "user/shared_library.ld", "-o", output / name,
                            *sorted(work.glob("*.o")), "-L" + str(sdk / "obj/user"), "-l:libc.so.1"],
                           cwd=work, check=True)
    notices = ["OpenSSH portable 10.0p1 (OpenBSD compatibility files)"]
    for filename in ("blf.h", "bcrypt_pbkdf.c", "blowfish.c"):
        notices.append(filename + "\n" + (os_compat / filename).read_text().split("#include")[0])
    notices.extend([mono.name, (mono / "LICENCE.md").read_text()])
    notices.extend([mbed.name, (mbed / "LICENSE").read_text()])
    (output / "KeyFormats-NOTICES.txt").write_text("\n".join(notices), encoding="utf-8")
    print(output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=("linux", "windows", "minux"))
    parser.add_argument("--minux-root", type=Path, default=ROOT.parent / "MinUX")
    parser.add_argument("--cache", type=Path, default=ROOT / "build/key-formats-cache")
    parser.add_argument("--output", type=Path)
    with tempfile.TemporaryDirectory() as tmp:
        build(parser.parse_args(), Path(tmp))
