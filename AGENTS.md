# MiniSecureSSHClient development

MiniSecureSSHClient is a Putty-style SSH client written in MiniLang with MiniGui.
It stores profiles and credentials encrypted in SQLite behind one master password
and exposes an MCP tool layer so an AI can work on the servers without ever
obtaining a credential. `docs/SPEC.md` is authoritative for behaviour and the
security invariants; `docs/ROADMAP.md` tracks decisions and milestones. Read both
before changing an interface.

- Keep the project small and auditable. Prefer a narrow feature set with tests
  over broad SSH/terminal coverage.
- Security defaults are not optional: host-key verification stays mandatory, no
  host-key-checking bypass switch, no legacy crypto downgrades, no secrets on the
  command line or in log output.
- Never store private keys, passphrases or session credentials in the repository
  or in the application's own data files. Use OS facilities (agent, key store) or
  ask the user at runtime.
- Keep documentation in English and distinguish implemented behavior from planned
  behavior.
- Record open decisions and milestones in `docs/ROADMAP.md` before starting a
  larger change.
- Do not commit generated credentials, private keys, test fixtures containing real
  hosts or build outputs.
- `import ... as <alias>` is file-local since 1.3.33: an alias declared in an
  imported file is not visible in the importer. Declare every import you use in
  the file that uses it.

## Toolchain

- Compiler: `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML`
  (1.3.33), binary `build\mlc_win64.exe`. Use this tree.
- Do **not** build against `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerML`
  (1.3.3): it has no SHA-512, no ECDSA signing, no RSA and no Ed25519.
- GUI: `K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui`
  (0.4.0, `.mson` layout plus MiniLang handlers).
- Language and library documentation: `docs\LANGUAGE_REFERENCE.md`,
  `docs\NATIVE_LIBRARIES.md`, `docs\NATIVE_PRIMITIVES.md` in the compiler tree.

## Build and test

`std` is resolved with `-I <compiler root>`. No C toolchain is needed: `extern`
binds `winsqlite3.dll` directly.

```
# the application (packed; --pack is the compiler's built-in LZ4 packer)
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh.exe -I src -I <minigui> -I <compiler> --subsystem windows --pack

# unpacked image for debugging (same sources, no --pack)
<compiler>\build\mlc_win64.exe src\app\main.ml build\msssh-debug.exe -I src -I <minigui> -I <compiler> --subsystem windows

# stdio MCP bridge (console subsystem: it owns stdin/stdout)
<compiler>\build\mlc_win64.exe src\mcp\main.ml build\msssh-mcp.exe -I src -I <compiler>

# MCP protocol and tool-catalogue tests
<compiler>\build\mlc_win64.exe tests\test_mcp.ml build\test_mcp.exe -I src -I <compiler>
build\test_mcp.exe

# crypto baseline (SHA-2, HMAC, HKDF, AES-GCM, X25519, ECDSA, RSA, Ed25519)
<compiler>\build\mlc_win64.exe <compiler>\tests\crypto_modern.ml build\crypto.exe -I <compiler>
build\crypto.exe

# storage and vault proof
<compiler>\build\mlc_win64.exe spikes\sqlite_binding\probe.ml build\sqlite_probe.exe -I <compiler>
build\sqlite_probe.exe
```

Record every claimed result in `docs/VALIDATION.md` with the date and the exact
command. Do not claim a behaviour that has no entry there.
