# `src/ui/stats.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.stats`](Package-ui-stats-558463106.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `gui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `ssh/metrics.ml` as `metrics` → [src/ssh/metrics.ml](File-src-ssh-metrics-ml-2110431289.md)
- `ui/form.ml` as `form` → [src/ui/form.ml](File-src-ui-form-ml-1023373182.md)

## Declarations

<a id="function-function-ui-stats-create-function-create-owner-meter-subtitle-src-ui-stats-ml-1311973885"></a>
### _create

```ml
function _create(owner, meter, subtitle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — |  |
| `meter` | `dynamic` | — |  |
| `subtitle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L146)

<a id="global-global-ui-stats-dashboard-dashboard-src-ui-stats-ml-1738440439"></a>
### _dashboard

```ml
_dashboard
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L39)

<a id="function-function-ui-stats-graph-function-graph-graph-meter-series-overlay-color-minimum-src-ui-stats-ml-1006263224"></a>
### _graph

```ml
function _graph(graph, meter, series, overlay, color, minimum)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `graph` | `dynamic` | — |  |
| `meter` | `dynamic` | — |  |
| `series` | `dynamic` | — |  |
| `overlay` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |
| `minimum` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L101)

<a id="function-function-ui-stats-modalidle-function-modalidle-state-src-ui-stats-ml-498847092"></a>
### _modalIdle

```ml
function _modalIdle(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L212)

<a id="function-function-ui-stats-plot-function-plot-graph-meter-series-limit-color-src-ui-stats-ml-1024332165"></a>
### _plot

```ml
function _plot(graph, meter, series, limit, color)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `graph` | `dynamic` | — |  |
| `meter` | `dynamic` | — |  |
| `series` | `dynamic` | — |  |
| `limit` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L77)

<a id="global-global-ui-stats-requestbytes-requestbytes-src-ui-stats-ml-795831305"></a>
### _requestBytes

```ml
_requestBytes
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L41)

<a id="global-global-ui-stats-responsebytes-responsebytes-src-ui-stats-ml-1378536027"></a>
### _responseBytes

```ml
_responseBytes
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L42)

<a id="global-global-ui-stats-toolcalls-toolcalls-src-ui-stats-ml-1150431777"></a>
### _toolCalls

```ml
_toolCalls
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L40)

<a id="function-function-ui-stats-update-function-update-view-src-ui-stats-ml-1438239088"></a>
### _update

```ml
function _update(view)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L126)

<a id="function-function-ui-stats-value-function-value-sample-series-src-ui-stats-ml-1523107562"></a>
### _value

```ml
function _value(sample, series)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sample` | `dynamic` | — |  |
| `series` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L69)

<a id="function-function-ui-stats-close-function-close-src-ui-stats-ml-495231"></a>
### close

```ml
function close()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L171)

<a id="function-function-ui-stats-closefor-function-closefor-meter-src-ui-stats-ml-469475484"></a>
### closeFor

```ml
function closeFor(meter)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L180)

- [ui.stats.Dashboard](Type-ui-stats-dashboard-1470896632.md) — struct
<a id="constant-constant-ui-stats-graph-height-const-graph-height-96-src-ui-stats-ml-437926105"></a>
### GRAPH_HEIGHT

```ml
const GRAPH_HEIGHT = 96
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L19)

<a id="constant-constant-ui-stats-graph-width-const-graph-width-328-src-ui-stats-ml-1383762015"></a>
### GRAPH_WIDTH

```ml
const GRAPH_WIDTH = 328
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L18)

<a id="constant-constant-ui-stats-grid-const-grid-2b3441-src-ui-stats-ml-272608481"></a>
### GRID

```ml
const GRID = "#2b3441"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L20)

<a id="function-function-ui-stats-open-function-open-owner-meter-subtitle-src-ui-stats-ml-1297911907"></a>
### open

```ml
function open(owner, meter, subtitle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — |  |
| `meter` | `dynamic` | — |  |
| `subtitle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L185)

<a id="constant-constant-ui-stats-ping-color-const-ping-color-a9b5ff-src-ui-stats-ml-760995240"></a>
### PING_COLOR

```ml
const PING_COLOR = "#a9b5ff"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L21)

<a id="function-function-ui-stats-rate-function-rate-amount-src-ui-stats-ml-170651447"></a>
### rate

```ml
function rate(amount)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `amount` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L65)

<a id="function-function-ui-stats-recordtoolcall-function-recordtoolcall-incoming-outgoing-src-ui-stats-ml-1418092137"></a>
### recordToolCall

```ml
function recordToolCall(incoming, outgoing)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `incoming` | `dynamic` | — |  |
| `outgoing` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L44)

<a id="constant-constant-ui-stats-sftp-color-const-sftp-color-7addad-src-ui-stats-ml-1651235492"></a>
### SFTP_COLOR

```ml
const SFTP_COLOR = "#7addad"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L23)

<a id="function-function-ui-stats-showduringtransfer-function-showduringtransfer-owner-meter-subtitle-idle-context-src-ui-stats-ml-782871252"></a>
### showDuringTransfer

```ml
function showDuringTransfer(owner, meter, subtitle, idle, context)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — |  |
| `meter` | `dynamic` | — |  |
| `subtitle` | `dynamic` | — |  |
| `idle` | `dynamic` | — |  |
| `context` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L219)

<a id="function-function-ui-stats-tick-function-tick-src-ui-stats-ml-953925179"></a>
### tick

```ml
function tick()
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L205)

<a id="constant-constant-ui-stats-total-color-const-total-color-6b9fff-src-ui-stats-ml-1854507606"></a>
### TOTAL_COLOR

```ml
const TOTAL_COLOR = "#6b9fff"
```


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L22)

<a id="function-function-ui-stats-volume-function-volume-amount-src-ui-stats-ml-593967415"></a>
### volume

```ml
function volume(amount)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `amount` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L54)
