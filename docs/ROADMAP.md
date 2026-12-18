# MiniSecureSSHClient roadmap

The project starts as a scaffold. The decisions below are open and are settled in
the project chat before implementation begins.

## Open decisions

| Topic | State | Notes |
| --- | --- | --- |
| Technology stack | open | Python (paramiko), .NET (SSH.NET), Rust or another audited library |
| User interface | open | CLI, desktop window or browser-based client |
| Target platforms | open | Windows first, cross-platform later, or cross-platform from the start |
| Authentication | open | Key-based first; password and agent support considered separately |
| Host-key storage | open | `known_hosts`-compatible file, OS key store or application-owned store |
| Scope of terminal features | open | Plain command execution, interactive shell or full terminal emulation |

## Guiding constraints

- Host-key verification is mandatory. There is no "ignore host key" option.
- No private key, passphrase or password is stored in the repository or in the
  application's own configuration.
- Every network-facing feature ships with tests that cover failure paths
  (unknown host key, changed key, auth failure, timeout).

## Planned first milestone

1. Decide stack, UI and authentication model; record the result here.
2. Implement connecting to a host with host-key verification against a
   `known_hosts`-style store, with a clear message on an unknown or changed key.
3. Implement one authenticated command execution path end to end, including
   correct handling of stderr, exit codes and timeouts.
4. Add validation instructions to `AGENTS.md` once the stack is fixed.
