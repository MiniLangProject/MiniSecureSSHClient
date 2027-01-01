# `src/ssh/rsakey.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.rsakey`](Package-ssh-rsakey-2122605672.md)

Reachable from entry: **yes**

## Imports

- `crypto/cngfile.ml` as `cngfile` → [src/crypto/cngfile.ml](File-src-crypto-cngfile-ml-2092990283.md)
- `crypto/der.ml` as `der` → [src/crypto/der.ml](File-src-crypto-der-ml-1978921390.md)
- `ssh/wire.ml` as `wire` → [src/ssh/wire.ml](File-src-ssh-wire-ml-1784833683.md)
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypt` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/crypto/rsa.ml` as `rsa` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/crypto/rsa.ml` — external dependency
- `std/math/bigint.ml` as `bigint` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/math/bigint.ml` — external dependency

## Declarations

<a id="function-function-ssh-rsakey-fromcomponents-function-fromcomponents-n-e-d-p-q-qinv-dp-void-dq-void-src-ssh-rsakey-ml-1838372862"></a>
### fromComponents

```ml
function fromComponents(n, e, d, p, q, qinv, dp = void, dq = void)
```

Builds a key from the PKCS#1 components and fills in dp, dq when they are missing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `n` | `dynamic` | — | Modulus. |
| `e` | `dynamic` | — | Public exponent. |
| `d` | `dynamic` | — | Private exponent. |
| `p` | `dynamic` | — | First prime. |
| `q` | `dynamic` | — | Second prime. |
| `qinv` | `dynamic` | — | q^-1 mod p. |
| `dp` | `dynamic` | <code>void</code> | d mod (p-1), or void to compute it. |
| `dq` | `dynamic` | <code>void</code> | d mod (q-1), or void to compute it. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L120)

<a id="function-function-ssh-rsakey-fromder-function-fromder-encoded-src-ssh-rsakey-ml-825705529"></a>
### fromDer

```ml
function fromDer(encoded)
```

Parses a PKCS#1 RSAPrivateKey DER structure.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `encoded` | `dynamic` | — | DER bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L137)

<a id="function-function-ssh-rsakey-publicblob-function-publicblob-key-src-ssh-rsakey-ml-344112264"></a>
### publicBlob

```ml
function publicBlob(key)
```

OpenSSH public key blob for the ssh-rsa key type. The blob still says "ssh-rsa"; the signature algorithm is chosen at login time.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | RSA key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L187)

<a id="function-function-ssh-rsakey-publicparts-function-publicparts-blob-src-ssh-rsakey-ml-491509086"></a>
### publicParts

```ml
function publicParts(blob)
```

Extracts n and e from an SSH public key blob.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `blob` | `dynamic` | — | OpenSSH wire blob. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L194)

- [ssh.rsakey.RsaKey](Type-ssh-rsakey-rsakey-958511911.md) — struct
<a id="function-function-ssh-rsakey-selftest-function-selftest-key-src-ssh-rsakey-ml-165913824"></a>
### selfTest

```ml
function selfTest(key)
```

Signs a SHA-256 digest and checks the signature with the public half. Used once after import, so a key that CNG cannot use never enters the store.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | RSA key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L222)

<a id="function-function-ssh-rsakey-sign-function-sign-key-digest-hashname-src-ssh-rsakey-ml-2128174757"></a>
### sign

```ml
function sign(key, digest, hashName)
```

Signs a precomputed digest with PKCS#1 v1.5 through CNG.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | RSA key. |
| `digest` | `dynamic` | — | SHA-256 or SHA-512 digest. |
| `hashName` | `dynamic` | — | SHA256 or SHA512. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L213)

<a id="function-function-ssh-rsakey-toder-function-toder-key-src-ssh-rsakey-ml-335550536"></a>
### toDer

```ml
function toDer(key)
```

Encodes the key as PKCS#1 RSAPrivateKey DER.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | RSA key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L175)

<a id="function-function-ssh-rsakey-wipe-function-wipe-key-src-ssh-rsakey-ml-1432219640"></a>
### wipe

```ml
function wipe(key)
```

Wipes all components and leaves empty buffers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | RSA key. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L235)
