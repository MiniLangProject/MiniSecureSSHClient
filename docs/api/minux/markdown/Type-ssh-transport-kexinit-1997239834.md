# `ssh.transport.KexInit`

[Home](README.md) · [Source file](File-src-ssh-transport-ml-815528325.md)

<a id="struct-struct-ssh-transport-kexinit-struct-kexinit-src-ssh-transport-ml-755822354"></a>
## KexInit

```ml
struct KexInit
```

Parsed KEXINIT name-lists for kex, host key, ciphers, MACs and compression.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L286)

## Members

<a id="field-field-ssh-transport-kexinit-cipherclienttoserver-cipherclienttoserver-src-ssh-transport-ml-1289129878"></a>
### cipherClientToServer

```ml
cipherClientToServer
```

Ciphers the server offers for client-to-server packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L292)

<a id="field-field-ssh-transport-kexinit-cipherservertoclient-cipherservertoclient-src-ssh-transport-ml-2039629094"></a>
### cipherServerToClient

```ml
cipherServerToClient
```

Ciphers the server offers for server-to-client packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L294)

<a id="field-field-ssh-transport-kexinit-compressionclienttoserver-compressionclienttoserver-src-ssh-transport-ml-2063833182"></a>
### compressionClientToServer

```ml
compressionClientToServer
```

Compression algorithms offered for client-to-server packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L300)

<a id="field-field-ssh-transport-kexinit-compressionservertoclient-compressionservertoclient-src-ssh-transport-ml-266338654"></a>
### compressionServerToClient

```ml
compressionServerToClient
```

Compression algorithms offered for server-to-client packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L302)

<a id="field-field-ssh-transport-kexinit-follows-follows-src-ssh-transport-ml-2045892566"></a>
### follows

```ml
follows
```

Whether the peer included a speculative first key exchange packet.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L304)

<a id="field-field-ssh-transport-kexinit-hostkey-hostkey-src-ssh-transport-ml-233367214"></a>
### hostKey

```ml
hostKey
```

Server's host key algorithm name-list.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L290)

<a id="field-field-ssh-transport-kexinit-kex-kex-src-ssh-transport-ml-42146986"></a>
### kex

```ml
kex
```

Server's key exchange algorithm name-list.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L288)

<a id="field-field-ssh-transport-kexinit-macclienttoserver-macclienttoserver-src-ssh-transport-ml-2079093934"></a>
### macClientToServer

```ml
macClientToServer
```

MAC algorithms the server offers for client-to-server packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L296)

<a id="field-field-ssh-transport-kexinit-macservertoclient-macservertoclient-src-ssh-transport-ml-357463822"></a>
### macServerToClient

```ml
macServerToClient
```

MAC algorithms the server offers for server-to-client packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L298)
