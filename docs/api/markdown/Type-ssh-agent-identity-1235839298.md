# `ssh.agent.Identity`

[Home](README.md) · [Source file](File-src-ssh-agent-ml-307366409.md)

<a id="struct-struct-ssh-agent-identity-struct-identity-src-ssh-agent-ml-340852044"></a>
## Identity

```ml
struct Identity
```

Public identity advertised by a local SSH agent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L28)

## Members

<a id="field-field-ssh-agent-identity-algorithm-algorithm-src-ssh-agent-ml-1964891842"></a>
### algorithm

```ml
algorithm
```

SSH algorithm name decoded from the public key.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L30)

<a id="field-field-ssh-agent-identity-blob-blob-src-ssh-agent-ml-1618741588"></a>
### blob

```ml
blob
```

Complete public key in SSH wire format.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L32)

<a id="field-field-ssh-agent-identity-comment-comment-src-ssh-agent-ml-749500446"></a>
### comment

```ml
comment
```

Descriptive label supplied by the agent.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L36)

<a id="field-field-ssh-agent-identity-fingerprint-fingerprint-src-ssh-agent-ml-1777715354"></a>
### fingerprint

```ml
fingerprint
```

Fingerprint used to find the same key on a later connection.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/agent.ml#L34)
