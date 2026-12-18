# Validation log

Evidence for claimed behaviour. Every entry names the exact commands and the
observed result, so a claim in `docs/SPEC.md` can be re-checked.

## 2026-12-18 - toolchain and building blocks

Machine: Windows 11 x64. Python 3.14.3 available (`py -3.14`), MSVC linker
available (used by MiniGui's native helper build).

### Toolchain

| Component | Version | Location |
| --- | --- | --- |
| MiniLang self-hosted compiler | 1.3.33 | `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML` |
| MiniLang Python reference compiler | 1.3.33 | `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerPy` |
| MiniGui | 0.4.0 | `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui` |
| SQLite | 3.53.4 | `C:\Windows\System32\winsqlite3.dll` |

Warning: `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerML` is a
stale copy at 1.3.3 without the 1.3.31-1.3.33 crypto additions (no SHA-512, no
ECDSA signing, no RSA, no Ed25519). Always use the `MiniLangCompilerOptimization`
tree, or pin the compiler path in the build script.

### Crypto standard library

```
mlc_win64.exe tests\crypto_cng.ml    crypto_cng.exe    -I <compiler root>
mlc_win64.exe tests\crypto_modern.ml crypto_modern.exe -I <compiler root>
mlc_win64.exe tests\ecdsa_p256.ml    ecdsa_p256.exe    -I <compiler root>
```

All three compiled and every check passed (exit code 0):

| Test | Coverage | Result |
| --- | --- | --- |
| `crypto_cng.ml` | SHA-256/384, HMAC-SHA-256/384, HKDF-SHA-256/384 against RFC 5869/RFC 4231, AES-256-GCM NIST vectors, GCM tamper rejection (ciphertext, tag, AAD, nonce, key), X25519 RFC 7748, `constantTimeEquals`, `secureZero`, `secureRandom`, threads | 34 checks, all OK |
| `crypto_modern.ml` | SHA-512, HMAC-SHA-512, HKDF-SHA-512, ECDSA P-256 keygen/sign/verify, RSA PKCS#1 v1.5 and PSS verify over SHA-256/384/512, Ed25519 RFC 8032 verify and tamper rejection | 62 checks, all OK |
| `ecdsa_p256.ml` | module smoke test | OK |

Consequence for the project: host key verification for `ssh-ed25519`,
`rsa-sha2-256/512` and `ecdsa-sha2-nistp256` is available. Client keys can be
generated and signed only for ECDSA P-256; Ed25519 and RSA signing/key
generation are not in `std.crypto` 1.3.33.

### SQLite binding

`spikes\sqlite_binding\probe.ml` compiles against `winsqlite3.dll` without an
import library and runs green:

```
mlc_win64.exe spikes\sqlite_binding\probe.ml probe.exe -I <compiler root>
probe.exe
```

Output (verbatim, shortened to the result lines):

```
sqlite3 3.53.4
[OK]   sqlite3_open
[OK]   create table
[OK]   seal appends the 16 byte tag
[OK]   prepare insert
[OK]   bind nonce
[OK]   bind sealed
[OK]   insert completes
[OK]   finalize insert
[OK]   prepare select
[OK]   select returns a row
[OK]   finalize select
[OK]   nonce survives the roundtrip
[OK]   ciphertext survives the roundtrip
[OK]   sealed value decrypts
[OK]   plaintext matches
[OK]   tampered ciphertext is rejected
[OK]   wrong AAD is rejected
[OK]   sqlite3_close
sqlite binding: all checks passed
```

Two interop details the project depends on:

- `extern` resolves `winsqlite3.dll` imports without a `.lib`, so no C toolchain
  and no extra DLL are needed.
- SQLite returns buffers as pointers. MiniLang has no "read pointer" builtin, so
  the probe uses `nativeBytesPtr` (bytes -> pointer) and `kernel32!RtlCopyMemory`
  (pointer -> bytes). This is the pattern the storage layer will use.

### MiniGui

Built the stock example with the 1.3.33 Python compiler:

```
examples\hello-gui\build.ps1 -Output <temp>\hello-gui.exe
```

Result: native helper libraries built with MSVC, `tools\minigui.exe` rebuilt with
compiler 1.3.33, application linked (4 035 072 bytes). Build-level compatibility
with 1.3.33 is proven; runtime behaviour of our own windows is not tested yet.

## Not yet verified

| Item | Why it matters | When |
| --- | --- | --- |
| Ed25519 and RSA signing/key generation | blocks Ed25519/RSA client keys | not planned for v1, ECDSA P-256 covers the requirement |
| SSH transport (kex, packet layer, rekey) | core of M2 | spike C |
| Terminal emulator behaviour | core of M3 | M3 |
| MiniGui runtime with our layouts, tabs, PTY input | core of M3 | M3 |
| Encrypted session log append/rotation | M5 | M5 |
