# `ssh.auth.Attempt`

[Home](README.md) · [Source file](File-src-ssh-auth-ml-540181426.md)

<a id="struct-struct-ssh-auth-attempt-struct-attempt-src-ssh-auth-ml-630392860"></a>
## Attempt

```ml
struct Attempt
```

Outcome of one authentication step: success flag, remaining methods and message.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L41)

## Members

<a id="field-field-ssh-auth-attempt-message-message-src-ssh-auth-ml-1547466453"></a>
### message

```ml
message
```

Server-supplied diagnostic text, empty when there is none.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L47)

<a id="field-field-ssh-auth-attempt-methods-methods-src-ssh-auth-ml-1549845105"></a>
### methods

```ml
methods
```

Methods the server still offers, filled in on failure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L45)

<a id="field-field-ssh-auth-attempt-success-success-src-ssh-auth-ml-1691142725"></a>
### success

```ml
success
```

True when the server accepted this authentication step.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L43)
