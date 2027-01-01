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

Build the three plots and their labels for a session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `subtitle` | `dynamic` | — | Supporting text below the title. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L197)

<a id="global-global-ui-stats-dashboard-dashboard-src-ui-stats-ml-1738440439"></a>
### _dashboard

```ml
_dashboard
```

Open modeless statistics window, if any.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L58)

<a id="function-function-ui-stats-graph-function-graph-graph-meter-series-overlay-color-minimum-src-ui-stats-ml-1006263224"></a>
### _graph

```ml
function _graph(graph, meter, series, overlay, color, minimum)
```

Draw the grid and scale a primary series and optional overlay together.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `graph` | `dynamic` | — | Plot canvas receiving the drawing commands. |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `series` | `dynamic` | — | Name of the latency or throughput metric to display. |
| `overlay` | `dynamic` | — | Optional SFTP series to draw over aggregate throughput. |
| `color` | `dynamic` | — | Stroke color for the primary series. |
| `minimum` | `dynamic` | — | Lower bound for the graph's vertical scale. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L146)

<a id="function-function-ui-stats-modalidle-function-modalidle-state-src-ui-stats-ml-498847092"></a>
### _modalIdle

```ml
function _modalIdle(state)
```

Keep the transfer callback and statistics plots updating together.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Modal statistics form and transfer callback context. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L273)

<a id="function-function-ui-stats-plot-function-plot-graph-meter-series-limit-color-src-ui-stats-ml-1024332165"></a>
### _plot

```ml
function _plot(graph, meter, series, limit, color)
```

Plot one metric series against the chosen vertical scale.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `graph` | `dynamic` | — | Plot canvas receiving the drawing commands. |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `series` | `dynamic` | — | Name of the latency or throughput metric to display. |
| `limit` | `dynamic` | — | Upper bound of the vertical axis. |
| `color` | `dynamic` | — | Stroke color for the primary series. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L115)

<a id="global-global-ui-stats-requestbytes-requestbytes-src-ui-stats-ml-795831305"></a>
### _requestBytes

```ml
_requestBytes
```

Total incoming MCP request bytes counted for tool calls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L62)

<a id="global-global-ui-stats-responsebytes-responsebytes-src-ui-stats-ml-1378536027"></a>
### _responseBytes

```ml
_responseBytes
```

Total outgoing MCP response bytes counted for tool calls.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L64)

<a id="global-global-ui-stats-toolcalls-toolcalls-src-ui-stats-ml-1150431777"></a>
### _toolCalls

```ml
_toolCalls
```

Number of MCP tool calls counted by this client process.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L60)

<a id="function-function-ui-stats-update-function-update-view-src-ui-stats-ml-1438239088"></a>
### _update

```ml
function _update(view)
```

Refresh statistics labels and graphs for the current measurement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | Statistics dashboard to refresh. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L173)

<a id="function-function-ui-stats-value-function-value-sample-series-src-ui-stats-ml-1523107562"></a>
### _value

```ml
function _value(sample, series)
```

Select latency or one of the recorded rates from a sample.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sample` | `dynamic` | — | One historical measurement from the session meter. |
| `series` | `dynamic` | — | Name of the latency or throughput metric to display. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L101)

<a id="function-function-ui-stats-close-function-close-src-ui-stats-ml-495231"></a>
### close

```ml
function close()
```

Dispose of the active modeless statistics window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L223)

<a id="function-function-ui-stats-closefor-function-closefor-meter-src-ui-stats-ml-469475484"></a>
### closeFor

```ml
function closeFor(meter)
```

Close the statistics view if it belongs to the specified session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L234)

- [ui.stats.Dashboard](Type-ui-stats-dashboard-1470896632.md) — struct
<a id="constant-constant-ui-stats-graph-height-const-graph-height-96-src-ui-stats-ml-437926105"></a>
### GRAPH_HEIGHT

```ml
const GRAPH_HEIGHT = 96
```

Vertical extent of a statistics plot in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L21)

<a id="constant-constant-ui-stats-graph-width-const-graph-width-328-src-ui-stats-ml-1383762015"></a>
### GRAPH_WIDTH

```ml
const GRAPH_WIDTH = 328
```

Horizontal extent of a statistics plot in pixels.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L19)

<a id="constant-constant-ui-stats-grid-const-grid-2b3441-src-ui-stats-ml-272608481"></a>
### GRID

```ml
const GRID = "#2b3441"
```

Color used for graph reference lines.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L23)

<a id="function-function-ui-stats-open-function-open-owner-meter-subtitle-src-ui-stats-ml-1297911907"></a>
### open

```ml
function open(owner, meter, subtitle)
```

Show or reuse a statistics window on the session owner's monitor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `subtitle` | `dynamic` | — | Supporting text below the title. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L243)

<a id="constant-constant-ui-stats-ping-color-const-ping-color-a9b5ff-src-ui-stats-ml-760995240"></a>
### PING_COLOR

```ml
const PING_COLOR = "#a9b5ff"
```

Stroke color for round-trip latency samples.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L25)

<a id="function-function-ui-stats-rate-function-rate-amount-src-ui-stats-ml-170651447"></a>
### rate

```ml
function rate(amount)
```

Format a byte rate as a volume per second.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `amount` | `dynamic` | — | Transfer speed in bytes per second. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L94)

<a id="function-function-ui-stats-recordtoolcall-function-recordtoolcall-incoming-outgoing-src-ui-stats-ml-1418092137"></a>
### recordToolCall

```ml
function recordToolCall(incoming, outgoing)
```

Accumulate the request and response byte counts for one tool call.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `incoming` | `dynamic` | — | Size of the incoming tool request in bytes. |
| `outgoing` | `dynamic` | — | Size of the tool response in bytes. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L69)

<a id="constant-constant-ui-stats-sftp-color-const-sftp-color-7addad-src-ui-stats-ml-1651235492"></a>
### SFTP_COLOR

```ml
const SFTP_COLOR = "#7addad"
```

Overlay color distinguishing file transfers from total traffic.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L29)

<a id="function-function-ui-stats-showduringtransfer-function-showduringtransfer-owner-meter-subtitle-idle-context-src-ui-stats-ml-782871252"></a>
### showDuringTransfer

```ml
function showDuringTransfer(owner, meter, subtitle, idle, context)
```

Display statistics modally while allowing an SFTP job to progress.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `owner` | `dynamic` | — | Window that owns the dialog. |
| `meter` | `dynamic` | — | Session meter shared by the terminal and file transfers. |
| `subtitle` | `dynamic` | — | Supporting text below the title. |
| `idle` | `dynamic` | — | Transfer progress callback to run between redraws. |
| `context` | `dynamic` | — | Browser state passed to the transfer callback. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L286)

<a id="function-function-ui-stats-tick-function-tick-src-ui-stats-ml-953925179"></a>
### tick

```ml
function tick()
```

Refresh the modeless dashboard while it remains open.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L264)

<a id="constant-constant-ui-stats-total-color-const-total-color-6b9fff-src-ui-stats-ml-1854507606"></a>
### TOTAL_COLOR

```ml
const TOTAL_COLOR = "#6b9fff"
```

Stroke color for aggregate traffic rates.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L27)

<a id="function-function-ui-stats-volume-function-volume-amount-src-ui-stats-ml-593967415"></a>
### volume

```ml
function volume(amount)
```

Format a byte count with an appropriate size unit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `amount` | `dynamic` | — | Number of bytes to format. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/stats.ml#L81)
