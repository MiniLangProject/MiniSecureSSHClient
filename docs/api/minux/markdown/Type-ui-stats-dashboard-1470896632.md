# `ui.stats.Dashboard`

[Home](README.md) · [Source file](File-src-ui-stats-ml-709487531.md)

<a id="struct-struct-ui-stats-dashboard-struct-dashboard-src-ui-stats-ml-210894928"></a>
## Dashboard

```ml
struct Dashboard
```

Controls and live data for one statistics window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L32)

## Members

<a id="field-field-ui-stats-dashboard-displayedat-displayedat-1-src-ui-stats-ml-542846075"></a>
### displayedAt

```ml
displayedAt = -1
```

Sample time most recently rendered in the dashboard.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L54)

<a id="field-field-ui-stats-dashboard-downloadgraph-downloadgraph-src-ui-stats-ml-1969566760"></a>
### downloadGraph

```ml
downloadGraph
```

Canvas comparing total and SFTP download rates.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L48)

<a id="field-field-ui-stats-dashboard-downloadtext-downloadtext-src-ui-stats-ml-1221105894"></a>
### downloadText

```ml
downloadText
```

Label showing the current download rate.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L46)

<a id="field-field-ui-stats-dashboard-mcptext-mcptext-src-ui-stats-ml-1582339824"></a>
### mcpText

```ml
mcpText
```

Label reporting tool calls and request and response volumes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L52)

<a id="field-field-ui-stats-dashboard-meter-meter-src-ui-stats-ml-109997324"></a>
### meter

```ml
meter
```

Session meter supplying history and cumulative byte counts.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L36)

<a id="field-field-ui-stats-dashboard-pinggraph-pinggraph-src-ui-stats-ml-1664036968"></a>
### pingGraph

```ml
pingGraph
```

Canvas for latency over time.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L40)

<a id="field-field-ui-stats-dashboard-pingtext-pingtext-src-ui-stats-ml-23863894"></a>
### pingText

```ml
pingText
```

Caption showing the latest SSH round-trip measurement.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L38)

<a id="field-field-ui-stats-dashboard-state-state-src-ui-stats-ml-1092768548"></a>
### state

```ml
state
```

Form that owns the statistics labels and canvases.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L34)

<a id="field-field-ui-stats-dashboard-totalstext-totalstext-src-ui-stats-ml-2116955212"></a>
### totalsText

```ml
totalsText
```

Label reporting accumulated terminal and SFTP traffic.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L50)

<a id="field-field-ui-stats-dashboard-uploadgraph-uploadgraph-src-ui-stats-ml-1885043196"></a>
### uploadGraph

```ml
uploadGraph
```

Canvas comparing total and SFTP upload rates.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L44)

<a id="field-field-ui-stats-dashboard-uploadtext-uploadtext-src-ui-stats-ml-1690832496"></a>
### uploadText

```ml
uploadText
```

Label showing the current upload rate.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L42)
