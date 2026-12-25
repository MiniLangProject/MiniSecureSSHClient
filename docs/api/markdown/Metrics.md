# Metrics

[Home](README.md)

Static metrics are calculated from target-specific preprocessed MiniLang files inside the configured source roots. External imported modules, generated documentation, and excluded paths are not measured.

## Project summary

| Metric | Value |
| --- | ---: |
| Blank lines | 1588 |
| Clone groups | 211 |
| Cognitive complexity | 4939 (maximum per function: 112) |
| Comment lines | 3608 |
| Cyclomatic complexity | 4720 (average: 4.99, maximum: 59) |
| Documentation coverage | 61.88% (1297 of 2096 documentation items) |
| Duplicated lines | 1316 (8.85%) |
| Files | 45 |
| Functions | 946 |
| Maintainability index | 4.48 / 100 |
| Physical lines | 20061 |
| Source lines | 14872 |
| Statements | 11899 |

## Documentation coverage

Coverage is split by documentation contract so strong API summaries cannot hide undocumented parameters or data members.

| Category | Documented | Total | Coverage |
| --- | ---: | ---: | ---: |
| API declarations | 326 | 513 | 63.55% |
| Constants | 28 | 91 | 30.77% |
| Enum variants | 0 | 0 | 100% |
| Fields | 371 | 463 | 80.13% |
| Globals | 70 | 79 | 88.61% |
| Overall | 1297 | 2096 | 61.88% |
| Parameters | 502 | 950 | 52.84% |

## Halstead metrics

| Distinct operators | Distinct operands | Total operators | Total operands | Vocabulary | Length | Volume | Difficulty | Effort | Estimated defects |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 51 | 4662 | 68955 | 51616 | 4713 | 120571 | 1471259.18 | 282.33 | 415376041.89 | 490.42 |

## Files

| File | SLOC | Functions | Cyclomatic total / avg / max | Cognitive total / max | Duplication | Halstead volume | MI |
| --- | ---: | ---: | --- | --- | --- | ---: | ---: |
| [`src/app/channel.ml`](File-src-app-channel-ml-397047760.md) | 281 | 21 | 81 / 3.86 / 11 | 81 / 18 | 0 (0%) | 14062.09 | 6.64 |
| [`src/app/main.ml`](File-src-app-main-ml-856546038.md) | 4 | 1 | 1 / 1 / 1 | 0 / 0 | 0 (0%) | 76.15 | 73.56 |
| [`src/app/probe.ml`](File-src-app-probe-ml-909885535.md) | 91 | 7 | 59 / 8.43 / 16 | 61 / 15 | 0 (0%) | 6506.45 | 22.63 |
| [`src/app/sudopolicy.ml`](File-src-app-sudopolicy-ml-284352244.md) | 167 | 20 | 100 / 5 / 18 | 95 / 26 | 0 (0%) | 9458.32 | 10.22 |
| [`src/app/update.ml`](File-src-app-update-ml-1118156502.md) | 207 | 11 | 69 / 6.27 / 16 | 73 / 19 | 0 (0%) | 14736.91 | 11.01 |
| [`src/app/version.ml`](File-src-app-version-ml-1578317913.md) | 3 | 0 | 0 / 0. / 0 | 0 / 0 | 0 (0%) | 39.86 | 78.39 |
| [`src/crypto/cngfile.ml`](File-src-crypto-cngfile-ml-2092990283.md) | 224 | 13 | 75 / 5.77 / 18 | 64 / 18 | 25 (11.16%) | 17418.73 | 8.95 |
| [`src/crypto/der.ml`](File-src-crypto-der-ml-1978921390.md) | 272 | 31 | 115 / 3.71 / 10 | 95 / 13 | 0 (0%) | 14859.42 | 2.21 |
| [`src/crypto/gcm.ml`](File-src-crypto-gcm-ml-1817441504.md) | 18 | 2 | 2 / 1 / 1 | 0 / 0 | 0 (0%) | 549.92 | 53.16 |
| [`src/crypto/pem.ml`](File-src-crypto-pem-ml-1631329257.md) | 80 | 5 | 27 / 5.4 / 12 | 28 / 15 | 7 (8.75%) | 4005.65 | 29.63 |
| [`src/crypto/pfx.ml`](File-src-crypto-pfx-ml-764567697.md) | 187 | 15 | 56 / 3.73 / 13 | 52 / 23 | 19 (10.16%) | 12790.34 | 14.15 |
| [`src/i18n.ml`](File-src-i18n-ml-1091605221.md) | 256 | 26 | 101 / 3.88 / 11 | 90 / 13 | 0 (0%) | 13115.04 | 5.05 |
| [`src/log/passwordchange.ml`](File-src-log-passwordchange-ml-855080747.md) | 79 | 6 | 23 / 3.83 / 9 | 21 / 9 | 0 (0%) | 4108.94 | 30.21 |
| [`src/log/sessionlog.ml`](File-src-log-sessionlog-ml-149548410.md) | 179 | 15 | 51 / 3.4 / 7 | 41 / 7 | 0 (0%) | 10151.01 | 15.94 |
| [`src/mcp/http.ml`](File-src-mcp-http-ml-1663551526.md) | 256 | 18 | 80 / 4.44 / 27 | 103 / 51 | 0 (0%) | 14480.59 | 7.57 |
| [`src/mcp/protocol.ml`](File-src-mcp-protocol-ml-2110800522.md) | 162 | 16 | 32 / 2 / 8 | 18 / 9 | 0 (0%) | 9220.49 | 19.74 |
| [`src/ssh/agent.ml`](File-src-ssh-agent-ml-307366409.md) | 94 | 8 | 37 / 4.63 / 9 | 34 / 10 | 0 (0%) | 5242.07 | 25.94 |
| [`src/ssh/agentio.ml`](File-src-ssh-agentio-ml-1737395705.md) | 70 | 4 | 19 / 4.75 / 9 | 16 / 8 | 0 (0%) | 4564.77 | 31.57 |
| [`src/ssh/auth.ml`](File-src-ssh-auth-ml-540181426.md) | 261 | 24 | 105 / 4.38 / 16 | 104 / 25 | 8 (3.07%) | 17952.22 | 3.37 |
| [`src/ssh/clientkey.ml`](File-src-ssh-clientkey-ml-881228504.md) | 71 | 8 | 27 / 3.38 / 10 | 19 / 9 | 9 (12.68%) | 3831.47 | 30.89 |
| [`src/ssh/hostkey.ml`](File-src-ssh-hostkey-ml-1577477113.md) | 147 | 10 | 66 / 6.6 / 21 | 71 / 33 | 17 (11.56%) | 8771.84 | 16.24 |
| [`src/ssh/keyexport.ml`](File-src-ssh-keyexport-ml-1348135629.md) | 259 | 19 | 83 / 4.37 / 12 | 72 / 12 | 34 (13.13%) | 18658.77 | 6.29 |
| [`src/ssh/keyfile.ml`](File-src-ssh-keyfile-ml-1029528877.md) | 106 | 6 | 41 / 6.83 / 13 | 42 / 18 | 0 (0%) | 5539.81 | 24.09 |
| [`src/ssh/keyimport.ml`](File-src-ssh-keyimport-ml-541329316.md) | 509 | 21 | 238 / 11.33 / 49 | 302 / 75 | 33 (6.48%) | 42148.46 | 0 |
| [`src/ssh/rsakey.ml`](File-src-ssh-rsakey-ml-1541376219.md) | 169 | 14 | 79 / 5.64 / 20 | 66 / 19 | 12 (7.1%) | 12404.81 | 12.11 |
| [`src/ssh/session.ml`](File-src-ssh-session-ml-550306554.md) | 340 | 19 | 135 / 7.11 / 25 | 192 / 49 | 22 (6.47%) | 22201.6 | 0 |
| [`src/ssh/sftp.ml`](File-src-ssh-sftp-ml-228722083.md) | 380 | 32 | 127 / 3.97 / 13 | 135 / 20 | 0 (0%) | 24281.9 | 0 |
| [`src/ssh/transport.ml`](File-src-ssh-transport-ml-815528325.md) | 455 | 26 | 156 / 6 / 18 | 171 / 24 | 8 (1.76%) | 33409.87 | 0 |
| [`src/ssh/wire.ml`](File-src-ssh-wire-ml-1784833683.md) | 131 | 22 | 49 / 2.23 / 6 | 27 / 5 | 8 (6.11%) | 6069.96 | 20.73 |
| [`src/storage/hostkeys.ml`](File-src-storage-hostkeys-ml-2088291033.md) | 59 | 5 | 17 / 3.4 / 5 | 14 / 6 | 9 (15.25%) | 3151.41 | 34.59 |
| [`src/storage/keys.ml`](File-src-storage-keys-ml-1654973639.md) | 143 | 14 | 46 / 3.29 / 10 | 41 / 16 | 18 (12.59%) | 9513.38 | 18.94 |
| [`src/storage/profiles.ml`](File-src-storage-profiles-ml-1275066173.md) | 115 | 13 | 31 / 2.38 / 8 | 25 / 14 | 9 (7.83%) | 7125.27 | 23.9 |
| [`src/storage/sqlite.ml`](File-src-storage-sqlite-ml-92013215.md) | 195 | 23 | 49 / 2.13 / 6 | 33 / 8 | 0 (0%) | 11666.55 | 14.98 |
| [`src/terminal/vt.ml`](File-src-terminal-vt-ml-1987677264.md) | 818 | 42 | 329 / 7.83 / 56 | 435 / 93 | 18 (2.2%) | 50439.09 | 0 |
| [`src/tools/logdump.ml`](File-src-tools-logdump-ml-1680894957.md) | 59 | 2 | 14 / 7 / 11 | 12 / 10 | 0 (0%) | 2712.96 | 35.45 |
| [`src/ui/app.ml`](File-src-ui-app-ml-813605403.md) | 3100 | 158 | 877 / 5.55 / 41 | 930 / 65 | 101 (3.26%) | 257862.66 | 0 |
| [`src/ui/button.ml`](File-src-ui-button-ml-376236744.md) | 327 | 20 | 74 / 3.7 / 17 | 61 / 21 | 92 (28.13%) | 20412.79 | 5.02 |
| [`src/ui/chrome.ml`](File-src-ui-chrome-ml-243430954.md) | 549 | 32 | 140 / 4.38 / 30 | 133 / 41 | 137 (24.95%) | 40016.12 | 0 |
| [`src/ui/form.ml`](File-src-ui-form-ml-1023373182.md) | 825 | 48 | 203 / 4.23 / 19 | 195 / 32 | 141 (17.09%) | 63631.82 | 0 |
| [`src/ui/prompt.ml`](File-src-ui-prompt-ml-211496722.md) | 359 | 18 | 73 / 4.06 / 11 | 67 / 16 | 163 (45.4%) | 26473.63 | 3.48 |
| [`src/ui/sftp.ml`](File-src-ui-sftp-ml-53176863.md) | 236 | 14 | 61 / 4.36 / 14 | 60 / 15 | 0 (0%) | 15225.06 | 10.75 |
| [`src/ui/table.ml`](File-src-ui-table-ml-2035537134.md) | 717 | 34 | 222 / 6.53 / 43 | 255 / 82 | 115 (16.04%) | 56268.52 | 0 |
| [`src/ui/terminal.ml`](File-src-ui-terminal-ml-503677160.md) | 1127 | 57 | 380 / 6.67 / 59 | 461 / 112 | 137 (12.16%) | 79546.61 | 0 |
| [`src/ui/unlock.ml`](File-src-ui-unlock-ml-1263041860.md) | 398 | 17 | 83 / 4.88 / 13 | 81 / 17 | 165 (41.46%) | 29881.59 | 0.79 |
| [`src/vault/vault.ml`](File-src-vault-vault-ml-1920187336.md) | 387 | 29 | 87 / 3 / 9 | 63 / 11 | 9 (2.33%) | 21409.39 | 1.53 |

## Functions

| Function | Location | LOC | Statements | Cyclomatic | Cognitive | Max nesting | Halstead volume | MI |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [`app.channel._error`](File-src-app-channel-ml-397047760.md#function-function-app-channel-error-function-error-message-src-app-channel-ml-652590710) | `src/app/channel.ml:50` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`app.channel._readLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-readloop-function-readloop-sess-src-app-channel-ml-32427119) | `src/app/channel.ml:80` | 21 | 15 | 11 | 18 | 3 | 925.59 | 48.91 |
| [`app.channel._ringTake`](File-src-app-channel-ml-397047760.md#function-function-app-channel-ringtake-function-ringtake-ring-limit-src-app-channel-ml-1467662600) | `src/app/channel.ml:66` | 13 | 15 | 5 | 4 | 1 | 673.03 | 55.23 |
| [`app.channel._ringWrite`](File-src-app-channel-ml-397047760.md#function-function-app-channel-ringwrite-function-ringwrite-ring-data-src-app-channel-ml-889420977) | `src/app/channel.ml:54` | 11 | 13 | 5 | 4 | 1 | 701.87 | 56.68 |
| [`app.channel._writeLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-writeloop-function-writeloop-sess-src-app-channel-ml-169483741) | `src/app/channel.ml:135` | 30 | 27 | 8 | 14 | 3 | 1099.76 | 45.41 |
| [`app.channel.close`](File-src-app-channel-ml-397047760.md#function-function-app-channel-close-function-close-sess-src-app-channel-ml-840725605) | `src/app/channel.ml:303` | 11 | 8 | 3 | 2 | 1 | 264.7 | 59.92 |
| [`app.channel.consume`](File-src-app-channel-ml-397047760.md#function-function-app-channel-consume-function-consume-sess-count-src-app-channel-ml-388821212) | `src/app/channel.ml:219` | 10 | 7 | 4 | 3 | 1 | 271.03 | 60.61 |
| [`app.channel.dimensions`](File-src-app-channel-ml-397047760.md#function-function-app-channel-dimensions-function-dimensions-sess-src-app-channel-ml-449728165) | `src/app/channel.ml:265` | 6 | 4 | 2 | 1 | 1 | 164.23 | 67.24 |
| [`app.channel.dispose`](File-src-app-channel-ml-397047760.md#function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739) | `src/app/channel.ml:315` | 6 | 5 | 2 | 1 | 1 | 116 | 68.3 |
| [`app.channel.errorMessage`](File-src-app-channel-ml-397047760.md#function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293) | `src/app/channel.ml:254` | 6 | 4 | 2 | 1 | 1 | 112 | 68.41 |
| [`app.channel.feed`](File-src-app-channel-ml-397047760.md#function-function-app-channel-feed-function-feed-sess-autocredit-true-src-app-channel-ml-2052196376) | `src/app/channel.ml:209` | 9 | 8 | 3 | 2 | 1 | 296.13 | 61.48 |
| [`app.channel.hasOutput`](File-src-app-channel-ml-397047760.md#function-function-app-channel-hasoutput-function-hasoutput-sess-src-app-channel-ml-1404274231) | `src/app/channel.ml:230` | 6 | 4 | 2 | 1 | 1 | 135.93 | 67.82 |
| [`app.channel.isOpen`](File-src-app-channel-ml-397047760.md#function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605) | `src/app/channel.ml:261` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`app.channel.pending`](File-src-app-channel-ml-397047760.md#function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243) | `src/app/channel.ml:284` | 6 | 4 | 2 | 1 | 1 | 171.3 | 67.12 |
| [`app.channel.readerLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-readerloop-function-readerloop-sess-src-app-channel-ml-1202974625) | `src/app/channel.ml:102` | 32 | 24 | 9 | 13 | 3 | 1435.37 | 43.85 |
| [`app.channel.resize`](File-src-app-channel-ml-397047760.md#function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101) | `src/app/channel.ml:291` | 11 | 10 | 3 | 2 | 1 | 296.13 | 59.57 |
| [`app.channel.send`](File-src-app-channel-ml-397047760.md#function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545) | `src/app/channel.ml:272` | 11 | 13 | 6 | 5 | 1 | 533.45 | 57.38 |
| [`app.channel.start`](File-src-app-channel-ml-397047760.md#function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602) | `src/app/channel.ml:177` | 30 | 26 | 5 | 4 | 1 | 1265.32 | 45.38 |
| [`app.channel.state`](File-src-app-channel-ml-397047760.md#function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999) | `src/app/channel.ml:247` | 6 | 4 | 2 | 1 | 1 | 109.39 | 68.48 |
| [`app.channel.takeEvents`](File-src-app-channel-ml-397047760.md#function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877) | `src/app/channel.ml:237` | 9 | 7 | 2 | 1 | 1 | 175.14 | 63.21 |
| [`app.channel.writerLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-writerloop-function-writerloop-sess-src-app-channel-ml-332825141) | `src/app/channel.ml:166` | 10 | 7 | 3 | 3 | 2 | 294.8 | 60.49 |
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
| [`app.update._checkWorker`](File-src-app-update-ml-1118156502.md#function-function-app-update-checkworker-function-checkworker-delayms-src-app-update-ml-2097558106) | `src/app/update.ml:208` | 9 | 6 | 3 | 2 | 1 | 245.18 | 62.05 |
| [`app.update._fetchRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-fetchrelease-function-fetchrelease-session-src-app-update-ml-220044387) | `src/app/update.ml:183` | 16 | 13 | 4 | 3 | 1 | 574.48 | 53.87 |
| [`app.update._readRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-readrelease-function-readrelease-request-src-app-update-ml-1630569860) | `src/app/update.ml:142` | 38 | 35 | 12 | 17 | 3 | 1992.47 | 40.82 |
| [`app.update.available`](File-src-app-update-ml-1118156502.md#function-function-app-update-available-function-available-src-app-update-ml-36947923) | `src/app/update.ml:47` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`app.update.compareVersions`](File-src-app-update-ml-1118156502.md#function-function-app-update-compareversions-function-compareversions-left-right-src-app-update-ml-1947658360) | `src/app/update.ml:86` | 12 | 12 | 5 | 5 | 2 | 495.51 | 56.92 |
| [`app.update.fetchLatest`](File-src-app-update-ml-1118156502.md#function-function-app-update-fetchlatest-function-fetchlatest-src-app-update-ml-396020103) | `src/app/update.ml:200` | 7 | 6 | 2 | 1 | 1 | 224.66 | 64.83 |
| [`app.update.normalizeDigest`](File-src-app-update-ml-1118156502.md#function-function-app-update-normalizedigest-function-normalizedigest-text-src-app-update-ml-1630088626) | `src/app/update.ml:101` | 17 | 18 | 7 | 7 | 2 | 818.36 | 51.82 |
| [`app.update.openRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-openrelease-function-openrelease-info-src-app-update-ml-851408547) | `src/app/update.ml:227` | 7 | 7 | 3 | 2 | 1 | 346.79 | 63.38 |
| [`app.update.parseRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-parserelease-function-parserelease-text-src-app-update-ml-1826335200) | `src/app/update.ml:119` | 22 | 25 | 13 | 15 | 3 | 1363.51 | 47.02 |
| [`app.update.parseVersion`](File-src-app-update-ml-1118156502.md#function-function-app-update-parseversion-function-parseversion-text-src-app-update-ml-2087815472) | `src/app/update.ml:52` | 31 | 32 | 16 | 19 | 3 | 1648.02 | 42.79 |
| [`app.update.startCheck`](File-src-app-update-ml-1118156502.md#function-function-app-update-startcheck-function-startcheck-delayms-2500-src-app-update-ml-1633771122) | `src/app/update.ml:218` | 8 | 8 | 3 | 2 | 1 | 206.32 | 63.69 |
| [`crypto.cngfile.aesCbc`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-aescbc-function-aescbc-encrypting-key-iv-input-src-crypto-cngfile-ml-1667159782) | `src/crypto/cngfile.ml:175` | 44 | 42 | 18 | 18 | 2 | 2576.21 | 37.84 |
| [`crypto.cngfile.hmacSha1`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-hmacsha1-function-hmacsha1-key-data-src-crypto-cngfile-ml-1066354570) | `src/crypto/cngfile.ml:125` | 11 | 10 | 4 | 3 | 1 | 490.66 | 57.9 |
| [`crypto.cngfile.pbkdf2`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-pbkdf2-function-pbkdf2-hashname-password-salt-iterations-length-src-crypto-cngfile-ml-1286113613) | `src/crypto/cngfile.ml:144` | 24 | 23 | 17 | 16 | 1 | 1393.31 | 45.59 |
| [`crypto.cngfile.rsaSignPkcs1`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-rsasignpkcs1-function-rsasignpkcs1-n-e-d-p-q-dp-dq-qinv-digest-hashname-src-crypto-cngfile-ml-1603142781) | `src/crypto/cngfile.ml:241` | 74 | 76 | 17 | 16 | 1 | 4240.32 | 31.54 |
| [`crypto.cngfile.sha1`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-sha1-function-sha1-data-src-crypto-cngfile-ml-2010923955) | `src/crypto/cngfile.ml:111` | 10 | 8 | 3 | 2 | 1 | 370.88 | 59.79 |
| [`crypto.der.bitString`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-bitstring-function-bitstring-r-src-crypto-der-ml-1301422751) | `src/crypto/der.ml:161` | 7 | 8 | 4 | 3 | 1 | 344.92 | 63.26 |
| [`crypto.der.context`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-context-function-context-r-number-src-crypto-der-ml-2045708410) | `src/crypto/der.ml:181` | 9 | 11 | 8 | 7 | 1 | 557.41 | 58.88 |
| [`crypto.der.expect`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-expect-function-expect-r-tag-src-crypto-der-ml-691760249) | `src/crypto/der.ml:121` | 6 | 6 | 3 | 2 | 1 | 241.48 | 65.94 |
| [`crypto.der.integer`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-integer-function-integer-r-src-crypto-der-ml-1835869575) | `src/crypto/der.ml:139` | 13 | 12 | 6 | 6 | 2 | 529.66 | 55.82 |
| [`crypto.der.nullValue`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-nullvalue-function-nullvalue-r-src-crypto-der-ml-1012478403) | `src/crypto/der.ml:171` | 6 | 6 | 3 | 2 | 1 | 199.04 | 66.52 |
| [`crypto.der.octetString`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-octetstring-function-octetstring-r-src-crypto-der-ml-1199664899) | `src/crypto/der.ml:155` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`crypto.der.oid`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-oid-function-oid-r-src-crypto-der-ml-987017355) | `src/crypto/der.ml:206` | 34 | 31 | 10 | 13 | 3 | 1136.45 | 43.85 |
| [`crypto.der.oidEncode`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-oidencode-function-oidencode-text-src-crypto-der-ml-100926310) | `src/crypto/der.ml:355` | 11 | 11 | 7 | 6 | 1 | 584.16 | 56.97 |
| [`crypto.der.peekTag`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-peektag-function-peektag-r-src-crypto-der-ml-678666089) | `src/crypto/der.ml:113` | 4 | 3 | 2 | 1 | 1 | 131.69 | 71.76 |
| [`crypto.der.read`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-read-function-read-r-src-crypto-der-ml-1195609211) | `src/crypto/der.ml:101` | 9 | 9 | 3 | 2 | 1 | 338.43 | 61.07 |
| [`crypto.der.reader`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-reader-function-reader-data-src-crypto-der-ml-1791886163) | `src/crypto/der.ml:59` | 4 | 3 | 2 | 1 | 1 | 118.54 | 72.08 |
| [`crypto.der.remaining`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-remaining-function-remaining-r-src-crypto-der-ml-1523447475) | `src/crypto/der.ml:66` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`crypto.der.sequence`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-sequence-function-sequence-r-src-crypto-der-ml-1900386435) | `src/crypto/der.ml:130` | 5 | 4 | 2 | 1 | 1 | 144.43 | 69.36 |
| [`crypto.der.writeBitString`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writebitstring-function-writebitstring-raw-src-crypto-der-ml-818709723) | `src/crypto/der.ml:369` | 3 | 1 | 1 | 0 | 0 | 79.95 | 76.13 |
| [`crypto.der.writeContext`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writecontext-function-writecontext-number-content-src-crypto-der-ml-132958879) | `src/crypto/der.ml:376` | 4 | 3 | 4 | 3 | 1 | 187.98 | 70.41 |
| [`crypto.der.writeContextPrimitive`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writecontextprimitive-function-writecontextprimitive-number-content-src-crypto-der-ml-1774341961) | `src/crypto/der.ml:384` | 4 | 3 | 4 | 3 | 1 | 187.98 | 70.41 |
| [`crypto.der.writeInteger`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writeinteger-function-writeinteger-raw-src-crypto-der-ml-289260987) | `src/crypto/der.ml:330` | 11 | 11 | 6 | 5 | 1 | 564.22 | 57.21 |
| [`crypto.der.writeNull`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writenull-function-writenull-src-crypto-der-ml-1468740935) | `src/crypto/der.ml:349` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`crypto.der.writeOctetString`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writeoctetstring-function-writeoctetstring-raw-src-crypto-der-ml-1439165519) | `src/crypto/der.ml:344` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`crypto.der.writeSequence`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writesequence-function-writesequence-content-src-crypto-der-ml-260902406) | `src/crypto/der.ml:324` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`crypto.der.writeTlv`](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writetlv-function-writetlv-tag-content-src-crypto-der-ml-1218438128) | `src/crypto/der.ml:316` | 5 | 5 | 5 | 4 | 1 | 294.8 | 66.79 |
| [`crypto.gcm.open`](File-src-crypto-gcm-ml-1817441504.md#function-function-crypto-gcm-open-function-open-key-nonce-sealed-aad-taglength-src-crypto-gcm-ml-360975787) | `src/crypto/gcm.ml:29` | 7 | 4 | 1 | 0 | 0 | 178.41 | 65.67 |
| [`crypto.gcm.seal`](File-src-crypto-gcm-ml-1817441504.md#function-function-crypto-gcm-seal-function-seal-key-nonce-plaintext-aad-taglength-src-crypto-gcm-ml-1133794492) | `src/crypto/gcm.ml:21` | 7 | 4 | 1 | 0 | 0 | 178.41 | 65.67 |
| [`crypto.pem.legacyEncrypted`](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-legacyencrypted-function-legacyencrypted-block-src-crypto-pem-ml-1020206370) | `src/crypto/pem.ml:91` | 6 | 4 | 4 | 4 | 2 | 201.91 | 66.35 |
| [`crypto.pem.parse`](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-parse-function-parse-text-src-crypto-pem-ml-590265064) | `src/crypto/pem.ml:48` | 40 | 37 | 12 | 15 | 2 | 1753.19 | 40.73 |
| [`crypto.pem.render`](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-render-function-render-label-body-src-crypto-pem-ml-786863197) | `src/crypto/pem.ml:101` | 15 | 16 | 7 | 7 | 2 | 747.94 | 53.28 |
| [`crypto.pfx.importKey`](File-src-crypto-pfx-ml-764567697.md#function-function-crypto-pfx-importkey-function-importkey-data-password-src-crypto-pfx-ml-1917484184) | `src/crypto/pfx.ml:232` | 42 | 40 | 13 | 23 | 5 | 1789.58 | 40.07 |
| [`crypto.pfx.isPfx`](File-src-crypto-pfx-ml-764567697.md#function-function-crypto-pfx-ispfx-function-ispfx-data-src-crypto-pfx-ml-318728227) | `src/crypto/pfx.ml:138` | 5 | 4 | 3 | 2 | 1 | 178.38 | 68.59 |
| [`i18n.available`](File-src-i18n-ml-1091605221.md#function-function-i18n-available-function-available-src-i18n-ml-679597786) | `src/i18n.ml:219` | 4 | 2 | 1 | 0 | 0 | 44.97 | 75.16 |
| [`i18n.directory`](File-src-i18n-ml-1091605221.md#function-function-i18n-directory-function-directory-src-i18n-ml-799138298) | `src/i18n.ml:213` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`i18n.f1`](File-src-i18n-ml-1091605221.md#function-function-i18n-f1-function-f1-key-a-src-i18n-ml-55336410) | `src/i18n.ml:281` | 3 | 1 | 1 | 0 | 0 | 77.71 | 76.22 |
| [`i18n.f2`](File-src-i18n-ml-1091605221.md#function-function-i18n-f2-function-f2-key-a-b-src-i18n-ml-1594546310) | `src/i18n.ml:286` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`i18n.f3`](File-src-i18n-ml-1091605221.md#function-function-i18n-f3-function-f3-key-a-b-c-src-i18n-ml-1556276331) | `src/i18n.ml:291` | 3 | 1 | 1 | 0 | 0 | 113.3 | 75.07 |
| [`i18n.f4`](File-src-i18n-ml-1091605221.md#function-function-i18n-f4-function-f4-key-a-b-c-d-src-i18n-ml-1424824683) | `src/i18n.ml:296` | 3 | 1 | 1 | 0 | 0 | 132 | 74.61 |
| [`i18n.fill`](File-src-i18n-ml-1091605221.md#function-function-i18n-fill-function-fill-template-values-src-i18n-ml-205047948) | `src/i18n.ml:269` | 10 | 8 | 4 | 3 | 1 | 343.02 | 59.9 |
| [`i18n.has`](File-src-i18n-ml-1091605221.md#function-function-i18n-has-function-has-key-src-i18n-ml-389098303) | `src/i18n.ml:260` | 7 | 7 | 5 | 4 | 1 | 199.65 | 64.79 |
| [`i18n.init`](File-src-i18n-ml-1091605221.md#function-function-i18n-init-function-init-directory-src-i18n-ml-1174240624) | `src/i18n.ml:350` | 14 | 15 | 6 | 7 | 2 | 514.39 | 55.21 |
| [`i18n.keysOf`](File-src-i18n-ml-1091605221.md#function-function-i18n-keysof-function-keysof-code-src-i18n-ml-1519286211) | `src/i18n.ml:302` | 12 | 11 | 5 | 5 | 2 | 403.25 | 57.54 |
| [`i18n.language`](File-src-i18n-ml-1091605221.md#function-function-i18n-language-function-language-src-i18n-ml-310442464) | `src/i18n.ml:207` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`i18n.languageName`](File-src-i18n-ml-1091605221.md#function-function-i18n-languagename-function-languagename-code-src-i18n-ml-1330956871) | `src/i18n.ml:233` | 8 | 8 | 5 | 4 | 1 | 285.29 | 62.44 |
| [`i18n.languages`](File-src-i18n-ml-1091605221.md#function-function-i18n-languages-function-languages-src-i18n-ml-877307970) | `src/i18n.ml:225` | 6 | 5 | 2 | 1 | 1 | 127.44 | 68.02 |
| [`i18n.load`](File-src-i18n-ml-1091605221.md#function-function-i18n-load-function-load-directory-src-i18n-ml-760415600) | `src/i18n.ml:157` | 33 | 32 | 11 | 13 | 2 | 1378.12 | 43.41 |
| [`i18n.saveCode`](File-src-i18n-ml-1091605221.md#function-function-i18n-savecode-function-savecode-code-src-i18n-ml-1472943139) | `src/i18n.ml:336` | 11 | 12 | 4 | 3 | 1 | 370 | 58.76 |
| [`i18n.setLanguage`](File-src-i18n-ml-1091605221.md#function-function-i18n-setlanguage-function-setlanguage-code-src-i18n-ml-582711599) | `src/i18n.ml:194` | 11 | 12 | 5 | 4 | 1 | 418.76 | 58.25 |
| [`i18n.storedCode`](File-src-i18n-ml-1091605221.md#function-function-i18n-storedcode-function-storedcode-src-i18n-ml-1166483496) | `src/i18n.ml:325` | 9 | 10 | 5 | 4 | 1 | 332.84 | 60.85 |
| [`i18n.t`](File-src-i18n-ml-1091605221.md#function-function-i18n-t-function-t-key-src-i18n-ml-1853172167) | `src/i18n.ml:244` | 14 | 13 | 8 | 9 | 2 | 446.54 | 55.37 |
| [`log.passwordchange._checkLog`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-checklog-function-checklog-v-id-path-src-log-passwordchange-ml-1350936307) | `src/log/passwordchange.ml:27` | 7 | 6 | 2 | 1 | 1 | 264.7 | 64.33 |
| [`log.passwordchange._commit`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-commit-function-commit-v-directory-plan-src-log-passwordchange-ml-225691287) | `src/log/passwordchange.ml:67` | 7 | 5 | 1 | 0 | 0 | 216.84 | 65.07 |
| [`log.passwordchange._logPath`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-logpath-function-logpath-directory-id-src-log-passwordchange-ml-629120783) | `src/log/passwordchange.ml:14` | 12 | 9 | 9 | 9 | 2 | 603.18 | 55.78 |
| [`log.passwordchange._stage`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-stage-function-stage-v-directory-plan-src-log-passwordchange-ml-645963123) | `src/log/passwordchange.ml:54` | 12 | 9 | 4 | 4 | 2 | 654.69 | 56.2 |
| [`log.passwordchange.change`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-change-function-change-v-directory-current-fresh-src-log-passwordchange-ml-523019483) | `src/log/passwordchange.ml:77` | 16 | 12 | 3 | 2 | 1 | 515 | 54.34 |
| [`log.passwordchange.recover`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-recover-function-recover-v-directory-src-log-passwordchange-ml-1308621122) | `src/log/passwordchange.ml:37` | 16 | 12 | 4 | 5 | 2 | 561.53 | 53.94 |
| [`log.sessionlog._readFrame`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-readframe-function-readframe-reader-src-log-sessionlog-ml-1220769444) | `src/log/sessionlog.ml:139` | 19 | 20 | 7 | 6 | 1 | 1376.63 | 49.19 |
| [`log.sessionlog._rewrite`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rewrite-function-rewrite-reader-output-newkey-src-log-sessionlog-ml-1316926216) | `src/log/sessionlog.ml:172` | 13 | 12 | 4 | 5 | 2 | 505.32 | 56.23 |
| [`log.sessionlog._sealFrame`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-sealframe-function-sealframe-key-aad-plaintext-src-log-sessionlog-ml-580083497) | `src/log/sessionlog.ml:112` | 7 | 5 | 1 | 0 | 0 | 298.06 | 64.11 |
| [`log.sessionlog.append`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-append-function-append-log-kind-text-src-log-sessionlog-ml-1311804390) | `src/log/sessionlog.ml:102` | 9 | 9 | 4 | 3 | 1 | 569.76 | 59.35 |
| [`log.sessionlog.close`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-close-function-close-log-src-log-sessionlog-ml-753011337) | `src/log/sessionlog.ml:247` | 6 | 6 | 3 | 2 | 1 | 166.8 | 67.06 |
| [`log.sessionlog.closeReader`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-closereader-function-closereader-reader-src-log-sessionlog-ml-1575429446) | `src/log/sessionlog.ml:167` | 4 | 2 | 1 | 0 | 0 | 91.38 | 73 |
| [`log.sessionlog.nextEntry`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-nextentry-function-nextentry-reader-src-log-sessionlog-ml-817530934) | `src/log/sessionlog.ml:159` | 7 | 6 | 2 | 1 | 1 | 168.56 | 65.7 |
| [`log.sessionlog.open`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-open-function-open-v-sessionid-path-src-log-sessionlog-ml-105102693) | `src/log/sessionlog.ml:86` | 11 | 8 | 6 | 5 | 1 | 484.26 | 57.68 |
| [`log.sessionlog.openReader`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-openreader-function-openreader-v-sessionid-path-src-log-sessionlog-ml-822703773) | `src/log/sessionlog.ml:127` | 11 | 10 | 5 | 4 | 1 | 572.02 | 57.3 |
| [`log.sessionlog.read`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-read-function-read-v-sessionid-path-src-log-sessionlog-ml-1250748361) | `src/log/sessionlog.ml:215` | 15 | 12 | 4 | 5 | 2 | 408.6 | 55.52 |
| [`log.sessionlog.rekey`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rekey-function-rekey-v-sessionid-path-outpath-newmasterkey-newsalt-src-log-sessionlog-ml-356373459) | `src/log/sessionlog.ml:187` | 25 | 22 | 7 | 7 | 2 | 1000.52 | 47.56 |
| [`mcp.http._decimal`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-decimal-function-decimal-value-src-mcp-http-ml-1463507184) | `src/mcp/http.ml:103` | 6 | 6 | 5 | 4 | 1 | 256.76 | 65.48 |
| [`mcp.http._error`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-error-function-error-message-src-mcp-http-ml-1328613718) | `src/mcp/http.ml:51` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`mcp.http._header`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-header-function-header-lines-name-src-mcp-http-ml-908380883) | `src/mcp/http.ml:122` | 9 | 5 | 3 | 3 | 2 | 322.09 | 61.22 |
| [`mcp.http._readRequest`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-readrequest-function-readrequest-sock-port-src-mcp-http-ml-1136075276) | `src/mcp/http.ml:132` | 46 | 60 | 27 | 32 | 2 | 3742.81 | 35.08 |
| [`mcp.http._reserveGeneration`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-reservegeneration-function-reservegeneration-server-src-mcp-http-ml-1119911296) | `src/mcp/http.ml:74` | 7 | 4 | 1 | 0 | 0 | 113.3 | 67.05 |
| [`mcp.http._respond`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-respond-function-respond-sock-code-reason-body-contenttype-application-json-sessiontoken-src-mcp-http-ml-268803029) | `src/mcp/http.ml:110` | 11 | 11 | 3 | 2 | 1 | 546.99 | 57.71 |
| [`mcp.http._running`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-running-function-running-server-src-mcp-http-ml-1063146552) | `src/mcp/http.ml:55` | 5 | 2 | 1 | 0 | 0 | 65.73 | 71.89 |
| [`mcp.http._serve`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-serve-function-serve-server-src-mcp-http-ml-1268038552) | `src/mcp/http.ml:179` | 63 | 43 | 18 | 51 | 6 | 2746.42 | 34.25 |
| [`mcp.http._session`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-session-function-session-server-src-mcp-http-ml-1984269932) | `src/mcp/http.ml:68` | 5 | 2 | 1 | 0 | 0 | 97.67 | 70.69 |
| [`mcp.http._setRunning`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-setrunning-function-setrunning-server-value-src-mcp-http-ml-1256962363) | `src/mcp/http.ml:61` | 6 | 3 | 1 | 0 | 0 | 93.77 | 69.08 |
| [`mcp.http._tokenFor`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-tokenfor-function-tokenfor-server-generation-src-mcp-http-ml-1402702444) | `src/mcp/http.ml:82` | 6 | 4 | 2 | 1 | 1 | 130.8 | 67.94 |
| [`mcp.http.active`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-active-function-active-server-generation-src-mcp-http-ml-1240877706) | `src/mcp/http.ml:277` | 5 | 4 | 2 | 1 | 1 | 223.48 | 68.03 |
| [`mcp.http.authorize`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-authorize-function-authorize-server-generation-src-mcp-http-ml-30539976) | `src/mcp/http.ml:91` | 11 | 10 | 3 | 2 | 1 | 320.63 | 59.33 |
| [`mcp.http.respond`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-respond-function-respond-request-answer-src-mcp-http-ml-1610798320) | `src/mcp/http.ml:271` | 5 | 4 | 2 | 1 | 1 | 114.45 | 70.07 |
| [`mcp.http.serveLoop`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-serveloop-function-serveloop-server-src-mcp-http-ml-429644902) | `src/mcp/http.ml:243` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`mcp.http.start`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-start-function-start-port-port-src-mcp-http-ml-749013506) | `src/mcp/http.ml:247` | 15 | 13 | 3 | 2 | 1 | 640.73 | 54.29 |
| [`mcp.http.stop`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-stop-function-stop-server-src-mcp-http-ml-1059502456) | `src/mcp/http.ml:283` | 11 | 9 | 3 | 2 | 1 | 292.56 | 59.61 |
| [`mcp.http.take`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-take-function-take-server-src-mcp-http-ml-133672708) | `src/mcp/http.ml:264` | 6 | 6 | 3 | 2 | 1 | 165.67 | 67.08 |
| [`mcp.protocol.argumentInt`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumentint-function-argumentint-call-key-fallback-src-mcp-protocol-ml-1669222584) | `src/mcp/protocol.ml:242` | 5 | 4 | 2 | 1 | 1 | 137.61 | 69.51 |
| [`mcp.protocol.argumentText`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumenttext-function-argumenttext-call-key-src-mcp-protocol-ml-325645118) | `src/mcp/protocol.ml:251` | 5 | 4 | 2 | 1 | 1 | 129.27 | 69.7 |
| [`mcp.protocol.failure`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-failure-function-failure-id-code-message-src-mcp-protocol-ml-1039291810) | `src/mcp/protocol.ml:114` | 8 | 6 | 1 | 0 | 0 | 261.34 | 63.24 |
| [`mcp.protocol.initializeResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-initializeresult-function-initializeresult-src-mcp-protocol-ml-756946157) | `src/mcp/protocol.ml:124` | 12 | 10 | 1 | 0 | 0 | 413.3 | 58.01 |
| [`mcp.protocol.ok`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-ok-function-ok-id-result-src-mcp-protocol-ml-706142269) | `src/mcp/protocol.ml:104` | 5 | 3 | 1 | 0 | 0 | 122.62 | 69.99 |
| [`mcp.protocol.parse`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-parse-function-parse-line-src-mcp-protocol-ml-181401385) | `src/mcp/protocol.ml:68` | 20 | 21 | 8 | 9 | 2 | 894.71 | 49.88 |
| [`mcp.protocol.tabAllows`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-taballows-function-taballows-mode-grantgeneration-activegeneration-writing-src-mcp-protocol-ml-386265202) | `src/mcp/protocol.ml:54` | 5 | 5 | 5 | 4 | 1 | 230.32 | 67.54 |
| [`mcp.protocol.textResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-textresult-function-textresult-text-iserror-src-mcp-protocol-ml-334853958) | `src/mcp/protocol.ml:221` | 9 | 7 | 1 | 0 | 0 | 284.98 | 61.86 |
| [`mcp.protocol.tools`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-tools-function-tools-src-mcp-protocol-ml-845819639) | `src/mcp/protocol.ml:162` | 28 | 26 | 1 | 0 | 0 | 1969.31 | 45.23 |
| [`mcp.protocol.toolsResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-toolsresult-function-toolsresult-src-mcp-protocol-ml-1505917473) | `src/mcp/protocol.ml:211` | 5 | 3 | 1 | 0 | 0 | 108 | 70.38 |
| [`ssh.agent._algorithm`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-algorithm-function-algorithm-blob-src-ssh-agent-ml-2115946678) | `src/ssh/agent.ml:58` | 13 | 11 | 9 | 10 | 2 | 585.06 | 55.11 |
| [`ssh.agent._all`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-all-function-all-handle-buffer-writing-src-ssh-agent-ml-882852085) | `src/ssh/agent.ml:32` | 9 | 7 | 4 | 4 | 2 | 349.77 | 60.83 |
| [`ssh.agent._error`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-error-function-error-message-src-ssh-agent-ml-1638237418) | `src/ssh/agent.ml:28` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`ssh.agent._exchange`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-exchange-function-exchange-payload-src-ssh-agent-ml-307070527) | `src/ssh/agent.ml:50` | 7 | 6 | 3 | 2 | 1 | 261.52 | 64.23 |
| [`ssh.agent._request`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-request-function-request-handle-payload-src-ssh-agent-ml-6082585) | `src/ssh/agent.ml:42` | 7 | 6 | 3 | 2 | 1 | 396.82 | 62.97 |
| [`ssh.agent.find`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-find-function-find-fingerprint-src-ssh-agent-ml-698100777) | `src/ssh/agent.ml:90` | 6 | 4 | 3 | 3 | 2 | 133.44 | 67.74 |
| [`ssh.agent.identities`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-identities-function-identities-src-ssh-agent-ml-857458437) | `src/ssh/agent.ml:72` | 17 | 16 | 7 | 7 | 2 | 880.5 | 51.6 |
| [`ssh.agent.sign`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-sign-function-sign-identity-authrequest-src-ssh-agent-ml-427663248) | `src/ssh/agent.ml:98` | 14 | 13 | 7 | 6 | 1 | 840.25 | 53.58 |
| [`ssh.agentio._error`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450) | `src/ssh/agentio.ml:15` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`ssh.agentio.close`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091) | `src/ssh/agentio.ml:84` | 4 | 2 | 1 | 0 | 0 | 41.21 | 75.42 |
| [`ssh.agentio.open`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881) | `src/ssh/agentio.ml:39` | 11 | 11 | 9 | 8 | 1 | 678.28 | 56.25 |
| [`ssh.agentio.transfer`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034) | `src/ssh/agentio.ml:51` | 31 | 26 | 8 | 8 | 2 | 1242.41 | 44.73 |
| [`ssh.auth._publicKeyProbe`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-publickeyprobe-function-publickeyprobe-t-user-algorithm-keyblob-src-ssh-auth-ml-922973949) | `src/ssh/auth.ml:293` | 21 | 18 | 10 | 14 | 3 | 965.49 | 48.91 |
| [`ssh.auth._sendSigned`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-sendsigned-function-sendsigned-t-user-algorithm-keyblob-signatureblob-src-ssh-auth-ml-827749852) | `src/ssh/auth.ml:315` | 5 | 3 | 1 | 0 | 0 | 300.83 | 67.26 |
| [`ssh.auth.agentLogin`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-agentlogin-function-agentlogin-t-user-fingerprint-src-ssh-auth-ml-2115848038) | `src/ssh/auth.ml:323` | 11 | 11 | 3 | 2 | 1 | 745.07 | 56.77 |
| [`ssh.auth.login`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-login-function-login-t-user-privatekey-publickey-src-ssh-auth-ml-954946890) | `src/ssh/auth.ml:162` | 10 | 13 | 8 | 7 | 1 | 712.55 | 57.13 |
| [`ssh.auth.loginRsa`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-loginrsa-function-loginrsa-t-user-privatekey-src-ssh-auth-ml-396223192) | `src/ssh/auth.ml:180` | 20 | 20 | 8 | 7 | 1 | 911.73 | 49.82 |
| [`ssh.auth.password`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-password-function-password-t-user-secret-src-ssh-auth-ml-577334674) | `src/ssh/auth.ml:139` | 6 | 6 | 4 | 3 | 1 | 282.03 | 65.33 |
| [`ssh.auth.passwordOffered`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordoffered-function-passwordoffered-methods-src-ssh-auth-ml-937355177) | `src/ssh/auth.ml:239` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.auth.passwordOn`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordon-function-passwordon-t-user-secret-src-ssh-auth-ml-387327958) | `src/ssh/auth.ml:232` | 4 | 3 | 3 | 2 | 1 | 187.3 | 70.55 |
| [`ssh.clientkey.close`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-close-function-close-key-src-ssh-clientkey-ml-1347637910) | `src/ssh/clientkey.ml:119` | 6 | 6 | 3 | 2 | 1 | 214.05 | 66.3 |
| [`ssh.clientkey.fingerprint`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-fingerprint-function-fingerprint-blob-src-ssh-clientkey-ml-1407596340) | `src/ssh/clientkey.ml:60` | 9 | 7 | 3 | 2 | 1 | 335 | 61.1 |
| [`ssh.clientkey.generate`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-generate-function-generate-label-comment-src-ssh-clientkey-ml-1183925817) | `src/ssh/clientkey.ml:73` | 8 | 9 | 4 | 3 | 1 | 412.18 | 61.45 |
| [`ssh.clientkey.publicPoint`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-publicpoint-function-publicpoint-blob-src-ssh-clientkey-ml-1688639710) | `src/ssh/clientkey.ml:101` | 15 | 16 | 10 | 9 | 1 | 844.3 | 52.51 |
| [`ssh.hostkey.describe`](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-describe-function-describe-blob-src-ssh-hostkey-ml-238493490) | `src/ssh/hostkey.ml:75` | 6 | 5 | 2 | 1 | 1 | 209.59 | 66.5 |
| [`ssh.hostkey.verify`](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-verify-function-verify-keyblob-signatureblob-data-src-ssh-hostkey-ml-1048210820) | `src/ssh/hostkey.ml:153` | 45 | 50 | 21 | 33 | 2 | 2457.59 | 37.37 |
| [`ssh.keyexport.openssh`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-openssh-function-openssh-key-comment-src-ssh-keyexport-ml-2113194464) | `src/ssh/keyexport.ml:197` | 18 | 18 | 7 | 6 | 1 | 1197.14 | 50.12 |
| [`ssh.keyexport.pkcs1Pem`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-pkcs1pem-function-pkcs1pem-key-src-ssh-keyexport-ml-310154106) | `src/ssh/keyexport.ml:327` | 10 | 10 | 3 | 2 | 1 | 328.09 | 60.17 |
| [`ssh.keyexport.pkcs8Pem`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-pkcs8pem-function-pkcs8pem-key-passphrase-src-ssh-keyexport-ml-455113381) | `src/ssh/keyexport.ml:307` | 16 | 16 | 5 | 4 | 1 | 595.23 | 53.63 |
| [`ssh.keyexport.ppk`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-ppk-function-ppk-key-comment-passphrase-src-ssh-keyexport-ml-616322833) | `src/ssh/keyexport.ml:222` | 36 | 31 | 12 | 12 | 2 | 2023.27 | 41.29 |
| [`ssh.keyexport.publicLine`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-publicline-function-publicline-key-comment-src-ssh-keyexport-ml-865830484) | `src/ssh/keyexport.ml:166` | 9 | 10 | 5 | 4 | 1 | 536.57 | 59.4 |
| [`ssh.keyfile.cleanLabel`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-cleanlabel-function-cleanlabel-text-src-ssh-keyfile-ml-1748392730) | `src/ssh/keyfile.ml:132` | 27 | 25 | 13 | 18 | 3 | 1063.77 | 45.83 |
| [`ssh.keyfile.close`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-close-function-close-key-src-ssh-keyfile-ml-315843926) | `src/ssh/keyfile.ml:120` | 8 | 9 | 4 | 3 | 1 | 311.85 | 62.3 |
| [`ssh.keyfile.ecdsaKey`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-ecdsakey-function-ecdsakey-label-rawscalar-blob-comment-format-src-ssh-keyfile-ml-444997522) | `src/ssh/keyfile.ml:101` | 16 | 14 | 5 | 4 | 1 | 665.96 | 53.29 |
| [`ssh.keyfile.ecPublicParts`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-ecpublicparts-function-ecpublicparts-blob-src-ssh-keyfile-ml-1840795480) | `src/ssh/keyfile.ml:79` | 15 | 19 | 11 | 10 | 1 | 1083.43 | 51.62 |
| [`ssh.keyfile.scalar`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-scalar-function-scalar-raw-src-ssh-keyfile-ml-1385207283) | `src/ssh/keyfile.ml:62` | 14 | 12 | 7 | 7 | 2 | 594.69 | 54.63 |
| [`ssh.keyimport.detect`](File-src-ssh-keyimport-ml-541329316.md#function-function-ssh-keyimport-detect-function-detect-data-src-ssh-keyimport-ml-1557056343) | `src/ssh/keyimport.ml:531` | 10 | 14 | 10 | 9 | 1 | 759.55 | 56.67 |
| [`ssh.keyimport.parse`](File-src-ssh-keyimport-ml-541329316.md#function-function-ssh-keyimport-parse-function-parse-data-passphrase-src-ssh-keyimport-ml-1680907266) | `src/ssh/keyimport.ml:546` | 24 | 30 | 13 | 18 | 2 | 1347.53 | 46.23 |
| [`ssh.rsakey.fromComponents`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-fromcomponents-function-fromcomponents-n-e-d-p-q-qinv-dp-void-dq-void-src-ssh-rsakey-ml-1838372862) | `src/ssh/rsakey.ml:120` | 14 | 8 | 5 | 4 | 1 | 1041.22 | 53.2 |
| [`ssh.rsakey.fromDer`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-fromder-function-fromder-encoded-src-ssh-rsakey-ml-825705529) | `src/ssh/rsakey.ml:137` | 35 | 47 | 20 | 19 | 1 | 1992.28 | 40.53 |
| [`ssh.rsakey.publicBlob`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-publicblob-function-publicblob-key-src-ssh-rsakey-ml-344112264) | `src/ssh/rsakey.ml:187` | 4 | 3 | 3 | 2 | 1 | 272.63 | 69.41 |
| [`ssh.rsakey.publicParts`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-publicparts-function-publicparts-blob-src-ssh-rsakey-ml-491509086) | `src/ssh/rsakey.ml:194` | 14 | 19 | 9 | 8 | 1 | 782.32 | 53.53 |
| [`ssh.rsakey.selfTest`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-selftest-function-selftest-key-src-ssh-rsakey-ml-165913824) | `src/ssh/rsakey.ml:222` | 10 | 11 | 4 | 3 | 1 | 459.04 | 59.01 |
| [`ssh.rsakey.sign`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-sign-function-sign-key-digest-hashname-src-ssh-rsakey-ml-2128174757) | `src/ssh/rsakey.ml:213` | 5 | 4 | 2 | 1 | 1 | 340.06 | 66.76 |
| [`ssh.rsakey.toDer`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-toder-function-toder-key-src-ssh-rsakey-ml-335550536) | `src/ssh/rsakey.ml:175` | 8 | 6 | 2 | 1 | 1 | 610.5 | 60.53 |
| [`ssh.rsakey.wipe`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-wipe-function-wipe-key-src-ssh-rsakey-ml-1432219640) | `src/ssh/rsakey.ml:235` | 12 | 19 | 10 | 9 | 1 | 826.61 | 54.69 |
| [`ssh.session.close`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-close-function-close-ch-src-ssh-session-ml-608176508) | `src/ssh/session.ml:455` | 7 | 6 | 3 | 2 | 1 | 274.02 | 64.09 |
| [`ssh.session.consume`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-consume-function-consume-ch-count-src-ssh-session-ml-513235303) | `src/ssh/session.ml:280` | 10 | 10 | 5 | 4 | 1 | 484.26 | 58.71 |
| [`ssh.session.open`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-open-function-open-t-src-ssh-session-ml-745445997) | `src/ssh/session.ml:126` | 48 | 52 | 22 | 41 | 3 | 3081.1 | 35.94 |
| [`ssh.session.pendingBytes`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-pendingbytes-function-pendingbytes-ch-src-ssh-session-ml-1649280324) | `src/ssh/session.ml:357` | 4 | 3 | 2 | 1 | 1 | 89.86 | 72.92 |
| [`ssh.session.read`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-read-function-read-ch-autocredit-true-src-ssh-session-ml-346342923) | `src/ssh/session.ml:365` | 73 | 63 | 25 | 49 | 3 | 3405.92 | 31.26 |
| [`ssh.session.requestPty`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestpty-function-requestpty-ch-term-columns-rows-src-ssh-session-ml-604043432) | `src/ssh/session.ml:208` | 19 | 24 | 10 | 16 | 2 | 1294 | 48.97 |
| [`ssh.session.requestShell`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestshell-function-requestshell-ch-src-ssh-session-ml-1972401256) | `src/ssh/session.ml:230` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.session.requestSubsystem`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestsubsystem-function-requestsubsystem-ch-name-src-ssh-session-ml-2142189167) | `src/ssh/session.ml:234` | 3 | 1 | 1 | 0 | 0 | 87.57 | 75.86 |
| [`ssh.session.resize`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-resize-function-resize-ch-columns-rows-src-ssh-session-ml-973984098) | `src/ssh/session.ml:295` | 5 | 3 | 1 | 0 | 0 | 394.84 | 66.44 |
| [`ssh.session.write`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-write-function-write-ch-data-src-ssh-session-ml-1268362646) | `src/ssh/session.ml:340` | 13 | 16 | 7 | 6 | 1 | 646.29 | 55.08 |
| [`ssh.sftp._attributes`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-attributes-function-attributes-reader-src-ssh-sftp-ml-1030157004) | `src/ssh/sftp.ml:203` | 36 | 28 | 13 | 18 | 2 | 1236.59 | 42.65 |
| [`ssh.sftp._checkCancel`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-checkcancel-function-checkcancel-transfer-src-ssh-sftp-ml-382689708) | `src/ssh/sftp.ml:107` | 6 | 4 | 2 | 1 | 1 | 116 | 68.3 |
| [`ssh.sftp._closeHandle`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-closehandle-function-closehandle-client-handle-src-ssh-sftp-ml-1424893610) | `src/ssh/sftp.ml:199` | 3 | 1 | 1 | 0 | 0 | 112 | 75.11 |
| [`ssh.sftp._downloadBytes`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-downloadbytes-function-downloadbytes-client-handle-local-transfer-total-src-ssh-sftp-ml-596195184) | `src/ssh/sftp.ml:312` | 23 | 22 | 12 | 20 | 4 | 1394.19 | 46.66 |
| [`ssh.sftp._downloadOpened`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-downloadopened-function-downloadopened-client-remote-temporary-transfer-total-src-ssh-sftp-ml-104139636) | `src/ssh/sftp.ml:336` | 18 | 16 | 7 | 8 | 2 | 805.3 | 51.33 |
| [`ssh.sftp._error`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-error-function-error-message-src-ssh-sftp-ml-362049668) | `src/ssh/sftp.ml:78` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`ssh.sftp._handle`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-handle-function-handle-reply-operation-src-ssh-sftp-ml-1109459052) | `src/ssh/sftp.ml:192` | 6 | 6 | 5 | 4 | 1 | 388.42 | 64.22 |
| [`ssh.sftp._increment`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-increment-function-increment-transfer-count-total-src-ssh-sftp-ml-557480161) | `src/ssh/sftp.ml:99` | 7 | 4 | 1 | 0 | 0 | 143.06 | 66.34 |
| [`ssh.sftp._installDownload`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-installdownload-function-installdownload-transfer-temporary-local-replace-src-ssh-sftp-ml-1307825572) | `src/ssh/sftp.ml:365` | 4 | 2 | 1 | 0 | 0 | 109.39 | 72.46 |
| [`ssh.sftp._name`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-name-function-name-reader-src-ssh-sftp-ml-1191169348) | `src/ssh/sftp.ml:240` | 6 | 4 | 1 | 0 | 0 | 169.92 | 67.27 |
| [`ssh.sftp._openFile`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-openfile-function-openfile-client-path-mode-src-ssh-sftp-ml-1579487026) | `src/ssh/sftp.ml:308` | 3 | 1 | 1 | 0 | 0 | 190.16 | 73.5 |
| [`ssh.sftp._packet`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-packet-function-packet-client-src-ssh-sftp-ml-627186) | `src/ssh/sftp.ml:137` | 5 | 4 | 3 | 2 | 1 | 237.74 | 67.71 |
| [`ssh.sftp._readDir`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readdir-function-readdir-client-handle-transfer-src-ssh-sftp-ml-1825357223) | `src/ssh/sftp.ml:276` | 22 | 22 | 11 | 19 | 3 | 1061.6 | 48.05 |
| [`ssh.sftp._readExact`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readexact-function-readexact-client-size-src-ssh-sftp-ml-665404527) | `src/ssh/sftp.ml:114` | 22 | 20 | 7 | 13 | 3 | 850.63 | 49.26 |
| [`ssh.sftp._rename`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-rename-function-rename-client-temporary-remote-replace-transfer-src-ssh-sftp-ml-929027430) | `src/ssh/sftp.ml:388` | 8 | 5 | 2 | 1 | 1 | 355.74 | 62.17 |
| [`ssh.sftp._request`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-request-function-request-client-kind-body-src-ssh-sftp-ml-1630159238) | `src/ssh/sftp.ml:148` | 9 | 8 | 2 | 1 | 1 | 425 | 60.51 |
| [`ssh.sftp._requireOk`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-requireok-function-requireok-reply-operation-src-ssh-sftp-ml-467826738) | `src/ssh/sftp.ml:186` | 5 | 4 | 2 | 1 | 1 | 153.73 | 69.17 |
| [`ssh.sftp._send`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-send-function-send-client-payload-src-ssh-sftp-ml-455779938) | `src/ssh/sftp.ml:143` | 4 | 2 | 1 | 0 | 0 | 154.29 | 71.41 |
| [`ssh.sftp._status`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-status-function-status-reply-src-ssh-sftp-ml-2092730483) | `src/ssh/sftp.ml:181` | 4 | 3 | 2 | 1 | 1 | 144.43 | 71.48 |
| [`ssh.sftp._uploadBytes`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-uploadbytes-function-uploadbytes-client-local-handle-transfer-src-ssh-sftp-ml-1252081172) | `src/ssh/sftp.ml:370` | 17 | 15 | 3 | 3 | 2 | 722.57 | 52.74 |
| [`ssh.sftp._uploadOpened`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-uploadopened-function-uploadopened-client-local-temporary-remote-replace-transfer-src-ssh-sftp-ml-17629685) | `src/ssh/sftp.ml:397` | 12 | 11 | 6 | 6 | 2 | 708.47 | 55.69 |
| [`ssh.sftp.cancel`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-cancel-function-cancel-transfer-src-ssh-sftp-ml-1718401556) | `src/ssh/sftp.ml:86` | 6 | 3 | 1 | 0 | 0 | 83.76 | 69.43 |
| [`ssh.sftp.childPath`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-childpath-function-childpath-directory-name-src-ssh-sftp-ml-474168879) | `src/ssh/sftp.ml:256` | 8 | 8 | 8 | 8 | 2 | 402.37 | 60.99 |
| [`ssh.sftp.close`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-close-function-close-client-src-ssh-sftp-ml-1728441820) | `src/ssh/sftp.ml:174` | 6 | 5 | 2 | 1 | 1 | 229.06 | 66.23 |
| [`ssh.sftp.download`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-download-function-download-client-remote-local-replace-transfer-src-ssh-sftp-ml-748286792) | `src/ssh/sftp.ml:355` | 9 | 9 | 5 | 4 | 1 | 655.44 | 58.79 |
| [`ssh.sftp.list`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-list-function-list-client-directory-transfer-src-ssh-sftp-ml-843012406) | `src/ssh/sftp.ml:299` | 8 | 8 | 3 | 2 | 1 | 393.5 | 61.73 |
| [`ssh.sftp.newTransfer`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-newtransfer-function-newtransfer-src-ssh-sftp-ml-1839012527) | `src/ssh/sftp.ml:82` | 3 | 1 | 1 | 0 | 0 | 89.86 | 75.78 |
| [`ssh.sftp.open`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-open-function-open-t-src-ssh-sftp-ml-1065972701) | `src/ssh/sftp.ml:158` | 15 | 14 | 6 | 6 | 2 | 819.09 | 53.14 |
| [`ssh.sftp.progress`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-progress-function-progress-transfer-src-ssh-sftp-ml-297930492) | `src/ssh/sftp.ml:93` | 5 | 2 | 1 | 0 | 0 | 97.67 | 70.69 |
| [`ssh.sftp.realPath`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-realpath-function-realpath-client-path-src-ssh-sftp-ml-1423950657) | `src/ssh/sftp.ml:247` | 8 | 9 | 5 | 4 | 1 | 573.26 | 60.31 |
| [`ssh.sftp.stat`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-stat-function-stat-client-path-src-ssh-sftp-ml-1113775801) | `src/ssh/sftp.ml:265` | 10 | 9 | 4 | 4 | 2 | 396.82 | 59.45 |
| [`ssh.sftp.upload`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-upload-function-upload-client-local-remote-replace-transfer-src-ssh-sftp-ml-228014768) | `src/ssh/sftp.ml:410` | 16 | 17 | 7 | 8 | 2 | 974.09 | 51.87 |
| [`ssh.transport._exchange`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396) | `src/ssh/transport.ml:425` | 50 | 50 | 14 | 14 | 2 | 2824.7 | 36.89 |
| [`ssh.transport._exchangeKeys`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchangekeys-function-exchangekeys-t-privatekey-initial-selectedhost-src-ssh-transport-ml-669800012) | `src/ssh/transport.ml:480` | 23 | 19 | 8 | 7 | 1 | 1346.28 | 47.31 |
| [`ssh.transport._finishConnect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-finishconnect-function-finishconnect-sock-address-deadline-src-ssh-transport-ml-1757021957) | `src/ssh/transport.ml:346` | 24 | 25 | 10 | 15 | 2 | 1530.13 | 46.25 |
| [`ssh.transport._handshake`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517) | `src/ssh/transport.ml:394` | 19 | 19 | 7 | 8 | 2 | 738.76 | 51.08 |
| [`ssh.transport._kexRead`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073) | `src/ssh/transport.ml:416` | 8 | 7 | 5 | 6 | 2 | 262.33 | 62.69 |
| [`ssh.transport._verifiedKeys`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-verifiedkeys-function-verifiedkeys-t-hostkeyblob-signature-clientpublic-serverpublic-shared-initial-src-ssh-transport-ml-1563340732) | `src/ssh/transport.ml:505` | 13 | 9 | 2 | 1 | 1 | 703.22 | 55.5 |
| [`ssh.transport.close`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177) | `src/ssh/transport.ml:536` | 10 | 13 | 7 | 6 | 1 | 546.81 | 58.07 |
| [`ssh.transport.connect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-src-ssh-transport-ml-1917383764) | `src/ssh/transport.ml:371` | 22 | 22 | 9 | 8 | 1 | 1656.04 | 46.97 |
| [`ssh.transport.interrupt`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375) | `src/ssh/transport.ml:529` | 4 | 3 | 3 | 2 | 1 | 149.34 | 71.24 |
| [`ssh.transport.receive`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971) | `src/ssh/transport.ml:549` | 14 | 14 | 7 | 10 | 2 | 540.54 | 54.92 |
| [`ssh.transport.send`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775) | `src/ssh/transport.ml:564` | 7 | 4 | 1 | 0 | 0 | 134.89 | 66.52 |
| [`ssh.transport.setDeadline`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-setdeadline-function-setdeadline-t-timeoutms-src-ssh-transport-ml-2114682654) | `src/ssh/transport.ml:520` | 8 | 8 | 3 | 2 | 1 | 300.83 | 62.54 |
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
| [`storage.keys.fingerprint`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-fingerprint-function-fingerprint-record-src-storage-keys-ml-931067018) | `src/storage/keys.ml:193` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`storage.keys.get`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-get-function-get-v-id-src-storage-keys-ml-601322108) | `src/storage/keys.ml:94` | 6 | 6 | 3 | 2 | 1 | 417.17 | 64.27 |
| [`storage.keys.inUse`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-inuse-function-inuse-v-id-src-storage-keys-ml-1011253040) | `src/storage/keys.ml:210` | 6 | 6 | 3 | 2 | 1 | 286.62 | 65.42 |
| [`storage.keys.list`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-list-function-list-v-src-storage-keys-ml-1128185583) | `src/storage/keys.ml:111` | 16 | 14 | 5 | 6 | 2 | 797.66 | 52.74 |
| [`storage.keys.loadPrivate`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-loadprivate-function-loadprivate-v-id-src-storage-keys-ml-526152146) | `src/storage/keys.ml:132` | 9 | 9 | 3 | 2 | 1 | 533.83 | 59.68 |
| [`storage.keys.publicLine`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-publicline-function-publicline-record-src-storage-keys-ml-612029198) | `src/storage/keys.ml:184` | 6 | 5 | 2 | 1 | 1 | 205.13 | 66.57 |
| [`storage.keys.rekey`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-rekey-function-rekey-v-plan-src-storage-keys-ml-741815178) | `src/storage/keys.ml:146` | 35 | 30 | 10 | 16 | 3 | 1885.85 | 42.04 |
| [`storage.keys.remove`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-remove-function-remove-v-id-src-storage-keys-ml-1331242152) | `src/storage/keys.ml:200` | 5 | 4 | 2 | 1 | 1 | 242.5 | 67.79 |
| [`storage.keys.rename`](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-rename-function-rename-v-id-label-src-storage-keys-ml-35811692) | `src/storage/keys.ml:80` | 10 | 9 | 5 | 4 | 1 | 579.03 | 58.17 |
| [`storage.profiles.create`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-create-function-create-v-name-host-port-username-authmethod-keyid-void-agentfingerprint-src-storage-profiles-ml-2058147839) | `src/storage/profiles.ml:85` | 7 | 5 | 2 | 1 | 1 | 441.12 | 62.78 |
| [`storage.profiles.get`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-get-function-get-v-id-src-storage-profiles-ml-23159896) | `src/storage/profiles.ml:96` | 6 | 6 | 3 | 2 | 1 | 302.21 | 65.25 |
| [`storage.profiles.list`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-list-function-list-v-src-storage-profiles-ml-1383120415) | `src/storage/profiles.ml:113` | 27 | 21 | 8 | 14 | 3 | 1077.76 | 46.47 |
| [`storage.profiles.remove`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-remove-function-remove-v-id-src-storage-profiles-ml-874326332) | `src/storage/profiles.ml:195` | 5 | 4 | 2 | 1 | 1 | 242.5 | 67.79 |
| [`storage.profiles.setAuth`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setauth-function-setauth-v-id-authmethod-keyid-agentfingerprint-src-storage-profiles-ml-25234283) | `src/storage/profiles.ml:170` | 6 | 4 | 2 | 1 | 1 | 345 | 64.99 |
| [`storage.profiles.setConnectionInfo`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setconnectioninfo-function-setconnectioninfo-v-id-connectedat-osid-osname-fingerprint-src-storage-profiles-ml-2028476372) | `src/storage/profiles.ml:185` | 6 | 4 | 2 | 1 | 1 | 331.93 | 65.1 |
| [`storage.profiles.setSudoPolicy`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setsudopolicy-function-setsudopolicy-v-id-mode-allowlist-windowseconds-src-storage-profiles-ml-1895504837) | `src/storage/profiles.ml:157` | 6 | 4 | 2 | 1 | 1 | 331.93 | 65.1 |
| [`storage.profiles.update`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-update-function-update-v-profile-src-storage-profiles-ml-1266600832) | `src/storage/profiles.ml:144` | 6 | 4 | 2 | 1 | 1 | 537.51 | 63.64 |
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
| [`terminal.vt._clearGlyph`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-clearglyph-function-clearglyph-s-row-col-src-terminal-vt-ml-35076256) | `src/terminal/vt.ml:351` | 8 | 4 | 4 | 3 | 1 | 371.38 | 61.77 |
| [`terminal.vt._putChar`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-putchar-function-putchar-s-cp-src-terminal-vt-ml-1330200597) | `src/terminal/vt.ml:360` | 26 | 22 | 11 | 10 | 1 | 1247.35 | 45.98 |
| [`terminal.vt._resizeCells`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resizecells-function-resizecells-cells-oldcols-oldrows-cols-rows-src-terminal-vt-ml-385545886) | `src/terminal/vt.ml:906` | 15 | 14 | 7 | 9 | 3 | 608.76 | 53.91 |
| [`terminal.vt.blankCell`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-blankcell-function-blankcell-src-terminal-vt-ml-168442705) | `src/terminal/vt.ml:978` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`terminal.vt.feed`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-feed-function-feed-s-data-src-terminal-vt-ml-1184844878) | `src/terminal/vt.ml:834` | 69 | 50 | 36 | 93 | 5 | 3057.33 | 30.64 |
| [`terminal.vt.glyphText`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-glyphtext-function-glyphtext-cp-src-terminal-vt-ml-1627126980) | `src/terminal/vt.ml:984` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`terminal.vt.historyCell`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-historycell-function-historycell-s-index-col-src-terminal-vt-ml-1711641928) | `src/terminal/vt.ml:970` | 6 | 6 | 5 | 4 | 1 | 330.34 | 64.72 |
| [`terminal.vt.inputBytes`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-inputbytes-function-inputbytes-code-src-terminal-vt-ml-1717691800) | `src/terminal/vt.ml:990` | 18 | 16 | 8 | 7 | 1 | 504.02 | 52.62 |
| [`terminal.vt.line`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-line-function-line-s-row-src-terminal-vt-ml-647164602) | `src/terminal/vt.ml:308` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`terminal.vt.new`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-new-function-new-cols-80-rows-24-src-terminal-vt-ml-936376469) | `src/terminal/vt.ml:142` | 6 | 3 | 1 | 0 | 0 | 529.52 | 63.82 |
| [`terminal.vt.resize`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resize-function-resize-s-cols-rows-src-terminal-vt-ml-295950320) | `src/terminal/vt.ml:926` | 20 | 23 | 10 | 11 | 2 | 1023.35 | 49.2 |
| [`ui.app._agentKeysWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-agentkeysworker-function-agentkeysworker-ignored-src-ui-app-ml-2141995896) | `src/ui/app.ml:880` | 3 | 1 | 1 | 0 | 0 | 43.19 | 78.01 |
| [`ui.app._aiModeText`](File-src-ui-app-ml-813605403.md#function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149) | `src/ui/app.ml:3068` | 7 | 8 | 4 | 3 | 1 | 250.36 | 64.23 |
| [`ui.app._appendMcpMenu`](File-src-ui-app-ml-813605403.md#function-function-ui-app-appendmcpmenu-function-appendmcpmenu-menu-tab-src-ui-app-ml-1138995141) | `src/ui/app.ml:2719` | 9 | 8 | 4 | 4 | 2 | 576.98 | 59.31 |
| [`ui.app._applyGlobalTabAccess`](File-src-ui-app-ml-813605403.md#function-function-ui-app-applyglobaltabaccess-function-applyglobaltabaccess-src-ui-app-ml-137229437) | `src/ui/app.ml:2659` | 10 | 7 | 2 | 1 | 1 | 146.95 | 62.74 |
| [`ui.app._authenticate`](File-src-ui-app-ml-813605403.md#function-function-ui-app-authenticate-function-authenticate-t-profile-remember-src-ui-app-ml-1501354341) | `src/ui/app.ml:2262` | 54 | 49 | 18 | 25 | 3 | 3157.04 | 35.29 |
| [`ui.app._changeMasterPassword`](File-src-ui-app-ml-813605403.md#function-function-ui-app-changemasterpassword-function-changemasterpassword-form-src-ui-app-ml-544041245) | `src/ui/app.ml:1607` | 54 | 41 | 11 | 11 | 2 | 2009.7 | 37.6 |
| [`ui.app._changePasswordWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-changepasswordworker-function-changepasswordworker-request-src-ui-app-ml-893975544) | `src/ui/app.ml:1599` | 3 | 1 | 1 | 0 | 0 | 130.8 | 74.64 |
| [`ui.app._clientWidth`](File-src-ui-app-ml-813605403.md#function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211) | `src/ui/app.ml:582` | 4 | 2 | 1 | 0 | 0 | 60.94 | 74.23 |
| [`ui.app._closeLog`](File-src-ui-app-ml-813605403.md#function-function-ui-app-closelog-function-closelog-tab-src-ui-app-ml-50728152) | `src/ui/app.ml:2129` | 6 | 6 | 3 | 2 | 1 | 185.84 | 66.73 |
| [`ui.app._connectionHost`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionhost-function-connectionhost-t-profile-expected-src-ui-app-ml-2033975186) | `src/ui/app.ml:2317` | 10 | 8 | 5 | 4 | 1 | 444.61 | 58.97 |
| [`ui.app._connectionPhase`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionphase-function-connectionphase-request-src-ui-app-ml-327114312) | `src/ui/app.ml:2248` | 8 | 5 | 2 | 1 | 1 | 235.02 | 63.43 |
| [`ui.app._connectionWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionworker-function-connectionworker-request-src-ui-app-ml-1174978710) | `src/ui/app.ml:2233` | 14 | 19 | 8 | 7 | 1 | 1252.14 | 52.23 |
| [`ui.app._connectProfile`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectprofile-function-connectprofile-profile-src-ui-app-ml-1132021752) | `src/ui/app.ml:2343` | 93 | 80 | 19 | 22 | 3 | 5072.75 | 28.56 |
| [`ui.app._contentRect`](File-src-ui-app-ml-813605403.md#function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091) | `src/ui/app.ml:594` | 10 | 10 | 3 | 2 | 1 | 383.37 | 59.69 |
| [`ui.app._databasePath`](File-src-ui-app-ml-813605403.md#function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185) | `src/ui/app.ml:3586` | 9 | 6 | 3 | 2 | 1 | 290 | 61.54 |
| [`ui.app._globalTabMode`](File-src-ui-app-ml-813605403.md#function-function-ui-app-globaltabmode-function-globaltabmode-src-ui-app-ml-1712738867) | `src/ui/app.ml:2652` | 6 | 6 | 3 | 2 | 1 | 112 | 68.27 |
| [`ui.app._loadSettings`](File-src-ui-app-ml-813605403.md#function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355) | `src/ui/app.ml:411` | 13 | 12 | 3 | 2 | 1 | 387.74 | 57.17 |
| [`ui.app._logEvent`](File-src-ui-app-ml-813605403.md#function-function-ui-app-logevent-function-logevent-tab-text-src-ui-app-ml-581167897) | `src/ui/app.ml:2118` | 10 | 8 | 4 | 3 | 1 | 355 | 59.79 |
| [`ui.app._logsDirectory`](File-src-ui-app-ml-813605403.md#function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927) | `src/ui/app.ml:2095` | 7 | 6 | 3 | 2 | 1 | 280 | 64.03 |
| [`ui.app._mcpPoll`](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171) | `src/ui/app.ml:3514` | 34 | 30 | 12 | 15 | 3 | 1679.84 | 42.39 |
| [`ui.app._mcpTabAccess`](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcptabaccess-function-mcptabaccess-tab-writing-src-ui-app-ml-706456412) | `src/ui/app.ml:2642` | 7 | 7 | 4 | 3 | 1 | 275.78 | 63.94 |
| [`ui.app._openAuthenticated`](File-src-ui-app-ml-813605403.md#function-function-ui-app-openauthenticated-function-openauthenticated-profile-expected-src-ui-app-ml-480457577) | `src/ui/app.ml:2328` | 14 | 13 | 4 | 4 | 2 | 682.43 | 54.62 |
| [`ui.app._pickTabMcpAction`](File-src-ui-app-ml-813605403.md#function-function-ui-app-picktabmcpaction-function-picktabmcpaction-ui-id-src-ui-app-ml-1985477023) | `src/ui/app.ml:2695` | 3 | 1 | 1 | 0 | 0 | 34.87 | 78.66 |
| [`ui.app._pollUpdate`](File-src-ui-app-ml-813605403.md#function-function-ui-app-pollupdate-function-pollupdate-src-ui-app-ml-2024407417) | `src/ui/app.ml:3550` | 14 | 14 | 5 | 5 | 2 | 609.33 | 54.83 |
| [`ui.app._profileAgentKeys`](File-src-ui-app-ml-813605403.md#function-function-ui-app-profileagentkeys-function-profileagentkeys-src-ui-app-ml-582809821) | `src/ui/app.ml:884` | 10 | 8 | 3 | 2 | 1 | 283.63 | 60.61 |
| [`ui.app._recoverLogWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-recoverlogworker-function-recoverlogworker-request-src-ui-app-ml-2012788286) | `src/ui/app.ml:1603` | 3 | 1 | 1 | 0 | 0 | 85.95 | 75.91 |
| [`ui.app._refreshConnectedClock`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799) | `src/ui/app.ml:2077` | 13 | 15 | 6 | 5 | 1 | 432.43 | 56.44 |
| [`ui.app._revokeSudo`](File-src-ui-app-ml-813605403.md#function-function-ui-app-revokesudo-function-revokesudo-profileid-src-ui-app-ml-1471384931) | `src/ui/app.ml:2814` | 12 | 8 | 3 | 3 | 2 | 232.19 | 59.49 |
| [`ui.app._run`](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-path-src-ui-app-ml-2024260914) | `src/ui/app.ml:3661` | 109 | 110 | 27 | 42 | 3 | 7032.01 | 24.99 |
| [`ui.app._setTabMcp`](File-src-ui-app-ml-813605403.md#function-function-ui-app-settabmcp-function-settabmcp-tab-mode-src-ui-app-ml-217289307) | `src/ui/app.ml:2670` | 24 | 18 | 5 | 4 | 1 | 680.41 | 49.38 |
| [`ui.app._showSftpForTab`](File-src-ui-app-ml-813605403.md#function-function-ui-app-showsftpfortab-function-showsftpfortab-tab-src-ui-app-ml-1030739776) | `src/ui/app.ml:2604` | 37 | 33 | 16 | 15 | 1 | 1910.82 | 40.66 |
| [`ui.app._showTabMcp`](File-src-ui-app-ml-813605403.md#function-function-ui-app-showtabmcp-function-showtabmcp-tab-src-ui-app-ml-1313191144) | `src/ui/app.ml:2699` | 19 | 19 | 8 | 8 | 2 | 1592.78 | 48.61 |
| [`ui.app._sudoProfile`](File-src-ui-app-ml-813605403.md#function-function-ui-app-sudoprofile-function-sudoprofile-tab-src-ui-app-ml-2084898470) | `src/ui/app.ml:2827` | 11 | 13 | 12 | 11 | 1 | 766.13 | 55.47 |
| [`ui.app._tabStates`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851) | `src/ui/app.ml:1874` | 12 | 7 | 3 | 3 | 2 | 204.33 | 59.88 |
| [`ui.app._tabTitles`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499) | `src/ui/app.ml:1863` | 8 | 5 | 2 | 1 | 1 | 160.54 | 64.59 |
| [`ui.app._waitWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-waitworker-function-waitworker-worker-pumpterminals-src-ui-app-ml-10937524) | `src/ui/app.ml:1588` | 10 | 9 | 4 | 5 | 2 | 314.04 | 60.16 |
| [`ui.app.refreshKeys`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537) | `src/ui/app.ml:1046` | 15 | 14 | 4 | 3 | 1 | 566.19 | 54.53 |
| [`ui.app.refreshProfiles`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205) | `src/ui/app.ml:743` | 14 | 13 | 4 | 3 | 1 | 408.6 | 56.18 |
| [`ui.app.run`](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670) | `src/ui/app.ml:3641` | 16 | 13 | 2 | 1 | 1 | 656.58 | 53.74 |
| [`ui.app.syncClientSize`](File-src-ui-app-ml-813605403.md#function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931) | `src/ui/app.ml:664` | 11 | 10 | 3 | 2 | 1 | 190.16 | 60.92 |
| [`ui.button.create`](File-src-ui-button-ml-376236744.md#function-function-ui-button-create-function-create-parent-x-y-width-height-text-kind-src-ui-button-ml-546106880) | `src/ui/button.ml:375` | 14 | 14 | 3 | 2 | 1 | 978.33 | 53.66 |
| [`ui.button.destroy`](File-src-ui-button-ml-376236744.md#function-function-ui-button-destroy-function-destroy-state-src-ui-button-ml-187187794) | `src/ui/button.ml:463` | 12 | 9 | 4 | 3 | 1 | 246.38 | 59.17 |
| [`ui.button.move`](File-src-ui-button-ml-376236744.md#function-function-ui-button-move-function-move-state-x-y-width-height-src-ui-button-ml-310145504) | `src/ui/button.ml:436` | 5 | 4 | 2 | 1 | 1 | 184.48 | 68.62 |
| [`ui.button.setText`](File-src-ui-button-ml-376236744.md#function-function-ui-button-settext-function-settext-state-text-src-ui-button-ml-2038455907) | `src/ui/button.ml:395` | 6 | 5 | 2 | 1 | 1 | 148.68 | 67.55 |
| [`ui.button.show`](File-src-ui-button-ml-376236744.md#function-function-ui-button-show-function-show-state-visible-src-ui-button-ml-20342220) | `src/ui/button.ml:445` | 9 | 6 | 3 | 2 | 1 | 181.52 | 62.96 |
| [`ui.button.takeClick`](File-src-ui-button-ml-376236744.md#function-function-ui-button-takeclick-function-takeclick-state-src-ui-button-ml-1110834908) | `src/ui/button.ml:423` | 6 | 6 | 3 | 2 | 1 | 134.89 | 67.71 |
| [`ui.chrome.create`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-create-function-create-parent-x-y-width-height-src-ui-chrome-ml-110318329) | `src/ui/chrome.ml:609` | 18 | 19 | 5 | 4 | 1 | 2005.58 | 48.82 |
| [`ui.chrome.destroy`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-destroy-function-destroy-state-src-ui-chrome-ml-1857039682) | `src/ui/chrome.ml:755` | 18 | 21 | 8 | 7 | 1 | 632.72 | 51.93 |
| [`ui.chrome.headerHeight`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822) | `src/ui/chrome.ml:708` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`ui.chrome.move`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020) | `src/ui/chrome.ml:724` | 8 | 7 | 2 | 1 | 1 | 297.21 | 62.71 |
| [`ui.chrome.setAction`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556) | `src/ui/chrome.ml:662` | 8 | 9 | 4 | 3 | 1 | 257.84 | 62.88 |
| [`ui.chrome.setActive`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976) | `src/ui/chrome.ml:650` | 8 | 8 | 3 | 2 | 1 | 224.01 | 63.44 |
| [`ui.chrome.setStatus`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875) | `src/ui/chrome.ml:675` | 8 | 7 | 2 | 1 | 1 | 226.18 | 63.55 |
| [`ui.chrome.setTabs`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585) | `src/ui/chrome.ml:633` | 13 | 11 | 3 | 2 | 1 | 381.47 | 57.22 |
| [`ui.chrome.statusHeight`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034) | `src/ui/chrome.ml:714` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`ui.chrome.takeClick`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084) | `src/ui/chrome.ml:689` | 6 | 5 | 2 | 1 | 1 | 120 | 68.2 |
| [`ui.chrome.takeMenu`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298) | `src/ui/chrome.ml:699` | 6 | 5 | 2 | 1 | 1 | 122.62 | 68.13 |
| [`ui.form.addButton`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467) | `src/ui/form.ml:1020` | 7 | 7 | 3 | 2 | 1 | 432.43 | 62.7 |
| [`ui.form.alert`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-alert-function-alert-app-owner-title-message-src-ui-form-ml-169573906) | `src/ui/form.ml:1192` | 8 | 7 | 2 | 1 | 1 | 506.88 | 61.09 |
| [`ui.form.ask`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-ask-function-ask-app-owner-state-handler-onidle-void-src-ui-form-ml-383021528) | `src/ui/form.ml:1093` | 45 | 40 | 19 | 32 | 4 | 1728.46 | 38.71 |
| [`ui.form.combo`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808) | `src/ui/form.ml:928` | 19 | 21 | 7 | 6 | 1 | 1332.93 | 49.28 |
| [`ui.form.comboIndex`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-comboindex-function-comboindex-handle-src-ui-form-ml-899114251) | `src/ui/form.ml:995` | 4 | 3 | 2 | 1 | 1 | 112 | 72.25 |
| [`ui.form.confirm`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirm-function-confirm-app-owner-title-message-oktext-kind-src-ui-form-ml-1830800885) | `src/ui/form.ml:1156` | 9 | 8 | 2 | 1 | 1 | 714.88 | 58.93 |
| [`ui.form.confirmDetail`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirmdetail-function-confirmdetail-app-owner-title-message-detail-oktext-kind-src-ui-form-ml-1069475070) | `src/ui/form.ml:1176` | 10 | 9 | 2 | 1 | 1 | 836.28 | 57.45 |
| [`ui.form.create`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-create-function-create-owner-title-subtitle-width-height-src-ui-form-ml-1168535733) | `src/ui/form.ml:800` | 26 | 30 | 7 | 6 | 1 | 2992.41 | 43.85 |
| [`ui.form.edit`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-src-ui-form-ml-186407047) | `src/ui/form.ml:902` | 18 | 20 | 8 | 8 | 2 | 1138.24 | 50.14 |
| [`ui.form.label`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-label-function-label-state-text-x-y-width-height-kind-src-ui-form-ml-452382967) | `src/ui/form.ml:842` | 6 | 5 | 2 | 1 | 1 | 356.7 | 64.89 |
| [`ui.form.listbox`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023) | `src/ui/form.ml:956` | 11 | 12 | 4 | 3 | 1 | 805.42 | 56.4 |
| [`ui.form.listIndex`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listindex-function-listindex-handle-src-ui-form-ml-656711787) | `src/ui/form.ml:988` | 4 | 3 | 2 | 1 | 1 | 112 | 72.25 |
| [`ui.form.setLabel`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabel-function-setlabel-state-index-text-src-ui-form-ml-225592161) | `src/ui/form.ml:853` | 9 | 9 | 4 | 3 | 1 | 341.32 | 60.91 |
| [`ui.form.setLabelKind`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabelkind-function-setlabelkind-state-index-kind-src-ui-form-ml-567347912) | `src/ui/form.ml:867` | 9 | 9 | 4 | 3 | 1 | 341.32 | 60.91 |
| [`ui.form.setList`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlist-function-setlist-state-handle-items-selected-src-ui-form-ml-771553921) | `src/ui/form.ml:973` | 12 | 9 | 5 | 4 | 1 | 411.2 | 57.48 |
| [`ui.form.showText`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-showtext-function-showtext-app-owner-title-subtitle-content-src-ui-form-ml-62323536) | `src/ui/form.ml:1207` | 8 | 7 | 2 | 1 | 1 | 517.66 | 61.03 |
| [`ui.form.text`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-text-function-text-handle-src-ui-form-ml-1378906175) | `src/ui/form.ml:1002` | 8 | 8 | 3 | 2 | 1 | 296.34 | 62.59 |
| [`ui.form.window`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714) | `src/ui/form.ml:829` | 4 | 3 | 2 | 1 | 1 | 76.15 | 73.42 |
| [`ui.prompt.ask`](File-src-ui-prompt-ml-211496722.md#function-function-ui-prompt-ask-function-ask-app-owner-title-prompt-password-true-src-ui-prompt-ml-1078118027) | `src/ui/prompt.ml:491` | 28 | 29 | 11 | 16 | 3 | 1254.07 | 45.26 |
| [`ui.sftp._action`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-action-function-action-ui-id-src-ui-sftp-ml-240032670) | `src/ui/sftp.ml:219` | 6 | 5 | 2 | 1 | 1 | 192.57 | 66.76 |
| [`ui.sftp._baseName`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-basename-function-basename-path-src-ui-sftp-ml-2075578642) | `src/ui/sftp.ml:152` | 6 | 5 | 2 | 1 | 1 | 261.34 | 65.83 |
| [`ui.sftp._confirmUpload`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-confirmupload-function-confirmupload-browser-job-info-src-ui-sftp-ml-1791319984) | `src/ui/sftp.ml:98` | 21 | 14 | 5 | 7 | 2 | 845.1 | 49.99 |
| [`ui.sftp._displayName`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-displayname-function-displayname-name-src-ui-sftp-ml-1773422560) | `src/ui/sftp.ml:78` | 3 | 1 | 1 | 0 | 0 | 140.65 | 74.42 |
| [`ui.sftp._download`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-download-function-download-browser-entry-remote-src-ui-sftp-ml-419909651) | `src/ui/sftp.ml:167` | 16 | 13 | 6 | 6 | 2 | 890.57 | 52.27 |
| [`ui.sftp._idle`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-idle-function-idle-ui-src-ui-sftp-ml-631725982) | `src/ui/sftp.ml:120` | 31 | 24 | 10 | 12 | 3 | 1370.73 | 44.16 |
| [`ui.sftp._onAction`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-onaction-function-onaction-ui-id-src-ui-sftp-ml-847265341) | `src/ui/sftp.ml:184` | 34 | 28 | 14 | 15 | 2 | 1342.99 | 42.81 |
| [`ui.sftp._showList`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-showlist-function-showlist-browser-result-src-ui-sftp-ml-751822666) | `src/ui/sftp.ml:82` | 15 | 15 | 6 | 8 | 2 | 1017.52 | 52.48 |
| [`ui.sftp._start`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-start-function-start-browser-kind-remote-local-replace-false-src-ui-sftp-ml-1665261539) | `src/ui/sftp.ml:65` | 12 | 9 | 2 | 1 | 1 | 510.53 | 57.23 |
| [`ui.sftp._status`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-status-function-status-browser-text-src-ui-sftp-ml-1390713722) | `src/ui/sftp.ml:46` | 6 | 3 | 2 | 1 | 1 | 154.29 | 67.43 |
| [`ui.sftp._upload`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-upload-function-upload-browser-src-ui-sftp-ml-356363867) | `src/ui/sftp.ml:159` | 7 | 6 | 2 | 1 | 1 | 326.98 | 63.69 |
| [`ui.sftp._worker`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-worker-function-worker-job-src-ui-sftp-ml-446323314) | `src/ui/sftp.ml:53` | 11 | 8 | 4 | 3 | 1 | 644.05 | 57.08 |
| [`ui.sftp.show`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-show-function-show-app-owner-client-label-src-ui-sftp-ml-1676774902) | `src/ui/sftp.ml:226` | 34 | 29 | 4 | 4 | 2 | 2802.42 | 41.91 |
| [`ui.table.create`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-create-function-create-parent-x-y-width-height-src-ui-table-ml-806072379) | `src/ui/table.ml:860` | 17 | 18 | 5 | 4 | 1 | 1643.75 | 49.97 |
| [`ui.table.destroy`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-destroy-function-destroy-state-src-ui-table-ml-481008750) | `src/ui/table.ml:956` | 10 | 15 | 8 | 7 | 1 | 488.54 | 58.28 |
| [`ui.table.move`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492) | `src/ui/table.ml:924` | 6 | 6 | 3 | 2 | 1 | 236.35 | 66 |
| [`ui.table.selected`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934) | `src/ui/table.ml:898` | 4 | 3 | 2 | 1 | 1 | 79.95 | 73.27 |
| [`ui.table.setRows`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831) | `src/ui/table.ml:881` | 14 | 11 | 5 | 4 | 1 | 527.33 | 55.27 |
| [`ui.table.show`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692) | `src/ui/table.ml:937` | 9 | 6 | 3 | 2 | 1 | 181.52 | 62.96 |
| [`ui.table.takeActivated`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342) | `src/ui/table.ml:911` | 6 | 6 | 3 | 2 | 1 | 134.89 | 67.71 |
| [`ui.terminal._modifiers`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-modifiers-function-modifiers-src-ui-terminal-ml-633514721) | `src/ui/terminal.ml:577` | 9 | 7 | 1 | 0 | 0 | 357.23 | 61.17 |
| [`ui.terminal.create`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-create-function-create-parent-x-y-width-height-src-ui-terminal-ml-1359302613) | `src/ui/terminal.ml:1255` | 17 | 18 | 5 | 4 | 1 | 1205.94 | 50.91 |
| [`ui.terminal.destroy`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-destroy-function-destroy-state-src-ui-terminal-ml-1662725354) | `src/ui/terminal.ml:1470` | 20 | 15 | 6 | 5 | 1 | 437.02 | 52.32 |
| [`ui.terminal.focus`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-focus-function-focus-state-src-ui-terminal-ml-895908398) | `src/ui/terminal.ml:1437` | 7 | 7 | 3 | 2 | 1 | 200.67 | 65.04 |
| [`ui.terminal.move`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-move-function-move-state-x-y-width-height-src-ui-terminal-ml-836148684) | `src/ui/terminal.ml:1455` | 5 | 4 | 2 | 1 | 1 | 184.48 | 68.62 |
| [`ui.terminal.promptLine`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-promptline-function-promptline-state-src-ui-terminal-ml-470787150) | `src/ui/terminal.ml:1312` | 8 | 9 | 5 | 4 | 1 | 286.73 | 62.42 |
| [`ui.terminal.screen`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-screen-function-screen-state-src-ui-terminal-ml-1195927586) | `src/ui/terminal.ml:1303` | 4 | 3 | 2 | 1 | 1 | 74.01 | 73.51 |
| [`ui.terminal.setFont`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-setfont-function-setfont-state-face-size-src-ui-terminal-ml-1398801636) | `src/ui/terminal.ml:1278` | 16 | 17 | 8 | 7 | 1 | 593.88 | 53.24 |
| [`ui.terminal.show`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-show-function-show-state-visible-src-ui-terminal-ml-1215819272) | `src/ui/terminal.ml:1494` | 11 | 9 | 4 | 3 | 1 | 284.98 | 59.56 |
| [`ui.terminal.takeInput`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takeinput-function-takeinput-state-src-ui-terminal-ml-1663774536) | `src/ui/terminal.ml:1413` | 12 | 11 | 4 | 3 | 1 | 371.33 | 57.93 |
| [`ui.terminal.takeSizeDirty`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takesizedirty-function-takesizedirty-state-src-ui-terminal-ml-884722542) | `src/ui/terminal.ml:1428` | 6 | 5 | 2 | 1 | 1 | 112 | 68.41 |
| [`ui.terminal.visibleText`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-visibletext-function-visibletext-state-maxlines-src-ui-terminal-ml-98390853) | `src/ui/terminal.ml:1327` | 51 | 45 | 18 | 27 | 3 | 1923.21 | 37.34 |
| [`ui.terminal.write`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-write-function-write-state-data-src-ui-terminal-ml-300611560) | `src/ui/terminal.ml:1384` | 26 | 23 | 9 | 14 | 3 | 1040.72 | 46.8 |
| [`ui.unlock.ask`](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603) | `src/ui/unlock.ml:532` | 31 | 30 | 11 | 16 | 3 | 1382.42 | 44 |
| [`vault.vault.create`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-create-function-create-path-password-src-vault-vault-ml-1286835969) | `src/vault/vault.ml:192` | 34 | 27 | 9 | 8 | 1 | 1624.26 | 42.9 |
| [`vault.vault.getProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getprofilesecret-function-getprofilesecret-vault-profileid-field-src-vault-vault-ml-602463601) | `src/vault/vault.ml:488` | 10 | 10 | 3 | 2 | 1 | 539.11 | 58.66 |
| [`vault.vault.getSetting`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getsetting-function-getsetting-vault-key-fallback-src-vault-vault-ml-1456904206) | `src/vault/vault.ml:523` | 8 | 9 | 5 | 4 | 1 | 435 | 61.15 |
| [`vault.vault.hasProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-hasprofilesecret-function-hasprofilesecret-vault-profileid-field-src-vault-vault-ml-867455025) | `src/vault/vault.ml:503` | 6 | 5 | 2 | 1 | 1 | 304.23 | 65.37 |
| [`vault.vault.lock`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-lock-function-lock-vault-src-vault-vault-ml-1356143581) | `src/vault/vault.ml:280` | 11 | 9 | 3 | 2 | 1 | 313.82 | 59.4 |
| [`vault.vault.openWithKey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-openwithkey-function-openwithkey-key-nonce-sealed-aad-src-vault-vault-ml-1999980015) | `src/vault/vault.ml:331` | 3 | 1 | 1 | 0 | 0 | 124 | 74.8 |
| [`vault.vault.planPasswordChange`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-planpasswordchange-function-planpasswordchange-vault-currentpassword-newpassword-src-vault-vault-ml-86900870) | `src/vault/vault.ml:358` | 13 | 10 | 5 | 4 | 1 | 542.84 | 55.88 |
| [`vault.vault.rekeyAbort`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyabort-function-rekeyabort-vault-src-vault-vault-ml-423456021) | `src/vault/vault.ml:451` | 4 | 2 | 1 | 0 | 0 | 85.95 | 73.19 |
| [`vault.vault.rekeyCommit`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeycommit-function-rekeycommit-vault-plan-src-vault-vault-ml-1277612960) | `src/vault/vault.ml:438` | 10 | 9 | 2 | 1 | 1 | 375 | 59.89 |
| [`vault.vault.rekeyMeta`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeymeta-function-rekeymeta-vault-plan-src-vault-vault-ml-93871452) | `src/vault/vault.ml:425` | 8 | 6 | 2 | 1 | 1 | 443.97 | 61.49 |
| [`vault.vault.rekeyProfileSecrets`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyprofilesecrets-function-rekeyprofilesecrets-vault-plan-src-vault-vault-ml-198723126) | `src/vault/vault.ml:386` | 34 | 30 | 8 | 11 | 2 | 1818.76 | 42.69 |
| [`vault.vault.rekeyStart`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeystart-function-rekeystart-vault-src-vault-vault-ml-852908585) | `src/vault/vault.ml:374` | 7 | 7 | 3 | 2 | 1 | 247.59 | 64.4 |
| [`vault.vault.sealWithKey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-sealwithkey-function-sealwithkey-key-plaintext-aad-src-vault-vault-ml-1387470741) | `src/vault/vault.ml:320` | 5 | 3 | 1 | 0 | 0 | 200.67 | 68.5 |
| [`vault.vault.setProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setprofilesecret-function-setprofilesecret-vault-profileid-field-value-src-vault-vault-ml-1640676258) | `src/vault/vault.ml:471` | 12 | 12 | 4 | 3 | 1 | 686.48 | 56.06 |
| [`vault.vault.setSetting`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setsetting-function-setsetting-vault-key-value-src-vault-vault-ml-886656057) | `src/vault/vault.ml:536` | 7 | 7 | 3 | 2 | 1 | 307.67 | 63.74 |
| [`vault.vault.subkey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkey-function-subkey-vault-purpose-src-vault-vault-ml-1751639813) | `src/vault/vault.ml:301` | 5 | 4 | 2 | 1 | 1 | 175.69 | 68.77 |
| [`vault.vault.subkeyWith`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkeywith-function-subkeywith-masterkey-salt-purpose-src-vault-vault-ml-519918106) | `src/vault/vault.ml:312` | 3 | 1 | 1 | 0 | 0 | 105.49 | 75.29 |
| [`vault.vault.unlock`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-unlock-function-unlock-path-password-src-vault-vault-ml-2009542561) | `src/vault/vault.ml:230` | 44 | 37 | 8 | 7 | 1 | 1838.67 | 40.22 |

## Code duplication

A clone group is an exact sequence of 6 normalized, contiguous code lines found more than once. Comments and formatting whitespace are ignored. Duplicated-line totals count overlapping windows only once.

Found 211 clone group(s). At most 200 groups are shown.

<details>
<summary>Clone 1 — 2 occurrences</summary>

    end if
    if keyHandle != 0 then BCryptDestroyKey ( keyHandle ) end if
    if provider != 0 then BCryptCloseAlgorithmProvider ( provider , 0 ) end if
    _zero ( providerBytes )
    _zero ( keyBytes )
    _zero ( resultLength )

- [`src/crypto/cngfile.ml:206`](File-src-crypto-cngfile-ml-2092990283.md)
- [`src/crypto/cngfile.ml:296`](File-src-crypto-cngfile-ml-2092990283.md)

</details>

<details>
<summary>Clone 2 — 2 occurrences</summary>

    function _putU32 ( buffer , offset , value )
    buffer [ offset ] = value & 0xFF
    buffer [ offset + 1 ] = ( value >> 8 ) & 0xFF
    buffer [ offset + 2 ] = ( value >> 16 ) & 0xFF
    buffer [ offset + 3 ] = ( value >> 24 ) & 0xFF
    end function

- [`src/crypto/cngfile.ml:64`](File-src-crypto-cngfile-ml-2092990283.md)
- [`src/crypto/pfx.ml:94`](File-src-crypto-pfx-ml-764567697.md)

</details>

<details>
<summary>Clone 3 — 2 occurrences</summary>

    function _getPtr ( buffer )
    value = 0
    for i = 0 to 7
    value = value | ( buffer [ i ] << ( i * 8 ) )
    end for
    return value

- [`src/crypto/cngfile.ml:79`](File-src-crypto-cngfile-ml-2092990283.md)
- [`src/crypto/pfx.ml:70`](File-src-crypto-pfx-ml-764567697.md)

</details>

<details>
<summary>Clone 4 — 2 occurrences</summary>

    value = 0
    for i = 0 to 7
    value = value | ( buffer [ i ] << ( i * 8 ) )
    end for
    return value
    end function

- [`src/crypto/cngfile.ml:80`](File-src-crypto-cngfile-ml-2092990283.md)
- [`src/crypto/pfx.ml:71`](File-src-crypto-pfx-ml-764567697.md)

</details>

<details>
<summary>Clone 5 — 2 occurrences</summary>

    offset = 0
    while offset < len ( encoded )
    count = 64
    if offset + count > len ( encoded ) then count = len ( encoded ) - offset end if
    text = text + strings . substr ( encoded , offset , count ) + "\n"
    offset = offset + 64

- [`src/crypto/pem.ml:107`](File-src-crypto-pem-ml-1631329257.md)
- [`src/ssh/keyexport.ml:153`](File-src-ssh-keyexport-ml-1348135629.md)

</details>

<details>
<summary>Clone 6 — 2 occurrences</summary>

    while offset < len ( encoded )
    count = 64
    if offset + count > len ( encoded ) then count = len ( encoded ) - offset end if
    text = text + strings . substr ( encoded , offset , count ) + "\n"
    offset = offset + 64
    end while

- [`src/crypto/pem.ml:108`](File-src-crypto-pem-ml-1631329257.md)
- [`src/ssh/keyexport.ml:154`](File-src-ssh-keyexport-ml-1348135629.md)

</details>

<details>
<summary>Clone 7 — 2 occurrences</summary>

    start = 0
    while start < len ( raw ) and raw [ start ] == 0
    start = start + 1
    end while
    return b . sub ( raw , start , len ( raw ) - start )
    end function

- [`src/crypto/pfx.ml:120`](File-src-crypto-pfx-ml-764567697.md)
- [`src/ssh/rsakey.ml:78`](File-src-ssh-rsakey-ml-1541376219.md)

</details>

<details>
<summary>Clone 8 — 5 occurrences</summary>

    function _slice ( data , start , count )
    if count <= 0 then return bytes ( 0 ) end if
    buf = bytes ( count , 0 )
    for i = 0 to count - 1
    buf [ i ] = data [ start + i ]
    end for

- [`src/ssh/auth.ml:244`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:46`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:73`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:89`](File-src-ssh-transport-ml-815528325.md)
- [`src/ssh/wire.ml:38`](File-src-ssh-wire-ml-1784833683.md)

</details>

<details>
<summary>Clone 9 — 5 occurrences</summary>

    if count <= 0 then return bytes ( 0 ) end if
    buf = bytes ( count , 0 )
    for i = 0 to count - 1
    buf [ i ] = data [ start + i ]
    end for
    return buf

- [`src/ssh/auth.ml:245`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:47`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:74`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:90`](File-src-ssh-transport-ml-815528325.md)
- [`src/ssh/wire.ml:39`](File-src-ssh-wire-ml-1784833683.md)

</details>

<details>
<summary>Clone 10 — 5 occurrences</summary>

    buf = bytes ( count , 0 )
    for i = 0 to count - 1
    buf [ i ] = data [ start + i ]
    end for
    return buf
    end function

- [`src/ssh/auth.ml:246`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:48`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:75`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:91`](File-src-ssh-transport-ml-815528325.md)
- [`src/ssh/wire.ml:40`](File-src-ssh-wire-ml-1784833683.md)

</details>

<details>
<summary>Clone 11 — 2 occurrences</summary>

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
<summary>Clone 12 — 2 occurrences</summary>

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
<summary>Clone 13 — 2 occurrences</summary>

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
<summary>Clone 14 — 2 occurrences</summary>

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
<summary>Clone 15 — 2 occurrences</summary>

    import std . bytes as b
    import std . crypto as crypto
    import std . encoding . base64 as base64
    import std . encoding . hex as hex
    import std . string as strings
    import crypto . cngfile as cngfile

- [`src/ssh/keyexport.ml:16`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:16`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 16 — 2 occurrences</summary>

    import std . crypto as crypto
    import std . encoding . base64 as base64
    import std . encoding . hex as hex
    import std . string as strings
    import crypto . cngfile as cngfile
    import crypto . der as der

- [`src/ssh/keyexport.ml:17`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:17`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 17 — 2 occurrences</summary>

    import std . encoding . base64 as base64
    import std . encoding . hex as hex
    import std . string as strings
    import crypto . cngfile as cngfile
    import crypto . der as der
    import crypto . pem as pem

- [`src/ssh/keyexport.ml:18`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:18`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 18 — 2 occurrences</summary>

    rsakey . wipe ( rsaKey )
    return fields
    end if
    if key . algorithm == "ecdsa-sha2-nistp256" then
    checked = _ecData ( key )
    if typeof ( checked ) == "error" then return checked end if

- [`src/ssh/keyexport.ml:183`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyexport.ml:265`](File-src-ssh-keyexport-ml-1348135629.md)

</details>

<details>
<summary>Clone 19 — 2 occurrences</summary>

    seed = bytes ( passphrase )
    first = cngfile . sha1 ( wire . u32 ( 0 ) + seed )
    if typeof ( first ) == "error" then return first end if
    second = cngfile . sha1 ( wire . u32 ( 1 ) + seed )
    if typeof ( second ) == "error" then return second end if
    material = first + second

- [`src/ssh/keyexport.ml:286`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:370`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 20 — 2 occurrences</summary>

    first = cngfile . sha1 ( wire . u32 ( 0 ) + seed )
    if typeof ( first ) == "error" then return first end if
    second = cngfile . sha1 ( wire . u32 ( 1 ) + seed )
    if typeof ( second ) == "error" then return second end if
    material = first + second
    key = b . sub ( material , 0 , 32 )

- [`src/ssh/keyexport.ml:287`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:371`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 21 — 2 occurrences</summary>

    if typeof ( key ) == "error" then return key end if
    checked = rsakey . selfTest ( key )
    if typeof ( checked ) == "error" then
    rsakey . wipe ( key )
    return checked
    end if

- [`src/ssh/keyimport.ml:490`](File-src-ssh-keyimport-ml-541329316.md)
- [`src/ssh/keyimport.ml:72`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 22 — 2 occurrences</summary>

    r = der . reader ( encoded )
    if typeof ( r ) == "error" then return r end if
    body = der . sequence ( r )
    if typeof ( body ) == "error" then return body end if
    version = der . integer ( body )
    if typeof ( version ) == "error" then return version end if

- [`src/ssh/keyimport.ml:85`](File-src-ssh-keyimport-ml-541329316.md)
- [`src/ssh/rsakey.ml:139`](File-src-ssh-rsakey-ml-1541376219.md)

</details>

<details>
<summary>Clone 23 — 2 occurrences</summary>

    if kind == 93 then
    r = wire . reader ( _slice ( packet , 1 , len ( packet ) - 1 ) )
    recipient = wire . readU32 ( r )
    amount = wire . readU32 ( r )
    if recipient != ch . localId or typeof ( amount ) != "int" then return _error ( "malformed window adjust" ) end if
    granted = _grantWindow ( ch , amount )

- [`src/ssh/session.ml:103`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/session.ml:398`](File-src-ssh-session-ml-550306554.md)

</details>

<details>
<summary>Clone 24 — 2 occurrences</summary>

    r = wire . reader ( _slice ( packet , 1 , len ( packet ) - 1 ) )
    recipient = wire . readU32 ( r )
    amount = wire . readU32 ( r )
    if recipient != ch . localId or typeof ( amount ) != "int" then return _error ( "malformed window adjust" ) end if
    granted = _grantWindow ( ch , amount )
    if typeof ( granted ) == "error" then return granted end if

- [`src/ssh/session.ml:104`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/session.ml:399`](File-src-ssh-session-ml-550306554.md)

</details>

<details>
<summary>Clone 25 — 3 occurrences</summary>

    if typeof ( stmt ) == "error" then return stmt end if
    items = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )

- [`src/storage/hostkeys.ml:90`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:113`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:115`](File-src-storage-profiles-ml-1275066173.md)

</details>

<details>
<summary>Clone 26 — 3 occurrences</summary>

    items = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc

- [`src/storage/hostkeys.ml:91`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:114`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:116`](File-src-storage-profiles-ml-1275066173.md)

</details>

<details>
<summary>Clone 27 — 5 occurrences</summary>

    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc
    end if

- [`src/storage/hostkeys.ml:92`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:115`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/keys.ml:150`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:117`](File-src-storage-profiles-ml-1275066173.md)
- [`src/vault/vault.ml:390`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 28 — 5 occurrences</summary>

    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc
    end if
    if rc == sqlite . SQLITE_DONE then break end if

- [`src/storage/hostkeys.ml:93`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:116`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/keys.ml:151`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:118`](File-src-storage-profiles-ml-1275066173.md)
- [`src/vault/vault.ml:391`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 29 — 2 occurrences</summary>

    _blankSpan ( s , row , 0 , s . cols )
    row = row + 1
    end while
    s . dirty = true
    return 0
    end function

- [`src/terminal/vt.ml:227`](File-src-terminal-vt-ml-1987677264.md)
- [`src/terminal/vt.ml:252`](File-src-terminal-vt-ml-1987677264.md)

</details>

<details>
<summary>Clone 30 — 2 occurrences</summary>

    end if
    end if
    i = i + 1
    end while
    return 0
    end function

- [`src/terminal/vt.ml:542`](File-src-terminal-vt-ml-1987677264.md)
- [`src/ui/app.ml:2867`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 31 — 3 occurrences</summary>

    index = darkform . listIndex ( form . list )
    if index < 0 or index >= len ( form . items ) then
    _keyStatus ( form , i18n . t ( "keys.select_first" ) , "error" )
    return ""
    end if
    record = form . items [ index ]

- [`src/ui/app.ml:1410`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1468`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1490`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 32 — 4 occurrences</summary>

    global _hint
    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys

- [`src/ui/app.ml:1915`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1952`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3599`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:609`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 33 — 3 occurrences</summary>

    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi

- [`src/ui/app.ml:1916`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1953`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3600`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 34 — 3 occurrences</summary>

    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings

- [`src/ui/app.ml:1917`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1954`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3601`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 35 — 2 occurrences</summary>

    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings
    global _bFiles

- [`src/ui/app.ml:1918`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3602`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 36 — 2 occurrences</summary>

    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings
    global _bFiles
    global _bTabAi

- [`src/ui/app.ml:1919`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3603`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 37 — 3 occurrences</summary>

    global _profileList
    global _hint
    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete

- [`src/ui/app.ml:1951`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3598`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:608`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 38 — 2 occurrences</summary>

    if tab is void then return 0 end if
    profile = _profileById ( tab . profileId )
    if profile is void then
    _setStatus ( i18n . t ( "status.no_profile" ) , "error" )
    return 0
    end if

- [`src/ui/app.ml:2488`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2503`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 39 — 2 occurrences</summary>

    if not tab . closed then
    appsession . dispose ( tab . sess )
    tab . sess = void
    tab . closed = true
    _logEvent ( tab , "disconnect" )
    _closeLog ( tab )

- [`src/ui/app.ml:2515`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2542`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 40 — 2 occurrences</summary>

    appsession . dispose ( tab . sess )
    tab . sess = void
    tab . closed = true
    _logEvent ( tab , "disconnect" )
    _closeLog ( tab )
    end if

- [`src/ui/app.ml:2516`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2543`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 41 — 2 occurrences</summary>

    i = 0
    while i < len ( values )
    if values [ i ] == value then return i end if
    i = i + 1
    end while
    return 0

- [`src/ui/app.ml:455`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:465`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 42 — 2 occurrences</summary>

    while i < len ( values )
    if values [ i ] == value then return i end if
    i = i + 1
    end while
    return 0
    end function

- [`src/ui/app.ml:456`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:466`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 43 — 7 occurrences</summary>

    function _writeU32LE ( buf , off , value )
    buf [ off ] = value & 255
    buf [ off + 1 ] = ( value >> 8 ) & 255
    buf [ off + 2 ] = ( value >> 16 ) & 255
    buf [ off + 3 ] = ( value >> 24 ) & 255
    return buf

- [`src/ui/button.ml:142`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:216`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:354`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:201`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:217`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:288`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:218`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 44 — 7 occurrences</summary>

    buf [ off ] = value & 255
    buf [ off + 1 ] = ( value >> 8 ) & 255
    buf [ off + 2 ] = ( value >> 16 ) & 255
    buf [ off + 3 ] = ( value >> 24 ) & 255
    return buf
    end function

- [`src/ui/button.ml:143`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:217`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:355`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:202`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:218`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:289`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:219`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 45 — 7 occurrences</summary>

    function _utf16z ( text )
    data = bytes ( text )
    output = bytes ( len ( data ) * 2 + 2 , 0 )
    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]

- [`src/ui/button.ml:165`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:263`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:383`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:230`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:245`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:409`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:241`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 46 — 7 occurrences</summary>

    data = bytes ( text )
    output = bytes ( len ( data ) * 2 + 2 , 0 )
    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1

- [`src/ui/button.ml:166`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:264`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:384`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:231`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:246`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:410`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:242`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 47 — 7 occurrences</summary>

    output = bytes ( len ( data ) * 2 + 2 , 0 )
    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1
    end while

- [`src/ui/button.ml:167`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:265`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:385`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:232`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:247`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:411`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:243`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 48 — 7 occurrences</summary>

    i = 0
    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1
    end while
    return output

- [`src/ui/button.ml:168`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:266`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:386`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:233`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:248`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:412`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:244`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 49 — 7 occurrences</summary>

    while i < len ( data )
    output [ i * 2 ] = data [ i ]
    i = i + 1
    end while
    return output
    end function

- [`src/ui/button.ml:169`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:267`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:387`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:234`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:249`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:413`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:245`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 50 — 7 occurrences</summary>

    function _stateOf ( hwnd )
    raw = GetWindowLongPtrW ( hwnd , GWLP_USERDATA )
    if raw == 0 then return void end if
    state = nativeValueFromRaw ( raw )
    if typeof ( state ) != "struct" then return void end if
    return state

- [`src/ui/button.ml:186`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:284`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:395`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:253`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:257`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:431`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:262`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 51 — 7 occurrences</summary>

    raw = GetWindowLongPtrW ( hwnd , GWLP_USERDATA )
    if raw == 0 then return void end if
    state = nativeValueFromRaw ( raw )
    if typeof ( state ) != "struct" then return void end if
    return state
    end function

- [`src/ui/button.ml:187`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:285`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:396`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:254`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:258`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:432`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:263`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 52 — 2 occurrences</summary>

    function _trackLeave ( state )
    tme = bytes ( 24 , 0 )
    _writeU32LE ( tme , 0 , 24 )
    _writeU32LE ( tme , 4 , TME_LEAVE )
    _writePtrLE ( tme , 8 , state . hwnd )
    TrackMouseEvent ( tme )

- [`src/ui/button.ml:206`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:495`](File-src-ui-chrome-ml-243430954.md)

</details>

<details>
<summary>Clone 53 — 2 occurrences</summary>

    tme = bytes ( 24 , 0 )
    _writeU32LE ( tme , 0 , 24 )
    _writeU32LE ( tme , 4 , TME_LEAVE )
    _writePtrLE ( tme , 8 , state . hwnd )
    TrackMouseEvent ( tme )
    return 0

- [`src/ui/button.ml:207`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:496`](File-src-ui-chrome-ml-243430954.md)

</details>

<details>
<summary>Clone 54 — 2 occurrences</summary>

    _writeU32LE ( tme , 0 , 24 )
    _writeU32LE ( tme , 4 , TME_LEAVE )
    _writePtrLE ( tme , 8 , state . hwnd )
    TrackMouseEvent ( tme )
    return 0
    end function

- [`src/ui/button.ml:208`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:497`](File-src-ui-chrome-ml-243430954.md)

</details>

<details>
<summary>Clone 55 — 4 occurrences</summary>

    function _paint ( state )
    paint = bytes ( 72 , 0 )
    hdc = BeginPaint ( state . hwnd , paint )
    if hdc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )

- [`src/ui/button.ml:216`](File-src-ui-button-ml-376236744.md)
- [`src/ui/form.ml:452`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:285`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:294`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 56 — 4 occurrences</summary>

    paint = bytes ( 72 , 0 )
    hdc = BeginPaint ( state . hwnd , paint )
    if hdc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = _readI32LE ( rect , 8 )

- [`src/ui/button.ml:217`](File-src-ui-button-ml-376236744.md)
- [`src/ui/form.ml:453`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:286`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:295`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 57 — 4 occurrences</summary>

    hdc = BeginPaint ( state . hwnd , paint )
    if hdc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = _readI32LE ( rect , 8 )
    height = _readI32LE ( rect , 12 )

- [`src/ui/button.ml:218`](File-src-ui-button-ml-376236744.md)
- [`src/ui/form.ml:454`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:287`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:296`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 58 — 5 occurrences</summary>

    function _wndProc ( hwnd , msg , wParam , lParam )
    state = _stateOf ( hwnd )
    if state is void then return DefWindowProcW ( hwnd , msg , wParam , lParam ) end if
    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )

- [`src/ui/button.ml:291`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:505`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:712`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:344`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:370`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 59 — 5 occurrences</summary>

    state = _stateOf ( hwnd )
    if state is void then return DefWindowProcW ( hwnd , msg , wParam , lParam ) end if
    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )
    return 0

- [`src/ui/button.ml:292`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:506`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:713`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:345`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:371`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 60 — 5 occurrences</summary>

    if state is void then return DefWindowProcW ( hwnd , msg , wParam , lParam ) end if
    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )
    return 0
    end if

- [`src/ui/button.ml:293`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:507`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:714`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:346`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:372`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 61 — 7 occurrences</summary>

    function _ensureClass ( )
    global _classRegistered
    global _classNameBytes
    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if

- [`src/ui/button.ml:341`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:577`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:752`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:376`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:828`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1221`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:402`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 62 — 7 occurrences</summary>

    global _classRegistered
    global _classNameBytes
    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if

- [`src/ui/button.ml:342`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:578`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:753`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:377`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:829`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1222`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:403`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 63 — 7 occurrences</summary>

    global _classNameBytes
    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )

- [`src/ui/button.ml:343`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:579`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:754`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:378`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:830`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1223`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:404`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 64 — 7 occurrences</summary>

    global _procPtr
    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )

- [`src/ui/button.ml:344`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:580`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:755`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:379`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:831`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1224`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:405`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 65 — 7 occurrences</summary>

    if _classRegistered then return true end if
    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if

- [`src/ui/button.ml:345`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:581`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:756`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:380`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:832`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1225`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:406`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 66 — 7 occurrences</summary>

    if _procPtr == 0 then _procPtr = nativeCallback ( _wndProc , "wndproc" ) end if
    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )

- [`src/ui/button.ml:346`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:582`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:757`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:381`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:833`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1226`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:407`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 67 — 5 occurrences</summary>

    if _procPtr == 0 then return false end if
    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )

- [`src/ui/button.ml:347`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:583`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:758`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:382`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:408`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 68 — 5 occurrences</summary>

    _classNameBytes = _utf16z ( CLASS_NAME )
    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )

- [`src/ui/button.ml:348`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:584`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:759`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:383`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:409`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 69 — 5 occurrences</summary>

    namePtr = nativeBytesPtr ( _classNameBytes )
    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )

- [`src/ui/button.ml:349`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:585`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:760`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:384`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:410`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 70 — 5 occurrences</summary>

    if namePtr == 0 then return false end if
    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )

- [`src/ui/button.ml:350`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:586`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:761`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:385`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:411`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 71 — 5 occurrences</summary>

    cls = bytes ( 72 , 0 )
    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )

- [`src/ui/button.ml:351`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:587`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:762`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:386`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:412`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 72 — 5 occurrences</summary>

    _writeU32LE ( cls , 0 , 0 )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )

- [`src/ui/button.ml:352`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:588`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:763`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:387`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:413`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 73 — 5 occurrences</summary>

    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )

- [`src/ui/button.ml:353`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:589`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:764`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:388`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:414`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 74 — 5 occurrences</summary>

    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )

- [`src/ui/button.ml:354`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:590`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:765`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:389`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:415`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 75 — 5 occurrences</summary>

    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )

- [`src/ui/button.ml:355`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:591`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:766`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:390`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:416`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 76 — 5 occurrences</summary>

    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )

- [`src/ui/button.ml:356`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:592`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:767`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:391`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:417`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 77 — 5 occurrences</summary>

    _writePtrLE ( cls , 32 , 0 )
    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )

- [`src/ui/button.ml:357`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:593`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:768`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:392`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:418`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 78 — 5 occurrences</summary>

    _writePtrLE ( cls , 40 , 0 )
    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )
    _classRegistered = atom != 0

- [`src/ui/button.ml:358`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:594`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:769`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:393`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:419`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 79 — 7 occurrences</summary>

    _writePtrLE ( cls , 48 , 0 )
    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )
    _classRegistered = atom != 0
    return _classRegistered

- [`src/ui/button.ml:359`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:595`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:770`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:394`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:846`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1241`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:420`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 80 — 7 occurrences</summary>

    _writePtrLE ( cls , 56 , 0 )
    _writePtrLE ( cls , 64 , namePtr )
    atom = RegisterClassW ( cls )
    _classRegistered = atom != 0
    return _classRegistered
    end function

- [`src/ui/button.ml:360`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:596`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:771`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:395`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/table.ml:847`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1242`](File-src-ui-terminal-ml-503677160.md)
- [`src/ui/unlock.ml:421`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 81 — 3 occurrences</summary>

    function show ( state , visible )
    if state is void then return 0 end if
    if visible then
    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )

- [`src/ui/button.ml:445`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:737`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:937`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 82 — 3 occurrences</summary>

    if state is void then return 0 end if
    if visible then
    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )
    end if

- [`src/ui/button.ml:446`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:738`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:938`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 83 — 3 occurrences</summary>

    if visible then
    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )
    end if
    return 0

- [`src/ui/button.ml:447`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:739`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:939`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 84 — 3 occurrences</summary>

    ShowWindow ( state . hwnd , SW_SHOW )
    else
    ShowWindow ( state . hwnd , SW_HIDE )
    end if
    return 0
    end function

- [`src/ui/button.ml:448`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:740`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:940`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 85 — 2 occurrences</summary>

    if state . font != 0 then
    DeleteObject ( state . font )
    state . font = 0
    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )

- [`src/ui/button.ml:465`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1480`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 86 — 2 occurrences</summary>

    DeleteObject ( state . font )
    state . font = 0
    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0

- [`src/ui/button.ml:466`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1481`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 87 — 2 occurrences</summary>

    state . font = 0
    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0
    end if

- [`src/ui/button.ml:467`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1482`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 88 — 2 occurrences</summary>

    end if
    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0
    end if
    return 0

- [`src/ui/button.ml:468`](File-src-ui-button-ml-376236744.md)
- [`src/ui/terminal.ml:1483`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 89 — 3 occurrences</summary>

    if state . hwnd != 0 then
    DestroyWindow ( state . hwnd )
    state . hwnd = 0
    end if
    return 0
    end function

- [`src/ui/button.ml:469`](File-src-ui-button-ml-376236744.md)
- [`src/ui/chrome.ml:767`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:1484`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 90 — 2 occurrences</summary>

    data = bytes ( text )
    count = 0
    i = 0
    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then

- [`src/ui/chrome.ml:240`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:385`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 91 — 2 occurrences</summary>

    count = 0
    i = 0
    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then
    count = count + 1

- [`src/ui/chrome.ml:241`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:386`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 92 — 2 occurrences</summary>

    i = 0
    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then
    count = count + 1
    i = i + 1

- [`src/ui/chrome.ml:242`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:387`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 93 — 2 occurrences</summary>

    while i < len ( data )
    byte = data [ i ]
    if byte < 128 then
    count = count + 1
    i = i + 1
    else if byte < 224 then

- [`src/ui/chrome.ml:243`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:388`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 94 — 2 occurrences</summary>

    byte = data [ i ]
    if byte < 128 then
    count = count + 1
    i = i + 1
    else if byte < 224 then
    count = count + 1

- [`src/ui/chrome.ml:244`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:389`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 95 — 2 occurrences</summary>

    if byte < 128 then
    count = count + 1
    i = i + 1
    else if byte < 224 then
    count = count + 1
    i = i + 2

- [`src/ui/chrome.ml:245`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:390`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 96 — 2 occurrences</summary>

    count = count + 1
    i = i + 1
    else if byte < 224 then
    count = count + 1
    i = i + 2
    else if byte < 240 then

- [`src/ui/chrome.ml:246`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:391`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 97 — 2 occurrences</summary>

    i = i + 1
    else if byte < 224 then
    count = count + 1
    i = i + 2
    else if byte < 240 then
    count = count + 1

- [`src/ui/chrome.ml:247`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:392`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 98 — 2 occurrences</summary>

    else if byte < 224 then
    count = count + 1
    i = i + 2
    else if byte < 240 then
    count = count + 1
    i = i + 3

- [`src/ui/chrome.ml:248`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:393`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 99 — 2 occurrences</summary>

    count = count + 1
    i = i + 2
    else if byte < 240 then
    count = count + 1
    i = i + 3
    else

- [`src/ui/chrome.ml:249`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:394`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 100 — 2 occurrences</summary>

    i = i + 2
    else if byte < 240 then
    count = count + 1
    i = i + 3
    else
    count = count + 2

- [`src/ui/chrome.ml:250`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:395`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 101 — 2 occurrences</summary>

    else if byte < 240 then
    count = count + 1
    i = i + 3
    else
    count = count + 2
    i = i + 4

- [`src/ui/chrome.ml:251`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:396`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 102 — 2 occurrences</summary>

    count = count + 1
    i = i + 3
    else
    count = count + 2
    i = i + 4
    end if

- [`src/ui/chrome.ml:252`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:397`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 103 — 2 occurrences</summary>

    i = i + 3
    else
    count = count + 2
    i = i + 4
    end if
    end while

- [`src/ui/chrome.ml:253`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:398`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 104 — 2 occurrences</summary>

    else
    count = count + 2
    i = i + 4
    end if
    end while
    return count

- [`src/ui/chrome.ml:254`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:399`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 105 — 2 occurrences</summary>

    count = count + 2
    i = i + 4
    end if
    end while
    return count
    end function

- [`src/ui/chrome.ml:255`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/terminal.ml:400`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 106 — 4 occurrences</summary>

    function _fill ( hdc , left , top , width , height , color )
    brush = CreateSolidBrush ( color )
    old = SelectObject ( hdc , brush )
    Rectangle ( hdc , left , top , left + width , top + height )
    SelectObject ( hdc , old )
    DeleteObject ( brush )

- [`src/ui/chrome.ml:293`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:404`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:262`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:271`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 107 — 4 occurrences</summary>

    brush = CreateSolidBrush ( color )
    old = SelectObject ( hdc , brush )
    Rectangle ( hdc , left , top , left + width , top + height )
    SelectObject ( hdc , old )
    DeleteObject ( brush )
    return 0

- [`src/ui/chrome.ml:294`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:405`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:263`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:272`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 108 — 4 occurrences</summary>

    old = SelectObject ( hdc , brush )
    Rectangle ( hdc , left , top , left + width , top + height )
    SelectObject ( hdc , old )
    DeleteObject ( brush )
    return 0
    end function

- [`src/ui/chrome.ml:295`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:406`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:264`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:273`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 109 — 4 occurrences</summary>

    function _text ( hdc , left , top , width , height , text , color , align )
    SetBkMode ( hdc , 1 )
    SetTextColor ( hdc , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )

- [`src/ui/chrome.ml:317`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:414`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:272`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:281`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 110 — 5 occurrences</summary>

    SetBkMode ( hdc , 1 )
    SetTextColor ( hdc , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )

- [`src/ui/chrome.ml:318`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:415`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:428`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:273`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:282`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 111 — 5 occurrences</summary>

    SetTextColor ( hdc , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )

- [`src/ui/chrome.ml:319`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/form.ml:416`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:429`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:274`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:283`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 112 — 3 occurrences</summary>

    function _ensureBuffer ( state , screenDc , width , height )
    if state . memDC != 0 and state . memW == width and state . memH == height then return 0 end if
    if state . memBmp != 0 then DeleteObject ( state . memBmp ) end if
    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0

- [`src/ui/chrome.ml:374`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:511`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:604`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 113 — 3 occurrences</summary>

    if state . memDC != 0 and state . memW == width and state . memH == height then return 0 end if
    if state . memBmp != 0 then DeleteObject ( state . memBmp ) end if
    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )

- [`src/ui/chrome.ml:375`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:512`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:605`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 114 — 3 occurrences</summary>

    if state . memBmp != 0 then DeleteObject ( state . memBmp ) end if
    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if

- [`src/ui/chrome.ml:376`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:513`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:606`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 115 — 3 occurrences</summary>

    if state . memDC != 0 then DeleteDC ( state . memDC ) end if
    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )

- [`src/ui/chrome.ml:377`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:514`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:607`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 116 — 3 occurrences</summary>

    state . memBmp = 0
    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then

- [`src/ui/chrome.ml:378`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:515`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:608`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 117 — 3 occurrences</summary>

    state . memDC = 0
    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )

- [`src/ui/chrome.ml:379`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:516`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:609`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 118 — 3 occurrences</summary>

    dc = CreateCompatibleDC ( screenDc )
    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )
    return 0

- [`src/ui/chrome.ml:380`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:517`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:610`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 119 — 3 occurrences</summary>

    if dc == 0 then return 0 end if
    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )
    return 0
    end if

- [`src/ui/chrome.ml:381`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:518`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:611`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 120 — 3 occurrences</summary>

    bmp = CreateCompatibleBitmap ( screenDc , width , height )
    if bmp == 0 then
    DeleteDC ( dc )
    return 0
    end if
    SelectObject ( dc , bmp )

- [`src/ui/chrome.ml:382`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:519`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:612`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 121 — 3 occurrences</summary>

    if bmp == 0 then
    DeleteDC ( dc )
    return 0
    end if
    SelectObject ( dc , bmp )
    state . memDC = dc

- [`src/ui/chrome.ml:383`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:520`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:613`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 122 — 3 occurrences</summary>

    DeleteDC ( dc )
    return 0
    end if
    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp

- [`src/ui/chrome.ml:384`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:521`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:614`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 123 — 3 occurrences</summary>

    return 0
    end if
    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp
    state . memW = width

- [`src/ui/chrome.ml:385`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:522`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:615`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 124 — 3 occurrences</summary>

    end if
    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp
    state . memW = width
    state . memH = height

- [`src/ui/chrome.ml:386`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:523`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:616`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 125 — 3 occurrences</summary>

    SelectObject ( dc , bmp )
    state . memDC = dc
    state . memBmp = bmp
    state . memW = width
    state . memH = height
    return 0

- [`src/ui/chrome.ml:387`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:524`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:617`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 126 — 3 occurrences</summary>

    state . memDC = dc
    state . memBmp = bmp
    state . memW = width
    state . memH = height
    return 0
    end function

- [`src/ui/chrome.ml:388`](File-src-ui-chrome-ml-243430954.md)
- [`src/ui/table.ml:525`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:618`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 127 — 2 occurrences</summary>

    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )
    DrawTextTextW ( hdc , text , - 1 , rect , align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX )

- [`src/ui/form.ml:417`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/unlock.ml:284`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 128 — 2 occurrences</summary>

    _writeU32LE ( rect , 0 , left )
    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )
    DrawTextTextW ( hdc , text , - 1 , rect , align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX )
    return 0

- [`src/ui/form.ml:418`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/unlock.ml:285`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 129 — 2 occurrences</summary>

    _writeU32LE ( rect , 4 , top )
    _writeU32LE ( rect , 8 , left + width )
    _writeU32LE ( rect , 12 , top + height )
    DrawTextTextW ( hdc , text , - 1 , rect , align | DT_VCENTER | DT_SINGLELINE | DT_NOPREFIX )
    return 0
    end function

- [`src/ui/form.ml:419`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/unlock.ml:286`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 130 — 3 occurrences</summary>

    _fill ( hdc , 0 , 0 , width , height , _rgb ( 23 , 27 , 33 ) )
    brush = CreateSolidBrush ( _rgb ( 23 , 27 , 33 ) )
    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )

- [`src/ui/form.ml:461`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:294`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:303`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 131 — 3 occurrences</summary>

    brush = CreateSolidBrush ( _rgb ( 23 , 27 , 33 ) )
    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )

- [`src/ui/form.ml:462`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:295`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:304`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 132 — 3 occurrences</summary>

    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )

- [`src/ui/form.ml:463`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:296`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:305`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 133 — 3 occurrences</summary>

    oldBrush = SelectObject ( hdc , brush )
    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )
    DeleteObject ( brush )

- [`src/ui/form.ml:464`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:297`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:306`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 134 — 3 occurrences</summary>

    oldPen = SelectObject ( hdc , pen )
    RoundRect ( hdc , 0 , 0 , width , height , 12 , 12 )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )
    DeleteObject ( brush )
    DeleteObject ( pen )

- [`src/ui/form.ml:465`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:298`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:307`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 135 — 2 occurrences</summary>

    pen = CreatePen ( 0 , 1 , _rgb ( 51 , 58 , 70 ) )
    oldPen = SelectObject ( hdc , pen )
    oldBrush = SelectObject ( hdc , GetStockObject ( NULL_BRUSH ) )
    Rectangle ( hdc , 0 , 0 , width , height )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )

- [`src/ui/form.ml:548`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:581`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 136 — 2 occurrences</summary>

    oldPen = SelectObject ( hdc , pen )
    oldBrush = SelectObject ( hdc , GetStockObject ( NULL_BRUSH ) )
    Rectangle ( hdc , 0 , 0 , width , height )
    SelectObject ( hdc , oldBrush )
    SelectObject ( hdc , oldPen )
    DeleteObject ( pen )

- [`src/ui/form.ml:549`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:582`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 137 — 2 occurrences</summary>

    if wParam == VK_RETURN then
    state . pressed = "ok"
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . pressed = "cancel"

- [`src/ui/form.ml:637`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:735`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 138 — 2 occurrences</summary>

    state . pressed = "ok"
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . pressed = "cancel"
    return 0

- [`src/ui/form.ml:638`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:736`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 139 — 2 occurrences</summary>

    return 0
    end if
    if wParam == VK_ESCAPE then
    state . pressed = "cancel"
    return 0
    end if

- [`src/ui/form.ml:639`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/form.ml:737`](File-src-ui-form-ml-1023373182.md)

</details>

<details>
<summary>Clone 140 — 3 occurrences</summary>

    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2

- [`src/ui/form.ml:783`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:408`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:433`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 141 — 3 occurrences</summary>

    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2

- [`src/ui/form.ml:784`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:409`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:434`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 142 — 3 occurrences</summary>

    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2
    end if

- [`src/ui/form.ml:785`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:410`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:435`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 143 — 3 occurrences</summary>

    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2
    end if
    return [ x , y ]

- [`src/ui/form.ml:786`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:411`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:436`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 144 — 3 occurrences</summary>

    bottom = _readI32LE ( coords , 12 )
    x = left + ( ( right - left ) - width ) div 2
    y = top + ( ( bottom - top ) - height ) div 2
    end if
    return [ x , y ]
    end function

- [`src/ui/form.ml:787`](File-src-ui-form-ml-1023373182.md)
- [`src/ui/prompt.ml:412`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:437`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 145 — 2 occurrences</summary>

    function _editProc ( hwnd , msg , wParam , lParam )
    parent = GetParent ( hwnd )
    state = _stateOf ( parent )
    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then

- [`src/ui/prompt.ml:322`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:340`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 146 — 2 occurrences</summary>

    parent = GetParent ( hwnd )
    state = _stateOf ( parent )
    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true

- [`src/ui/prompt.ml:323`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:341`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 147 — 2 occurrences</summary>

    state = _stateOf ( parent )
    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true

- [`src/ui/prompt.ml:324`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:342`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 148 — 2 occurrences</summary>

    if state is void then return 0 end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0

- [`src/ui/prompt.ml:325`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:343`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 149 — 4 occurrences</summary>

    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0
    end if

- [`src/ui/prompt.ml:326`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:357`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:344`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:383`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 150 — 4 occurrences</summary>

    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0
    end if
    if wParam == VK_ESCAPE then

- [`src/ui/prompt.ml:327`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:358`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:345`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:384`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 151 — 4 occurrences</summary>

    state . confirmed = true
    state . done = true
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . done = true

- [`src/ui/prompt.ml:328`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:359`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:346`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:385`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 152 — 4 occurrences</summary>

    state . done = true
    return 0
    end if
    if wParam == VK_ESCAPE then
    state . done = true
    return 0

- [`src/ui/prompt.ml:329`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:360`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:347`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:386`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 153 — 4 occurrences</summary>

    return 0
    end if
    if wParam == VK_ESCAPE then
    state . done = true
    return 0
    end if

- [`src/ui/prompt.ml:330`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:361`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:348`](File-src-ui-unlock-ml-1263041860.md)
- [`src/ui/unlock.ml:387`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 154 — 3 occurrences</summary>

    end if
    if wParam == VK_ESCAPE then
    state . done = true
    return 0
    end if
    end if

- [`src/ui/prompt.ml:331`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/prompt.ml:362`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:388`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 155 — 2 occurrences</summary>

    if msg == WM_ERASEBKGND then return 1 end if
    if msg == WM_PAINT then
    _paint ( state )
    return 0
    end if
    if msg == WM_CTLCOLOREDIT then

- [`src/ui/prompt.ml:347`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:373`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 156 — 2 occurrences</summary>

    if msg == WM_PAINT then
    _paint ( state )
    return 0
    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )

- [`src/ui/prompt.ml:348`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:374`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 157 — 2 occurrences</summary>

    _paint ( state )
    return 0
    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )

- [`src/ui/prompt.ml:349`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:375`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 158 — 2 occurrences</summary>

    return 0
    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush

- [`src/ui/prompt.ml:350`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:376`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 159 — 2 occurrences</summary>

    end if
    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if

- [`src/ui/prompt.ml:351`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:377`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 160 — 2 occurrences</summary>

    if msg == WM_CTLCOLOREDIT then
    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if
    if msg == WM_KEYDOWN then

- [`src/ui/prompt.ml:352`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:378`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 161 — 2 occurrences</summary>

    SetTextColor ( wParam , _rgb ( 238 , 241 , 247 ) )
    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then

- [`src/ui/prompt.ml:353`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:379`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 162 — 2 occurrences</summary>

    SetBkColor ( wParam , _rgb ( 15 , 18 , 23 ) )
    return state . editBrush
    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true

- [`src/ui/prompt.ml:354`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:380`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 163 — 2 occurrences</summary>

    return state . editBrush
    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true

- [`src/ui/prompt.ml:355`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:381`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 164 — 2 occurrences</summary>

    end if
    if msg == WM_KEYDOWN then
    if wParam == VK_RETURN then
    state . confirmed = true
    state . done = true
    return 0

- [`src/ui/prompt.ml:356`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:382`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 165 — 2 occurrences</summary>

    if wParam == VK_ESCAPE then
    state . done = true
    return 0
    end if
    end if
    if msg == WM_CLOSE then

- [`src/ui/prompt.ml:363`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:389`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 166 — 2 occurrences</summary>

    state . done = true
    return 0
    end if
    end if
    if msg == WM_CLOSE then
    state . done = true

- [`src/ui/prompt.ml:364`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:390`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 167 — 2 occurrences</summary>

    return 0
    end if
    end if
    if msg == WM_CLOSE then
    state . done = true
    return 0

- [`src/ui/prompt.ml:365`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:391`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 168 — 2 occurrences</summary>

    end if
    end if
    if msg == WM_CLOSE then
    state . done = true
    return 0
    end if

- [`src/ui/prompt.ml:366`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:392`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 169 — 2 occurrences</summary>

    end if
    if msg == WM_CLOSE then
    state . done = true
    return 0
    end if
    return DefWindowProcW ( hwnd , msg , wParam , lParam )

- [`src/ui/prompt.ml:367`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:393`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 170 — 2 occurrences</summary>

    if msg == WM_CLOSE then
    state . done = true
    return 0
    end if
    return DefWindowProcW ( hwnd , msg , wParam , lParam )
    end function

- [`src/ui/prompt.ml:368`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:394`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 171 — 2 occurrences</summary>

    function _center ( owner , width , height )
    coords = bytes ( 16 , 0 )
    x = 200
    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )

- [`src/ui/prompt.ml:404`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:429`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 172 — 2 occurrences</summary>

    coords = bytes ( 16 , 0 )
    x = 200
    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )

- [`src/ui/prompt.ml:405`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:430`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 173 — 2 occurrences</summary>

    x = 200
    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )

- [`src/ui/prompt.ml:406`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:431`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 174 — 2 occurrences</summary>

    y = 200
    if GetWindowRect ( owner , coords ) then
    left = _readI32LE ( coords , 0 )
    top = _readI32LE ( coords , 4 )
    right = _readI32LE ( coords , 8 )
    bottom = _readI32LE ( coords , 12 )

- [`src/ui/prompt.ml:407`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:432`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 175 — 2 occurrences</summary>

    function _dispose ( state )
    if state is void then return 0 end if
    button . destroy ( state . ok )
    button . destroy ( state . cancel )
    state . ok = void
    state . cancel = void

- [`src/ui/prompt.ml:464`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:455`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 176 — 2 occurrences</summary>

    if state is void then return 0 end if
    button . destroy ( state . ok )
    button . destroy ( state . cancel )
    state . ok = void
    state . cancel = void
    if state . editBrush != 0 then DeleteObject ( state . editBrush ) end if

- [`src/ui/prompt.ml:465`](File-src-ui-prompt-ml-211496722.md)
- [`src/ui/unlock.ml:456`](File-src-ui-unlock-ml-1263041860.md)

</details>

<details>
<summary>Clone 177 — 2 occurrences</summary>

    function _fillRect ( hdc , x , y , width , height , color )
    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , x )
    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )

- [`src/ui/table.ml:266`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:588`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 178 — 2 occurrences</summary>

    rect = bytes ( 16 , 0 )
    _writeU32LE ( rect , 0 , x )
    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )

- [`src/ui/table.ml:267`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:589`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 179 — 2 occurrences</summary>

    _writeU32LE ( rect , 0 , x )
    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )

- [`src/ui/table.ml:268`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:590`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 180 — 2 occurrences</summary>

    _writeU32LE ( rect , 4 , y )
    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )
    DeleteObject ( brush )

- [`src/ui/table.ml:269`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:591`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 181 — 2 occurrences</summary>

    _writeU32LE ( rect , 8 , x + width )
    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )
    DeleteObject ( brush )
    return 0

- [`src/ui/table.ml:270`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:592`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 182 — 2 occurrences</summary>

    _writeU32LE ( rect , 12 , y + height )
    brush = CreateSolidBrush ( color )
    FillRect ( hdc , rect , brush )
    DeleteObject ( brush )
    return 0
    end function

- [`src/ui/table.ml:271`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:593`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 183 — 2 occurrences</summary>

    function _paint ( state )
    screenDc = GetDC ( state . hwnd )
    if screenDc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )

- [`src/ui/table.ml:533`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:677`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 184 — 2 occurrences</summary>

    screenDc = GetDC ( state . hwnd )
    if screenDc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )

- [`src/ui/table.ml:534`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:678`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 185 — 2 occurrences</summary>

    if screenDc == 0 then return 0 end if
    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then

- [`src/ui/table.ml:535`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:679`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 186 — 2 occurrences</summary>

    rect = bytes ( 16 , 0 )
    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )

- [`src/ui/table.ml:536`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:680`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 187 — 2 occurrences</summary>

    GetClientRect ( state . hwnd , rect )
    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0

- [`src/ui/table.ml:537`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:681`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 188 — 2 occurrences</summary>

    width = b . readU32LE ( rect , 8 )
    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if

- [`src/ui/table.ml:538`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:682`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 189 — 2 occurrences</summary>

    height = b . readU32LE ( rect , 12 )
    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if
    _ensureBuffer ( state , screenDc , width , height )

- [`src/ui/table.ml:539`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:683`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 190 — 2 occurrences</summary>

    if width <= 0 or height <= 0 then
    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if
    _ensureBuffer ( state , screenDc , width , height )
    hdc = state . memDC

- [`src/ui/table.ml:540`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:684`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 191 — 2 occurrences</summary>

    ReleaseDC ( state . hwnd , screenDc )
    return 0
    end if
    _ensureBuffer ( state , screenDc , width , height )
    hdc = state . memDC
    if hdc == 0 then hdc = screenDc end if

- [`src/ui/table.ml:541`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:685`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 192 — 2 occurrences</summary>

    InvalidateRect ( hwnd , void , true )
    return 0
    end if
    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )

- [`src/ui/table.ml:701`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1013`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 193 — 2 occurrences</summary>

    return 0
    end if
    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0

- [`src/ui/table.ml:702`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1014`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 194 — 2 occurrences</summary>

    end if
    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0
    end if

- [`src/ui/table.ml:703`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1015`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 195 — 2 occurrences</summary>

    if msg == WM_SETFOCUS then
    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0
    end if
    if msg == WM_KILLFOCUS then

- [`src/ui/table.ml:704`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1016`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 196 — 2 occurrences</summary>

    state . focused = true
    InvalidateRect ( hwnd , void , false )
    return 0
    end if
    if msg == WM_KILLFOCUS then
    state . focused = false

- [`src/ui/table.ml:705`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1017`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 197 — 2 occurrences</summary>

    InvalidateRect ( hwnd , void , false )
    return 0
    end if
    if msg == WM_KILLFOCUS then
    state . focused = false
    InvalidateRect ( hwnd , void , false )

- [`src/ui/table.ml:706`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1018`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 198 — 2 occurrences</summary>

    return 0
    end if
    if msg == WM_KILLFOCUS then
    state . focused = false
    InvalidateRect ( hwnd , void , false )
    return 0

- [`src/ui/table.ml:707`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1019`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 199 — 2 occurrences</summary>

    end if
    if msg == WM_KILLFOCUS then
    state . focused = false
    InvalidateRect ( hwnd , void , false )
    return 0
    end if

- [`src/ui/table.ml:708`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1020`](File-src-ui-terminal-ml-503677160.md)

</details>

<details>
<summary>Clone 200 — 2 occurrences</summary>

    _writeU32LE ( cls , 0 , CS_DBLCLKS )
    _writePtrLE ( cls , 8 , _procPtr )
    _writeU32LE ( cls , 16 , 0 )
    _writeU32LE ( cls , 20 , 0 )
    _writePtrLE ( cls , 24 , GetModuleHandleW ( void ) )
    _writePtrLE ( cls , 32 , 0 )

- [`src/ui/table.ml:839`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/terminal.ml:1234`](File-src-ui-terminal-ml-503677160.md)

</details>


## Definitions

- **Cognitive complexity:** decision complexity weighted by nesting; logical `and`/`or` operators add one.
- **Cyclomatic complexity:** one plus decisions from conditions, loops, switch cases, and logical `and`/`or` operators.
- **Documentation coverage:** percentage of documented API summaries, parameter contracts, fields, constants, globals, and enum variants. Empty categories report 100% and do not affect the overall ratio.
- **Halstead metrics:** operators and operands are counted from MiniLang lexical tokens. Estimated defects are volume divided by 3,000.
- **Maintainability index:** normalized 0–100 index based on Halstead volume, cyclomatic complexity, and source lines. Project MI is source-line weighted across files.
- **SLOC:** non-empty lines containing MiniLang tokens after conditional preprocessing; comment-only lines are excluded.
