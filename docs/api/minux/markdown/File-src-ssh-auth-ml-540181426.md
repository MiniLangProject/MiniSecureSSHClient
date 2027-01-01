# `src/ssh/auth.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.auth`](Package-ssh-auth-587511495.md)

Reachable from entry: **yes**

## Imports

- `crypto/keyformats.ml` as `formats` → [src/crypto/keyformats.ml](File-src-crypto-keyformats-ml-954111876.md)
- `ssh/agent.ml` as `agent` → [src/ssh/agent.ml](File-src-ssh-agent-ml-307366409.md)
- `ssh/rsakey.ml` as `rsakey` → [src/ssh/rsakey.ml](File-src-ssh-rsakey-ml-1541376219.md)
- `ssh/transport.ml` as `transport` → [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/ecdsa_p256.ml` as `ecdsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/ecdsa_p256.ml` — external dependency
- `std/string.ml` as `strings` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-ssh-auth-publickeyprobe-function-publickeyprobe-t-user-algorithm-keyblob-src-ssh-auth-ml-922973949"></a>
### _publicKeyProbe

```ml
function _publicKeyProbe(t, user, algorithm, keyBlob)
```

PK_OK echoes the exact algorithm and key. A refusal keeps the server's offered methods so the UI can decide whether to offer a password.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `user` | `dynamic` | — | Remote login name. |
| `algorithm` | `dynamic` | — | SSH authentication algorithm name. |
| `keyBlob` | `dynamic` | — | Encoded SSH public key used for the login attempt. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L317)

<a id="function-function-ssh-auth-sendsigned-function-sendsigned-t-user-algorithm-keyblob-signatureblob-src-ssh-auth-ml-827749852"></a>
### _sendSigned

```ml
function _sendSigned(t, user, algorithm, keyBlob, signatureBlob)
```

Submit a signed SSH public-key authentication request.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `user` | `dynamic` | — | Remote login name. |
| `algorithm` | `dynamic` | — | SSH authentication algorithm name. |
| `keyBlob` | `dynamic` | — | Encoded SSH public key used for the login attempt. |
| `signatureBlob` | `dynamic` | — | Encoded signature returned for this authentication request. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L345)

<a id="function-function-ssh-auth-agentlogin-function-agentlogin-t-user-fingerprint-src-ssh-auth-ml-2115848038"></a>
### agentLogin

```ml
function agentLogin(t, user, fingerprint)
```

Call only after the application's mandatory host-key decision. The local agent is asked to sign only when the server accepts the selected identity.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | SSH transport for the connection. |
| `user` | `dynamic` | — | Remote login name. |
| `fingerprint` | `dynamic` | — | Public key fingerprint selected in the profile. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L356)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L163)

- [ssh.auth.Login](Type-ssh-auth-login-1163213160.md) — struct
<a id="function-function-ssh-auth-logined-function-logined-t-user-seed-blob-src-ssh-auth-ml-353767700"></a>
### loginEd

```ml
function loginEd(t, user, seed, blob)
```

Authenticate a stored Ed25519 identity after the host key was accepted. Returns the server decision and any remaining authentication methods.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | Verified SSH transport. |
| `user` | `dynamic` | — | Remote account name. |
| `seed` | `dynamic` | — | Decrypted Ed25519 private seed. |
| `blob` | `dynamic` | — | Stored public key blob checked before probing the server. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L180)

<a id="function-function-ssh-auth-loginrsa-function-loginrsa-t-user-privatekey-src-ssh-auth-ml-396223192"></a>
### loginRsa

```ml
function loginRsa(t, user, privateKey)
```

One ssh-userauth service for an imported RSA key. `privateKey` is the canonical PKCS#1 DER kept in the vault. The public blob always says "ssh-rsa"; the signature algorithm is rsa-sha2-512 and falls back to rsa-sha2-256. SHA-1 "ssh-rsa" is never offered.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — | The SSH transport. |
| `user` | `dynamic` | — | The SSH user name. |
| `privateKey` | `dynamic` | — | PKCS#1 RSAPrivateKey DER. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L200)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L140)

<a id="function-function-ssh-auth-passwordoffered-function-passwordoffered-methods-src-ssh-auth-ml-937355177"></a>
### passwordOffered

```ml
function passwordOffered(methods)
```

True when the server listed password authentication as still possible.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `methods` | `dynamic` | — | Server-offered authentication methods. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L259)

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


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L252)
