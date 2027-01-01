# `src/ssh/metrics.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ssh.metrics`](Package-ssh-metrics-905932366.md)

Reachable from entry: **yes**

## Imports

- `std/threading.ml` as `threading` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/threading.ml` — external dependency

## Declarations

<a id="function-function-ssh-metrics-at-function-at-meter-position-src-ssh-metrics-ml-1920866915"></a>
### at

```ml
function at(meter, position)
```

Return a retained sample by zero-based position from oldest to newest.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `position` | `dynamic` | — | Zero-based sample position in chronological order. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L151)

<a id="function-function-ssh-metrics-beginprobe-function-beginprobe-meter-now-src-ssh-metrics-ml-1779765454"></a>
### beginProbe

```ml
function beginProbe(meter, now)
```

Reserve the next untagged SSH reply slot if no probe is pending.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `now` | `dynamic` | — | Monotonic timestamp in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L96)

<a id="function-function-ssh-metrics-create-function-create-now-src-ssh-metrics-ml-1108992249"></a>
### create

```ml
function create(now)
```

Initialize a session meter with a zero baseline at the supplied time.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `now` | `dynamic` | — | Monotonic timestamp in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L76)

<a id="constant-constant-ssh-metrics-history-ms-const-history-ms-120000-src-ssh-metrics-ml-1799510897"></a>
### HISTORY_MS

```ml
const HISTORY_MS = 120000
```

Duration represented by the rolling graphs in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L26)

<a id="constant-constant-ssh-metrics-history-size-const-history-size-history-ms-div-interval-ms-1-src-ssh-metrics-ml-1769680876"></a>
### HISTORY_SIZE

```ml
const HISTORY_SIZE = HISTORY_MS div INTERVAL_MS + 1
```

Number of sample slots in the circular history.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L28)

<a id="constant-constant-ssh-metrics-interval-ms-const-interval-ms-1000-src-ssh-metrics-ml-221323011"></a>
### INTERVAL_MS

```ml
const INTERVAL_MS = 1000
```

Minimum elapsed time between rate samples in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L24)

- [ssh.metrics.Meter](Type-ssh-metrics-meter-1050275537.md) — struct
<a id="constant-constant-ssh-metrics-probe-interval-ms-const-probe-interval-ms-4000-src-ssh-metrics-ml-288662360"></a>
### PROBE_INTERVAL_MS

```ml
const PROBE_INTERVAL_MS = 4000
```

Desired spacing between SSH round-trip requests in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L30)

<a id="constant-constant-ssh-metrics-probe-timeout-ms-const-probe-timeout-ms-10000-src-ssh-metrics-ml-331669953"></a>
### PROBE_TIMEOUT_MS

```ml
const PROBE_TIMEOUT_MS = 10000
```

Maximum reply latency retained as a valid ping sample.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L32)

<a id="function-function-ssh-metrics-receiveprobe-function-receiveprobe-meter-now-src-ssh-metrics-ml-1866005914"></a>
### receiveProbe

```ml
function receiveProbe(meter, now)
```

Match the pending probe reply and discard measurements past the timeout.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `now` | `dynamic` | — | Monotonic timestamp in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L109)

<a id="function-function-ssh-metrics-record-function-record-meter-index-amount-src-ssh-metrics-ml-1745480394"></a>
### record

```ml
function record(meter, index, amount)
```

Counters record successfully sent terminal bytes, received terminal bytes and SFTP file contents in each direction without retaining data.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `index` | `dynamic` | — | Traffic counter identifying the source and direction. |
| `amount` | `dynamic` | — | Number of additional payload bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L85)

<a id="function-function-ssh-metrics-sample-function-sample-meter-now-connected-src-ssh-metrics-ml-1633434803"></a>
### sample

```ml
function sample(meter, now, connected)
```

The UI thread owns sampling and history. Lock only to copy counters and the latest RTT, and never hold this lock across I/O or drawing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `now` | `dynamic` | — | Monotonic timestamp in milliseconds. |
| `connected` | `dynamic` | — | Whether this tab still has a live SSH connection. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L127)

- [ssh.metrics.Sample](Type-ssh-metrics-sample-1824002562.md) — struct
<a id="constant-constant-ssh-metrics-sftp-down-const-sftp-down-3-src-ssh-metrics-ml-668199247"></a>
### SFTP_DOWN

```ml
const SFTP_DOWN = 3
```

Counter index for downloaded SFTP data.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L22)

<a id="constant-constant-ssh-metrics-sftp-up-const-sftp-up-2-src-ssh-metrics-ml-690311654"></a>
### SFTP_UP

```ml
const SFTP_UP = 2
```

Counter index for uploaded SFTP data.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L20)

<a id="constant-constant-ssh-metrics-terminal-down-const-terminal-down-1-src-ssh-metrics-ml-255319825"></a>
### TERMINAL_DOWN

```ml
const TERMINAL_DOWN = 1
```

Counter index for bytes received from the interactive shell.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L18)

<a id="constant-constant-ssh-metrics-terminal-up-const-terminal-up-0-src-ssh-metrics-ml-1437853236"></a>
### TERMINAL_UP

```ml
const TERMINAL_UP = 0
```

Counter index for bytes sent to the interactive shell.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L16)
