# `ssh.forward.Tunnel`

[Home](README.md) · [Source file](File-src-ssh-forward-ml-592262061.md)

<a id="struct-struct-ssh-forward-tunnel-struct-tunnel-src-ssh-forward-ml-129774432"></a>
## Tunnel

```ml
struct Tunnel
```

A loopback listener tied to the lifetime of one terminal tab.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L23)

## Members

<a id="field-field-ssh-forward-tunnel-connection-connection-src-ssh-forward-ml-1107688806"></a>
### connection

```ml
connection
```

Dedicated authenticated transport carrying direct-tcpip channels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L33)

<a id="field-field-ssh-forward-tunnel-host-host-src-ssh-forward-ml-962119070"></a>
### host

```ml
host
```

Host name or address resolved by the SSH server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L29)

<a id="field-field-ssh-forward-tunnel-listener-listener-src-ssh-forward-ml-1212035438"></a>
### listener

```ml
listener
```

Local TCP listener owned by the worker.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L25)

<a id="field-field-ssh-forward-tunnel-lock-lock-src-ssh-forward-ml-1976849128"></a>
### lock

```ml
lock
```

Guards the stop request and refusal count.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L35)

<a id="field-field-ssh-forward-tunnel-peers-peers-src-ssh-forward-ml-1080597937"></a>
### peers

```ml
peers = []
```

Active or opening direct TCP channels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L43)

<a id="field-field-ssh-forward-tunnel-port-port-src-ssh-forward-ml-1542506604"></a>
### port

```ml
port
```

Local TCP port selected by the user or assigned by the operating system.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L27)

<a id="field-field-ssh-forward-tunnel-refused-refused-0-src-ssh-forward-ml-932256495"></a>
### refused

```ml
refused = 0
```

Count of channel requests declined by the SSH server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L41)

<a id="field-field-ssh-forward-tunnel-serial-serial-0-src-ssh-forward-ml-1320413919"></a>
### serial

```ml
serial = 0
```

Next client channel identifier, never reused on this transport.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L45)

<a id="field-field-ssh-forward-tunnel-stopping-stopping-false-src-ssh-forward-ml-326946658"></a>
### stopping

```ml
stopping = false
```

True after the owner has requested cancellation.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L39)

<a id="field-field-ssh-forward-tunnel-target-target-src-ssh-forward-ml-1438412388"></a>
### target

```ml
target
```

Destination TCP port reached from the server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L31)

<a id="field-field-ssh-forward-tunnel-worker-worker-src-ssh-forward-ml-633113486"></a>
### worker

```ml
worker
```

Worker that services the listener and all local clients.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/forward.ml#L37)
