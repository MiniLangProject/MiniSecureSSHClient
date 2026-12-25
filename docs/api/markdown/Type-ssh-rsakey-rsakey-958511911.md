# `ssh.rsakey.RsaKey`

[Home](README.md) · [Source file](File-src-ssh-rsakey-ml-1541376219.md)

<a id="struct-struct-ssh-rsakey-rsakey-struct-rsakey-src-ssh-rsakey-ml-317611884"></a>
## RsaKey

```ml
struct RsaKey
```

RSA private key components, all minimal big-endian byte strings.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L31)

## Members

<a id="field-field-ssh-rsakey-rsakey-d-d-src-ssh-rsakey-ml-356309135"></a>
### d

```ml
d
```

Private exponent d.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L37)

<a id="field-field-ssh-rsakey-rsakey-dp-dp-src-ssh-rsakey-ml-781662295"></a>
### dp

```ml
dp
```

d mod (p-1).


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L43)

<a id="field-field-ssh-rsakey-rsakey-dq-dq-src-ssh-rsakey-ml-1166548437"></a>
### dq

```ml
dq
```

d mod (q-1).


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L45)

<a id="field-field-ssh-rsakey-rsakey-e-e-src-ssh-rsakey-ml-2048967523"></a>
### e

```ml
e
```

Public exponent e.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L35)

<a id="field-field-ssh-rsakey-rsakey-n-n-src-ssh-rsakey-ml-1220029151"></a>
### n

```ml
n
```

Modulus n.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L33)

<a id="field-field-ssh-rsakey-rsakey-p-p-src-ssh-rsakey-ml-1883838751"></a>
### p

```ml
p
```

First prime p.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L39)

<a id="field-field-ssh-rsakey-rsakey-q-q-src-ssh-rsakey-ml-936645515"></a>
### q

```ml
q
```

Second prime q.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L41)

<a id="field-field-ssh-rsakey-rsakey-qinv-qinv-src-ssh-rsakey-ml-1130379163"></a>
### qinv

```ml
qinv
```

q^-1 mod p.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/rsakey.ml#L47)
