# `log.catalog.ScanState`

[Home](README.md) · [Source file](File-src-log-catalog-ml-1455983475.md)

<a id="struct-struct-log-catalog-scanstate-struct-scanstate-src-log-catalog-ml-579341234"></a>
## ScanState

```ml
struct ScanState
```

Shared cancellation and result state for a background log scan.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L117)

## Members

<a id="field-field-log-catalog-scanstate-cancelled-cancelled-false-src-log-catalog-ml-2065411538"></a>
### cancelled

```ml
cancelled = false
```

Whether the caller has abandoned this scan.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L121)

<a id="field-field-log-catalog-scanstate-lock-lock-src-log-catalog-ml-942854196"></a>
### lock

```ml
lock
```

Guards cancellation and publication of the scan result.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L119)

<a id="field-field-log-catalog-scanstate-ready-ready-0-src-log-catalog-ml-694837575"></a>
### ready

```ml
ready = 0
```

Number of rows published so far for display while the scan continues.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L125)

<a id="field-field-log-catalog-scanstate-rows-rows-src-log-catalog-ml-1397655959"></a>
### rows

```ml
rows = []
```

Log rows prepared by the scan worker.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L123)
