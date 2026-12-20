# Metrics

[Home](README.md)

Static metrics are calculated from target-specific preprocessed MiniLang files inside the configured source roots. External imported modules, generated documentation, and excluded paths are not measured.

## Project summary

| Metric | Value |
| --- | ---: |
| Blank lines | 1138 |
| Clone groups | 192 |
| Cognitive complexity | 3347 (maximum per function: 112) |
| Comment lines | 3162 |
| Cyclomatic complexity | 3170 (average: 4.84, maximum: 59) |
| Documentation coverage | 100% (1131 of 1131 documentation items) |
| Duplicated lines | 1144 (10.69%) |
| Files | 30 |
| Functions | 655 |
| Maintainability index | 4.11 / 100 |
| Physical lines | 14994 |
| Source lines | 10705 |
| Statements | 8405 |

## Documentation coverage

Coverage is split by documentation contract so strong API summaries cannot hide undocumented parameters or data members.

| Category | Documented | Total | Coverage |
| --- | ---: | ---: | ---: |
| API declarations | 256 | 256 | 100% |
| Constants | 14 | 14 | 100% |
| Enum variants | 0 | 0 | 100% |
| Fields | 359 | 359 | 100% |
| Globals | 63 | 63 | 100% |
| Overall | 1131 | 1131 | 100% |
| Parameters | 439 | 439 | 100% |

## Halstead metrics

| Distinct operators | Distinct operands | Total operators | Total operands | Vocabulary | Length | Volume | Difficulty | Effort | Estimated defects |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 51 | 3291 | 47216 | 36047 | 3342 | 83263 | 974717.98 | 279.31 | 272245306.37 | 324.91 |

## Files

| File | SLOC | Functions | Cyclomatic total / avg / max | Cognitive total / max | Duplication | Halstead volume | MI |
| --- | ---: | ---: | --- | --- | --- | ---: | ---: |
| [`src/app/channel.ml`](File-src-app-channel-ml-397047760.md) | 149 | 14 | 48 / 3.43 / 13 | 44 / 22 | 0 (0%) | 6476.57 | 19.45 |
| [`src/app/main.ml`](File-src-app-main-ml-856546038.md) | 4 | 1 | 1 / 1 / 1 | 0 / 0 | 0 (0%) | 76.15 | 73.56 |
| [`src/app/probe.ml`](File-src-app-probe-ml-909885535.md) | 91 | 7 | 59 / 8.43 / 16 | 61 / 15 | 0 (0%) | 6506.45 | 22.63 |
| [`src/app/sudopolicy.ml`](File-src-app-sudopolicy-ml-284352244.md) | 167 | 20 | 100 / 5 / 18 | 95 / 26 | 0 (0%) | 9458.32 | 10.22 |
| [`src/log/sessionlog.ml`](File-src-log-sessionlog-ml-149548410.md) | 192 | 9 | 49 / 5.44 / 15 | 51 / 21 | 0 (0%) | 10509.42 | 15.44 |
| [`src/mcp/bridge.ml`](File-src-mcp-bridge-ml-327773421.md) | 73 | 4 | 22 / 5.5 / 9 | 24 / 14 | 0 (0%) | 3586.48 | 31.5 |
| [`src/mcp/main.ml`](File-src-mcp-main-ml-1259059525.md) | 4 | 1 | 1 / 1 / 1 | 0 / 0 | 0 (0%) | 70.31 | 73.8 |
| [`src/mcp/pipe.ml`](File-src-mcp-pipe-ml-981777458.md) | 191 | 16 | 53 / 3.31 / 9 | 60 / 22 | 0 (0%) | 9815.36 | 15.16 |
| [`src/mcp/protocol.ml`](File-src-mcp-protocol-ml-2110800522.md) | 158 | 15 | 27 / 1.8 / 8 | 14 / 9 | 0 (0%) | 8782.24 | 20.79 |
| [`src/ssh/auth.ml`](File-src-ssh-auth-ml-540181426.md) | 212 | 18 | 87 / 4.83 / 16 | 96 / 25 | 8 (3.77%) | 13509.05 | 8.63 |
| [`src/ssh/clientkey.ml`](File-src-ssh-clientkey-ml-881228504.md) | 71 | 8 | 27 / 3.38 / 10 | 19 / 9 | 9 (12.68%) | 3831.47 | 30.89 |
| [`src/ssh/hostkey.ml`](File-src-ssh-hostkey-ml-1577477113.md) | 147 | 10 | 66 / 6.6 / 21 | 71 / 33 | 17 (11.56%) | 8771.84 | 16.24 |
| [`src/ssh/session.ml`](File-src-ssh-session-ml-550306554.md) | 308 | 17 | 113 / 6.65 / 23 | 166 / 48 | 8 (2.6%) | 19451.03 | 0.48 |
| [`src/ssh/transport.ml`](File-src-ssh-transport-ml-815528325.md) | 339 | 18 | 116 / 6.44 / 38 | 118 / 39 | 8 (2.36%) | 23879.71 | 0 |
| [`src/ssh/wire.ml`](File-src-ssh-wire-ml-1784833683.md) | 131 | 22 | 49 / 2.23 / 6 | 27 / 5 | 8 (6.11%) | 6069.96 | 20.73 |
| [`src/storage/hostkeys.ml`](File-src-storage-hostkeys-ml-2088291033.md) | 59 | 5 | 17 / 3.4 / 5 | 14 / 6 | 9 (15.25%) | 3151.41 | 34.59 |
| [`src/storage/keys.ml`](File-src-storage-keys-ml-1654973639.md) | 133 | 13 | 41 / 3.15 / 10 | 37 / 16 | 18 (13.53%) | 8660.28 | 20.59 |
| [`src/storage/profiles.ml`](File-src-storage-profiles-ml-1275066173.md) | 114 | 13 | 31 / 2.38 / 8 | 25 / 14 | 9 (7.89%) | 6888.16 | 24.09 |
| [`src/storage/sqlite.ml`](File-src-storage-sqlite-ml-92013215.md) | 195 | 23 | 49 / 2.13 / 6 | 33 / 8 | 0 (0%) | 11666.55 | 14.98 |
| [`src/terminal/vt.ml`](File-src-terminal-vt-ml-1987677264.md) | 793 | 40 | 309 / 7.73 / 56 | 405 / 89 | 12 (1.51%) | 45668.33 | 0 |
| [`src/tools/logdump.ml`](File-src-tools-logdump-ml-1680894957.md) | 45 | 2 | 11 / 5.5 / 8 | 9 / 7 | 0 (0%) | 1869.05 | 39.55 |
| [`src/ui/app.ml`](File-src-ui-app-ml-813605403.md) | 2470 | 124 | 642 / 5.18 / 39 | 684 / 66 | 79 (3.2%) | 182437.03 | 0 |
| [`src/ui/button.ml`](File-src-ui-button-ml-376236744.md) | 327 | 20 | 74 / 3.7 / 17 | 61 / 21 | 92 (28.13%) | 20412.79 | 5.02 |
| [`src/ui/chrome.ml`](File-src-ui-chrome-ml-243430954.md) | 548 | 32 | 140 / 4.38 / 30 | 133 / 41 | 137 (25%) | 39836.29 | 0 |
| [`src/ui/form.ml`](File-src-ui-form-ml-1023373182.md) | 821 | 48 | 202 / 4.21 / 18 | 192 / 29 | 141 (17.17%) | 63212.92 | 0 |
| [`src/ui/prompt.ml`](File-src-ui-prompt-ml-211496722.md) | 358 | 18 | 73 / 4.06 / 11 | 67 / 16 | 163 (45.53%) | 26346.45 | 3.52 |
| [`src/ui/table.ml`](File-src-ui-table-ml-2035537134.md) | 716 | 34 | 222 / 6.53 / 43 | 255 / 82 | 115 (16.06%) | 55721.75 | 0 |
| [`src/ui/terminal.ml`](File-src-ui-terminal-ml-503677160.md) | 1108 | 57 | 371 / 6.51 / 59 | 442 / 112 | 137 (12.36%) | 77815.95 | 0 |
| [`src/ui/unlock.ml`](File-src-ui-unlock-ml-1263041860.md) | 397 | 17 | 83 / 4.88 / 13 | 81 / 17 | 165 (41.56%) | 29751.76 | 0.82 |
| [`src/vault/vault.ml`](File-src-vault-vault-ml-1920187336.md) | 384 | 29 | 87 / 3 / 9 | 63 / 11 | 9 (2.34%) | 21276.79 | 1.62 |

## Functions

| Function | Location | LOC | Statements | Cyclomatic | Cognitive | Max nesting | Halstead volume | MI |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [`app.channel.dispose`](File-src-app-channel-ml-397047760.md#function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739) | `src/app/channel.ml:228` | 7 | 7 | 3 | 2 | 1 | 160 | 65.73 |
| [`app.channel.errorMessage`](File-src-app-channel-ml-397047760.md#function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293) | `src/app/channel.ml:159` | 4 | 3 | 2 | 1 | 1 | 76.15 | 73.42 |
| [`app.channel.feed`](File-src-app-channel-ml-397047760.md#function-function-app-channel-feed-function-feed-sess-src-app-channel-ml-38866469) | `src/app/channel.ml:125` | 11 | 8 | 3 | 2 | 1 | 258.52 | 59.99 |
| [`app.channel.isOpen`](File-src-app-channel-ml-397047760.md#function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605) | `src/app/channel.ml:166` | 4 | 3 | 2 | 1 | 1 | 88 | 72.98 |
| [`app.channel.pending`](File-src-app-channel-ml-397047760.md#function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243) | `src/app/channel.ml:192` | 4 | 3 | 2 | 1 | 1 | 100 | 72.59 |
| [`app.channel.resize`](File-src-app-channel-ml-397047760.md#function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101) | `src/app/channel.ml:201` | 8 | 8 | 3 | 2 | 1 | 288.85 | 62.67 |
| [`app.channel.send`](File-src-app-channel-ml-397047760.md#function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545) | `src/app/channel.ml:181` | 7 | 8 | 4 | 3 | 1 | 323.33 | 63.45 |
| [`app.channel.start`](File-src-app-channel-ml-397047760.md#function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602) | `src/app/channel.ml:104` | 15 | 16 | 6 | 5 | 1 | 683.71 | 53.69 |
| [`app.channel.state`](File-src-app-channel-ml-397047760.md#function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999) | `src/app/channel.ml:152` | 4 | 3 | 2 | 1 | 1 | 74.01 | 73.51 |
| [`app.channel.takeEvents`](File-src-app-channel-ml-397047760.md#function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877) | `src/app/channel.ml:140` | 9 | 7 | 2 | 1 | 1 | 175.14 | 63.21 |
| [`app.probe.fromBanner`](File-src-app-probe-ml-909885535.md#function-function-app-probe-frombanner-function-frombanner-serverversion-src-app-probe-ml-322120616) | `src/app/probe.ml:86` | 13 | 20 | 12 | 11 | 1 | 1043.1 | 52.95 |
| [`app.probe.fromLoginText`](File-src-app-probe-ml-909885535.md#function-function-app-probe-fromlogintext-function-fromlogintext-text-src-app-probe-ml-139738130) | `src/app/probe.ml:117` | 15 | 14 | 8 | 12 | 3 | 948.89 | 52.42 |
| [`app.sudopolicy.allowed`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-allowed-function-allowed-allowlist-command-src-app-sudopolicy-ml-1484201619) | `src/app/sudopolicy.ml:216` | 14 | 16 | 7 | 9 | 2 | 485.51 | 55.25 |
| [`app.sudopolicy.countdown`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-countdown-function-countdown-now-until-src-app-sudopolicy-ml-1765158991) | `src/app/sudopolicy.ml:250` | 6 | 6 | 4 | 3 | 1 | 310.91 | 65.03 |
| [`app.sudopolicy.isPromptLine`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-ispromptline-function-ispromptline-text-src-app-sudopolicy-ml-1174683120) | `src/app/sudopolicy.ml:180` | 12 | 18 | 12 | 11 | 1 | 787.19 | 54.57 |
| [`app.sudopolicy.mask`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-mask-function-mask-text-secret-src-app-sudopolicy-ml-1789650852) | `src/app/sudopolicy.ml:235` | 5 | 5 | 4 | 3 | 1 | 230.7 | 67.67 |
| [`app.sudopolicy.modeFromIndex`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-modefromindex-function-modefromindex-index-src-app-sudopolicy-ml-1446445981) | `src/app/sudopolicy.ml:21` | 5 | 5 | 3 | 2 | 1 | 105.49 | 70.18 |
| [`app.sudopolicy.modeIndex`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-modeindex-function-modeindex-mode-src-app-sudopolicy-ml-964280070) | `src/app/sudopolicy.ml:29` | 5 | 5 | 3 | 2 | 1 | 105.49 | 70.18 |
| [`app.sudopolicy.passwordPromptPending`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-passwordpromptpending-function-passwordpromptpending-expectat-cursorline-src-app-sudopolicy-ml-249495201) | `src/app/sudopolicy.ml:199` | 4 | 3 | 3 | 2 | 1 | 127.44 | 71.72 |
| [`app.sudopolicy.sudoTarget`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-sudotarget-function-sudotarget-line-src-app-sudopolicy-ml-1846653763) | `src/app/sudopolicy.ml:160` | 8 | 7 | 5 | 5 | 2 | 258.52 | 62.74 |
| [`app.sudopolicy.windowIndex`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-windowindex-function-windowindex-seconds-src-app-sudopolicy-ml-586622072) | `src/app/sudopolicy.ml:54` | 6 | 7 | 5 | 4 | 1 | 185.84 | 66.46 |
| [`app.sudopolicy.windowSeconds`](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-windowseconds-function-windowseconds-index-src-app-sudopolicy-ml-1648876033) | `src/app/sudopolicy.ml:45` | 6 | 7 | 4 | 3 | 1 | 147.15 | 67.31 |
| [`log.sessionlog.append`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-append-function-append-log-kind-text-src-log-sessionlog-ml-1311804390) | `src/log/sessionlog.ml:101` | 26 | 24 | 8 | 7 | 1 | 1409.23 | 46.01 |
| [`log.sessionlog.close`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-close-function-close-log-src-log-sessionlog-ml-753011337) | `src/log/sessionlog.ml:266` | 6 | 6 | 3 | 2 | 1 | 166.8 | 67.06 |
| [`log.sessionlog.open`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-open-function-open-v-sessionid-path-src-log-sessionlog-ml-105102693) | `src/log/sessionlog.ml:84` | 11 | 8 | 6 | 5 | 1 | 484.26 | 57.68 |
| [`log.sessionlog.read`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-read-function-read-v-sessionid-path-src-log-sessionlog-ml-1250748361) | `src/log/sessionlog.ml:212` | 37 | 31 | 10 | 13 | 2 | 1814.06 | 41.63 |
| [`log.sessionlog.rekey`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rekey-function-rekey-v-sessionid-path-outpath-newmasterkey-newsalt-src-log-sessionlog-ml-356373459) | `src/log/sessionlog.ml:138` | 68 | 58 | 15 | 21 | 2 | 3380.22 | 33.3 |
| [`mcp.bridge._clientOrConnect`](File-src-mcp-bridge-ml-327773421.md#function-function-mcp-bridge-clientorconnect-function-clientorconnect-src-mcp-bridge-ml-12421161) | `src/mcp/bridge.ml:41` | 12 | 10 | 3 | 2 | 1 | 252.17 | 59.24 |
| [`mcp.bridge.serve`](File-src-mcp-bridge-ml-327773421.md#function-function-mcp-bridge-serve-function-serve-src-mcp-bridge-ml-673107435) | `src/mcp/bridge.ml:89` | 21 | 20 | 9 | 14 | 3 | 822.08 | 49.54 |
| [`mcp.pipe.connect`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-connect-function-connect-pipename-src-mcp-pipe-ml-1532367060) | `src/mcp/pipe.ml:267` | 15 | 9 | 7 | 9 | 3 | 525 | 54.36 |
| [`mcp.pipe.disconnect`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-disconnect-function-disconnect-client-src-mcp-pipe-ml-1214089048) | `src/mcp/pipe.ml:296` | 5 | 4 | 2 | 1 | 1 | 93.77 | 70.68 |
| [`mcp.pipe.exchange`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-exchange-function-exchange-client-line-src-mcp-pipe-ml-1980438042) | `src/mcp/pipe.ml:286` | 7 | 8 | 4 | 3 | 1 | 304.31 | 63.64 |
| [`mcp.pipe.readLine`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-readline-function-readline-handle-src-mcp-pipe-ml-509092111) | `src/mcp/pipe.ml:241` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`mcp.pipe.respond`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-respond-function-respond-request-text-src-mcp-pipe-ml-399136979) | `src/mcp/pipe.ml:233` | 5 | 4 | 2 | 1 | 1 | 114.45 | 70.07 |
| [`mcp.pipe.start`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-start-function-start-pipename-src-mcp-pipe-ml-1760897848) | `src/mcp/pipe.ml:191` | 29 | 22 | 7 | 6 | 1 | 1142.31 | 45.75 |
| [`mcp.pipe.stop`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-stop-function-stop-server-src-mcp-pipe-ml-1953952312) | `src/mcp/pipe.ml:254` | 8 | 8 | 3 | 2 | 1 | 260.06 | 62.99 |
| [`mcp.pipe.take`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-take-function-take-server-src-mcp-pipe-ml-1681340844) | `src/mcp/pipe.ml:223` | 6 | 6 | 3 | 2 | 1 | 165.67 | 67.08 |
| [`mcp.pipe.writeLine`](File-src-mcp-pipe-ml-981777458.md#function-function-mcp-pipe-writeline-function-writeline-handle-text-src-mcp-pipe-ml-1339753544) | `src/mcp/pipe.ml:248` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`mcp.protocol.argumentInt`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumentint-function-argumentint-call-key-fallback-src-mcp-protocol-ml-1669222584) | `src/mcp/protocol.ml:239` | 5 | 4 | 2 | 1 | 1 | 137.61 | 69.51 |
| [`mcp.protocol.argumentText`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumenttext-function-argumenttext-call-key-src-mcp-protocol-ml-325645118) | `src/mcp/protocol.ml:248` | 5 | 4 | 2 | 1 | 1 | 129.27 | 69.7 |
| [`mcp.protocol.failure`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-failure-function-failure-id-code-message-src-mcp-protocol-ml-1039291810) | `src/mcp/protocol.ml:111` | 8 | 6 | 1 | 0 | 0 | 261.34 | 63.24 |
| [`mcp.protocol.initializeResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-initializeresult-function-initializeresult-src-mcp-protocol-ml-756946157) | `src/mcp/protocol.ml:121` | 12 | 10 | 1 | 0 | 0 | 413.3 | 58.01 |
| [`mcp.protocol.ok`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-ok-function-ok-id-result-src-mcp-protocol-ml-706142269) | `src/mcp/protocol.ml:101` | 5 | 3 | 1 | 0 | 0 | 122.62 | 69.99 |
| [`mcp.protocol.parse`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-parse-function-parse-line-src-mcp-protocol-ml-181401385) | `src/mcp/protocol.ml:65` | 20 | 21 | 8 | 9 | 2 | 894.71 | 49.88 |
| [`mcp.protocol.textResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-textresult-function-textresult-text-iserror-src-mcp-protocol-ml-334853958) | `src/mcp/protocol.ml:218` | 9 | 7 | 1 | 0 | 0 | 284.98 | 61.86 |
| [`mcp.protocol.tools`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-tools-function-tools-src-mcp-protocol-ml-845819639) | `src/mcp/protocol.ml:159` | 28 | 26 | 1 | 0 | 0 | 1969.31 | 45.23 |
| [`mcp.protocol.toolsResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-toolsresult-function-toolsresult-src-mcp-protocol-ml-1505917473) | `src/mcp/protocol.ml:208` | 5 | 3 | 1 | 0 | 0 | 108 | 70.38 |
| [`ssh.auth.login`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-login-function-login-t-user-privatekey-publickey-src-ssh-auth-ml-954946890) | `src/ssh/auth.ml:160` | 10 | 13 | 8 | 7 | 1 | 712.55 | 57.13 |
| [`ssh.auth.password`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-password-function-password-t-user-secret-src-ssh-auth-ml-577334674) | `src/ssh/auth.ml:137` | 6 | 6 | 4 | 3 | 1 | 282.03 | 65.33 |
| [`ssh.auth.passwordOffered`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordoffered-function-passwordoffered-methods-src-ssh-auth-ml-937355177) | `src/ssh/auth.ml:183` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.auth.passwordOn`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordon-function-passwordon-t-user-secret-src-ssh-auth-ml-387327958) | `src/ssh/auth.ml:176` | 4 | 3 | 3 | 2 | 1 | 187.3 | 70.55 |
| [`ssh.clientkey.close`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-close-function-close-key-src-ssh-clientkey-ml-1347637910) | `src/ssh/clientkey.ml:119` | 6 | 6 | 3 | 2 | 1 | 214.05 | 66.3 |
| [`ssh.clientkey.fingerprint`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-fingerprint-function-fingerprint-blob-src-ssh-clientkey-ml-1407596340) | `src/ssh/clientkey.ml:60` | 9 | 7 | 3 | 2 | 1 | 335 | 61.1 |
| [`ssh.clientkey.generate`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-generate-function-generate-label-comment-src-ssh-clientkey-ml-1183925817) | `src/ssh/clientkey.ml:73` | 8 | 9 | 4 | 3 | 1 | 412.18 | 61.45 |
| [`ssh.clientkey.publicPoint`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-publicpoint-function-publicpoint-blob-src-ssh-clientkey-ml-1688639710) | `src/ssh/clientkey.ml:101` | 15 | 16 | 10 | 9 | 1 | 844.3 | 52.51 |
| [`ssh.hostkey.describe`](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-describe-function-describe-blob-src-ssh-hostkey-ml-238493490) | `src/ssh/hostkey.ml:75` | 6 | 5 | 2 | 1 | 1 | 209.59 | 66.5 |
| [`ssh.hostkey.verify`](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-verify-function-verify-keyblob-signatureblob-data-src-ssh-hostkey-ml-1048210820) | `src/ssh/hostkey.ml:153` | 45 | 50 | 21 | 33 | 2 | 2457.59 | 37.37 |
| [`ssh.session.close`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-close-function-close-ch-src-ssh-session-ml-608176508) | `src/ssh/session.ml:424` | 7 | 6 | 3 | 2 | 1 | 274.02 | 64.09 |
| [`ssh.session.open`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-open-function-open-t-src-ssh-session-ml-745445997) | `src/ssh/session.ml:120` | 43 | 45 | 19 | 34 | 3 | 2638.32 | 37.86 |
| [`ssh.session.pendingBytes`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-pendingbytes-function-pendingbytes-ch-src-ssh-session-ml-1649280324) | `src/ssh/session.ml:321` | 4 | 3 | 2 | 1 | 1 | 89.86 | 72.92 |
| [`ssh.session.read`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-read-function-read-ch-src-ssh-session-ml-1022205892) | `src/ssh/session.ml:329` | 78 | 68 | 23 | 48 | 3 | 3739.51 | 30.62 |
| [`ssh.session.requestPty`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestpty-function-requestpty-ch-term-columns-rows-src-ssh-session-ml-604043432) | `src/ssh/session.ml:196` | 19 | 24 | 10 | 16 | 2 | 1294 | 48.97 |
| [`ssh.session.requestShell`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestshell-function-requestshell-ch-src-ssh-session-ml-1972401256) | `src/ssh/session.ml:218` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.session.resize`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-resize-function-resize-ch-columns-rows-src-ssh-session-ml-973984098) | `src/ssh/session.ml:262` | 5 | 3 | 1 | 0 | 0 | 394.84 | 66.44 |
| [`ssh.transport.close`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177) | `src/ssh/transport.ml:444` | 10 | 13 | 7 | 6 | 1 | 546.81 | 58.07 |
| [`ssh.transport.connect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-src-ssh-transport-ml-1917383764) | `src/ssh/transport.ml:329` | 92 | 111 | 38 | 39 | 2 | 6964.33 | 25.14 |
| [`ssh.transport.receive`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971) | `src/ssh/transport.ml:457` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`ssh.wire.bool`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-bool-function-bool-value-src-ssh-wire-ml-113951798) | `src/ssh/wire.ml:78` | 4 | 3 | 2 | 1 | 1 | 78.87 | 73.32 |
| [`ssh.wire.byte`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-byte-function-byte-value-src-ssh-wire-ml-1094924454) | `src/ssh/wire.ml:70` | 5 | 3 | 1 | 0 | 0 | 102.19 | 70.55 |
| [`ssh.wire.mpint`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-mpint-function-mpint-raw-src-ssh-wire-ml-1757511315) | `src/ssh/wire.ml:106` | 11 | 11 | 6 | 5 | 1 | 549.45 | 57.29 |
| [`ssh.wire.mpintBytes`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-mpintbytes-function-mpintbytes-r-src-ssh-wire-ml-1928185363) | `src/ssh/wire.ml:206` | 9 | 7 | 4 | 3 | 1 | 302.86 | 61.27 |
| [`ssh.wire.nameList`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-namelist-function-namelist-names-src-ssh-wire-ml-1920781201) | `src/ssh/wire.ml:99` | 3 | 1 | 1 | 0 | 0 | 70.31 | 76.52 |
| [`ssh.wire.readBool`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readbool-function-readbool-r-src-ssh-wire-ml-274664423) | `src/ssh/wire.ml:169` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.wire.readByte`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readbyte-function-readbyte-r-src-ssh-wire-ml-1578333635) | `src/ssh/wire.ml:143` | 6 | 5 | 2 | 1 | 1 | 191.76 | 66.77 |
| [`ssh.wire.reader`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-reader-function-reader-data-src-ssh-wire-ml-194354389) | `src/ssh/wire.ml:120` | 4 | 3 | 2 | 1 | 1 | 118.54 | 72.08 |
| [`ssh.wire.readNameList`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readnamelist-function-readnamelist-r-src-ssh-wire-ml-1115980915) | `src/ssh/wire.ml:191` | 6 | 6 | 3 | 2 | 1 | 199.04 | 66.52 |
| [`ssh.wire.readString`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readstring-function-readstring-r-src-ssh-wire-ml-607944827) | `src/ssh/wire.ml:175` | 5 | 4 | 2 | 1 | 1 | 145.95 | 69.33 |
| [`ssh.wire.readText`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readtext-function-readtext-r-src-ssh-wire-ml-878266915) | `src/ssh/wire.ml:183` | 5 | 4 | 2 | 1 | 1 | 133.44 | 69.6 |
| [`ssh.wire.readU32`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readu32-function-readu32-r-src-ssh-wire-ml-2133301795) | `src/ssh/wire.ml:152` | 6 | 5 | 2 | 1 | 1 | 212.61 | 66.46 |
| [`ssh.wire.remaining`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-remaining-function-remaining-r-src-ssh-wire-ml-1573754107) | `src/ssh/wire.ml:127` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`ssh.wire.string`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-string-function-string-data-src-ssh-wire-ml-1266356837) | `src/ssh/wire.ml:85` | 5 | 5 | 3 | 2 | 1 | 210.83 | 68.08 |
| [`ssh.wire.text`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-text-function-text-value-src-ssh-wire-ml-8868418) | `src/ssh/wire.ml:93` | 3 | 1 | 1 | 0 | 0 | 47.55 | 77.71 |
| [`ssh.wire.u32`](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-u32-function-u32-value-src-ssh-wire-ml-1431105286) | `src/ssh/wire.ml:49` | 8 | 5 | 4 | 3 | 1 | 237.74 | 63.12 |
| [`storage.hostkeys.list`](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-list-function-list-v-src-storage-hostkeys-ml-213908727) | `src/storage/hostkeys.ml:88` | 16 | 14 | 5 | 6 | 2 | 666.49 | 53.29 |
| [`storage.hostkeys.lookup`](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-lookup-function-lookup-v-host-port-src-storage-hostkeys-ml-1731997764) | `src/storage/hostkeys.ml:38` | 6 | 6 | 3 | 2 | 1 | 388.42 | 64.49 |
| [`storage.hostkeys.remember`](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-remember-function-remember-v-host-port-keytype-fingerprint-src-storage-hostkeys-ml-1686939719) | `src/storage/hostkeys.ml:51` | 16 | 12 | 5 | 4 | 1 | 813.46 | 52.68 |
| [`storage.hostkeys.remove`](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-remove-function-remove-v-host-port-src-storage-hostkeys-ml-13296900) | `src/storage/hostkeys.ml:80` | 5 | 4 | 2 | 1 | 1 | 230.75 | 67.94 |
| [`storage.keys.create`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-create-function-create-v-key-src-storage-keys-ml-241542038) | `src/storage/keys.ml:58` | 16 | 17 | 6 | 5 | 1 | 1236.57 | 51.27 |
| [`storage.keys.fingerprint`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-fingerprint-function-fingerprint-record-src-storage-keys-ml-931067018) | `src/storage/keys.ml:177` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`storage.keys.get`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-get-function-get-v-id-src-storage-keys-ml-601322108) | `src/storage/keys.ml:78` | 6 | 6 | 3 | 2 | 1 | 417.17 | 64.27 |
| [`storage.keys.inUse`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-inuse-function-inuse-v-id-src-storage-keys-ml-1011253040) | `src/storage/keys.ml:194` | 6 | 6 | 3 | 2 | 1 | 286.62 | 65.42 |
| [`storage.keys.list`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-list-function-list-v-src-storage-keys-ml-1128185583) | `src/storage/keys.ml:95` | 16 | 14 | 5 | 6 | 2 | 797.66 | 52.74 |
| [`storage.keys.loadPrivate`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-loadprivate-function-loadprivate-v-id-src-storage-keys-ml-526152146) | `src/storage/keys.ml:116` | 9 | 9 | 3 | 2 | 1 | 533.83 | 59.68 |
| [`storage.keys.publicLine`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-publicline-function-publicline-record-src-storage-keys-ml-612029198) | `src/storage/keys.ml:168` | 6 | 5 | 2 | 1 | 1 | 205.13 | 66.57 |
| [`storage.keys.rekey`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-rekey-function-rekey-v-plan-src-storage-keys-ml-741815178) | `src/storage/keys.ml:130` | 35 | 30 | 10 | 16 | 3 | 1885.85 | 42.04 |
| [`storage.keys.remove`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-remove-function-remove-v-id-src-storage-keys-ml-1331242152) | `src/storage/keys.ml:184` | 5 | 4 | 2 | 1 | 1 | 242.5 | 67.79 |
| [`storage.profiles.create`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-create-function-create-v-name-host-port-username-authmethod-src-storage-profiles-ml-334298852) | `src/storage/profiles.ml:83` | 7 | 5 | 2 | 1 | 1 | 366.61 | 63.34 |
| [`storage.profiles.get`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-get-function-get-v-id-src-storage-profiles-ml-23159896) | `src/storage/profiles.ml:94` | 6 | 6 | 3 | 2 | 1 | 302.21 | 65.25 |
| [`storage.profiles.list`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-list-function-list-v-src-storage-profiles-ml-1383120415) | `src/storage/profiles.ml:111` | 27 | 21 | 8 | 14 | 3 | 1077.76 | 46.47 |
| [`storage.profiles.remove`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-remove-function-remove-v-id-src-storage-profiles-ml-874326332) | `src/storage/profiles.ml:193` | 5 | 4 | 2 | 1 | 1 | 242.5 | 67.79 |
| [`storage.profiles.setAuth`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setauth-function-setauth-v-id-authmethod-keyid-src-storage-profiles-ml-1572350635) | `src/storage/profiles.ml:168` | 6 | 4 | 2 | 1 | 1 | 309.13 | 65.32 |
| [`storage.profiles.setConnectionInfo`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setconnectioninfo-function-setconnectioninfo-v-id-connectedat-osid-osname-fingerprint-src-storage-profiles-ml-2028476372) | `src/storage/profiles.ml:183` | 6 | 4 | 2 | 1 | 1 | 331.93 | 65.1 |
| [`storage.profiles.setSudoPolicy`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setsudopolicy-function-setsudopolicy-v-id-mode-allowlist-windowseconds-src-storage-profiles-ml-1895504837) | `src/storage/profiles.ml:155` | 6 | 4 | 2 | 1 | 1 | 331.93 | 65.1 |
| [`storage.profiles.update`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-update-function-update-v-profile-src-storage-profiles-ml-1266600832) | `src/storage/profiles.ml:142` | 6 | 4 | 2 | 1 | 1 | 512.68 | 63.78 |
| [`storage.sqlite.changes`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-changes-function-changes-db-src-storage-sqlite-ml-469459769) | `src/storage/sqlite.ml:258` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`storage.sqlite.close`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-close-function-close-db-src-storage-sqlite-ml-781388867) | `src/storage/sqlite.ml:139` | 7 | 7 | 3 | 2 | 1 | 168 | 65.58 |
| [`storage.sqlite.columnBlob`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnblob-function-columnblob-stmt-index-src-storage-sqlite-ml-182201915) | `src/storage/sqlite.ml:244` | 11 | 12 | 4 | 3 | 1 | 432.66 | 58.29 |
| [`storage.sqlite.columnInt`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnint-function-columnint-stmt-index-src-storage-sqlite-ml-1907800401) | `src/storage/sqlite.ml:223` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`storage.sqlite.columnText`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntext-function-columntext-stmt-index-src-storage-sqlite-ml-1806795015) | `src/storage/sqlite.ml:230` | 10 | 10 | 3 | 2 | 1 | 407.27 | 59.51 |
| [`storage.sqlite.columnType`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntype-function-columntype-stmt-index-src-storage-sqlite-ml-2053533667) | `src/storage/sqlite.ml:211` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`storage.sqlite.exec`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-exec-function-exec-db-sql-src-storage-sqlite-ml-663612415) | `src/storage/sqlite.ml:150` | 4 | 2 | 1 | 0 | 0 | 161.42 | 71.27 |
| [`storage.sqlite.finalize`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-finalize-function-finalize-stmt-src-storage-sqlite-ml-588523931) | `src/storage/sqlite.ml:201` | 6 | 5 | 2 | 1 | 1 | 124 | 68.1 |
| [`storage.sqlite.lastInsertId`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-lastinsertid-function-lastinsertid-db-src-storage-sqlite-ml-305198923) | `src/storage/sqlite.ml:264` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`storage.sqlite.open`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-open-function-open-path-src-storage-sqlite-ml-840512800) | `src/storage/sqlite.ml:123` | 13 | 11 | 3 | 3 | 2 | 612.02 | 55.78 |
| [`storage.sqlite.prepare`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-prepare-function-prepare-db-sql-src-storage-sqlite-ml-1749141417) | `src/storage/sqlite.ml:158` | 8 | 8 | 3 | 2 | 1 | 512.68 | 60.92 |
| [`storage.sqlite.queryRow`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-queryrow-function-queryrow-db-sql-parameters-src-storage-sqlite-ml-633997743) | `src/storage/sqlite.ml:273` | 25 | 17 | 6 | 8 | 2 | 856.15 | 48.16 |
| [`storage.sqlite.run`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-run-function-run-db-sql-parameters-src-storage-sqlite-ml-1793898965) | `src/storage/sqlite.ml:303` | 7 | 5 | 1 | 0 | 0 | 151.24 | 66.17 |
| [`storage.sqlite.step`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-step-function-step-stmt-src-storage-sqlite-ml-1015103371) | `src/storage/sqlite.ml:193` | 5 | 4 | 3 | 2 | 1 | 195.04 | 68.31 |
| [`terminal.vt.blankCell`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-blankcell-function-blankcell-src-terminal-vt-ml-168442705) | `src/terminal/vt.ml:950` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`terminal.vt.feed`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-feed-function-feed-s-data-src-terminal-vt-ml-1184844878) | `src/terminal/vt.ml:814` | 69 | 48 | 34 | 85 | 5 | 2907.79 | 31.06 |
| [`terminal.vt.glyphText`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-glyphtext-function-glyphtext-cp-src-terminal-vt-ml-1627126980) | `src/terminal/vt.ml:956` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`terminal.vt.historyCell`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-historycell-function-historycell-s-index-col-src-terminal-vt-ml-1711641928) | `src/terminal/vt.ml:942` | 6 | 6 | 5 | 4 | 1 | 284.27 | 65.17 |
| [`terminal.vt.inputBytes`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-inputbytes-function-inputbytes-code-src-terminal-vt-ml-1717691800) | `src/terminal/vt.ml:962` | 18 | 16 | 8 | 7 | 1 | 504.02 | 52.62 |
| [`terminal.vt.line`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-line-function-line-s-row-src-terminal-vt-ml-647164602) | `src/terminal/vt.ml:324` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`terminal.vt.new`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-new-function-new-cols-80-rows-24-src-terminal-vt-ml-936376469) | `src/terminal/vt.ml:134` | 6 | 3 | 1 | 0 | 0 | 470.73 | 64.18 |
| [`terminal.vt.resize`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resize-function-resize-s-cols-rows-src-terminal-vt-ml-295950320) | `src/terminal/vt.ml:890` | 29 | 31 | 11 | 11 | 2 | 1119.18 | 45.27 |
| [`ui.app._aiModeText`](File-src-ui-app-ml-813605403.md#function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149) | `src/ui/app.ml:2452` | 6 | 6 | 3 | 2 | 1 | 112 | 68.27 |
| [`ui.app._clientWidth`](File-src-ui-app-ml-813605403.md#function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211) | `src/ui/app.ml:497` | 4 | 2 | 1 | 0 | 0 | 60.94 | 74.23 |
| [`ui.app._contentRect`](File-src-ui-app-ml-813605403.md#function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091) | `src/ui/app.ml:509` | 10 | 10 | 3 | 2 | 1 | 383.37 | 59.69 |
| [`ui.app._databasePath`](File-src-ui-app-ml-813605403.md#function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185) | `src/ui/app.ml:2909` | 9 | 6 | 3 | 2 | 1 | 260.07 | 61.87 |
| [`ui.app._loadSettings`](File-src-ui-app-ml-813605403.md#function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355) | `src/ui/app.ml:342` | 13 | 12 | 3 | 2 | 1 | 387.74 | 57.17 |
| [`ui.app._logsDirectory`](File-src-ui-app-ml-813605403.md#function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927) | `src/ui/app.ml:1589` | 7 | 6 | 3 | 2 | 1 | 218.72 | 64.78 |
| [`ui.app._mcpPoll`](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171) | `src/ui/app.ml:2878` | 10 | 11 | 4 | 3 | 1 | 423.73 | 59.25 |
| [`ui.app._refreshConnectedClock`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799) | `src/ui/app.ml:1571` | 13 | 15 | 6 | 5 | 1 | 432.43 | 56.44 |
| [`ui.app._tabStates`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851) | `src/ui/app.ml:1423` | 12 | 7 | 3 | 3 | 2 | 204.33 | 59.88 |
| [`ui.app._tabTitles`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499) | `src/ui/app.ml:1412` | 8 | 5 | 2 | 1 | 1 | 133.98 | 65.14 |
| [`ui.app.refreshKeys`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537) | `src/ui/app.ml:920` | 15 | 14 | 4 | 3 | 1 | 566.19 | 54.53 |
| [`ui.app.refreshProfiles`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205) | `src/ui/app.ml:653` | 14 | 13 | 4 | 3 | 1 | 380 | 56.4 |
| [`ui.app.run`](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670) | `src/ui/app.ml:2960` | 105 | 103 | 25 | 36 | 2 | 5795.74 | 26.2 |
| [`ui.app.syncClientSize`](File-src-ui-app-ml-813605403.md#function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931) | `src/ui/app.ml:574` | 11 | 10 | 3 | 2 | 1 | 190.16 | 60.92 |
| [`ui.button.create`](File-src-ui-button-ml-376236744.md#function-function-ui-button-create-function-create-parent-x-y-width-height-text-kind-src-ui-button-ml-546106880) | `src/ui/button.ml:375` | 14 | 14 | 3 | 2 | 1 | 978.33 | 53.66 |
| [`ui.button.destroy`](File-src-ui-button-ml-376236744.md#function-function-ui-button-destroy-function-destroy-state-src-ui-button-ml-187187794) | `src/ui/button.ml:463` | 12 | 9 | 4 | 3 | 1 | 246.38 | 59.17 |
| [`ui.button.move`](File-src-ui-button-ml-376236744.md#function-function-ui-button-move-function-move-state-x-y-width-height-src-ui-button-ml-310145504) | `src/ui/button.ml:436` | 5 | 4 | 2 | 1 | 1 | 184.48 | 68.62 |
| [`ui.button.setText`](File-src-ui-button-ml-376236744.md#function-function-ui-button-settext-function-settext-state-text-src-ui-button-ml-2038455907) | `src/ui/button.ml:395` | 6 | 5 | 2 | 1 | 1 | 148.68 | 67.55 |
| [`ui.button.show`](File-src-ui-button-ml-376236744.md#function-function-ui-button-show-function-show-state-visible-src-ui-button-ml-20342220) | `src/ui/button.ml:445` | 9 | 6 | 3 | 2 | 1 | 181.52 | 62.96 |
| [`ui.button.takeClick`](File-src-ui-button-ml-376236744.md#function-function-ui-button-takeclick-function-takeclick-state-src-ui-button-ml-1110834908) | `src/ui/button.ml:423` | 6 | 6 | 3 | 2 | 1 | 134.89 | 67.71 |
| [`ui.chrome.create`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-create-function-create-parent-x-y-width-height-src-ui-chrome-ml-110318329) | `src/ui/chrome.ml:608` | 18 | 19 | 5 | 4 | 1 | 1931.14 | 48.94 |
| [`ui.chrome.destroy`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-destroy-function-destroy-state-src-ui-chrome-ml-1857039682) | `src/ui/chrome.ml:754` | 18 | 21 | 8 | 7 | 1 | 632.72 | 51.93 |
| [`ui.chrome.headerHeight`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822) | `src/ui/chrome.ml:707` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`ui.chrome.move`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020) | `src/ui/chrome.ml:723` | 8 | 7 | 2 | 1 | 1 | 297.21 | 62.71 |
| [`ui.chrome.setAction`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556) | `src/ui/chrome.ml:661` | 8 | 9 | 4 | 3 | 1 | 257.84 | 62.88 |
| [`ui.chrome.setActive`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976) | `src/ui/chrome.ml:649` | 8 | 8 | 3 | 2 | 1 | 224.01 | 63.44 |
| [`ui.chrome.setStatus`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875) | `src/ui/chrome.ml:674` | 8 | 7 | 2 | 1 | 1 | 226.18 | 63.55 |
| [`ui.chrome.setTabs`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585) | `src/ui/chrome.ml:632` | 13 | 11 | 3 | 2 | 1 | 381.47 | 57.22 |
| [`ui.chrome.statusHeight`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034) | `src/ui/chrome.ml:713` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`ui.chrome.takeClick`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084) | `src/ui/chrome.ml:688` | 6 | 5 | 2 | 1 | 1 | 120 | 68.2 |
| [`ui.chrome.takeMenu`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298) | `src/ui/chrome.ml:698` | 6 | 5 | 2 | 1 | 1 | 122.62 | 68.13 |
| [`ui.form.addButton`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467) | `src/ui/form.ml:1019` | 7 | 7 | 3 | 2 | 1 | 432.43 | 62.7 |
| [`ui.form.alert`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-alert-function-alert-app-owner-title-message-src-ui-form-ml-169573906) | `src/ui/form.ml:1188` | 8 | 7 | 2 | 1 | 1 | 470.4 | 61.32 |
| [`ui.form.ask`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-ask-function-ask-app-owner-state-handler-src-ui-form-ml-1158262366) | `src/ui/form.ml:1092` | 42 | 38 | 18 | 29 | 4 | 1601.45 | 39.73 |
| [`ui.form.combo`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808) | `src/ui/form.ml:927` | 19 | 21 | 7 | 6 | 1 | 1332.93 | 49.28 |
| [`ui.form.comboIndex`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-comboindex-function-comboindex-handle-src-ui-form-ml-899114251) | `src/ui/form.ml:994` | 4 | 3 | 2 | 1 | 1 | 112 | 72.25 |
| [`ui.form.confirm`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirm-function-confirm-app-owner-title-message-oktext-kind-src-ui-form-ml-1830800885) | `src/ui/form.ml:1152` | 9 | 8 | 2 | 1 | 1 | 675.5 | 59.1 |
| [`ui.form.confirmDetail`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirmdetail-function-confirmdetail-app-owner-title-message-detail-oktext-kind-src-ui-form-ml-1069475070) | `src/ui/form.ml:1172` | 10 | 9 | 2 | 1 | 1 | 795.78 | 57.61 |
| [`ui.form.create`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-create-function-create-owner-title-subtitle-width-height-src-ui-form-ml-1168535733) | `src/ui/form.ml:799` | 26 | 30 | 7 | 6 | 1 | 2992.41 | 43.85 |
| [`ui.form.edit`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-src-ui-form-ml-186407047) | `src/ui/form.ml:901` | 18 | 20 | 8 | 8 | 2 | 1138.24 | 50.14 |
| [`ui.form.label`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-label-function-label-state-text-x-y-width-height-kind-src-ui-form-ml-452382967) | `src/ui/form.ml:841` | 6 | 5 | 2 | 1 | 1 | 356.7 | 64.89 |
| [`ui.form.listbox`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023) | `src/ui/form.ml:955` | 11 | 12 | 4 | 3 | 1 | 805.42 | 56.4 |
| [`ui.form.listIndex`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listindex-function-listindex-handle-src-ui-form-ml-656711787) | `src/ui/form.ml:987` | 4 | 3 | 2 | 1 | 1 | 112 | 72.25 |
| [`ui.form.setLabel`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabel-function-setlabel-state-index-text-src-ui-form-ml-225592161) | `src/ui/form.ml:852` | 9 | 9 | 4 | 3 | 1 | 341.32 | 60.91 |
| [`ui.form.setLabelKind`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabelkind-function-setlabelkind-state-index-kind-src-ui-form-ml-567347912) | `src/ui/form.ml:866` | 9 | 9 | 4 | 3 | 1 | 341.32 | 60.91 |
| [`ui.form.setList`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlist-function-setlist-state-handle-items-selected-src-ui-form-ml-771553921) | `src/ui/form.ml:972` | 12 | 9 | 5 | 4 | 1 | 411.2 | 57.48 |
| [`ui.form.showText`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-showtext-function-showtext-app-owner-title-subtitle-content-src-ui-form-ml-62323536) | `src/ui/form.ml:1203` | 8 | 7 | 2 | 1 | 1 | 480.97 | 61.25 |
| [`ui.form.text`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-text-function-text-handle-src-ui-form-ml-1378906175) | `src/ui/form.ml:1001` | 8 | 8 | 3 | 2 | 1 | 296.34 | 62.59 |
| [`ui.form.window`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714) | `src/ui/form.ml:828` | 4 | 3 | 2 | 1 | 1 | 76.15 | 73.42 |
| [`ui.prompt.ask`](File-src-ui-prompt-ml-211496722.md#function-function-ui-prompt-ask-function-ask-app-owner-title-prompt-password-true-src-ui-prompt-ml-1078118027) | `src/ui/prompt.ml:490` | 28 | 29 | 11 | 16 | 3 | 1254.07 | 45.26 |
| [`ui.table.create`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-create-function-create-parent-x-y-width-height-src-ui-table-ml-806072379) | `src/ui/table.ml:859` | 17 | 18 | 5 | 4 | 1 | 1643.75 | 49.97 |
| [`ui.table.destroy`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-destroy-function-destroy-state-src-ui-table-ml-481008750) | `src/ui/table.ml:955` | 10 | 15 | 8 | 7 | 1 | 488.54 | 58.28 |
| [`ui.table.move`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492) | `src/ui/table.ml:923` | 6 | 6 | 3 | 2 | 1 | 236.35 | 66 |
| [`ui.table.selected`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934) | `src/ui/table.ml:897` | 4 | 3 | 2 | 1 | 1 | 79.95 | 73.27 |
| [`ui.table.setRows`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831) | `src/ui/table.ml:880` | 14 | 11 | 5 | 4 | 1 | 527.33 | 55.27 |
| [`ui.table.show`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692) | `src/ui/table.ml:936` | 9 | 6 | 3 | 2 | 1 | 181.52 | 62.96 |
| [`ui.table.takeActivated`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342) | `src/ui/table.ml:910` | 6 | 6 | 3 | 2 | 1 | 134.89 | 67.71 |
| [`ui.terminal._modifiers`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-modifiers-function-modifiers-src-ui-terminal-ml-633514721) | `src/ui/terminal.ml:571` | 9 | 7 | 1 | 0 | 0 | 357.23 | 61.17 |
| [`ui.terminal.create`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-create-function-create-parent-x-y-width-height-src-ui-terminal-ml-1359302613) | `src/ui/terminal.ml:1249` | 17 | 18 | 5 | 4 | 1 | 1205.94 | 50.91 |
| [`ui.terminal.destroy`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-destroy-function-destroy-state-src-ui-terminal-ml-1662725354) | `src/ui/terminal.ml:1445` | 20 | 15 | 6 | 5 | 1 | 437.02 | 52.32 |
| [`ui.terminal.focus`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-focus-function-focus-state-src-ui-terminal-ml-895908398) | `src/ui/terminal.ml:1412` | 7 | 7 | 3 | 2 | 1 | 200.67 | 65.04 |
| [`ui.terminal.move`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-move-function-move-state-x-y-width-height-src-ui-terminal-ml-836148684) | `src/ui/terminal.ml:1430` | 5 | 4 | 2 | 1 | 1 | 184.48 | 68.62 |
| [`ui.terminal.promptLine`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-promptline-function-promptline-state-src-ui-terminal-ml-470787150) | `src/ui/terminal.ml:1306` | 8 | 9 | 5 | 4 | 1 | 286.73 | 62.42 |
| [`ui.terminal.screen`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-screen-function-screen-state-src-ui-terminal-ml-1195927586) | `src/ui/terminal.ml:1297` | 4 | 3 | 2 | 1 | 1 | 74.01 | 73.51 |
| [`ui.terminal.setFont`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-setfont-function-setfont-state-face-size-src-ui-terminal-ml-1398801636) | `src/ui/terminal.ml:1272` | 16 | 17 | 8 | 7 | 1 | 593.88 | 53.24 |
| [`ui.terminal.show`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-show-function-show-state-visible-src-ui-terminal-ml-1215819272) | `src/ui/terminal.ml:1469` | 11 | 9 | 4 | 3 | 1 | 284.98 | 59.56 |
| [`ui.terminal.takeInput`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takeinput-function-takeinput-state-src-ui-terminal-ml-1663774536) | `src/ui/terminal.ml:1388` | 12 | 11 | 4 | 3 | 1 | 371.33 | 57.93 |
| [`ui.terminal.takeSizeDirty`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takesizedirty-function-takesizedirty-state-src-ui-terminal-ml-884722542) | `src/ui/terminal.ml:1403` | 6 | 5 | 2 | 1 | 1 | 112 | 68.41 |
| [`ui.terminal.visibleText`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-visibletext-function-visibletext-state-maxlines-src-ui-terminal-ml-98390853) | `src/ui/terminal.ml:1321` | 51 | 45 | 17 | 24 | 3 | 1862.25 | 37.57 |
| [`ui.terminal.write`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-write-function-write-state-data-src-ui-terminal-ml-300611560) | `src/ui/terminal.ml:1378` | 7 | 6 | 2 | 1 | 1 | 200.67 | 65.17 |
| [`ui.unlock.ask`](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603) | `src/ui/unlock.ml:531` | 31 | 30 | 11 | 16 | 3 | 1382.42 | 44 |
| [`vault.vault.create`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-create-function-create-path-password-src-vault-vault-ml-1286835969) | `src/vault/vault.ml:189` | 34 | 27 | 9 | 8 | 1 | 1624.26 | 42.9 |
| [`vault.vault.getProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getprofilesecret-function-getprofilesecret-vault-profileid-field-src-vault-vault-ml-602463601) | `src/vault/vault.ml:485` | 10 | 10 | 3 | 2 | 1 | 539.11 | 58.66 |
| [`vault.vault.getSetting`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getsetting-function-getsetting-vault-key-fallback-src-vault-vault-ml-1456904206) | `src/vault/vault.ml:520` | 8 | 9 | 5 | 4 | 1 | 435 | 61.15 |
| [`vault.vault.hasProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-hasprofilesecret-function-hasprofilesecret-vault-profileid-field-src-vault-vault-ml-867455025) | `src/vault/vault.ml:500` | 6 | 5 | 2 | 1 | 1 | 304.23 | 65.37 |
| [`vault.vault.lock`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-lock-function-lock-vault-src-vault-vault-ml-1356143581) | `src/vault/vault.ml:277` | 11 | 9 | 3 | 2 | 1 | 313.82 | 59.4 |
| [`vault.vault.openWithKey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-openwithkey-function-openwithkey-key-nonce-sealed-aad-src-vault-vault-ml-1999980015) | `src/vault/vault.ml:328` | 3 | 1 | 1 | 0 | 0 | 124 | 74.8 |
| [`vault.vault.planPasswordChange`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-planpasswordchange-function-planpasswordchange-vault-currentpassword-newpassword-src-vault-vault-ml-86900870) | `src/vault/vault.ml:355` | 13 | 10 | 5 | 4 | 1 | 542.84 | 55.88 |
| [`vault.vault.rekeyAbort`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyabort-function-rekeyabort-vault-src-vault-vault-ml-423456021) | `src/vault/vault.ml:448` | 4 | 2 | 1 | 0 | 0 | 85.95 | 73.19 |
| [`vault.vault.rekeyCommit`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeycommit-function-rekeycommit-vault-plan-src-vault-vault-ml-1277612960) | `src/vault/vault.ml:435` | 10 | 9 | 2 | 1 | 1 | 375 | 59.89 |
| [`vault.vault.rekeyMeta`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeymeta-function-rekeymeta-vault-plan-src-vault-vault-ml-93871452) | `src/vault/vault.ml:422` | 8 | 6 | 2 | 1 | 1 | 443.97 | 61.49 |
| [`vault.vault.rekeyProfileSecrets`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyprofilesecrets-function-rekeyprofilesecrets-vault-plan-src-vault-vault-ml-198723126) | `src/vault/vault.ml:383` | 34 | 30 | 8 | 11 | 2 | 1818.76 | 42.69 |
| [`vault.vault.rekeyStart`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeystart-function-rekeystart-vault-src-vault-vault-ml-852908585) | `src/vault/vault.ml:371` | 7 | 7 | 3 | 2 | 1 | 247.59 | 64.4 |
| [`vault.vault.sealWithKey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-sealwithkey-function-sealwithkey-key-plaintext-aad-src-vault-vault-ml-1387470741) | `src/vault/vault.ml:317` | 5 | 3 | 1 | 0 | 0 | 200.67 | 68.5 |
| [`vault.vault.setProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setprofilesecret-function-setprofilesecret-vault-profileid-field-value-src-vault-vault-ml-1640676258) | `src/vault/vault.ml:468` | 12 | 12 | 4 | 3 | 1 | 686.48 | 56.06 |
| [`vault.vault.setSetting`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setsetting-function-setsetting-vault-key-value-src-vault-vault-ml-886656057) | `src/vault/vault.ml:533` | 7 | 7 | 3 | 2 | 1 | 307.67 | 63.74 |
| [`vault.vault.subkey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkey-function-subkey-vault-purpose-src-vault-vault-ml-1751639813) | `src/vault/vault.ml:298` | 5 | 4 | 2 | 1 | 1 | 175.69 | 68.77 |
| [`vault.vault.subkeyWith`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkeywith-function-subkeywith-masterkey-salt-purpose-src-vault-vault-ml-519918106) | `src/vault/vault.ml:309` | 3 | 1 | 1 | 0 | 0 | 105.49 | 75.29 |
| [`vault.vault.unlock`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-unlock-function-unlock-path-password-src-vault-vault-ml-2009542561) | `src/vault/vault.ml:227` | 44 | 37 | 8 | 7 | 1 | 1838.67 | 40.22 |

## Code duplication

A clone group is an exact sequence of 6 normalized, contiguous code lines found more than once. Comments and formatting whitespace are ignored. Duplicated-line totals count overlapping windows only once.

Found 192 clone group(s). At most 192 groups are shown.

<details>
<summary>Clone 1 — 5 occurrences</summary>

    function _slice ( data , start , count )
    if count <= 0 then return bytes ( 0 ) end if
    buf = bytes ( count , 0 )
    for i = 0 to count - 1
    buf [ i ] = data [ start + i ]
    end for

- [`src/ssh/auth.ml:188`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:46`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:68`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:86`](File-src-ssh-transport-ml-815528325.md)
- [`src/ssh/wire.ml:38`](File-src-ssh-wire-ml-1784833683.md)

</details>

<details>
<summary>Clone 2 — 5 occurrences</summary>

    if count <= 0 then return bytes ( 0 ) end if
    buf = bytes ( count , 0 )
    for i = 0 to count - 1
    buf [ i ] = data [ start + i ]
    end for
    return buf

- [`src/ssh/auth.ml:189`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:47`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:69`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:87`](File-src-ssh-transport-ml-815528325.md)
- [`src/ssh/wire.ml:39`](File-src-ssh-wire-ml-1784833683.md)

</details>

<details>
<summary>Clone 3 — 5 occurrences</summary>

    buf = bytes ( count , 0 )
    for i = 0 to count - 1
    buf [ i ] = data [ start + i ]
    end for
    return buf
    end function

- [`src/ssh/auth.ml:190`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:48`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:70`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:88`](File-src-ssh-transport-ml-815528325.md)
- [`src/ssh/wire.ml:40`](File-src-ssh-wire-ml-1784833683.md)

</details>

<details>
<summary>Clone 4 — 2 occurrences</summary>

    function fingerprint ( blob )
    digest = crypto . sha256 ( blob )
    if typeof ( digest ) == "error" then return digest end if
    encoded = base64 . toBase64 ( digest )
    while strings . endsWith ( encoded , "=" )
    encoded = strings . substr ( encoded , 0 , len ( encoded ) - 1 )

- [`src/ssh/clientkey.ml:60`](File-src-ssh-clientkey-ml-881228504.md)
- [`src/ssh/hostkey.ml:83`](File-src-ssh-hostkey-ml-1577477113.md)

</details>

<details>
<summary>Clone 5 — 2 occurrences</summary>

    digest = crypto . sha256 ( blob )
    if typeof ( digest ) == "error" then return digest end if
    encoded = base64 . toBase64 ( digest )
    while strings . endsWith ( encoded , "=" )
    encoded = strings . substr ( encoded , 0 , len ( encoded ) - 1 )
    end while

- [`src/ssh/clientkey.ml:61`](File-src-ssh-clientkey-ml-881228504.md)
- [`src/ssh/hostkey.ml:84`](File-src-ssh-hostkey-ml-1577477113.md)

</details>

<details>
<summary>Clone 6 — 2 occurrences</summary>

    if typeof ( digest ) == "error" then return digest end if
    encoded = base64 . toBase64 ( digest )
    while strings . endsWith ( encoded , "=" )
    encoded = strings . substr ( encoded , 0 , len ( encoded ) - 1 )
    end while
    return "SHA256:" + encoded

- [`src/ssh/clientkey.ml:62`](File-src-ssh-clientkey-ml-881228504.md)
- [`src/ssh/hostkey.ml:85`](File-src-ssh-hostkey-ml-1577477113.md)

</details>

<details>
<summary>Clone 7 — 2 occurrences</summary>

    encoded = base64 . toBase64 ( digest )
    while strings . endsWith ( encoded , "=" )
    encoded = strings . substr ( encoded , 0 , len ( encoded ) - 1 )
    end while
    return "SHA256:" + encoded
    end function

- [`src/ssh/clientkey.ml:63`](File-src-ssh-clientkey-ml-881228504.md)
- [`src/ssh/hostkey.ml:86`](File-src-ssh-hostkey-ml-1577477113.md)

</details>

<details>
<summary>Clone 8 — 3 occurrences</summary>

    if typeof ( stmt ) == "error" then return stmt end if
    items = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )

- [`src/storage/hostkeys.ml:90`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:97`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:113`](File-src-storage-profiles-ml-1275066173.md)

</details>

<details>
<summary>Clone 9 — 3 occurrences</summary>

    items = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc

- [`src/storage/hostkeys.ml:91`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:98`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:114`](File-src-storage-profiles-ml-1275066173.md)

</details>

<details>
<summary>Clone 10 — 5 occurrences</summary>

    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc
    end if

- [`src/storage/hostkeys.ml:92`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:134`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/keys.ml:99`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:115`](File-src-storage-profiles-ml-1275066173.md)
- [`src/vault/vault.ml:387`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 11 — 5 occurrences</summary>

    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc
    end if
    if rc == sqlite . SQLITE_DONE then break end if

- [`src/storage/hostkeys.ml:93`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:100`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/keys.ml:135`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:116`](File-src-storage-profiles-ml-1275066173.md)
- [`src/vault/vault.ml:388`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 12 — 2 occurrences</summary>

    if typeof ( stmt ) == "error" then return stmt end if
    rows = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )

- [`src/storage/keys.ml:132`](File-src-storage-keys-ml-1654973639.md)
- [`src/vault/vault.ml:385`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 13 — 2 occurrences</summary>

    rows = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc

- [`src/storage/keys.ml:133`](File-src-storage-keys-ml-1654973639.md)
- [`src/vault/vault.ml:386`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 14 — 2 occurrences</summary>

    _blankSpan ( s , row , 0 , s . cols )
    row = row + 1
    end while
    s . dirty = true
    return 0
    end function

- [`src/terminal/vt.ml:241`](File-src-terminal-vt-ml-1987677264.md)
- [`src/terminal/vt.ml:266`](File-src-terminal-vt-ml-1987677264.md)

</details>

<details>
<summary>Clone 15 — 3 occurrences</summary>

    global _profileList
    global _hint
    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete

- [`src/ui/app.ml:1457`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2921`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:523`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 16 — 3 occurrences</summary>

    global _hint
    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys

- [`src/ui/app.ml:1458`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2922`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:524`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 17 — 2 occurrences</summary>

    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi

- [`src/ui/app.ml:1459`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2923`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 18 — 2 occurrences</summary>

    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings

- [`src/ui/app.ml:1460`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2924`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 19 — 2 occurrences</summary>

    if tab is void then return 0 end if
    profile = _profileById ( tab . profileId )
    if profile is void then
    _setStatus ( "Zu diesem Tab gibt es kein Profil mehr - bitte neu anlegen." , "error" )
    return 0
    end if

- [`src/ui/app.ml:2012`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2027`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 20 — 2 occurrences</summary>

    if not tab . closed then
    appsession . dispose ( tab . sess )
    tab . sess = void
    tab . closed = true
    try ( sessionlog . append ( tab . log , "event" , "disconnect" ) )
    _flushLog ( tab , true )

- [`src/ui/app.ml:2039`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2067`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 21 — 2 occurrences</summary>

    appsession . dispose ( tab . sess )
    tab . sess = void
    tab . closed = true
    try ( sessionlog . append ( tab . log , "event" , "disconnect" ) )
    _flushLog ( tab , true )
    _closeLog ( tab )

- [`src/ui/app.ml:2040`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2068`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 22 — 2 occurrences</summary>

    tab . sess = void
    tab . closed = true
    try ( sessionlog . append ( tab . log , "event" , "disconnect" ) )
    _flushLog ( tab , true )
    _closeLog ( tab )
    end if

- [`src/ui/app.ml:2041`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2069`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 23 — 2 occurrences</summary>

    i = 0
    while i < len ( values )
    if values [ i ] == value then return i end if
    i = i + 1
    end while
    return 0

- [`src/ui/app.ml:386`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:396`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 24 — 2 occurrences</summary>

    while i < len ( values )
    if values [ i ] == value then return i end if
    i = i + 1
    end while
    return 0
    end function

- [`src/ui/app.ml:387`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:397`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 25 — 2 occurrences</summary>

    index = darkform . listIndex ( form . list )
    if index < 0 or index >= len ( form . items ) then
    _keyStatus ( form , "Bitte zuerst einen Schlüssel auswählen." , "error" )
    return ""
    end if
    record = form . items [ index ]

- [`src/ui/app.ml:974`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:989`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 26 — 7 occurrences</summary>

    function _writeU32LE ( buf , off , value )
    buf [ off ] = value & 255
    buf [ off + 1 ] = ( value >> 8 ) & 255
    buf [ off + 2 ] = ( value >> 16 ) & 255
    buf [ off + 3 ] = ( value >> 24 ) & 255
    return buf

- [`src/ui/button.ml:142`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:215`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:353`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:200`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:216`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:288`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:217`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 27 — 7 occurrences</summary>

    buf [ off ] = value & 255
    buf [ off + 1 ] = ( value >> 8 ) & 255
    buf [ off + 2 ] = ( value >> 16 ) & 255
    buf [ off + 3 ] = ( value >> 24 ) & 255
    return buf
    end function

- [`src/ui/button.ml:143`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:216`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:354`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:201`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:217`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:289`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:218`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 28 — 7 occurrences</summary>

    function _utf16z ( text )
    data = bytes ( text )
    output = bytes ( len ( data ) * 2 + 2 , 0 )
    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]

- [`src/ui/button.ml:165`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:262`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:382`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:229`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:244`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:409`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:240`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 29 — 7 occurrences</summary>

    data = bytes ( text )
    output = bytes ( len ( data ) * 2 + 2 , 0 )
    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1

- [`src/ui/button.ml:166`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:263`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:383`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:230`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:245`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:410`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:241`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 30 — 7 occurrences</summary>

    output = bytes ( len ( data ) * 2 + 2 , 0 )
    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1
    end while

- [`src/ui/button.ml:167`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:264`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:384`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:231`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:246`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:411`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:242`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 31 — 7 occurrences</summary>

    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1
    end while
    return output

- [`src/ui/button.ml:168`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:265`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:385`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:232`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:247`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:412`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:243`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 32 — 7 occurrences</summary>

    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1
    end while
    return output
    end function

- [`src/ui/button.ml:169`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:266`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:386`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:233`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:248`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:413`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:244`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 33 — 7 occurrences</summary>

    function _stateOf ( hwnd )
    raw = GetWindowLongPtrW ( hwnd , GWLP_USERDATA )
    if raw == 0 then return void end if
    state = nativeValueFromRaw ( raw )
    if typeof ( state ) != "struct" then return void end if
    return state

- [`src/ui/button.ml:186`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:283`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:394`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:252`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:256`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:431`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:261`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 34 — 7 occurrences</summary>

    raw = GetWindowLongPtrW ( hwnd , GWLP_USERDATA )
    if raw == 0 then return void end if
    state = nativeValueFromRaw ( raw )
    if typeof ( state ) != "struct" then return void end if
    return state
    end function

- [`src/ui/button.ml:187`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:284`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:395`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:253`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:257`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:432`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:262`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 35 — 2 occurrences</summary>

    function _trackLeave ( state )
    tme = bytes ( 24 , 0 )
    _writeU32LE ( tme , 0 , 24 )
    _writeU32LE ( tme , 4 , TME_LEAVE )
    _writePtrLE ( tme , 8 , state . hwnd )
    TrackMouseEvent ( tme )

- [`src/ui/button.ml:206`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:494`](File-src-ui-chrome-ml-243430954.md)

</details>

<details>
<summary>Clone 36 — 2 occurrences</summary>

    tme = bytes ( 24 , 0 )
    _writeU32LE ( tme , 0 , 24 )
    _writeU32LE ( tme , 4 , TME_LEAVE )
    _writePtrLE ( tme , 8 , state . hwnd )
    TrackMouseEvent ( tme )
    return 0

- [`src/ui/button.ml:207`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:495`](File-src-ui-chrome-ml-243430954.md)

</details>

<details>
<summary>Clone 37 — 2 occurrences</summary>

    _writeU32LE ( tme , 0 , 24 )
    _writeU32LE ( tme , 4 , TME_LEAVE )
    _writePtrLE ( tme , 8 , state . hwnd )
    TrackMouseEvent ( tme )
    return 0
    end function

- [`src/ui/button.ml:208`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:496`](File-src-ui-chrome-ml-243430954.md)

</details>

<details>
<summary>Clone 38 — 4 occurrences</summary>

    function _paint ( state )
    paint = bytes ( 72 , 0 )
    hdc = BeginPaint ( state . hwnd , paint )
    if hdc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )

- [`src/ui/button.ml:216`](File-src-ui-button-ml-376236744.md)
- [`src/ui/form.ml:451`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:284`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:293`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 39 — 4 occurrences</summary>

    paint = bytes ( 72 , 0 )
    hdc = BeginPaint ( state . hwnd , paint )
    if hdc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = _readI32LE ( rect , 8 )

- [`src/ui/button.ml:217`](File-src-ui-button-ml-376236744.md)
- [`src/ui/form.ml:452`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:285`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:294`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 40 — 4 occurrences</summary>

    hdc = BeginPaint ( state . hwnd , paint )
    if hdc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = _readI32LE ( rect , 8 )
    height = _readI32LE ( rect , 12 )

- [`src/ui/button.ml:218`](File-src-ui-button-ml-376236744.md)
- [`src/ui/form.ml:453`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:286`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:295`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 41 — 5 occurrences</summary>

    function _wndProc ( hwnd , msg , wParam , lParam )
    state = _stateOf ( hwnd )
    if state is void then return DefWindowProcW ( hwnd , msg , wParam , lParam ) end if
    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )

- [`src/ui/button.ml:291`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:504`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:711`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:343`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:369`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 42 — 5 occurrences</summary>

    state = _stateOf ( hwnd )
    if state is void then return DefWindowProcW ( hwnd , msg , wParam , lParam ) end if
    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )
    return 0

- [`src/ui/button.ml:292`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:505`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:712`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:344`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:370`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 43 — 5 occurrences</summary>

    if state is void then return DefWindowProcW ( hwnd , msg , wParam , lParam ) end if
    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )
    return 0
    end if

- [`src/ui/button.ml:293`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:506`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:713`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:345`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:371`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 44 — 7 occurrences</summary>

    function _ensureClass ( )
    global _classRegistered
    global _classNameBytes
    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if

- [`src/ui/button.ml:341`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:576`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:751`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:375`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:827`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1215`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:401`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 45 — 7 occurrences</summary>

    global _classRegistered
    global _classNameBytes
    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if

- [`src/ui/button.ml:342`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:577`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:752`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:376`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:828`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1216`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:402`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 46 — 7 occurrences</summary>

    global _classNameBytes
    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )

- [`src/ui/button.ml:343`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:578`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:753`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:377`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:829`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1217`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:403`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 47 — 7 occurrences</summary>

    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )

- [`src/ui/button.ml:344`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:579`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:754`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:378`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:830`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1218`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:404`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 48 — 7 occurrences</summary>

    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if

- [`src/ui/button.ml:345`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:580`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:755`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:379`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:831`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1219`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:405`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 49 — 7 occurrences</summary>

    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )

- [`src/ui/button.ml:346`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:581`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:756`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:380`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:832`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1220`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:406`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 50 — 5 occurrences</summary>

    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )

- [`src/ui/button.ml:347`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:582`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:757`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:381`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:407`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 51 — 5 occurrences</summary>

    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )

- [`src/ui/button.ml:348`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:583`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:758`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:382`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:408`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 52 — 5 occurrences</summary>

    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )

- [`src/ui/button.ml:349`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:584`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:759`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:383`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:409`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 53 — 5 occurrences</summary>

    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )

- [`src/ui/button.ml:350`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:585`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:760`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:384`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:410`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 54 — 5 occurrences</summary>

    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )

- [`src/ui/button.ml:351`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:586`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:761`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:385`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:411`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 55 — 5 occurrences</summary>

    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )

- [`src/ui/button.ml:352`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:587`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:762`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:386`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:412`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 56 — 5 occurrences</summary>

    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )

- [`src/ui/button.ml:353`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:588`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:763`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:387`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:413`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 57 — 5 occurrences</summary>

    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )

- [`src/ui/button.ml:354`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:589`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:764`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:388`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:414`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 58 — 5 occurrences</summary>

    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )

- [`src/ui/button.ml:355`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:590`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:765`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:389`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:415`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 59 — 5 occurrences</summary>

    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )

- [`src/ui/button.ml:356`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:591`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:766`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:390`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:416`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 60 — 5 occurrences</summary>

    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )

- [`src/ui/button.ml:357`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:592`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:767`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:391`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:417`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 61 — 5 occurrences</summary>

    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )
    _classRegistered = atom != 0

- [`src/ui/button.ml:358`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:593`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:768`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:392`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:418`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 62 — 7 occurrences</summary>

    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )
    _classRegistered = atom != 0
    return _classRegistered

- [`src/ui/button.ml:359`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:594`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:769`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:393`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:845`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1235`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:419`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 63 — 7 occurrences</summary>

    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )
    _classRegistered = atom != 0
    return _classRegistered
    end function

- [`src/ui/button.ml:360`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:595`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:770`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:394`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:846`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1236`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:420`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 64 — 3 occurrences</summary>

    function show ( state , visible )
    if state is void then return 0 end if
    if visible then
    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )

- [`src/ui/button.ml:445`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:736`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:936`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 65 — 3 occurrences</summary>

    if state is void then return 0 end if
    if visible then
    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )
    end if

- [`src/ui/button.ml:446`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:737`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:937`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 66 — 3 occurrences</summary>

    if visible then
    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )
    end if
    return 0

- [`src/ui/button.ml:447`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:738`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:938`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 67 — 3 occurrences</summary>

    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )
    end if
    return 0
    end function

- [`src/ui/button.ml:448`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:739`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:939`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 68 — 2 occurrences</summary>

    if state . font != 0 then
    DeleteObject ( state . font )
    state . font = 0
    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )

- [`src/ui/button.ml:465`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1455`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 69 — 2 occurrences</summary>

    DeleteObject ( state . font )
    state . font = 0
    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0

- [`src/ui/button.ml:466`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1456`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 70 — 2 occurrences</summary>

    state . font = 0
    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0
    end if

- [`src/ui/button.ml:467`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1457`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 71 — 2 occurrences</summary>

    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0
    end if
    return 0

- [`src/ui/button.ml:468`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1458`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 72 — 3 occurrences</summary>

    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0
    end if
    return 0
    end function

- [`src/ui/button.ml:469`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:766`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:1459`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 73 — 2 occurrences</summary>

    data = bytes ( text )
    count = 0
    i = 0
    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then

- [`src/ui/chrome.ml:239`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:385`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 74 — 2 occurrences</summary>

    count = 0
    i = 0
    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then
    count = count + 1

- [`src/ui/chrome.ml:240`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:386`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 75 — 2 occurrences</summary>

    i = 0
    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then
    count = count + 1
    i = i + 1

- [`src/ui/chrome.ml:241`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:387`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 76 — 2 occurrences</summary>

    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then
    count = count + 1
    i = i + 1
    else if byte < 224 then

- [`src/ui/chrome.ml:242`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:388`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 77 — 2 occurrences</summary>

    byte = data [ i ]
    if byte < 128 then
    count = count + 1
    i = i + 1
    else if byte < 224 then
    count = count + 1

- [`src/ui/chrome.ml:243`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:389`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 78 — 2 occurrences</summary>

    if byte < 128 then
    count = count + 1
    i = i + 1
    else if byte < 224 then
    count = count + 1
    i = i + 2

- [`src/ui/chrome.ml:244`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:390`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 79 — 2 occurrences</summary>

    count = count + 1
    i = i + 1
    else if byte < 224 then
    count = count + 1
    i = i + 2
    else if byte < 240 then

- [`src/ui/chrome.ml:245`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:391`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 80 — 2 occurrences</summary>

    i = i + 1
    else if byte < 224 then
    count = count + 1
    i = i + 2
    else if byte < 240 then
    count = count + 1

- [`src/ui/chrome.ml:246`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:392`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 81 — 2 occurrences</summary>

    else if byte < 224 then
    count = count + 1
    i = i + 2
    else if byte < 240 then
    count = count + 1
    i = i + 3

- [`src/ui/chrome.ml:247`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:393`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 82 — 2 occurrences</summary>

    count = count + 1
    i = i + 2
    else if byte < 240 then
    count = count + 1
    i = i + 3
    else

- [`src/ui/chrome.ml:248`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:394`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 83 — 2 occurrences</summary>

    i = i + 2
    else if byte < 240 then
    count = count + 1
    i = i + 3
    else
    count = count + 2

- [`src/ui/chrome.ml:249`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:395`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 84 — 2 occurrences</summary>

    else if byte < 240 then
    count = count + 1
    i = i + 3
    else
    count = count + 2
    i = i + 4

- [`src/ui/chrome.ml:250`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:396`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 85 — 2 occurrences</summary>

    count = count + 1
    i = i + 3
    else
    count = count + 2
    i = i + 4
    end if

- [`src/ui/chrome.ml:251`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:397`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 86 — 2 occurrences</summary>

    i = i + 3
    else
    count = count + 2
    i = i + 4
    end if
    end while

- [`src/ui/chrome.ml:252`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:398`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 87 — 2 occurrences</summary>

    else
    count = count + 2
    i = i + 4
    end if
    end while
    return count

- [`src/ui/chrome.ml:253`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:399`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 88 — 2 occurrences</summary>

    count = count + 2
    i = i + 4
    end if
    end while
    return count
    end function

- [`src/ui/chrome.ml:254`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:400`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 89 — 4 occurrences</summary>

    function _fill ( hdc , left , top , width , height , color )
    brush = CreateSolidBrush ( color )
    old = SelectObject ( hdc , brush )
    Rectangle ( hdc , left , top , left + width , top + height )
    SelectObject ( hdc , old )
    DeleteObject ( brush )

- [`src/ui/chrome.ml:292`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:403`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:261`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:270`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 90 — 4 occurrences</summary>

    brush = CreateSolidBrush ( color )
    old = SelectObject ( hdc , brush )
    Rectangle ( hdc , left , top , left + width , top + height )
    SelectObject ( hdc , old )
    DeleteObject ( brush )
    return 0

- [`src/ui/chrome.ml:293`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:404`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:262`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:271`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 91 — 4 occurrences</summary>

    old = SelectObject ( hdc , brush )
    Rectangle ( hdc , left , top , left + width , top + height )
    SelectObject ( hdc , old )
    DeleteObject ( brush )
    return 0
    end function

- [`src/ui/chrome.ml:294`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:405`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:263`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:272`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 92 — 4 occurrences</summary>

    function _text ( hdc , left , top , width , height , text , color , align )
    SetBkMode ( hdc , 1 )
    SetTextColor ( hdc , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )

- [`src/ui/chrome.ml:316`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:413`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:271`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:280`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 93 — 5 occurrences</summary>

    SetBkMode ( hdc , 1 )
    SetTextColor ( hdc , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )

- [`src/ui/chrome.ml:317`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:414`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:427`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:272`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:281`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 94 — 5 occurrences</summary>

    SetTextColor ( hdc , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )

- [`src/ui/chrome.ml:318`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:415`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:428`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:273`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:282`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 95 — 3 occurrences</summary>

    function _ensureBuffer ( state , screenDc , width , height )
    if state . memDC != 0 and state . memW == width and state . memH == height then return 0 end if
    if state . memBmp != 0 then DeleteObject ( state . memBmp ) end if
    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0

- [`src/ui/chrome.ml:373`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:510`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:598`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 96 — 3 occurrences</summary>

    if state . memDC != 0 and state . memW == width and state . memH == height then return 0 end if
    if state . memBmp != 0 then DeleteObject ( state . memBmp ) end if
    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )

- [`src/ui/chrome.ml:374`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:511`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:599`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 97 — 3 occurrences</summary>

    if state . memBmp != 0 then DeleteObject ( state . memBmp ) end if
    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if

- [`src/ui/chrome.ml:375`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:512`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:600`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 98 — 3 occurrences</summary>

    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )

- [`src/ui/chrome.ml:376`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:513`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:601`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 99 — 3 occurrences</summary>

    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then

- [`src/ui/chrome.ml:377`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:514`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:602`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 100 — 3 occurrences</summary>

    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )

- [`src/ui/chrome.ml:378`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:515`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:603`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 101 — 3 occurrences</summary>

    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )
    return 0

- [`src/ui/chrome.ml:379`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:516`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:604`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 102 — 3 occurrences</summary>

    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )
    return 0
    end if

- [`src/ui/chrome.ml:380`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:517`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:605`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 103 — 3 occurrences</summary>

    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )
    return 0
    end if
    SelectObject ( dc , bmp )

- [`src/ui/chrome.ml:381`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:518`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:606`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 104 — 3 occurrences</summary>

    if bmp == 0 then
    DeleteDC ( dc )
    return 0
    end if
    SelectObject ( dc , bmp )
    state . memDC = dc

- [`src/ui/chrome.ml:382`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:519`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:607`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 105 — 3 occurrences</summary>

    DeleteDC ( dc )
    return 0
    end if
    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp

- [`src/ui/chrome.ml:383`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:520`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:608`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 106 — 3 occurrences</summary>

    return 0
    end if
    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp
    state . memW = width

- [`src/ui/chrome.ml:384`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:521`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:609`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 107 — 3 occurrences</summary>

    end if
    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp
    state . memW = width
    state . memH = height

- [`src/ui/chrome.ml:385`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:522`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:610`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 108 — 3 occurrences</summary>

    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp
    state . memW = width
    state . memH = height
    return 0

- [`src/ui/chrome.ml:386`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:523`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:611`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 109 — 3 occurrences</summary>

    state . memDC = dc
    state . memBmp = bmp
    state . memW = width
    state . memH = height
    return 0
    end function

- [`src/ui/chrome.ml:387`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:524`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:612`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 110 — 2 occurrences</summary>

    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )
    DrawTextTextW ( hdc , text , - 1 , rect , align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX )

- [`src/ui/form.ml:416`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/unlock.ml:283`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 111 — 2 occurrences</summary>

    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )
    DrawTextTextW ( hdc , text , - 1 , rect , align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX )
    return 0

- [`src/ui/form.ml:417`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/unlock.ml:284`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 112 — 2 occurrences</summary>

    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )
    DrawTextTextW ( hdc , text , - 1 , rect , align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX )
    return 0
    end function

- [`src/ui/form.ml:418`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/unlock.ml:285`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 113 — 3 occurrences</summary>

    _fill ( hdc , 0 , 0 , width , height , _rgb ( 23 , 27 , 33 ) )
    brush = CreateSolidBrush ( _rgb ( 23 , 27 , 33 ) )
    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )

- [`src/ui/form.ml:460`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:293`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:302`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 114 — 3 occurrences</summary>

    brush = CreateSolidBrush ( _rgb ( 23 , 27 , 33 ) )
    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )

- [`src/ui/form.ml:461`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:294`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:303`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 115 — 3 occurrences</summary>

    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )

- [`src/ui/form.ml:462`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:295`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:304`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 116 — 3 occurrences</summary>

    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )
    DeleteObject ( brush )

- [`src/ui/form.ml:463`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:296`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:305`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 117 — 3 occurrences</summary>

    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )
    DeleteObject ( brush )
    DeleteObject ( pen )

- [`src/ui/form.ml:464`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:297`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:306`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 118 — 2 occurrences</summary>

    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldPen = SelectObject ( hdc , pen )
    oldBrush = SelectObject ( hdc , GetStockObject ( NULL_BRUSH ) )
    Rectangle ( hdc , 0 , 0 , width , height )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )

- [`src/ui/form.ml:547`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:580`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 119 — 2 occurrences</summary>

    oldPen = SelectObject ( hdc , pen )
    oldBrush = SelectObject ( hdc , GetStockObject ( NULL_BRUSH ) )
    Rectangle ( hdc , 0 , 0 , width , height )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )
    DeleteObject ( pen )

- [`src/ui/form.ml:548`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:581`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 120 — 2 occurrences</summary>

    if wParam == VK_RETURN then
    state . pressed = "ok"
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . pressed = "cancel"

- [`src/ui/form.ml:636`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:734`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 121 — 2 occurrences</summary>

    state . pressed = "ok"
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . pressed = "cancel"
    return 0

- [`src/ui/form.ml:637`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:735`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 122 — 2 occurrences</summary>

    return 0
    end if
    if wParam == VK_ESCAPE then
    state . pressed = "cancel"
    return 0
    end if

- [`src/ui/form.ml:638`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:736`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 123 — 3 occurrences</summary>

    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2

- [`src/ui/form.ml:782`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:407`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:432`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 124 — 3 occurrences</summary>

    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2

- [`src/ui/form.ml:783`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:408`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:433`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 125 — 3 occurrences</summary>

    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2
    end if

- [`src/ui/form.ml:784`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:409`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:434`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 126 — 3 occurrences</summary>

    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2
    end if
    return [ x , y ]

- [`src/ui/form.ml:785`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:410`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:435`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 127 — 3 occurrences</summary>

    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2
    end if
    return [ x , y ]
    end function

- [`src/ui/form.ml:786`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:411`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:436`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 128 — 2 occurrences</summary>

    function _editProc ( hwnd , msg , wParam , lParam )
    parent = GetParent ( hwnd )
    state = _stateOf ( parent )
    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then

- [`src/ui/prompt.ml:321`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:339`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 129 — 2 occurrences</summary>

    parent = GetParent ( hwnd )
    state = _stateOf ( parent )
    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true

- [`src/ui/prompt.ml:322`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:340`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 130 — 2 occurrences</summary>

    state = _stateOf ( parent )
    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true

- [`src/ui/prompt.ml:323`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:341`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 131 — 2 occurrences</summary>

    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0

- [`src/ui/prompt.ml:324`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:342`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 132 — 4 occurrences</summary>

    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0
    end if

- [`src/ui/prompt.ml:325`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:356`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:343`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:382`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 133 — 4 occurrences</summary>

    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0
    end if
    if wParam == VK_ESCAPE then

- [`src/ui/prompt.ml:326`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:357`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:344`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:383`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 134 — 4 occurrences</summary>

    state . confirmed = true
    state . done = true
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . done = true

- [`src/ui/prompt.ml:327`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:358`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:345`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:384`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 135 — 4 occurrences</summary>

    state . done = true
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . done = true
    return 0

- [`src/ui/prompt.ml:328`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:359`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:346`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:385`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 136 — 4 occurrences</summary>

    return 0
    end if
    if wParam == VK_ESCAPE then
    state . done = true
    return 0
    end if

- [`src/ui/prompt.ml:329`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:360`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:347`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:386`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 137 — 3 occurrences</summary>

    end if
    if wParam == VK_ESCAPE then
    state . done = true
    return 0
    end if
    end if

- [`src/ui/prompt.ml:330`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:361`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:387`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 138 — 2 occurrences</summary>

    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )
    return 0
    end if
    if msg == WM_CTLCOLOREDIT then

- [`src/ui/prompt.ml:346`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:372`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 139 — 2 occurrences</summary>

    if msg == WM_PAINT then
    _paint ( state )
    return 0
    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )

- [`src/ui/prompt.ml:347`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:373`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 140 — 2 occurrences</summary>

    _paint ( state )
    return 0
    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )

- [`src/ui/prompt.ml:348`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:374`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 141 — 2 occurrences</summary>

    return 0
    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush

- [`src/ui/prompt.ml:349`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:375`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 142 — 2 occurrences</summary>

    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if

- [`src/ui/prompt.ml:350`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:376`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 143 — 2 occurrences</summary>

    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if
    if msg == WM_KEYDOWN then

- [`src/ui/prompt.ml:351`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:377`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 144 — 2 occurrences</summary>

    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then

- [`src/ui/prompt.ml:352`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:378`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 145 — 2 occurrences</summary>

    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true

- [`src/ui/prompt.ml:353`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:379`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 146 — 2 occurrences</summary>

    return state . editBrush
    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true

- [`src/ui/prompt.ml:354`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:380`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 147 — 2 occurrences</summary>

    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0

- [`src/ui/prompt.ml:355`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:381`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 148 — 2 occurrences</summary>

    if wParam == VK_ESCAPE then
    state . done = true
    return 0
    end if
    end if
    if msg == WM_CLOSE then

- [`src/ui/prompt.ml:362`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:388`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 149 — 2 occurrences</summary>

    state . done = true
    return 0
    end if
    end if
    if msg == WM_CLOSE then
    state . done = true

- [`src/ui/prompt.ml:363`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:389`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 150 — 2 occurrences</summary>

    return 0
    end if
    end if
    if msg == WM_CLOSE then
    state . done = true
    return 0

- [`src/ui/prompt.ml:364`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:390`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 151 — 2 occurrences</summary>

    end if
    end if
    if msg == WM_CLOSE then
    state . done = true
    return 0
    end if

- [`src/ui/prompt.ml:365`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:391`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 152 — 2 occurrences</summary>

    end if
    if msg == WM_CLOSE then
    state . done = true
    return 0
    end if
    return DefWindowProcW ( hwnd , msg , wParam , lParam )

- [`src/ui/prompt.ml:366`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:392`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 153 — 2 occurrences</summary>

    if msg == WM_CLOSE then
    state . done = true
    return 0
    end if
    return DefWindowProcW ( hwnd , msg , wParam , lParam )
    end function

- [`src/ui/prompt.ml:367`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:393`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 154 — 2 occurrences</summary>

    function _center ( owner , width , height )
    coords = bytes ( 16 , 0 )
    x = 200
    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )

- [`src/ui/prompt.ml:403`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:428`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 155 — 2 occurrences</summary>

    coords = bytes ( 16 , 0 )
    x = 200
    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )

- [`src/ui/prompt.ml:404`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:429`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 156 — 2 occurrences</summary>

    x = 200
    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )

- [`src/ui/prompt.ml:405`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:430`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 157 — 2 occurrences</summary>

    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )

- [`src/ui/prompt.ml:406`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:431`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 158 — 2 occurrences</summary>

    function _dispose ( state )
    if state is void then return 0 end if
    button . destroy ( state . ok )
    button . destroy ( state . cancel )
    state . ok = void
    state . cancel = void

- [`src/ui/prompt.ml:463`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:454`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 159 — 2 occurrences</summary>

    if state is void then return 0 end if
    button . destroy ( state . ok )
    button . destroy ( state . cancel )
    state . ok = void
    state . cancel = void
    if state . editBrush != 0 then DeleteObject ( state . editBrush ) end if

- [`src/ui/prompt.ml:464`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:455`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 160 — 2 occurrences</summary>

    button . destroy ( state . ok )
    button . destroy ( state . cancel )
    state . ok = void
    state . cancel = void
    if state . editBrush != 0 then DeleteObject ( state . editBrush ) end if
    if state . fontTitle != 0 then DeleteObject ( state . fontTitle ) end if

- [`src/ui/prompt.ml:465`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:456`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 161 — 2 occurrences</summary>

    while IsWindow ( state . hwnd ) and not state . done
    keep = true
    while keep
    keep = MiniGui . Application . pump ( app , false )
    if state . done then keep = false end if
    end while

- [`src/ui/prompt.ml:498`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:538`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 162 — 2 occurrences</summary>

    keep = true
    while keep
    keep = MiniGui . Application . pump ( app , false )
    if state . done then keep = false end if
    end while
    if button . takeClick ( state . ok ) then

- [`src/ui/prompt.ml:499`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:539`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 163 — 2 occurrences</summary>

    while keep
    keep = MiniGui . Application . pump ( app , false )
    if state . done then keep = false end if
    end while
    if button . takeClick ( state . ok ) then
    state . confirmed = true

- [`src/ui/prompt.ml:500`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:540`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 164 — 2 occurrences</summary>

    keep = MiniGui . Application . pump ( app , false )
    if state . done then keep = false end if
    end while
    if button . takeClick ( state . ok ) then
    state . confirmed = true
    state . done = true

- [`src/ui/prompt.ml:501`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:541`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 165 — 2 occurrences</summary>

    if state . done then keep = false end if
    end while
    if button . takeClick ( state . ok ) then
    state . confirmed = true
    state . done = true
    end if

- [`src/ui/prompt.ml:502`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:542`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 166 — 2 occurrences</summary>

    end while
    if button . takeClick ( state . ok ) then
    state . confirmed = true
    state . done = true
    end if
    if button . takeClick ( state . cancel ) then state . done = true end if

- [`src/ui/prompt.ml:503`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:543`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 167 — 2 occurrences</summary>

    if button . takeClick ( state . ok ) then
    state . confirmed = true
    state . done = true
    end if
    if button . takeClick ( state . cancel ) then state . done = true end if
    if not state . done then time . sleep ( 10 ) end if

- [`src/ui/prompt.ml:504`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:544`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 168 — 2 occurrences</summary>

    state . confirmed = true
    state . done = true
    end if
    if button . takeClick ( state . cancel ) then state . done = true end if
    if not state . done then time . sleep ( 10 ) end if
    end while

- [`src/ui/prompt.ml:505`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:545`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 169 — 2 occurrences</summary>

    function _fillRect ( hdc , x , y , width , height , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , x )
    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )

- [`src/ui/table.ml:265`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:582`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 170 — 2 occurrences</summary>

    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , x )
    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )

- [`src/ui/table.ml:266`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:583`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 171 — 2 occurrences</summary>

    _writeU32LE ( rect , 0 , x )
    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )

- [`src/ui/table.ml:267`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:584`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 172 — 2 occurrences</summary>

    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )
    DeleteObject ( brush )

- [`src/ui/table.ml:268`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:585`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 173 — 2 occurrences</summary>

    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )
    DeleteObject ( brush )
    return 0

- [`src/ui/table.ml:269`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:586`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 174 — 2 occurrences</summary>

    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )
    DeleteObject ( brush )
    return 0
    end function

- [`src/ui/table.ml:270`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:587`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 175 — 2 occurrences</summary>

    function _paint ( state )
    screenDc = GetDC ( state . hwnd )
    if screenDc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )

- [`src/ui/table.ml:532`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:671`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 176 — 2 occurrences</summary>

    screenDc = GetDC ( state . hwnd )
    if screenDc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )

- [`src/ui/table.ml:533`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:672`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 177 — 2 occurrences</summary>

    if screenDc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then

- [`src/ui/table.ml:534`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:673`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 178 — 2 occurrences</summary>

    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )

- [`src/ui/table.ml:535`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:674`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 179 — 2 occurrences</summary>

    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0

- [`src/ui/table.ml:536`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:675`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 180 — 2 occurrences</summary>

    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if

- [`src/ui/table.ml:537`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:676`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 181 — 2 occurrences</summary>

    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if
    _ensureBuffer ( state , screenDc , width , height )

- [`src/ui/table.ml:538`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:677`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 182 — 2 occurrences</summary>

    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if
    _ensureBuffer ( state , screenDc , width , height )
    hdc = state . memDC

- [`src/ui/table.ml:539`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:678`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 183 — 2 occurrences</summary>

    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if
    _ensureBuffer ( state , screenDc , width , height )
    hdc = state . memDC
    if hdc == 0 then hdc = screenDc end if

- [`src/ui/table.ml:540`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:679`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 184 — 2 occurrences</summary>

    InvalidateRect ( hwnd , void , true )
    return 0
    end if
    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )

- [`src/ui/table.ml:700`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1007`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 185 — 2 occurrences</summary>

    return 0
    end if
    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0

- [`src/ui/table.ml:701`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1008`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 186 — 2 occurrences</summary>

    end if
    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0
    end if

- [`src/ui/table.ml:702`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1009`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 187 — 2 occurrences</summary>

    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0
    end if
    if msg == WM_KILLFOCUS then

- [`src/ui/table.ml:703`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1010`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 188 — 2 occurrences</summary>

    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0
    end if
    if msg == WM_KILLFOCUS then
    state . focused = false

- [`src/ui/table.ml:704`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1011`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 189 — 2 occurrences</summary>

    InvalidateRect ( hwnd , void , false )
    return 0
    end if
    if msg == WM_KILLFOCUS then
    state . focused = false
    InvalidateRect ( hwnd , void , false )

- [`src/ui/table.ml:705`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1012`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 190 — 2 occurrences</summary>

    return 0
    end if
    if msg == WM_KILLFOCUS then
    state . focused = false
    InvalidateRect ( hwnd , void , false )
    return 0

- [`src/ui/table.ml:706`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1013`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 191 — 2 occurrences</summary>

    end if
    if msg == WM_KILLFOCUS then
    state . focused = false
    InvalidateRect ( hwnd , void , false )
    return 0
    end if

- [`src/ui/table.ml:707`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1014`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 192 — 2 occurrences</summary>

    _writeU32LE ( cls , 0 , CS_DBLCLKS )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )

- [`src/ui/table.ml:838`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1228`](File-src-ui-terminal-ml-503677160.md)

</details>


## Definitions

- **Cognitive complexity:** decision complexity weighted by nesting; logical `and`/`or` operators add one.
- **Cyclomatic complexity:** one plus decisions from conditions, loops, switch cases, and logical `and`/`or` operators.
- **Documentation coverage:** percentage of documented API summaries, parameter contracts, fields, constants, globals, and enum variants. Empty categories report 100% and do not affect the overall ratio.
- **Halstead metrics:** operators and operands are counted from MiniLang lexical tokens. Estimated defects are volume divided by 3,000.
- **Maintainability index:** normalized 0–100 index based on Halstead volume, cyclomatic complexity, and source lines. Project MI is source-line weighted across files.
- **SLOC:** non-empty lines containing MiniLang tokens after conditional preprocessing; comment-only lines are excluded.
