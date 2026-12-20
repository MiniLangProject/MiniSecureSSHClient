# `ssh.transport.Transport`

[Home](README.md) · [Source file](File-src-ssh-transport-ml-815528325.md)

<a id="struct-struct-ssh-transport-transport-struct-transport-src-ssh-transport-ml-2099539692"></a>
## Transport

```ml
struct Transport
```

SSH transport state: socket, negotiated algorithms, sequence numbers and key material.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L41)

## Members

<a id="field-field-ssh-transport-transport-clientkexinit-clientkexinit-src-ssh-transport-ml-1748226123"></a>
### clientKexInit

```ml
clientKexInit
```

Raw payload of the KEXINIT packet we sent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L51)

<a id="field-field-ssh-transport-transport-clientversion-clientversion-src-ssh-transport-ml-381497907"></a>
### clientVersion

```ml
clientVersion
```

Client identification string sent during the version exchange.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L47)

<a id="field-field-ssh-transport-transport-closed-closed-src-ssh-transport-ml-894563127"></a>
### closed

```ml
closed
```

True after close() released the socket and wiped the key material.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L77)

<a id="field-field-ssh-transport-transport-decryptiv-decryptiv-src-ssh-transport-ml-1049373927"></a>
### decryptIv

```ml
decryptIv
```

12-byte GCM nonce for inbound packets, bumped after each packet.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L61)

<a id="field-field-ssh-transport-transport-decryptkey-decryptkey-src-ssh-transport-ml-356058887"></a>
### decryptKey

```ml
decryptKey
```

32-byte AES-256-GCM key for inbound packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L59)

<a id="field-field-ssh-transport-transport-encryptiv-encryptiv-src-ssh-transport-ml-71748911"></a>
### encryptIv

```ml
encryptIv
```

12-byte GCM nonce for outbound packets, bumped after each packet.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L57)

<a id="field-field-ssh-transport-transport-encryptkey-encryptkey-src-ssh-transport-ml-1207651735"></a>
### encryptKey

```ml
encryptKey
```

32-byte AES-256-GCM key for outbound packets.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L55)

<a id="field-field-ssh-transport-transport-hostkeyalgorithm-hostkeyalgorithm-src-ssh-transport-ml-1263056011"></a>
### hostKeyAlgorithm

```ml
hostKeyAlgorithm
```

Host key algorithm name derived from the server key type.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L73)

<a id="field-field-ssh-transport-transport-hostkeyblob-hostkeyblob-src-ssh-transport-ml-51931031"></a>
### hostKeyBlob

```ml
hostKeyBlob
```

Raw host key blob taken from the server's KEX_ECDH_REPLY.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L71)

<a id="field-field-ssh-transport-transport-hostkeyfingerprint-hostkeyfingerprint-src-ssh-transport-ml-146940545"></a>
### hostKeyFingerprint

```ml
hostKeyFingerprint
```

SHA256: fingerprint of the host key, compared against the TOFU store.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L75)

<a id="field-field-ssh-transport-transport-inencrypted-inencrypted-src-ssh-transport-ml-1029285787"></a>
### inEncrypted

```ml
inEncrypted
```

True once NEWKEYS switched the inbound direction to AES-GCM.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L69)

<a id="field-field-ssh-transport-transport-inseq-inseq-src-ssh-transport-ml-857884111"></a>
### inSeq

```ml
inSeq
```

Number of packets received on this transport so far.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L65)

<a id="field-field-ssh-transport-transport-outencrypted-outencrypted-src-ssh-transport-ml-267061959"></a>
### outEncrypted

```ml
outEncrypted
```

True once NEWKEYS switched the outbound direction to AES-GCM.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L67)

<a id="field-field-ssh-transport-transport-outseq-outseq-src-ssh-transport-ml-1191481805"></a>
### outSeq

```ml
outSeq
```

Number of packets sent on this transport so far.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L63)

<a id="field-field-ssh-transport-transport-serverkexinit-serverkexinit-src-ssh-transport-ml-1456947891"></a>
### serverKexInit

```ml
serverKexInit
```

Raw payload of the KEXINIT packet received from the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L53)

<a id="field-field-ssh-transport-transport-serverversion-serverversion-src-ssh-transport-ml-2144306723"></a>
### serverVersion

```ml
serverVersion
```

Server identification line received during the version exchange.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L49)

<a id="field-field-ssh-transport-transport-sessionid-sessionid-src-ssh-transport-ml-808810003"></a>
### sessionId

```ml
sessionId
```

Exchange hash of the first key exchange, reused as the session id.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L45)

<a id="field-field-ssh-transport-transport-sock-sock-src-ssh-transport-ml-1032679319"></a>
### sock

```ml
sock
```

Connected TCP socket handle to the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/transport.ml#L43)
