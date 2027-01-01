# Package `ssh.transport`

[Home](README.md) · [Packages](Packages.md)

## Files

- [src/ssh/transport.ml](File-src-ssh-transport-ml-815528325.md)

## Symbols

- [`ssh.transport._dialHandshake`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-dialhandshake-function-dialhandshake-t-address-src-ssh-transport-ml-1198846741) — function
- [`ssh.transport._exchange`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396) — function
- [`ssh.transport._exchangeKeys`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchangekeys-function-exchangekeys-t-privatekey-initial-selectedhost-src-ssh-transport-ml-669800012) — function
- [`ssh.transport._finishConnect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-finishconnect-function-finishconnect-sock-address-deadline-src-ssh-transport-ml-1757021957) — function
- [`ssh.transport._getSockOpt`](File-src-ssh-transport-ml-815528325.md#extern_function-extern-function-ssh-transport-getsockopt-extern-function-getsockopt-sock-as-i32-level-as-i32-option-as-i32-data-as-bytes-size-as-bytes-from-libc-so-6-symbol-getsockopt-returns-i32-src-ssh-transport-ml-927785412) — extern_function
- [`ssh.transport._handshake`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517) — function
- [`ssh.transport._kexRead`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073) — function
- [`ssh.transport._readConnectOption`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-readconnectoption-function-readconnectoption-sock-data-size-src-ssh-transport-ml-389382752) — function
- [`ssh.transport._receiveTimeout`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receivetimeout-function-receivetimeout-sock-milliseconds-src-ssh-transport-ml-166478965) — function
- [`ssh.transport._releaseDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-releasedial-function-releasedial-dial-src-ssh-transport-ml-2056686527) — function
- [`ssh.transport._sendTimeout`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-sendtimeout-function-sendtimeout-sock-milliseconds-src-ssh-transport-ml-2048542027) — function
- [`ssh.transport._socketTimeout`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-sockettimeout-function-sockettimeout-sock-option-milliseconds-src-ssh-transport-ml-2044079106) — function
- [`ssh.transport._trackDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-trackdial-function-trackdial-dial-sock-src-ssh-transport-ml-1098884363) — function
- [`ssh.transport._verifiedKeys`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-verifiedkeys-function-verifiedkeys-t-hostkeyblob-signature-clientpublic-serverpublic-shared-initial-src-ssh-transport-ml-1563340732) — function
- [`ssh.transport.cancelDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-canceldial-function-canceldial-dial-src-ssh-transport-ml-868933471) — function
- [`ssh.transport.close`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177) — function
- [`ssh.transport.connect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-dial-void-src-ssh-transport-ml-945367679) — function
- [`ssh.transport.CONNECT_PENDING`](File-src-ssh-transport-ml-815528325.md#constant-constant-ssh-transport-connect-pending-const-connect-pending-115-src-ssh-transport-ml-636809939) — constant
- [`ssh.transport.Dial`](Type-ssh-transport-dial-565102558.md) — struct
- [`ssh.transport.interrupt`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375) — function
- [`ssh.transport.KexInit`](Type-ssh-transport-kexinit-1997239834.md) — struct
- [`ssh.transport.newDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-newdial-function-newdial-src-ssh-transport-ml-785602205) — function
- [`ssh.transport.receive`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971) — function
- [`ssh.transport.send`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775) — function
- [`ssh.transport.setDeadline`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-setdeadline-function-setdeadline-t-timeoutms-src-ssh-transport-ml-2114682654) — function
- [`ssh.transport.SO_ERROR`](File-src-ssh-transport-ml-815528325.md#constant-constant-ssh-transport-so-error-const-so-error-4-src-ssh-transport-ml-1843280412) — constant
- [`ssh.transport.Transport`](Type-ssh-transport-transport-1465202537.md) — struct
