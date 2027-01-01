# `ssh.metrics.Meter`

[Home](README.md) · [Source file](File-src-ssh-metrics-ml-2110431289.md)

<a id="struct-struct-ssh-metrics-meter-struct-meter-src-ssh-metrics-ml-614902180"></a>
## Meter

```ml
struct Meter
```

Per-session transfer counters, sample history and latency state.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L51)

## Members

<a id="field-field-ssh-metrics-meter-count-count-0-src-ssh-metrics-ml-787765662"></a>
### count

```ml
count = 0
```

Number of valid history slots, capped at the ring capacity.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L65)

<a id="field-field-ssh-metrics-meter-history-history-src-ssh-metrics-ml-179884567"></a>
### history

```ml
history
```

Fixed-size ring of recent throughput and latency samples.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L61)

<a id="field-field-ssh-metrics-meter-lock-lock-src-ssh-metrics-ml-1868189873"></a>
### lock

```ml
lock
```

Protects worker updates to byte counters and pending probes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L53)

<a id="field-field-ssh-metrics-meter-next-next-0-src-ssh-metrics-ml-743463340"></a>
### next

```ml
next = 0
```

Slot that will receive the next measurement.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L63)

<a id="field-field-ssh-metrics-meter-previous-previous-src-ssh-metrics-ml-1411134805"></a>
### previous

```ml
previous
```

Counter values used as the baseline for the next sample.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L57)

<a id="field-field-ssh-metrics-meter-probeat-probeat-1-src-ssh-metrics-ml-1212630268"></a>
### probeAt

```ml
probeAt = -1
```

Send time of the outstanding SSH probe, negative when idle.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L67)

<a id="field-field-ssh-metrics-meter-replyat-replyat-1-src-ssh-metrics-ml-360196500"></a>
### replyAt

```ml
replyAt = -1
```

Time of the most recent usable probe reply.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L69)

<a id="field-field-ssh-metrics-meter-rtt-rtt-void-src-ssh-metrics-ml-1535713352"></a>
### rtt

```ml
rtt = void
```

Latest valid round-trip duration in milliseconds.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L71)

<a id="field-field-ssh-metrics-meter-sampledat-sampledat-src-ssh-metrics-ml-2006195239"></a>
### sampledAt

```ml
sampledAt
```

Monotonic timestamp of the last accepted sample.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L59)

<a id="field-field-ssh-metrics-meter-totals-totals-src-ssh-metrics-ml-1095932901"></a>
### totals

```ml
totals
```

Cumulative bytes for each terminal and SFTP direction.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ssh/metrics.ml#L55)
