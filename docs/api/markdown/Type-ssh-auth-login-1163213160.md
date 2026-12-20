# `ssh.auth.Login`

[Home](README.md) · [Source file](File-src-ssh-auth-ml-540181426.md)

<a id="struct-struct-ssh-auth-login-struct-login-src-ssh-auth-ml-715905436"></a>
## Login

```ml
struct Login
```

Result of a profile login. `method` is "publickey" or "password" and is only used for user-visible status text.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L52)

## Members

<a id="field-field-ssh-auth-login-message-message-src-ssh-auth-ml-1302237073"></a>
### message

```ml
message
```

Text of the last failed step, used for the error dialog.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L60)

<a id="field-field-ssh-auth-login-method-method-src-ssh-auth-ml-393253131"></a>
### method

```ml
method
```

Name of the method that succeeded, empty on failure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L56)

<a id="field-field-ssh-auth-login-methods-methods-src-ssh-auth-ml-540871533"></a>
### methods

```ml
methods
```

Methods the server offers after a failed login.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L58)

<a id="field-field-ssh-auth-login-success-success-src-ssh-auth-ml-1049295713"></a>
### success

```ml
success
```

True when the complete profile login succeeded.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/auth.ml#L54)
