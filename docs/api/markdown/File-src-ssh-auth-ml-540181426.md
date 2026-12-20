# `src/ssh/auth.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.auth`](Package-ssh-auth-587511495.md)

Reachable from entry: **yes**

## Imports

- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/ecdsa_p256.ml` as `ecdsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/ecdsa_p256.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

- [ssh.auth.Attempt](Type-ssh-auth-attempt-356647416.md) — struct
<a id="function-function-ssh-auth-login-function-login-t-user-privatekey-publickey-src-ssh-auth-ml-954946890"></a>
### login

```ml
function login(t, user, privateKey, publicKey)
```

One ssh-userauth service for a key profile. This function is key-only: it has no password argument, so a rejected key can never fall through to a stored password silently. The caller decides on a visible fallback and then uses passwordOn on the same service.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |
| `user` | `dynamic` | — | The SSH user name. |
| `privateKey` | `dynamic` | — | The 32-byte private key. |
| `publicKey` | `dynamic` | — | The 64-byte public key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L160)

- [ssh.auth.Login](Type-ssh-auth-login-1163213160.md) — struct
<a id="function-function-ssh-auth-password-function-password-t-user-secret-src-ssh-auth-ml-577334674"></a>
### password

```ml
function password(t, user, secret)
```

Authenticates with the SSH password method.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |
| `user` | `dynamic` | — | The SSH user name. |
| `secret` | `dynamic` | — | The secret bytes or text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L137)

<a id="function-function-ssh-auth-passwordoffered-function-passwordoffered-methods-src-ssh-auth-ml-937355177"></a>
### passwordOffered

```ml
function passwordOffered(methods)
```

True when the server listed password authentication as still possible.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `methods` | `dynamic` | — | Server-offered authentication methods. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L183)

<a id="function-function-ssh-auth-passwordon-function-passwordon-t-user-secret-src-ssh-auth-ml-387327958"></a>
### passwordOn

```ml
function passwordOn(t, user, secret)
```

Password attempt on a connection whose ssh-userauth service is already active, e.g. after a rejected key in the same login. No service request.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |
| `user` | `dynamic` | — | The SSH user name. |
| `secret` | `dynamic` | — | The secret bytes or text. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L176)
