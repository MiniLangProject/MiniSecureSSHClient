# Metrics

[Home](README.md)

Static metrics are calculated from target-specific preprocessed MiniLang files inside the configured source roots. External imported modules, generated documentation, and excluded paths are not measured.

## Project summary

| Metric | Value |
| --- | ---: |
| Blank lines | 2120 |
| Clone groups | 48 |
| Cognitive complexity | 5331 (maximum per function: 93) |
| Comment lines | 4655 |
| Cyclomatic complexity | 5097 (average: 5.02, maximum: 56) |
| Documentation coverage | 100% (3041 of 3041 documentation items) |
| Duplicated lines | 392 (2.62%) |
| Files | 57 |
| Functions | 1016 |
| Maintainability index | 6.19 / 100 |
| Physical lines | 21721 |
| Source lines | 14951 |
| Statements | 12174 |

## Documentation coverage

Coverage is split by documentation contract so strong API summaries cannot hide undocumented parameters or data members.

| Category | Documented | Total | Coverage |
| --- | ---: | ---: | ---: |
| API declarations | 767 | 767 | 100% |
| Constants | 153 | 153 | 100% |
| Enum variants | 0 | 0 | 100% |
| Fields | 515 | 515 | 100% |
| Globals | 67 | 67 | 100% |
| Overall | 3041 | 3041 | 100% |
| Parameters | 1539 | 1539 | 100% |

## Halstead metrics

| Distinct operators | Distinct operands | Total operators | Total operands | Vocabulary | Length | Volume | Difficulty | Effort | Estimated defects |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 52 | 5146 | 71055 | 52711 | 5198 | 123766 | 1527735.44 | 266.32 | 406867475.75 | 509.25 |

## Files

| File | SLOC | Functions | Cyclomatic total / avg / max | Cognitive total / max | Duplication | Halstead volume | MI |
| --- | ---: | ---: | --- | --- | --- | ---: | ---: |
| [`src/app/channel.ml`](File-src-app-channel-ml-397047760.md) | 293 | 21 | 84 / 4 / 12 | 88 / 20 | 0 (0%) | 15230.23 | 5.6 |
| [`src/app/main.ml`](File-src-app-main-ml-856546038.md) | 6 | 1 | 1 / 1 / 1 | 0 / 0 | 0 (0%) | 124 | 68.23 |
| [`src/app/minux.ml`](File-src-app-minux-ml-87785118.md) | 150 | 9 | 57 / 6.33 / 19 | 77 / 35 | 0 (0%) | 9329.39 | 17.07 |
| [`src/app/paths.ml`](File-src-app-paths-ml-61486017.md) | 36 | 6 | 15 / 2.5 / 8 | 10 / 8 | 0 (0%) | 1277.62 | 42.28 |
| [`src/app/probe.ml`](File-src-app-probe-ml-909885535.md) | 91 | 7 | 59 / 8.43 / 16 | 61 / 15 | 0 (0%) | 6506.45 | 22.63 |
| [`src/app/sudopolicy.ml`](File-src-app-sudopolicy-ml-284352244.md) | 167 | 20 | 100 / 5 / 18 | 95 / 26 | 0 (0%) | 9458.32 | 10.22 |
| [`src/app/update.ml`](File-src-app-update-ml-1118156502.md) | 221 | 13 | 75 / 5.77 / 16 | 77 / 19 | 0 (0%) | 15687.68 | 9.39 |
| [`src/app/update_linux.ml`](File-src-app-update-linux-ml-426243805.md) | 85 | 5 | 19 / 3.8 / 11 | 15 / 10 | 0 (0%) | 5967.37 | 28.92 |
| [`src/app/version.ml`](File-src-app-version-ml-1578317913.md) | 3 | 0 | 0 / 0. / 0 | 0 / 0 | 0 (0%) | 39.86 | 78.39 |
| [`src/crypto/cngfile.ml`](File-src-crypto-cngfile-ml-2092990283.md) | 223 | 13 | 75 / 5.77 / 18 | 64 / 18 | 25 (11.21%) | 17341.62 | 9 |
| [`src/crypto/der.ml`](File-src-crypto-der-ml-1978921390.md) | 272 | 31 | 115 / 3.71 / 10 | 95 / 13 | 0 (0%) | 14859.42 | 2.21 |
| [`src/crypto/gcm.ml`](File-src-crypto-gcm-ml-1817441504.md) | 18 | 2 | 2 / 1 / 1 | 0 / 0 | 0 (0%) | 549.92 | 53.16 |
| [`src/crypto/keyformats.ml`](File-src-crypto-keyformats-ml-954111876.md) | 64 | 5 | 29 / 5.8 / 12 | 24 / 11 | 0 (0%) | 4869.95 | 30.88 |
| [`src/crypto/pem.ml`](File-src-crypto-pem-ml-1631329257.md) | 80 | 5 | 27 / 5.4 / 12 | 28 / 15 | 7 (8.75%) | 4005.65 | 29.63 |
| [`src/crypto/pfx.ml`](File-src-crypto-pfx-ml-764567697.md) | 187 | 15 | 56 / 3.73 / 13 | 52 / 23 | 19 (10.16%) | 12790.34 | 14.15 |
| [`src/i18n.ml`](File-src-i18n-ml-1091605221.md) | 255 | 26 | 99 / 3.81 / 11 | 88 / 13 | 0 (0%) | 13096.99 | 5.36 |
| [`src/log/catalog.ml`](File-src-log-catalog-ml-1455983475.md) | 157 | 11 | 61 / 5.55 / 12 | 60 / 13 | 0 (0%) | 10011.25 | 15.88 |
| [`src/log/passwordchange.ml`](File-src-log-passwordchange-ml-855080747.md) | 116 | 8 | 31 / 3.88 / 9 | 30 / 9 | 0 (0%) | 5869.94 | 24.41 |
| [`src/log/policy.ml`](File-src-log-policy-ml-678687714.md) | 76 | 8 | 32 / 4 / 9 | 30 / 11 | 0 (0%) | 4656.13 | 28.98 |
| [`src/log/sessionlog.ml`](File-src-log-sessionlog-ml-149548410.md) | 206 | 16 | 58 / 3.63 / 8 | 49 / 8 | 0 (0%) | 12009.88 | 13.16 |
| [`src/mcp/http.ml`](File-src-mcp-http-ml-1663551526.md) | 244 | 19 | 78 / 4.11 / 23 | 71 / 24 | 0 (0%) | 14903.19 | 8.21 |
| [`src/mcp/protocol.ml`](File-src-mcp-protocol-ml-2110800522.md) | 186 | 21 | 51 / 2.43 / 8 | 33 / 9 | 0 (0%) | 10977.14 | 15.34 |
| [`src/ssh/agent.ml`](File-src-ssh-agent-ml-307366409.md) | 94 | 8 | 37 / 4.63 / 9 | 34 / 10 | 0 (0%) | 5242.07 | 25.94 |
| [`src/ssh/agentio.ml`](File-src-ssh-agentio-ml-1737395705.md) | 70 | 4 | 19 / 4.75 / 9 | 16 / 8 | 0 (0%) | 4564.77 | 31.57 |
| [`src/ssh/auth.ml`](File-src-ssh-auth-ml-540181426.md) | 274 | 25 | 109 / 4.36 / 16 | 107 / 25 | 8 (2.92%) | 19491.47 | 2.12 |
| [`src/ssh/clientkey.ml`](File-src-ssh-clientkey-ml-881228504.md) | 82 | 9 | 29 / 3.22 / 10 | 20 / 9 | 9 (10.98%) | 4466.84 | 28.79 |
| [`src/ssh/forward.ml`](File-src-ssh-forward-ml-592262061.md) | 272 | 16 | 115 / 7.19 / 31 | 136 / 51 | 0 (0%) | 16733.06 | 1.85 |
| [`src/ssh/hostkey.ml`](File-src-ssh-hostkey-ml-1577477113.md) | 147 | 10 | 66 / 6.6 / 21 | 71 / 33 | 17 (11.56%) | 8771.84 | 16.24 |
| [`src/ssh/keyexport.ml`](File-src-ssh-keyexport-ml-1348135629.md) | 331 | 20 | 100 / 5 / 13 | 95 / 14 | 36 (10.88%) | 24663.78 | 0.83 |
| [`src/ssh/keyfile.ml`](File-src-ssh-keyfile-ml-1029528877.md) | 123 | 7 | 47 / 6.71 / 13 | 48 / 18 | 0 (0%) | 6932.44 | 21.2 |
| [`src/ssh/keyimport.ml`](File-src-ssh-keyimport-ml-541329316.md) | 585 | 24 | 278 / 11.58 / 48 | 340 / 56 | 35 (5.98%) | 51904.94 | 0 |
| [`src/ssh/metrics.ml`](File-src-ssh-metrics-ml-2110431289.md) | 83 | 6 | 16 / 2.67 / 6 | 10 / 5 | 0 (0%) | 3639.36 | 31.05 |
| [`src/ssh/rsakey.ml`](File-src-ssh-rsakey-ml-1541376219.md) | 169 | 14 | 79 / 5.64 / 20 | 66 / 19 | 12 (7.1%) | 12422.38 | 12.11 |
| [`src/ssh/session.ml`](File-src-ssh-session-ml-550306554.md) | 347 | 20 | 139 / 6.95 / 28 | 196 / 53 | 22 (6.34%) | 23091.12 | 0 |
| [`src/ssh/sftp.ml`](File-src-ssh-sftp-ml-228722083.md) | 481 | 39 | 163 / 4.18 / 15 | 185 / 39 | 0 (0%) | 30975.08 | 0 |
| [`src/ssh/transport.ml`](File-src-ssh-transport-ml-815528325.md) | 502 | 34 | 170 / 5 / 18 | 178 / 24 | 8 (1.59%) | 35831.19 | 0 |
| [`src/ssh/wire.ml`](File-src-ssh-wire-ml-1784833683.md) | 131 | 22 | 49 / 2.23 / 6 | 27 / 5 | 8 (6.11%) | 6069.96 | 20.73 |
| [`src/storage/hostkeys.ml`](File-src-storage-hostkeys-ml-2088291033.md) | 59 | 5 | 17 / 3.4 / 5 | 14 / 6 | 9 (15.25%) | 3151.41 | 34.59 |
| [`src/storage/keys.ml`](File-src-storage-keys-ml-1654973639.md) | 143 | 14 | 46 / 3.29 / 10 | 41 / 16 | 18 (12.59%) | 9513.38 | 18.94 |
| [`src/storage/profiles.ml`](File-src-storage-profiles-ml-1275066173.md) | 148 | 16 | 41 / 2.56 / 8 | 34 / 14 | 9 (6.08%) | 9938.47 | 19.15 |
| [`src/storage/publishfile.ml`](File-src-storage-publishfile-ml-982633008.md) | 47 | 4 | 14 / 3.5 / 6 | 11 / 5 | 0 (0%) | 3435.18 | 36.88 |
| [`src/storage/sqlite.ml`](File-src-storage-sqlite-ml-92013215.md) | 199 | 23 | 50 / 2.17 / 6 | 34 / 8 | 0 (0%) | 11937.39 | 14.58 |
| [`src/terminal/vt.ml`](File-src-terminal-vt-ml-1987677264.md) | 818 | 42 | 329 / 7.83 / 56 | 435 / 93 | 18 (2.2%) | 50439.09 | 0 |
| [`src/tools/logdump.ml`](File-src-tools-logdump-ml-1680894957.md) | 61 | 2 | 16 / 8 / 13 | 14 / 12 | 0 (0%) | 2955.17 | 34.6 |
| [`src/ui/app.ml`](File-src-ui-app-ml-813605403.md) | 3619 | 185 | 1092 / 5.9 / 41 | 1189 / 68 | 107 (2.96%) | 310987.51 | 0 |
| [`src/ui/button.ml`](File-src-ui-button-ml-376236744.md) | 42 | 7 | 9 / 1.29 / 3 | 2 / 2 | 0 (0%) | 2083.9 | 40.14 |
| [`src/ui/chrome.ml`](File-src-ui-chrome-ml-243430954.md) | 214 | 15 | 77 / 5.13 / 28 | 93 / 42 | 0 (0%) | 12624.65 | 10.09 |
| [`src/ui/form.ml`](File-src-ui-form-ml-1023373182.md) | 201 | 25 | 53 / 2.12 / 8 | 31 / 8 | 0 (0%) | 13948.29 | 13.61 |
| [`src/ui/logs.ml`](File-src-ui-logs-ml-272995869.md) | 436 | 18 | 94 / 5.22 / 20 | 100 / 24 | 0 (0%) | 33088.47 | 0 |
| [`src/ui/logsettings.ml`](File-src-ui-logsettings-ml-1496193627.md) | 54 | 2 | 13 / 6.5 / 8 | 12 / 8 | 0 (0%) | 4649.09 | 34.78 |
| [`src/ui/prompt.ml`](File-src-ui-prompt-ml-211496722.md) | 27 | 2 | 4 / 2 / 3 | 2 / 2 | 0 (0%) | 1482.09 | 46.04 |
| [`src/ui/sftp.ml`](File-src-ui-sftp-ml-53176863.md) | 312 | 18 | 91 / 5.06 / 17 | 92 / 24 | 0 (0%) | 21453.03 | 3.02 |
| [`src/ui/stats.ml`](File-src-ui-stats-ml-709487531.md) | 197 | 14 | 45 / 3.21 / 8 | 37 / 10 | 0 (0%) | 14409.37 | 14.78 |
| [`src/ui/table.ml`](File-src-ui-table-ml-2035537134.md) | 408 | 25 | 151 / 6.04 / 35 | 169 / 56 | 16 (3.92%) | 31783.93 | 0 |
| [`src/ui/terminal.ml`](File-src-ui-terminal-ml-503677160.md) | 673 | 45 | 317 / 7.04 / 46 | 376 / 67 | 0 (0%) | 49582.28 | 0 |
| [`src/ui/unlock.ml`](File-src-ui-unlock-ml-1263041860.md) | 61 | 4 | 8 / 2 / 3 | 4 / 2 | 0 (0%) | 4974.53 | 34.09 |
| [`src/vault/vault.ml`](File-src-vault-vault-ml-1920187336.md) | 405 | 30 | 90 / 3 / 9 | 65 / 11 | 9 (2.22%) | 22344.11 | 0.56 |

## Functions

| Function | Location | LOC | Statements | Cyclomatic | Cognitive | Max nesting | Halstead volume | MI |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [`app.channel._error`](File-src-app-channel-ml-397047760.md#function-function-app-channel-error-function-error-message-src-app-channel-ml-652590710) | `src/app/channel.ml:96` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`app.channel._readLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-readloop-function-readloop-sess-src-app-channel-ml-32427119) | `src/app/channel.ml:134` | 24 | 17 | 12 | 20 | 3 | 1241.24 | 46.61 |
| [`app.channel._ringTake`](File-src-app-channel-ml-397047760.md#function-function-app-channel-ringtake-function-ringtake-ring-limit-src-app-channel-ml-1467662600) | `src/app/channel.ml:118` | 13 | 15 | 5 | 4 | 1 | 673.03 | 55.23 |
| [`app.channel._ringWrite`](File-src-app-channel-ml-397047760.md#function-function-app-channel-ringwrite-function-ringwrite-ring-data-src-app-channel-ml-889420977) | `src/app/channel.ml:103` | 11 | 13 | 5 | 4 | 1 | 701.87 | 56.68 |
| [`app.channel._writeLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-writeloop-function-writeloop-sess-src-app-channel-ml-169483741) | `src/app/channel.ml:202` | 36 | 33 | 10 | 19 | 3 | 1464 | 42.54 |
| [`app.channel.close`](File-src-app-channel-ml-397047760.md#function-function-app-channel-close-function-close-sess-src-app-channel-ml-840725605) | `src/app/channel.ml:410` | 11 | 8 | 3 | 2 | 1 | 264.7 | 59.92 |
| [`app.channel.consume`](File-src-app-channel-ml-397047760.md#function-function-app-channel-consume-function-consume-sess-count-src-app-channel-ml-388821212) | `src/app/channel.ml:303` | 10 | 7 | 4 | 3 | 1 | 271.03 | 60.61 |
| [`app.channel.dimensions`](File-src-app-channel-ml-397047760.md#function-function-app-channel-dimensions-function-dimensions-sess-src-app-channel-ml-449728165) | `src/app/channel.ml:361` | 6 | 4 | 2 | 1 | 1 | 164.23 | 67.24 |
| [`app.channel.dispose`](File-src-app-channel-ml-397047760.md#function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739) | `src/app/channel.ml:424` | 6 | 5 | 2 | 1 | 1 | 116 | 68.3 |
| [`app.channel.errorMessage`](File-src-app-channel-ml-397047760.md#function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293) | `src/app/channel.ml:346` | 6 | 4 | 2 | 1 | 1 | 112 | 68.41 |
| [`app.channel.feed`](File-src-app-channel-ml-397047760.md#function-function-app-channel-feed-function-feed-sess-autocredit-true-src-app-channel-ml-2052196376) | `src/app/channel.ml:290` | 9 | 8 | 3 | 2 | 1 | 296.13 | 61.48 |
| [`app.channel.hasOutput`](File-src-app-channel-ml-397047760.md#function-function-app-channel-hasoutput-function-hasoutput-sess-src-app-channel-ml-1404274231) | `src/app/channel.ml:316` | 6 | 4 | 2 | 1 | 1 | 135.93 | 67.82 |
| [`app.channel.isOpen`](File-src-app-channel-ml-397047760.md#function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605) | `src/app/channel.ml:355` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`app.channel.pending`](File-src-app-channel-ml-397047760.md#function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243) | `src/app/channel.ml:385` | 6 | 4 | 2 | 1 | 1 | 171.3 | 67.12 |
| [`app.channel.readerLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-readerloop-function-readerloop-sess-src-app-channel-ml-1202974625) | `src/app/channel.ml:161` | 32 | 24 | 9 | 13 | 3 | 1435.37 | 43.85 |
| [`app.channel.resize`](File-src-app-channel-ml-397047760.md#function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101) | `src/app/channel.ml:396` | 11 | 10 | 3 | 2 | 1 | 296.13 | 59.57 |
| [`app.channel.send`](File-src-app-channel-ml-397047760.md#function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545) | `src/app/channel.ml:371` | 11 | 13 | 6 | 5 | 1 | 533.45 | 57.38 |
| [`app.channel.start`](File-src-app-channel-ml-397047760.md#function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602) | `src/app/channel.ml:254` | 31 | 27 | 5 | 4 | 1 | 1374.77 | 44.82 |
| [`app.channel.state`](File-src-app-channel-ml-397047760.md#function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999) | `src/app/channel.ml:337` | 6 | 4 | 2 | 1 | 1 | 109.39 | 68.48 |
| [`app.channel.takeEvents`](File-src-app-channel-ml-397047760.md#function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877) | `src/app/channel.ml:325` | 9 | 7 | 2 | 1 | 1 | 175.14 | 63.21 |
| [`app.channel.writerLoop`](File-src-app-channel-ml-397047760.md#function-function-app-channel-writerloop-function-writerloop-sess-src-app-channel-ml-332825141) | `src/app/channel.ml:241` | 10 | 7 | 3 | 3 | 2 | 294.8 | 60.49 |
| [`app.minux._authenticate`](File-src-app-minux-ml-87785118.md#function-function-app-minux-authenticate-function-authenticate-t-user-src-app-minux-ml-1565105350) | `src/app/minux.ml:123` | 9 | 9 | 3 | 2 | 1 | 425.08 | 60.38 |
| [`app.minux._dimensions`](File-src-app-minux-ml-87785118.md#function-function-app-minux-dimensions-function-dimensions-src-app-minux-ml-1998427527) | `src/app/minux.ml:42` | 9 | 7 | 4 | 4 | 2 | 335.2 | 60.96 |
| [`app.minux._output`](File-src-app-minux-ml-87785118.md#function-function-app-minux-output-function-output-data-src-app-minux-ml-1241681767) | `src/app/minux.ml:54` | 9 | 7 | 3 | 3 | 2 | 285.29 | 61.59 |
| [`app.minux._port`](File-src-app-minux-ml-87785118.md#function-function-app-minux-port-function-port-text-src-app-minux-ml-151291416) | `src/app/minux.ml:155` | 10 | 10 | 6 | 6 | 2 | 315.77 | 59.88 |
| [`app.minux._pump`](File-src-app-minux-ml-87785118.md#function-function-app-minux-pump-function-pump-sess-size-src-app-minux-ml-1121800002) | `src/app/minux.ml:67` | 31 | 30 | 14 | 35 | 5 | 1464.78 | 43.42 |
| [`app.minux._run`](File-src-app-minux-ml-87785118.md#function-function-app-minux-run-function-run-args-port-src-app-minux-ml-1675047441) | `src/app/minux.ml:136` | 16 | 14 | 4 | 3 | 1 | 828.53 | 52.76 |
| [`app.minux._shell`](File-src-app-minux-ml-87785118.md#function-function-app-minux-shell-function-shell-t-src-app-minux-ml-856164969) | `src/app/minux.ml:101` | 18 | 18 | 3 | 2 | 1 | 935.95 | 51.41 |
| [`app.minux._usage`](File-src-app-minux-ml-87785118.md#function-function-app-minux-usage-function-usage-src-app-minux-ml-1430647335) | `src/app/minux.ml:167` | 7 | 5 | 1 | 0 | 0 | 57.36 | 69.12 |
| [`app.minux.run`](File-src-app-minux-ml-87785118.md#function-function-app-minux-run-function-run-args-src-app-minux-ml-859618852) | `src/app/minux.ml:177` | 27 | 22 | 19 | 22 | 2 | 1300.73 | 44.42 |
| [`app.paths.dataDirectory`](File-src-app-paths-ml-61486017.md#function-function-app-paths-datadirectory-function-datadirectory-src-app-paths-ml-556705727) | `src/app/paths.ml:79` | 5 | 4 | 3 | 2 | 1 | 178.81 | 68.58 |
| [`app.paths.ensureDirectory`](File-src-app-paths-ml-61486017.md#function-function-app-paths-ensuredirectory-function-ensuredirectory-directory-src-app-paths-ml-729665344) | `src/app/paths.ml:102` | 11 | 11 | 8 | 8 | 2 | 480.74 | 57.43 |
| [`app.paths.privateDefaults`](File-src-app-paths-ml-61486017.md#function-function-app-paths-privatedefaults-function-privatedefaults-src-app-paths-ml-1319609675) | `src/app/paths.ml:38` | 3 | 1 | 1 | 0 | 0 | 22.46 | 80 |
| [`app.paths.privateDirectory`](File-src-app-paths-ml-61486017.md#function-function-app-paths-privatedirectory-function-privatedirectory-directory-src-app-paths-ml-501003214) | `src/app/paths.ml:47` | 4 | 2 | 1 | 0 | 0 | 39 | 75.59 |
| [`app.paths.protectExisting`](File-src-app-paths-ml-61486017.md#function-function-app-paths-protectexisting-function-protectexisting-path-src-app-paths-ml-952172334) | `src/app/paths.ml:57` | 3 | 1 | 1 | 0 | 0 | 25.27 | 79.64 |
| [`app.paths.protectLogs`](File-src-app-paths-ml-61486017.md#function-function-app-paths-protectlogs-function-protectlogs-directory-src-app-paths-ml-1435619502) | `src/app/paths.ml:67` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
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
| [`app.update._checkWorker`](File-src-app-update-ml-1118156502.md#function-function-app-update-checkworker-function-checkworker-delayms-src-app-update-ml-2097558106) | `src/app/update.ml:369` | 9 | 6 | 3 | 2 | 1 | 245.18 | 62.05 |
| [`app.update._fetchRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-fetchrelease-function-fetchrelease-session-src-app-update-ml-220044387) | `src/app/update.ml:310` | 16 | 13 | 4 | 3 | 1 | 574.48 | 53.87 |
| [`app.update._readRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-readrelease-function-readrelease-request-src-app-update-ml-1630569860) | `src/app/update.ml:267` | 38 | 35 | 12 | 17 | 3 | 1992.47 | 40.82 |
| [`app.update._releaseInfo`](File-src-app-update-ml-1118156502.md#function-function-app-update-releaseinfo-function-releaseinfo-text-src-app-update-ml-1604406516) | `src/app/update.ml:233` | 22 | 25 | 13 | 15 | 3 | 1417.1 | 46.9 |
| [`app.update.available`](File-src-app-update-ml-1118156502.md#function-function-app-update-available-function-available-src-app-update-ml-36947923) | `src/app/update.ml:154` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`app.update.compareVersions`](File-src-app-update-ml-1118156502.md#function-function-app-update-compareversions-function-compareversions-left-right-src-app-update-ml-1947658360) | `src/app/update.ml:197` | 12 | 12 | 5 | 5 | 2 | 495.51 | 56.92 |
| [`app.update.fetchLatest`](File-src-app-update-ml-1118156502.md#function-function-app-update-fetchlatest-function-fetchlatest-src-app-update-ml-396020103) | `src/app/update.ml:328` | 7 | 6 | 2 | 1 | 1 | 224.66 | 64.83 |
| [`app.update.normalizeDigest`](File-src-app-update-ml-1118156502.md#function-function-app-update-normalizedigest-function-normalizedigest-text-src-app-update-ml-1630088626) | `src/app/update.ml:213` | 17 | 18 | 7 | 7 | 2 | 818.36 | 51.82 |
| [`app.update.openRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-openrelease-function-openrelease-info-src-app-update-ml-851408547) | `src/app/update.ml:404` | 6 | 5 | 2 | 1 | 1 | 206.32 | 66.55 |
| [`app.update.parseRelease`](File-src-app-update-ml-1118156502.md#function-function-app-update-parserelease-function-parserelease-text-src-app-update-ml-1826335200) | `src/app/update.ml:258` | 5 | 4 | 3 | 2 | 1 | 127.44 | 69.61 |
| [`app.update.parseVersion`](File-src-app-update-ml-1118156502.md#function-function-app-update-parseversion-function-parseversion-text-src-app-update-ml-2087815472) | `src/app/update.ml:161` | 31 | 32 | 16 | 19 | 3 | 1648.02 | 42.79 |
| [`app.update.releaseUrl`](File-src-app-update-ml-1118156502.md#function-function-app-update-releaseurl-function-releaseurl-info-src-app-update-ml-1280277989) | `src/app/update.ml:392` | 9 | 10 | 4 | 3 | 1 | 471.89 | 59.92 |
| [`app.update.startCheck`](File-src-app-update-ml-1118156502.md#function-function-app-update-startcheck-function-startcheck-delayms-2500-src-app-update-ml-1633771122) | `src/app/update.ml:381` | 8 | 8 | 3 | 2 | 1 | 206.32 | 63.69 |
| [`app.update_linux._configure`](File-src-app-update-linux-ml-426243805.md#function-function-app-update-linux-configure-function-configure-handle-url-headers-stream-connecttimeoutms-src-app-update-linux-ml-1031698491) | `src/app/update_linux.ml:135` | 11 | 9 | 1 | 0 | 0 | 510.09 | 58.19 |
| [`app.update_linux._initialize`](File-src-app-update-linux-ml-426243805.md#function-function-app-update-linux-initialize-synchronized-function-initialize-src-app-update-linux-ml-1736512519) | `src/app/update_linux.ml:113` | 8 | 6 | 3 | 3 | 2 | 165 | 64.37 |
| [`app.update_linux._requireOption`](File-src-app-update-linux-ml-426243805.md#function-function-app-update-linux-requireoption-function-requireoption-result-src-app-update-linux-ml-1740713138) | `src/app/update_linux.ml:124` | 4 | 3 | 2 | 1 | 1 | 92 | 72.85 |
| [`app.update_linux.fetchBody`](File-src-app-update-linux-ml-426243805.md#function-function-app-update-linux-fetchbody-function-fetchbody-url-limit-connecttimeoutms-src-app-update-linux-ml-829876170) | `src/app/update_linux.ml:152` | 27 | 32 | 11 | 10 | 1 | 1765.06 | 44.56 |
| [`app.update_linux.openPage`](File-src-app-update-linux-ml-426243805.md#function-function-app-update-linux-openpage-function-openpage-url-src-app-update-linux-ml-2134926546) | `src/app/update_linux.ml:186` | 4 | 3 | 2 | 1 | 1 | 125.1 | 71.91 |
| [`crypto.cngfile.aesCbc`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-aescbc-function-aescbc-encrypting-key-iv-input-src-crypto-cngfile-ml-1667159782) | `src/crypto/cngfile.ml:173` | 44 | 42 | 18 | 18 | 2 | 2576.21 | 37.84 |
| [`crypto.cngfile.hmacSha1`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-hmacsha1-function-hmacsha1-key-data-src-crypto-cngfile-ml-1066354570) | `src/crypto/cngfile.ml:123` | 11 | 10 | 4 | 3 | 1 | 490.66 | 57.9 |
| [`crypto.cngfile.pbkdf2`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-pbkdf2-function-pbkdf2-hashname-password-salt-iterations-length-src-crypto-cngfile-ml-1286113613) | `src/crypto/cngfile.ml:142` | 24 | 23 | 17 | 16 | 1 | 1393.31 | 45.59 |
| [`crypto.cngfile.rsaSignPkcs1`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-rsasignpkcs1-function-rsasignpkcs1-n-e-d-p-q-dp-dq-qinv-digest-hashname-src-crypto-cngfile-ml-1603142781) | `src/crypto/cngfile.ml:239` | 74 | 76 | 17 | 16 | 1 | 4240.32 | 31.54 |
| [`crypto.cngfile.sha1`](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-sha1-function-sha1-data-src-crypto-cngfile-ml-2010923955) | `src/crypto/cngfile.ml:109` | 10 | 8 | 3 | 2 | 1 | 370.88 | 59.79 |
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
| [`crypto.gcm.open`](File-src-crypto-gcm-ml-1817441504.md#function-function-crypto-gcm-open-function-open-key-nonce-sealed-aad-taglength-src-crypto-gcm-ml-360975787) | `src/crypto/gcm.ml:42` | 7 | 4 | 1 | 0 | 0 | 178.41 | 65.67 |
| [`crypto.gcm.seal`](File-src-crypto-gcm-ml-1817441504.md#function-function-crypto-gcm-seal-function-seal-key-nonce-plaintext-aad-taglength-src-crypto-gcm-ml-1133794492) | `src/crypto/gcm.ml:28` | 7 | 4 | 1 | 0 | 0 | 178.41 | 65.67 |
| [`crypto.keyformats.openSshCtr`](File-src-crypto-keyformats-ml-954111876.md#function-function-crypto-keyformats-opensshctr-function-opensshctr-passphrase-salt-rounds-input-src-crypto-keyformats-ml-2053828808) | `src/crypto/keyformats.ml:67` | 18 | 16 | 6 | 5 | 1 | 938.73 | 51 |
| [`crypto.keyformats.ppkCbc`](File-src-crypto-keyformats-ml-954111876.md#function-function-crypto-keyformats-ppkcbc-function-ppkcbc-material-input-encrypting-src-crypto-keyformats-ml-914848039) | `src/crypto/keyformats.ml:116` | 10 | 8 | 3 | 2 | 1 | 366.13 | 59.83 |
| [`crypto.keyformats.ppkMaterial`](File-src-crypto-keyformats-ml-954111876.md#function-function-crypto-keyformats-ppkmaterial-function-ppkmaterial-passphrase-salt-memory-passes-lanes-variant-src-crypto-keyformats-ml-422574151) | `src/crypto/keyformats.ml:94` | 16 | 17 | 12 | 11 | 1 | 899.84 | 51.43 |
| [`crypto.keyformats.publicEd`](File-src-crypto-keyformats-ml-954111876.md#function-function-crypto-keyformats-publiced-function-publiced-seed-src-crypto-keyformats-ml-857097072) | `src/crypto/keyformats.ml:43` | 6 | 6 | 4 | 3 | 1 | 334.36 | 64.81 |
| [`crypto.keyformats.signEd`](File-src-crypto-keyformats-ml-954111876.md#function-function-crypto-keyformats-signed-function-signed-seed-message-src-crypto-keyformats-ml-329915875) | `src/crypto/keyformats.ml:54` | 6 | 6 | 4 | 3 | 1 | 361.93 | 64.57 |
| [`crypto.pem.legacyEncrypted`](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-legacyencrypted-function-legacyencrypted-block-src-crypto-pem-ml-1020206370) | `src/crypto/pem.ml:91` | 6 | 4 | 4 | 4 | 2 | 201.91 | 66.35 |
| [`crypto.pem.parse`](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-parse-function-parse-text-src-crypto-pem-ml-590265064) | `src/crypto/pem.ml:48` | 40 | 37 | 12 | 15 | 2 | 1753.19 | 40.73 |
| [`crypto.pem.render`](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-render-function-render-label-body-src-crypto-pem-ml-786863197) | `src/crypto/pem.ml:101` | 15 | 16 | 7 | 7 | 2 | 747.94 | 53.28 |
| [`crypto.pfx.importKey`](File-src-crypto-pfx-ml-764567697.md#function-function-crypto-pfx-importkey-function-importkey-data-password-src-crypto-pfx-ml-1917484184) | `src/crypto/pfx.ml:232` | 42 | 40 | 13 | 23 | 5 | 1789.58 | 40.07 |
| [`crypto.pfx.isPfx`](File-src-crypto-pfx-ml-764567697.md#function-function-crypto-pfx-ispfx-function-ispfx-data-src-crypto-pfx-ml-318728227) | `src/crypto/pfx.ml:138` | 5 | 4 | 3 | 2 | 1 | 178.38 | 68.59 |
| [`i18n.available`](File-src-i18n-ml-1091605221.md#function-function-i18n-available-function-available-src-i18n-ml-679597786) | `src/i18n.ml:222` | 4 | 2 | 1 | 0 | 0 | 44.97 | 75.16 |
| [`i18n.directory`](File-src-i18n-ml-1091605221.md#function-function-i18n-directory-function-directory-src-i18n-ml-799138298) | `src/i18n.ml:216` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`i18n.f1`](File-src-i18n-ml-1091605221.md#function-function-i18n-f1-function-f1-key-a-src-i18n-ml-55336410) | `src/i18n.ml:291` | 3 | 1 | 1 | 0 | 0 | 77.71 | 76.22 |
| [`i18n.f2`](File-src-i18n-ml-1091605221.md#function-function-i18n-f2-function-f2-key-a-b-src-i18n-ml-1594546310) | `src/i18n.ml:299` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`i18n.f3`](File-src-i18n-ml-1091605221.md#function-function-i18n-f3-function-f3-key-a-b-c-src-i18n-ml-1556276331) | `src/i18n.ml:308` | 3 | 1 | 1 | 0 | 0 | 113.3 | 75.07 |
| [`i18n.f4`](File-src-i18n-ml-1091605221.md#function-function-i18n-f4-function-f4-key-a-b-c-d-src-i18n-ml-1424824683) | `src/i18n.ml:318` | 3 | 1 | 1 | 0 | 0 | 132 | 74.61 |
| [`i18n.fill`](File-src-i18n-ml-1091605221.md#function-function-i18n-fill-function-fill-template-values-src-i18n-ml-205047948) | `src/i18n.ml:277` | 10 | 8 | 4 | 3 | 1 | 343.02 | 59.9 |
| [`i18n.has`](File-src-i18n-ml-1091605221.md#function-function-i18n-has-function-has-key-src-i18n-ml-389098303) | `src/i18n.ml:266` | 7 | 7 | 5 | 4 | 1 | 199.65 | 64.79 |
| [`i18n.init`](File-src-i18n-ml-1091605221.md#function-function-i18n-init-function-init-directory-src-i18n-ml-1174240624) | `src/i18n.ml:374` | 14 | 15 | 6 | 7 | 2 | 514.39 | 55.21 |
| [`i18n.keysOf`](File-src-i18n-ml-1091605221.md#function-function-i18n-keysof-function-keysof-code-src-i18n-ml-1519286211) | `src/i18n.ml:325` | 12 | 11 | 5 | 5 | 2 | 403.25 | 57.54 |
| [`i18n.language`](File-src-i18n-ml-1091605221.md#function-function-i18n-language-function-language-src-i18n-ml-310442464) | `src/i18n.ml:210` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`i18n.languageName`](File-src-i18n-ml-1091605221.md#function-function-i18n-languagename-function-languagename-code-src-i18n-ml-1330956871) | `src/i18n.ml:237` | 8 | 8 | 5 | 4 | 1 | 285.29 | 62.44 |
| [`i18n.languages`](File-src-i18n-ml-1091605221.md#function-function-i18n-languages-function-languages-src-i18n-ml-877307970) | `src/i18n.ml:228` | 6 | 5 | 2 | 1 | 1 | 127.44 | 68.02 |
| [`i18n.load`](File-src-i18n-ml-1091605221.md#function-function-i18n-load-function-load-directory-src-i18n-ml-760415600) | `src/i18n.ml:160` | 33 | 32 | 11 | 13 | 2 | 1396.26 | 43.37 |
| [`i18n.saveCode`](File-src-i18n-ml-1091605221.md#function-function-i18n-savecode-function-savecode-code-src-i18n-ml-1472943139) | `src/i18n.ml:360` | 10 | 10 | 3 | 2 | 1 | 318.95 | 60.25 |
| [`i18n.setLanguage`](File-src-i18n-ml-1091605221.md#function-function-i18n-setlanguage-function-setlanguage-code-src-i18n-ml-582711599) | `src/i18n.ml:197` | 11 | 12 | 5 | 4 | 1 | 418.76 | 58.25 |
| [`i18n.storedCode`](File-src-i18n-ml-1091605221.md#function-function-i18n-storedcode-function-storedcode-src-i18n-ml-1166483496) | `src/i18n.ml:348` | 9 | 10 | 5 | 4 | 1 | 332.84 | 60.85 |
| [`i18n.t`](File-src-i18n-ml-1091605221.md#function-function-i18n-t-function-t-key-src-i18n-ml-1853172167) | `src/i18n.ml:249` | 14 | 13 | 8 | 9 | 2 | 446.54 | 55.37 |
| [`log.catalog._describe`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-describe-function-describe-v-directory-name-src-log-catalog-ml-635102323) | `src/log/catalog.ml:85` | 21 | 22 | 11 | 13 | 2 | 1214.09 | 48.08 |
| [`log.catalog._firstTime`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-firsttime-function-firsttime-v-id-path-src-log-catalog-ml-1027736009) | `src/log/catalog.ml:73` | 7 | 6 | 2 | 1 | 1 | 236.84 | 64.67 |
| [`log.catalog._newer`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-newer-function-newer-a-b-src-log-catalog-ml-854530566) | `src/log/catalog.ml:112` | 3 | 1 | 1 | 0 | 0 | 60.94 | 76.96 |
| [`log.catalog._piece`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-piece-function-piece-text-skip-src-log-catalog-ml-1299729025) | `src/log/catalog.ml:214` | 13 | 12 | 8 | 8 | 2 | 582.52 | 55.26 |
| [`log.catalog._two`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-two-function-two-n-src-log-catalog-ml-791844247) | `src/log/catalog.ml:185` | 4 | 3 | 2 | 1 | 1 | 83.76 | 73.13 |
| [`log.catalog.cancelled`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-cancelled-function-cancelled-state-src-log-catalog-ml-1275180950) | `src/log/catalog.ml:135` | 6 | 4 | 2 | 1 | 1 | 109.39 | 68.48 |
| [`log.catalog.localTime`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-localtime-function-localtime-millis-german-src-log-catalog-ml-58898869) | `src/log/catalog.ml:193` | 13 | 14 | 6 | 5 | 1 | 1015.89 | 53.84 |
| [`log.catalog.newScan`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-newscan-function-newscan-src-log-catalog-ml-779921887) | `src/log/catalog.ml:129` | 3 | 1 | 1 | 0 | 0 | 58.81 | 77.07 |
| [`log.catalog.profileName`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-profilename-function-profilename-v-item-candidate-src-log-catalog-ml-1958730211) | `src/log/catalog.ml:55` | 13 | 16 | 12 | 11 | 1 | 996.66 | 53.09 |
| [`log.catalog.readPage`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-readpage-function-readpage-v-item-cursor-src-log-catalog-ml-1648180390) | `src/log/catalog.ml:233` | 26 | 23 | 8 | 10 | 2 | 1411.19 | 46 |
| [`log.catalog.scan`](File-src-log-catalog-ml-1455983475.md#function-function-log-catalog-scan-function-scan-v-directory-state-void-src-log-catalog-ml-1286396864) | `src/log/catalog.ml:146` | 15 | 16 | 8 | 10 | 2 | 786.66 | 52.99 |
| [`log.passwordchange._checkLog`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-checklog-function-checklog-v-id-path-src-log-passwordchange-ml-1350936307) | `src/log/passwordchange.ml:35` | 7 | 6 | 2 | 1 | 1 | 264.7 | 64.33 |
| [`log.passwordchange._commit`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-commit-function-commit-v-directory-plan-src-log-passwordchange-ml-225691287) | `src/log/passwordchange.ml:134` | 7 | 5 | 1 | 0 | 0 | 216.84 | 65.07 |
| [`log.passwordchange._logPath`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-logpath-function-logpath-directory-id-src-log-passwordchange-ml-629120783) | `src/log/passwordchange.ml:18` | 12 | 9 | 9 | 9 | 2 | 603.18 | 55.78 |
| [`log.passwordchange._recoverBatch`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-recoverbatch-function-recoverbatch-v-directory-src-log-passwordchange-ml-1900605228) | `src/log/passwordchange.ml:47` | 20 | 16 | 4 | 5 | 2 | 702.96 | 51.15 |
| [`log.passwordchange._stage`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-stage-function-stage-v-directory-plan-src-log-passwordchange-ml-645963123) | `src/log/passwordchange.ml:117` | 12 | 9 | 5 | 5 | 2 | 744.63 | 55.68 |
| [`log.passwordchange.change`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-change-function-change-v-directory-current-fresh-src-log-passwordchange-ml-523019483) | `src/log/passwordchange.ml:148` | 16 | 12 | 3 | 2 | 1 | 515 | 54.34 |
| [`log.passwordchange.newProgress`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-newprogress-function-newprogress-src-log-passwordchange-ml-570490975) | `src/log/passwordchange.ml:79` | 3 | 1 | 1 | 0 | 0 | 58.81 | 77.07 |
| [`log.passwordchange.recover`](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-recover-function-recover-v-directory-progress-void-src-log-passwordchange-ml-276847274) | `src/log/passwordchange.ml:88` | 24 | 17 | 6 | 8 | 2 | 835.29 | 48.63 |
| [`log.policy._expired`](File-src-log-policy-ml-678687714.md#function-function-log-policy-expired-function-expired-v-id-path-cutoff-src-log-policy-ml-649432444) | `src/log/policy.ml:88` | 12 | 11 | 5 | 6 | 2 | 589.62 | 56.39 |
| [`log.policy.ages`](File-src-log-policy-ml-678687714.md#function-function-log-policy-ages-function-ages-src-log-policy-ml-691744169) | `src/log/policy.ml:27` | 3 | 1 | 1 | 0 | 0 | 68.53 | 76.6 |
| [`log.policy.expire`](File-src-log-policy-ml-678687714.md#function-function-log-policy-expire-function-expire-v-directory-days-now-src-log-policy-ml-321541797) | `src/log/policy.ml:107` | 16 | 15 | 9 | 11 | 2 | 893.56 | 51.86 |
| [`log.policy.index`](File-src-log-policy-ml-678687714.md#function-function-log-policy-index-function-index-values-number-src-log-policy-ml-570187716) | `src/log/policy.ml:34` | 6 | 4 | 3 | 3 | 2 | 160.54 | 67.18 |
| [`log.policy.limits`](File-src-log-policy-ml-678687714.md#function-function-log-policy-limits-function-limits-src-log-policy-ml-460405621) | `src/log/policy.ml:22` | 3 | 1 | 1 | 0 | 0 | 68.53 | 76.6 |
| [`log.policy.load`](File-src-log-policy-ml-678687714.md#function-function-log-policy-load-function-load-v-src-log-policy-ml-2073214513) | `src/log/policy.ml:43` | 10 | 11 | 8 | 7 | 1 | 944.6 | 56.28 |
| [`log.policy.record`](File-src-log-policy-ml-678687714.md#function-function-log-policy-record-function-record-settings-log-kind-text-src-log-policy-ml-660108867) | `src/log/policy.ml:75` | 6 | 3 | 3 | 2 | 1 | 222.91 | 66.18 |
| [`log.policy.save`](File-src-log-policy-ml-678687714.md#function-function-log-policy-save-function-save-v-current-full-maxbytes-days-src-log-policy-ml-713961081) | `src/log/policy.ml:60` | 9 | 8 | 2 | 1 | 1 | 283.28 | 61.74 |
| [`log.sessionlog._readFrame`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-readframe-function-readframe-reader-src-log-sessionlog-ml-1220769444) | `src/log/sessionlog.ml:192` | 19 | 20 | 7 | 6 | 1 | 1376.63 | 49.19 |
| [`log.sessionlog._rewrite`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rewrite-function-rewrite-reader-output-newkey-src-log-sessionlog-ml-1316926216) | `src/log/sessionlog.ml:233` | 13 | 12 | 4 | 5 | 2 | 505.32 | 56.23 |
| [`log.sessionlog._sealFrame`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-sealframe-function-sealframe-key-aad-plaintext-src-log-sessionlog-ml-580083497) | `src/log/sessionlog.ml:154` | 7 | 5 | 1 | 0 | 0 | 298.06 | 64.11 |
| [`log.sessionlog.append`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-append-function-append-log-kind-text-maxbytes-0-src-log-sessionlog-ml-302332852) | `src/log/sessionlog.ml:129` | 18 | 19 | 8 | 8 | 2 | 1159.88 | 50.08 |
| [`log.sessionlog.close`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-close-function-close-log-src-log-sessionlog-ml-753011337) | `src/log/sessionlog.ml:317` | 6 | 6 | 3 | 2 | 1 | 166.8 | 67.06 |
| [`log.sessionlog.closeReader`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-closereader-function-closereader-reader-src-log-sessionlog-ml-1575429446) | `src/log/sessionlog.ml:224` | 4 | 2 | 1 | 0 | 0 | 91.38 | 73 |
| [`log.sessionlog.displayText`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-displaytext-function-displaytext-text-src-log-sessionlog-ml-875046774) | `src/log/sessionlog.ml:76` | 6 | 4 | 1 | 0 | 0 | 267.57 | 65.89 |
| [`log.sessionlog.nextEntry`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-nextentry-function-nextentry-reader-src-log-sessionlog-ml-817530934) | `src/log/sessionlog.ml:214` | 7 | 6 | 2 | 1 | 1 | 168.56 | 65.7 |
| [`log.sessionlog.open`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-open-function-open-v-sessionid-path-src-log-sessionlog-ml-105102693) | `src/log/sessionlog.ml:103` | 20 | 15 | 8 | 8 | 2 | 750.39 | 50.41 |
| [`log.sessionlog.openReader`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-openreader-function-openreader-v-sessionid-path-src-log-sessionlog-ml-822703773) | `src/log/sessionlog.ml:178` | 11 | 10 | 5 | 4 | 1 | 572.02 | 57.3 |
| [`log.sessionlog.read`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-read-function-read-v-sessionid-path-src-log-sessionlog-ml-1250748361) | `src/log/sessionlog.ml:285` | 15 | 12 | 4 | 5 | 2 | 408.6 | 55.52 |
| [`log.sessionlog.rekey`](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rekey-function-rekey-v-sessionid-path-outpath-newmasterkey-newsalt-src-log-sessionlog-ml-356373459) | `src/log/sessionlog.ml:254` | 25 | 22 | 7 | 7 | 2 | 1000.52 | 47.56 |
| [`mcp.http._decimal`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-decimal-function-decimal-value-src-mcp-http-ml-1463507184) | `src/mcp/http.ml:145` | 6 | 6 | 5 | 4 | 1 | 256.76 | 65.48 |
| [`mcp.http._error`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-error-function-error-message-src-mcp-http-ml-1328613718) | `src/mcp/http.ml:77` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`mcp.http._header`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-header-function-header-lines-name-src-mcp-http-ml-908380883) | `src/mcp/http.ml:185` | 9 | 5 | 3 | 3 | 2 | 322.09 | 61.22 |
| [`mcp.http._readRequest`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-readrequest-function-readrequest-sock-port-src-mcp-http-ml-1136075276) | `src/mcp/http.ml:223` | 43 | 53 | 23 | 24 | 2 | 3572.98 | 36.4 |
| [`mcp.http._receive`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-receive-function-receive-sock-count-deadline-src-mcp-http-ml-2052759746) | `src/mcp/http.ml:199` | 8 | 8 | 3 | 2 | 1 | 325.48 | 62.3 |
| [`mcp.http._reserveGeneration`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-reservegeneration-function-reservegeneration-server-src-mcp-http-ml-1119911296) | `src/mcp/http.ml:109` | 7 | 4 | 1 | 0 | 0 | 113.3 | 67.05 |
| [`mcp.http._respond`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-respond-function-respond-sock-code-reason-body-contenttype-application-json-sessiontoken-src-mcp-http-ml-268803029) | `src/mcp/http.ml:159` | 11 | 11 | 3 | 2 | 1 | 546.99 | 57.71 |
| [`mcp.http._running`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-running-function-running-server-src-mcp-http-ml-1063146552) | `src/mcp/http.ml:83` | 5 | 2 | 1 | 0 | 0 | 65.73 | 71.89 |
| [`mcp.http._serveClient`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-serveclient-function-serveclient-server-sock-src-mcp-http-ml-248019372) | `src/mcp/http.ml:270` | 31 | 30 | 12 | 16 | 3 | 2077.5 | 42.62 |
| [`mcp.http._session`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-session-function-session-server-src-mcp-http-ml-1984269932) | `src/mcp/http.ml:101` | 5 | 2 | 1 | 0 | 0 | 97.67 | 70.69 |
| [`mcp.http._setRunning`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-setrunning-function-setrunning-server-value-src-mcp-http-ml-1256962363) | `src/mcp/http.ml:92` | 6 | 3 | 1 | 0 | 0 | 93.77 | 69.08 |
| [`mcp.http._tokenFor`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-tokenfor-function-tokenfor-server-generation-src-mcp-http-ml-1402702444) | `src/mcp/http.ml:120` | 6 | 4 | 2 | 1 | 1 | 130.8 | 67.94 |
| [`mcp.http.active`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-active-function-active-server-generation-src-mcp-http-ml-1240877706) | `src/mcp/http.ml:367` | 5 | 4 | 2 | 1 | 1 | 223.48 | 68.03 |
| [`mcp.http.authorize`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-authorize-function-authorize-server-generation-src-mcp-http-ml-30539976) | `src/mcp/http.ml:131` | 11 | 10 | 3 | 2 | 1 | 320.63 | 59.33 |
| [`mcp.http.respond`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-respond-function-respond-request-answer-src-mcp-http-ml-1610798320) | `src/mcp/http.ml:358` | 5 | 4 | 2 | 1 | 1 | 114.45 | 70.07 |
| [`mcp.http.serveLoop`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-serveloop-function-serveloop-server-src-mcp-http-ml-429644902) | `src/mcp/http.ml:308` | 16 | 12 | 6 | 9 | 3 | 480.8 | 54.15 |
| [`mcp.http.start`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-start-function-start-port-port-src-mcp-http-ml-749013506) | `src/mcp/http.ml:329` | 15 | 13 | 3 | 2 | 1 | 640.73 | 54.29 |
| [`mcp.http.stop`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-stop-function-stop-server-src-mcp-http-ml-1059502456) | `src/mcp/http.ml:375` | 12 | 10 | 3 | 2 | 1 | 356.62 | 58.18 |
| [`mcp.http.take`](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-take-function-take-server-src-mcp-http-ml-133672708) | `src/mcp/http.ml:348` | 6 | 6 | 3 | 2 | 1 | 165.67 | 67.08 |
| [`mcp.protocol.argumentInt`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumentint-function-argumentint-call-key-fallback-src-mcp-protocol-ml-1669222584) | `src/mcp/protocol.ml:295` | 5 | 4 | 2 | 1 | 1 | 137.61 | 69.51 |
| [`mcp.protocol.argumentText`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumenttext-function-argumenttext-call-key-src-mcp-protocol-ml-325645118) | `src/mcp/protocol.ml:304` | 5 | 4 | 2 | 1 | 1 | 129.27 | 69.7 |
| [`mcp.protocol.automaticConnection`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-automaticconnection-function-automaticconnection-defaultprompt-choice-src-mcp-protocol-ml-1733113585) | `src/mcp/protocol.ml:68` | 3 | 1 | 1 | 0 | 0 | 87.57 | 75.86 |
| [`mcp.protocol.canAutoConnect`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-canautoconnect-function-canautoconnect-globalmode-defaultprompt-tabs-src-mcp-protocol-ml-636619962) | `src/mcp/protocol.ml:77` | 7 | 6 | 7 | 7 | 2 | 336.89 | 62.93 |
| [`mcp.protocol.connectionGrant`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-connectiongrant-function-connectiongrant-defaultprompt-choice-generation-confirmed-src-mcp-protocol-ml-94534120) | `src/mcp/protocol.ml:90` | 4 | 3 | 3 | 2 | 1 | 116 | 72.01 |
| [`mcp.protocol.failure`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-failure-function-failure-id-code-message-src-mcp-protocol-ml-1039291810) | `src/mcp/protocol.ml:167` | 8 | 6 | 1 | 0 | 0 | 261.34 | 63.24 |
| [`mcp.protocol.initializeResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-initializeresult-function-initializeresult-src-mcp-protocol-ml-756946157) | `src/mcp/protocol.ml:177` | 12 | 10 | 1 | 0 | 0 | 427.74 | 57.9 |
| [`mcp.protocol.ok`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-ok-function-ok-id-result-src-mcp-protocol-ml-706142269) | `src/mcp/protocol.ml:157` | 5 | 3 | 1 | 0 | 0 | 122.62 | 69.99 |
| [`mcp.protocol.parse`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-parse-function-parse-line-src-mcp-protocol-ml-181401385) | `src/mcp/protocol.ml:121` | 20 | 21 | 8 | 9 | 2 | 894.71 | 49.88 |
| [`mcp.protocol.tabAllows`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-taballows-function-taballows-mode-grantgeneration-activegeneration-writing-src-mcp-protocol-ml-386265202) | `src/mcp/protocol.ml:107` | 5 | 5 | 5 | 4 | 1 | 230.32 | 67.54 |
| [`mcp.protocol.tabMode`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-tabmode-function-tabmode-globalmode-choice-src-mcp-protocol-ml-114038044) | `src/mcp/protocol.ml:56` | 7 | 9 | 7 | 6 | 1 | 241.58 | 63.94 |
| [`mcp.protocol.tabTool`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-tabtool-function-tabtool-name-src-mcp-protocol-ml-768352262) | `src/mcp/protocol.ml:98` | 3 | 1 | 1 | 0 | 0 | 85.11 | 75.94 |
| [`mcp.protocol.textResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-textresult-function-textresult-text-iserror-src-mcp-protocol-ml-334853958) | `src/mcp/protocol.ml:274` | 9 | 7 | 1 | 0 | 0 | 284.98 | 61.86 |
| [`mcp.protocol.tools`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-tools-function-tools-src-mcp-protocol-ml-845819639) | `src/mcp/protocol.ml:215` | 28 | 26 | 1 | 0 | 0 | 1969.31 | 45.23 |
| [`mcp.protocol.toolsResult`](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-toolsresult-function-toolsresult-src-mcp-protocol-ml-1505917473) | `src/mcp/protocol.ml:264` | 5 | 3 | 1 | 0 | 0 | 108 | 70.38 |
| [`ssh.agent._algorithm`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-algorithm-function-algorithm-blob-src-ssh-agent-ml-2115946678) | `src/ssh/agent.ml:82` | 13 | 11 | 9 | 10 | 2 | 585.06 | 55.11 |
| [`ssh.agent._all`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-all-function-all-handle-buffer-writing-src-ssh-agent-ml-882852085) | `src/ssh/agent.ml:49` | 9 | 7 | 4 | 4 | 2 | 349.77 | 60.83 |
| [`ssh.agent._error`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-error-function-error-message-src-ssh-agent-ml-1638237418) | `src/ssh/agent.ml:41` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`ssh.agent._exchange`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-exchange-function-exchange-payload-src-ssh-agent-ml-307070527) | `src/ssh/agent.ml:72` | 7 | 6 | 3 | 2 | 1 | 261.52 | 64.23 |
| [`ssh.agent._request`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-request-function-request-handle-payload-src-ssh-agent-ml-6082585) | `src/ssh/agent.ml:62` | 7 | 6 | 3 | 2 | 1 | 396.82 | 62.97 |
| [`ssh.agent.find`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-find-function-find-fingerprint-src-ssh-agent-ml-698100777) | `src/ssh/agent.ml:117` | 6 | 4 | 3 | 3 | 2 | 133.44 | 67.74 |
| [`ssh.agent.identities`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-identities-function-identities-src-ssh-agent-ml-857458437) | `src/ssh/agent.ml:97` | 17 | 16 | 7 | 7 | 2 | 880.5 | 51.6 |
| [`ssh.agent.sign`](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-sign-function-sign-identity-authrequest-src-ssh-agent-ml-427663248) | `src/ssh/agent.ml:127` | 14 | 13 | 7 | 6 | 1 | 840.25 | 53.58 |
| [`ssh.agentio._error`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450) | `src/ssh/agentio.ml:18` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`ssh.agentio.close`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091) | `src/ssh/agentio.ml:153` | 4 | 2 | 1 | 0 | 0 | 41.21 | 75.42 |
| [`ssh.agentio.open`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881) | `src/ssh/agentio.ml:100` | 11 | 11 | 9 | 8 | 1 | 678.28 | 56.25 |
| [`ssh.agentio.transfer`](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034) | `src/ssh/agentio.ml:118` | 31 | 26 | 8 | 8 | 2 | 1242.41 | 44.73 |
| [`ssh.auth._publicKeyProbe`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-publickeyprobe-function-publickeyprobe-t-user-algorithm-keyblob-src-ssh-auth-ml-922973949) | `src/ssh/auth.ml:317` | 21 | 18 | 10 | 14 | 3 | 965.49 | 48.91 |
| [`ssh.auth._sendSigned`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-sendsigned-function-sendsigned-t-user-algorithm-keyblob-signatureblob-src-ssh-auth-ml-827749852) | `src/ssh/auth.ml:345` | 5 | 3 | 1 | 0 | 0 | 300.83 | 67.26 |
| [`ssh.auth.agentLogin`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-agentlogin-function-agentlogin-t-user-fingerprint-src-ssh-auth-ml-2115848038) | `src/ssh/auth.ml:356` | 11 | 11 | 3 | 2 | 1 | 745.07 | 56.77 |
| [`ssh.auth.login`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-login-function-login-t-user-privatekey-publickey-src-ssh-auth-ml-954946890) | `src/ssh/auth.ml:163` | 10 | 13 | 8 | 7 | 1 | 712.55 | 57.13 |
| [`ssh.auth.loginEd`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-logined-function-logined-t-user-seed-blob-src-ssh-auth-ml-353767700) | `src/ssh/auth.ml:180` | 12 | 13 | 4 | 3 | 1 | 960.61 | 55.04 |
| [`ssh.auth.loginRsa`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-loginrsa-function-loginrsa-t-user-privatekey-src-ssh-auth-ml-396223192) | `src/ssh/auth.ml:200` | 20 | 20 | 8 | 7 | 1 | 911.73 | 49.82 |
| [`ssh.auth.password`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-password-function-password-t-user-secret-src-ssh-auth-ml-577334674) | `src/ssh/auth.ml:140` | 6 | 6 | 4 | 3 | 1 | 282.03 | 65.33 |
| [`ssh.auth.passwordOffered`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordoffered-function-passwordoffered-methods-src-ssh-auth-ml-937355177) | `src/ssh/auth.ml:259` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.auth.passwordOn`](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordon-function-passwordon-t-user-secret-src-ssh-auth-ml-387327958) | `src/ssh/auth.ml:252` | 4 | 3 | 3 | 2 | 1 | 187.3 | 70.55 |
| [`ssh.clientkey.close`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-close-function-close-key-src-ssh-clientkey-ml-1347637910) | `src/ssh/clientkey.ml:133` | 6 | 6 | 3 | 2 | 1 | 214.05 | 66.3 |
| [`ssh.clientkey.fingerprint`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-fingerprint-function-fingerprint-blob-src-ssh-clientkey-ml-1407596340) | `src/ssh/clientkey.ml:59` | 9 | 7 | 3 | 2 | 1 | 335 | 61.1 |
| [`ssh.clientkey.generate`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-generate-function-generate-label-comment-src-ssh-clientkey-ml-1183925817) | `src/ssh/clientkey.ml:72` | 8 | 9 | 4 | 3 | 1 | 412.18 | 61.45 |
| [`ssh.clientkey.generateEd`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-generateed-function-generateed-label-comment-src-ssh-clientkey-ml-1133421689) | `src/ssh/clientkey.ml:85` | 10 | 7 | 2 | 1 | 1 | 393.46 | 59.75 |
| [`ssh.clientkey.publicPoint`](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-publicpoint-function-publicpoint-blob-src-ssh-clientkey-ml-1688639710) | `src/ssh/clientkey.ml:115` | 15 | 16 | 10 | 9 | 1 | 844.3 | 52.51 |
| [`ssh.forward.ended`](File-src-ssh-forward-ml-592262061.md#function-function-ssh-forward-ended-function-ended-t-src-ssh-forward-ml-1557602473) | `src/ssh/forward.ml:340` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`ssh.forward.start`](File-src-ssh-forward-ml-592262061.md#function-function-ssh-forward-start-function-start-connection-port-host-target-src-ssh-forward-ml-2062775573) | `src/ssh/forward.ml:308` | 19 | 16 | 6 | 5 | 1 | 993.06 | 50.31 |
| [`ssh.forward.stop`](File-src-ssh-forward-ml-592262061.md#function-function-ssh-forward-stop-function-stop-t-src-ssh-forward-ml-257935009) | `src/ssh/forward.ml:347` | 12 | 10 | 2 | 1 | 1 | 350.94 | 58.37 |
| [`ssh.forward.takeRefusals`](File-src-ssh-forward-ml-592262061.md#function-function-ssh-forward-takerefusals-function-takerefusals-t-src-ssh-forward-ml-511522877) | `src/ssh/forward.ml:330` | 7 | 4 | 1 | 0 | 0 | 102.8 | 67.34 |
| [`ssh.forward.valid`](File-src-ssh-forward-ml-592262061.md#function-function-ssh-forward-valid-function-valid-port-host-target-src-ssh-forward-ml-1791914485) | `src/ssh/forward.ml:70` | 9 | 10 | 15 | 15 | 2 | 568.69 | 57.88 |
| [`ssh.hostkey.describe`](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-describe-function-describe-blob-src-ssh-hostkey-ml-238493490) | `src/ssh/hostkey.ml:75` | 6 | 5 | 2 | 1 | 1 | 209.59 | 66.5 |
| [`ssh.hostkey.verify`](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-verify-function-verify-keyblob-signatureblob-data-src-ssh-hostkey-ml-1048210820) | `src/ssh/hostkey.ml:153` | 45 | 50 | 21 | 33 | 2 | 2457.59 | 37.37 |
| [`ssh.keyexport.openssh`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-openssh-function-openssh-key-comment-passphrase-src-ssh-keyexport-ml-886342715) | `src/ssh/keyexport.ml:205` | 32 | 30 | 10 | 10 | 2 | 2103.94 | 42.55 |
| [`ssh.keyexport.pkcs1Pem`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-pkcs1pem-function-pkcs1pem-key-src-ssh-keyexport-ml-310154106) | `src/ssh/keyexport.ml:407` | 10 | 10 | 3 | 2 | 1 | 328.09 | 60.17 |
| [`ssh.keyexport.pkcs8Pem`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-pkcs8pem-function-pkcs8pem-key-passphrase-src-ssh-keyexport-ml-455113381) | `src/ssh/keyexport.ml:387` | 16 | 16 | 5 | 4 | 1 | 595.23 | 53.63 |
| [`ssh.keyexport.ppk`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-ppk-function-ppk-key-comment-passphrase-src-ssh-keyexport-ml-616322833) | `src/ssh/keyexport.ml:292` | 42 | 36 | 13 | 14 | 2 | 2330.48 | 39.26 |
| [`ssh.keyexport.ppk3`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-ppk3-function-ppk3-key-comment-passphrase-src-ssh-keyexport-ml-248212083) | `src/ssh/keyexport.ml:243` | 42 | 36 | 9 | 11 | 2 | 2461.04 | 39.64 |
| [`ssh.keyexport.publicLine`](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-publicline-function-publicline-key-comment-src-ssh-keyexport-ml-865830484) | `src/ssh/keyexport.ml:167` | 9 | 10 | 5 | 4 | 1 | 536.57 | 59.4 |
| [`ssh.keyfile.cleanLabel`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-cleanlabel-function-cleanlabel-text-src-ssh-keyfile-ml-1748392730) | `src/ssh/keyfile.ml:158` | 27 | 25 | 13 | 18 | 3 | 1063.77 | 45.83 |
| [`ssh.keyfile.close`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-close-function-close-key-src-ssh-keyfile-ml-315843926) | `src/ssh/keyfile.ml:146` | 8 | 9 | 4 | 3 | 1 | 311.85 | 62.3 |
| [`ssh.keyfile.ecdsaKey`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-ecdsakey-function-ecdsakey-label-rawscalar-blob-comment-format-src-ssh-keyfile-ml-444997522) | `src/ssh/keyfile.ml:103` | 23 | 20 | 7 | 6 | 1 | 1094.03 | 48.07 |
| [`ssh.keyfile.ecPublicParts`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-ecpublicparts-function-ecpublicparts-blob-src-ssh-keyfile-ml-1840795480) | `src/ssh/keyfile.ml:81` | 15 | 19 | 11 | 10 | 1 | 1083.43 | 51.62 |
| [`ssh.keyfile.edKey`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-edkey-function-edkey-label-seed-blob-format-src-ssh-keyfile-ml-78297114) | `src/ssh/keyfile.ml:135` | 8 | 6 | 4 | 4 | 2 | 503.8 | 60.84 |
| [`ssh.keyfile.scalar`](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-scalar-function-scalar-raw-src-ssh-keyfile-ml-1385207283) | `src/ssh/keyfile.ml:64` | 14 | 12 | 7 | 7 | 2 | 594.69 | 54.63 |
| [`ssh.keyimport.detect`](File-src-ssh-keyimport-ml-541329316.md#function-function-ssh-keyimport-detect-function-detect-data-src-ssh-keyimport-ml-1557056343) | `src/ssh/keyimport.ml:617` | 10 | 14 | 10 | 9 | 1 | 759.55 | 56.67 |
| [`ssh.keyimport.parse`](File-src-ssh-keyimport-ml-541329316.md#function-function-ssh-keyimport-parse-function-parse-data-passphrase-src-ssh-keyimport-ml-1680907266) | `src/ssh/keyimport.ml:632` | 24 | 30 | 13 | 18 | 2 | 1347.53 | 46.23 |
| [`ssh.metrics.at`](File-src-ssh-metrics-ml-2110431289.md#function-function-ssh-metrics-at-function-at-meter-position-src-ssh-metrics-ml-1920866915) | `src/ssh/metrics.ml:151` | 3 | 1 | 1 | 0 | 0 | 127.44 | 74.72 |
| [`ssh.metrics.beginProbe`](File-src-ssh-metrics-ml-2110431289.md#function-function-ssh-metrics-beginprobe-function-beginprobe-meter-now-src-ssh-metrics-ml-1779765454) | `src/ssh/metrics.ml:96` | 7 | 5 | 2 | 1 | 1 | 151.27 | 66.03 |
| [`ssh.metrics.create`](File-src-ssh-metrics-ml-2110431289.md#function-function-ssh-metrics-create-function-create-now-src-ssh-metrics-ml-1108992249) | `src/ssh/metrics.ml:76` | 3 | 1 | 1 | 0 | 0 | 187.65 | 73.54 |
| [`ssh.metrics.receiveProbe`](File-src-ssh-metrics-ml-2110431289.md#function-function-ssh-metrics-receiveprobe-function-receiveprobe-meter-now-src-ssh-metrics-ml-1866005914) | `src/ssh/metrics.ml:109` | 12 | 9 | 3 | 2 | 1 | 278.63 | 58.94 |
| [`ssh.metrics.record`](File-src-ssh-metrics-ml-2110431289.md#function-function-ssh-metrics-record-function-record-meter-index-amount-src-ssh-metrics-ml-1745480394) | `src/ssh/metrics.ml:85` | 7 | 5 | 3 | 2 | 1 | 227.55 | 64.66 |
| [`ssh.metrics.sample`](File-src-ssh-metrics-ml-2110431289.md#function-function-ssh-metrics-sample-function-sample-meter-now-connected-src-ssh-metrics-ml-1633434803) | `src/ssh/metrics.ml:127` | 20 | 20 | 6 | 5 | 1 | 1391.88 | 48.8 |
| [`ssh.rsakey.fromComponents`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-fromcomponents-function-fromcomponents-n-e-d-p-q-qinv-dp-void-dq-void-src-ssh-rsakey-ml-1838372862) | `src/ssh/rsakey.ml:120` | 14 | 8 | 5 | 4 | 1 | 1041.22 | 53.2 |
| [`ssh.rsakey.fromDer`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-fromder-function-fromder-encoded-src-ssh-rsakey-ml-825705529) | `src/ssh/rsakey.ml:137` | 35 | 47 | 20 | 19 | 1 | 1992.28 | 40.53 |
| [`ssh.rsakey.publicBlob`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-publicblob-function-publicblob-key-src-ssh-rsakey-ml-344112264) | `src/ssh/rsakey.ml:187` | 4 | 3 | 3 | 2 | 1 | 272.63 | 69.41 |
| [`ssh.rsakey.publicParts`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-publicparts-function-publicparts-blob-src-ssh-rsakey-ml-491509086) | `src/ssh/rsakey.ml:194` | 14 | 19 | 9 | 8 | 1 | 782.32 | 53.53 |
| [`ssh.rsakey.selfTest`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-selftest-function-selftest-key-src-ssh-rsakey-ml-165913824) | `src/ssh/rsakey.ml:222` | 10 | 11 | 4 | 3 | 1 | 459.04 | 59.01 |
| [`ssh.rsakey.sign`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-sign-function-sign-key-digest-hashname-src-ssh-rsakey-ml-2128174757) | `src/ssh/rsakey.ml:213` | 5 | 4 | 2 | 1 | 1 | 340.06 | 66.76 |
| [`ssh.rsakey.toDer`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-toder-function-toder-key-src-ssh-rsakey-ml-335550536) | `src/ssh/rsakey.ml:175` | 8 | 6 | 2 | 1 | 1 | 610.5 | 60.53 |
| [`ssh.rsakey.wipe`](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-wipe-function-wipe-key-src-ssh-rsakey-ml-1432219640) | `src/ssh/rsakey.ml:235` | 12 | 19 | 10 | 9 | 1 | 826.61 | 54.69 |
| [`ssh.session.close`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-close-function-close-ch-src-ssh-session-ml-608176508) | `src/ssh/session.ml:480` | 7 | 6 | 3 | 2 | 1 | 274.02 | 64.09 |
| [`ssh.session.consume`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-consume-function-consume-ch-count-src-ssh-session-ml-513235303) | `src/ssh/session.ml:292` | 10 | 10 | 5 | 4 | 1 | 484.26 | 58.71 |
| [`ssh.session.open`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-open-function-open-t-src-ssh-session-ml-745445997) | `src/ssh/session.ml:133` | 48 | 52 | 22 | 41 | 3 | 3081.1 | 35.94 |
| [`ssh.session.pendingBytes`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-pendingbytes-function-pendingbytes-ch-src-ssh-session-ml-1649280324) | `src/ssh/session.ml:372` | 4 | 3 | 2 | 1 | 1 | 89.86 | 72.92 |
| [`ssh.session.read`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-read-function-read-ch-autocredit-true-observeprobe-false-src-ssh-session-ml-1137602921) | `src/ssh/session.ml:388` | 74 | 65 | 28 | 53 | 3 | 3650.87 | 30.51 |
| [`ssh.session.requestPty`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestpty-function-requestpty-ch-term-columns-rows-src-ssh-session-ml-604043432) | `src/ssh/session.ml:215` | 19 | 24 | 10 | 16 | 2 | 1294 | 48.97 |
| [`ssh.session.requestShell`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestshell-function-requestshell-ch-src-ssh-session-ml-1972401256) | `src/ssh/session.ml:237` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ssh.session.requestSubsystem`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestsubsystem-function-requestsubsystem-ch-name-src-ssh-session-ml-2142189167) | `src/ssh/session.ml:244` | 3 | 1 | 1 | 0 | 0 | 87.57 | 75.86 |
| [`ssh.session.resize`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-resize-function-resize-ch-columns-rows-src-ssh-session-ml-973984098) | `src/ssh/session.ml:307` | 5 | 3 | 1 | 0 | 0 | 394.84 | 66.44 |
| [`ssh.session.sendProbe`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-sendprobe-function-sendprobe-ch-src-ssh-session-ml-827563628) | `src/ssh/session.ml:379` | 3 | 1 | 1 | 0 | 0 | 157.17 | 74.08 |
| [`ssh.session.write`](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-write-function-write-ch-data-src-ssh-session-ml-1268362646) | `src/ssh/session.ml:355` | 13 | 16 | 7 | 6 | 1 | 646.29 | 55.08 |
| [`ssh.sftp._attributes`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-attributes-function-attributes-reader-src-ssh-sftp-ml-1030157004) | `src/ssh/sftp.ml:342` | 40 | 32 | 13 | 18 | 2 | 1375.96 | 41.33 |
| [`ssh.sftp._batch`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-batch-function-batch-client-kind-bodies-transfer-src-ssh-sftp-ml-1047910639) | `src/ssh/sftp.ml:268` | 11 | 9 | 4 | 3 | 1 | 393.46 | 58.58 |
| [`ssh.sftp._checkCancel`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-checkcancel-function-checkcancel-transfer-src-ssh-sftp-ml-382689708) | `src/ssh/sftp.ml:175` | 6 | 4 | 2 | 1 | 1 | 116 | 68.3 |
| [`ssh.sftp._checkedUpload`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-checkedupload-function-checkedupload-client-local-temporary-handle-transfer-original-permissions-src-ssh-sftp-ml-1554827286) | `src/ssh/sftp.ml:678` | 10 | 6 | 7 | 6 | 1 | 493.48 | 58.39 |
| [`ssh.sftp._closeHandle`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-closehandle-function-closehandle-client-handle-src-ssh-sftp-ml-1424893610) | `src/ssh/sftp.ml:336` | 3 | 1 | 1 | 0 | 0 | 112 | 75.11 |
| [`ssh.sftp._collect`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-collect-function-collect-client-first-count-src-ssh-sftp-ml-1006252911) | `src/ssh/sftp.ml:251` | 11 | 9 | 4 | 4 | 2 | 457.69 | 58.12 |
| [`ssh.sftp._downloadBytes`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-downloadbytes-function-downloadbytes-client-handle-local-transfer-total-src-ssh-sftp-ml-596195184) | `src/ssh/sftp.ml:510` | 41 | 40 | 15 | 39 | 5 | 2004.59 | 39.68 |
| [`ssh.sftp._downloadOpened`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-downloadopened-function-downloadopened-client-remote-temporary-transfer-total-permissions-src-ssh-sftp-ml-1637888002) | `src/ssh/sftp.ml:562` | 18 | 16 | 7 | 8 | 2 | 838.72 | 51.2 |
| [`ssh.sftp._error`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-error-function-error-message-src-ssh-sftp-ml-362049668) | `src/ssh/sftp.ml:135` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`ssh.sftp._handle`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-handle-function-handle-reply-operation-src-ssh-sftp-ml-1109459052) | `src/ssh/sftp.ml:326` | 6 | 6 | 5 | 4 | 1 | 388.42 | 64.22 |
| [`ssh.sftp._increment`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-increment-function-increment-transfer-count-total-src-ssh-sftp-ml-557480161) | `src/ssh/sftp.ml:165` | 7 | 4 | 1 | 0 | 0 | 143.06 | 66.34 |
| [`ssh.sftp._installDownload`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-installdownload-function-installdownload-transfer-temporary-local-replace-permissions-src-ssh-sftp-ml-1473001330) | `src/ssh/sftp.ml:608` | 5 | 3 | 1 | 0 | 0 | 136 | 69.68 |
| [`ssh.sftp._issue`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-issue-function-issue-client-kind-body-src-ssh-sftp-ml-6241678) | `src/ssh/sftp.ml:226` | 6 | 4 | 1 | 0 | 0 | 218.51 | 66.51 |
| [`ssh.sftp._name`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-name-function-name-reader-src-ssh-sftp-ml-1191169348) | `src/ssh/sftp.ml:385` | 6 | 4 | 1 | 0 | 0 | 169.92 | 67.27 |
| [`ssh.sftp._openFile`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-openfile-function-openfile-client-path-mode-permissions-384-src-ssh-sftp-ml-1826848026) | `src/ssh/sftp.ml:475` | 5 | 4 | 2 | 1 | 1 | 354.63 | 66.63 |
| [`ssh.sftp._packet`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-packet-function-packet-client-src-ssh-sftp-ml-627186) | `src/ssh/sftp.ml:208` | 5 | 4 | 3 | 2 | 1 | 237.74 | 67.71 |
| [`ssh.sftp._readBody`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readbody-function-readbody-handle-offset-count-src-ssh-sftp-ml-1651663391) | `src/ssh/sftp.ml:485` | 3 | 1 | 1 | 0 | 0 | 128 | 74.7 |
| [`ssh.sftp._readData`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readdata-function-readdata-reply-count-src-ssh-sftp-ml-1750665050) | `src/ssh/sftp.ml:492` | 11 | 11 | 7 | 7 | 2 | 526.15 | 57.29 |
| [`ssh.sftp._readDir`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readdir-function-readdir-client-handle-transfer-src-ssh-sftp-ml-1825357223) | `src/ssh/sftp.ml:434` | 22 | 22 | 11 | 19 | 3 | 1061.6 | 48.05 |
| [`ssh.sftp._readExact`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readexact-function-readexact-client-size-src-ssh-sftp-ml-665404527) | `src/ssh/sftp.ml:185` | 20 | 19 | 6 | 11 | 3 | 766.13 | 50.62 |
| [`ssh.sftp._rename`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-rename-function-rename-client-temporary-remote-original-transfer-src-ssh-sftp-ml-670520351) | `src/ssh/sftp.ml:656` | 13 | 9 | 6 | 6 | 2 | 658.98 | 55.16 |
| [`ssh.sftp._request`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-request-function-request-client-kind-body-src-ssh-sftp-ml-1630159238) | `src/ssh/sftp.ml:237` | 7 | 6 | 2 | 1 | 1 | 273.99 | 64.23 |
| [`ssh.sftp._requireOk`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-requireok-function-requireok-reply-operation-src-ssh-sftp-ml-467826738) | `src/ssh/sftp.ml:317` | 5 | 4 | 2 | 1 | 1 | 153.73 | 69.17 |
| [`ssh.sftp._send`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-send-function-send-client-payload-src-ssh-sftp-ml-455779938) | `src/ssh/sftp.ml:217` | 4 | 2 | 1 | 0 | 0 | 154.29 | 71.41 |
| [`ssh.sftp._status`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-status-function-status-reply-src-ssh-sftp-ml-2092730483) | `src/ssh/sftp.ml:309` | 4 | 3 | 2 | 1 | 1 | 144.43 | 71.48 |
| [`ssh.sftp._uploadBytes`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-uploadbytes-function-uploadbytes-client-local-handle-transfer-src-ssh-sftp-ml-1252081172) | `src/ssh/sftp.ml:624` | 25 | 21 | 6 | 9 | 3 | 1033.71 | 47.59 |
| [`ssh.sftp._uploadOpened`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-uploadopened-function-uploadopened-client-local-temporary-remote-original-transfer-src-ssh-sftp-ml-1911247898) | `src/ssh/sftp.ml:696` | 15 | 15 | 7 | 7 | 2 | 911.39 | 52.68 |
| [`ssh.sftp.cancel`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-cancel-function-cancel-transfer-src-ssh-sftp-ml-1718401556) | `src/ssh/sftp.ml:146` | 6 | 3 | 1 | 0 | 0 | 83.76 | 69.43 |
| [`ssh.sftp.childPath`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-childpath-function-childpath-directory-name-src-ssh-sftp-ml-474168879) | `src/ssh/sftp.ml:407` | 8 | 8 | 8 | 8 | 2 | 402.37 | 60.99 |
| [`ssh.sftp.close`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-close-function-close-client-src-ssh-sftp-ml-1728441820) | `src/ssh/sftp.ml:300` | 6 | 5 | 2 | 1 | 1 | 229.06 | 66.23 |
| [`ssh.sftp.download`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-download-function-download-client-remote-local-replace-transfer-src-ssh-sftp-ml-748286792) | `src/ssh/sftp.ml:587` | 11 | 11 | 5 | 4 | 1 | 728.06 | 56.57 |
| [`ssh.sftp.list`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-list-function-list-client-directory-transfer-src-ssh-sftp-ml-843012406) | `src/ssh/sftp.ml:461` | 8 | 8 | 3 | 2 | 1 | 393.5 | 61.73 |
| [`ssh.sftp.newTransfer`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-newtransfer-function-newtransfer-src-ssh-sftp-ml-1839012527) | `src/ssh/sftp.ml:140` | 3 | 1 | 1 | 0 | 0 | 89.86 | 75.78 |
| [`ssh.sftp.open`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-open-function-open-t-src-ssh-sftp-ml-1065972701) | `src/ssh/sftp.ml:282` | 15 | 14 | 6 | 6 | 2 | 819.09 | 53.14 |
| [`ssh.sftp.prepareUpload`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-prepareupload-function-prepareupload-client-remote-transfer-src-ssh-sftp-ml-60111307) | `src/ssh/sftp.ml:716` | 6 | 4 | 1 | 0 | 0 | 110.41 | 68.59 |
| [`ssh.sftp.progress`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-progress-function-progress-transfer-src-ssh-sftp-ml-297930492) | `src/ssh/sftp.ml:155` | 5 | 2 | 1 | 0 | 0 | 97.67 | 70.69 |
| [`ssh.sftp.realPath`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-realpath-function-realpath-client-path-src-ssh-sftp-ml-1423950657) | `src/ssh/sftp.ml:395` | 8 | 9 | 5 | 4 | 1 | 573.26 | 60.31 |
| [`ssh.sftp.stat`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-stat-function-stat-client-path-src-ssh-sftp-ml-1113775801) | `src/ssh/sftp.ml:419` | 10 | 9 | 4 | 4 | 2 | 396.82 | 59.45 |
| [`ssh.sftp.upload`](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-upload-function-upload-client-local-remote-replace-transfer-src-ssh-sftp-ml-228014768) | `src/ssh/sftp.ml:729` | 16 | 17 | 7 | 8 | 2 | 985.76 | 51.83 |
| [`ssh.transport._dialHandshake`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-dialhandshake-function-dialhandshake-t-address-src-ssh-transport-ml-1198846741) | `src/ssh/transport.ml:551` | 4 | 2 | 1 | 0 | 0 | 98.99 | 72.76 |
| [`ssh.transport._exchange`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396) | `src/ssh/transport.ml:624` | 50 | 50 | 14 | 14 | 2 | 2824.7 | 36.89 |
| [`ssh.transport._exchangeKeys`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchangekeys-function-exchangekeys-t-privatekey-initial-selectedhost-src-ssh-transport-ml-669800012) | `src/ssh/transport.ml:684` | 23 | 19 | 8 | 7 | 1 | 1346.28 | 47.31 |
| [`ssh.transport._finishConnect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-finishconnect-function-finishconnect-sock-address-deadline-src-ssh-transport-ml-1757021957) | `src/ssh/transport.ml:464` | 25 | 26 | 10 | 15 | 2 | 1470.82 | 45.98 |
| [`ssh.transport._handshake`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517) | `src/ssh/transport.ml:587` | 19 | 19 | 7 | 8 | 2 | 738.76 | 51.08 |
| [`ssh.transport._kexRead`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073) | `src/ssh/transport.ml:612` | 8 | 7 | 5 | 6 | 2 | 262.33 | 62.69 |
| [`ssh.transport._readConnectOption`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-readconnectoption-function-readconnectoption-sock-data-size-src-ssh-transport-ml-389382752) | `src/ssh/transport.ml:455` | 3 | 1 | 1 | 0 | 0 | 109.39 | 75.18 |
| [`ssh.transport._receiveTimeout`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receivetimeout-function-receivetimeout-sock-milliseconds-src-ssh-transport-ml-166478965) | `src/ssh/transport.ml:440` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`ssh.transport._releaseDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-releasedial-function-releasedial-dial-src-ssh-transport-ml-2056686527) | `src/ssh/transport.ml:540` | 7 | 5 | 2 | 1 | 1 | 144.43 | 66.17 |
| [`ssh.transport._sendTimeout`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-sendtimeout-function-sendtimeout-sock-milliseconds-src-ssh-transport-ml-2048542027) | `src/ssh/transport.ml:447` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`ssh.transport._trackDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-trackdial-function-trackdial-dial-sock-src-ssh-transport-ml-1098884363) | `src/ssh/transport.ml:529` | 8 | 7 | 3 | 2 | 1 | 184.48 | 64.03 |
| [`ssh.transport._verifiedKeys`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-verifiedkeys-function-verifiedkeys-t-hostkeyblob-signature-clientpublic-serverpublic-shared-initial-src-ssh-transport-ml-1563340732) | `src/ssh/transport.ml:717` | 13 | 9 | 2 | 1 | 1 | 703.22 | 55.5 |
| [`ssh.transport.cancelDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-canceldial-function-canceldial-dial-src-ssh-transport-ml-868933471) | `src/ssh/transport.ml:518` | 7 | 5 | 2 | 1 | 1 | 201.74 | 65.16 |
| [`ssh.transport.close`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177) | `src/ssh/transport.ml:752` | 10 | 13 | 7 | 6 | 1 | 546.81 | 58.07 |
| [`ssh.transport.connect`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-dial-void-src-ssh-transport-ml-945367679) | `src/ssh/transport.ml:561` | 23 | 24 | 11 | 11 | 2 | 1808.03 | 46.01 |
| [`ssh.transport.interrupt`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375) | `src/ssh/transport.ml:745` | 4 | 3 | 3 | 2 | 1 | 149.34 | 71.24 |
| [`ssh.transport.newDial`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-newdial-function-newdial-src-ssh-transport-ml-785602205) | `src/ssh/transport.ml:511` | 3 | 1 | 1 | 0 | 0 | 58.81 | 77.07 |
| [`ssh.transport.receive`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971) | `src/ssh/transport.ml:766` | 14 | 14 | 7 | 10 | 2 | 540.54 | 54.92 |
| [`ssh.transport.send`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775) | `src/ssh/transport.ml:784` | 7 | 4 | 1 | 0 | 0 | 134.89 | 66.52 |
| [`ssh.transport.setDeadline`](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-setdeadline-function-setdeadline-t-timeoutms-src-ssh-transport-ml-2114682654) | `src/ssh/transport.ml:734` | 8 | 8 | 3 | 2 | 1 | 278.63 | 62.78 |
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
| [`storage.profiles._store`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-store-function-store-v-id-name-host-port-user-method-keyid-fingerprint-mode-allowlist-seconds-password-src-storage-profiles-ml-1207253550) | `src/storage/profiles.ml:117` | 23 | 22 | 5 | 6 | 2 | 1122.2 | 48.27 |
| [`storage.profiles.create`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-create-function-create-v-name-host-port-username-authmethod-keyid-void-agentfingerprint-src-storage-profiles-ml-2058147839) | `src/storage/profiles.ml:87` | 7 | 5 | 2 | 1 | 1 | 441.12 | 62.78 |
| [`storage.profiles.get`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-get-function-get-v-id-src-storage-profiles-ml-23159896) | `src/storage/profiles.ml:165` | 6 | 6 | 3 | 2 | 1 | 302.21 | 65.25 |
| [`storage.profiles.list`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-list-function-list-v-src-storage-profiles-ml-1383120415) | `src/storage/profiles.ml:182` | 27 | 21 | 8 | 14 | 3 | 1077.76 | 46.47 |
| [`storage.profiles.remove`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-remove-function-remove-v-id-src-storage-profiles-ml-874326332) | `src/storage/profiles.ml:265` | 5 | 4 | 2 | 1 | 1 | 242.5 | 67.79 |
| [`storage.profiles.sameTarget`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-sametarget-function-sametarget-a-other-src-storage-profiles-ml-1956423776) | `src/storage/profiles.ml:98` | 4 | 3 | 3 | 2 | 1 | 240.81 | 69.79 |
| [`storage.profiles.save`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-save-function-save-v-id-name-host-port-user-method-keyid-fingerprint-mode-allowlist-seconds-password-src-storage-profiles-ml-1726368546) | `src/storage/profiles.ml:155` | 6 | 5 | 2 | 1 | 1 | 507.8 | 63.81 |
| [`storage.profiles.setAuth`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setauth-function-setauth-v-id-authmethod-keyid-agentfingerprint-src-storage-profiles-ml-25234283) | `src/storage/profiles.ml:240` | 6 | 4 | 2 | 1 | 1 | 345 | 64.99 |
| [`storage.profiles.setConnectionInfo`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setconnectioninfo-function-setconnectioninfo-v-id-connectedat-osid-osname-fingerprint-src-storage-profiles-ml-2028476372) | `src/storage/profiles.ml:255` | 6 | 4 | 2 | 1 | 1 | 331.93 | 65.1 |
| [`storage.profiles.setSudoPolicy`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setsudopolicy-function-setsudopolicy-v-id-mode-allowlist-windowseconds-src-storage-profiles-ml-1895504837) | `src/storage/profiles.ml:226` | 6 | 4 | 2 | 1 | 1 | 331.93 | 65.1 |
| [`storage.profiles.update`](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-update-function-update-v-profile-src-storage-profiles-ml-1266600832) | `src/storage/profiles.ml:213` | 6 | 4 | 2 | 1 | 1 | 537.51 | 63.64 |
| [`storage.publishfile._write`](File-src-storage-publishfile-ml-982633008.md#function-function-storage-publishfile-write-function-write-handle-contents-src-storage-publishfile-ml-1660076659) | `src/storage/publishfile.ml:192` | 4 | 2 | 1 | 0 | 0 | 128.93 | 71.96 |
| [`storage.publishfile.createPrivate`](File-src-storage-publishfile-ml-982633008.md#function-function-storage-publishfile-createprivate-function-createprivate-path-permissions-384-src-storage-publishfile-ml-1630418512) | `src/storage/publishfile.ml:167` | 12 | 12 | 3 | 2 | 1 | 794.31 | 55.75 |
| [`storage.publishfile.install`](File-src-storage-publishfile-ml-982633008.md#function-function-storage-publishfile-install-function-install-staged-destination-replace-src-storage-publishfile-ml-2118446211) | `src/storage/publishfile.ml:131` | 7 | 5 | 4 | 4 | 2 | 287.92 | 63.81 |
| [`storage.publishfile.savePrivate`](File-src-storage-publishfile-ml-982633008.md#function-function-storage-publishfile-saveprivate-function-saveprivate-destination-contents-replace-src-storage-publishfile-ml-513639105) | `src/storage/publishfile.ml:201` | 16 | 16 | 6 | 5 | 1 | 891.73 | 52.27 |
| [`storage.sqlite.changes`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-changes-function-changes-db-src-storage-sqlite-ml-469459769) | `src/storage/sqlite.ml:381` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`storage.sqlite.close`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-close-function-close-db-src-storage-sqlite-ml-781388867) | `src/storage/sqlite.ml:262` | 7 | 7 | 3 | 2 | 1 | 168 | 65.58 |
| [`storage.sqlite.columnBlob`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnblob-function-columnblob-stmt-index-src-storage-sqlite-ml-182201915) | `src/storage/sqlite.ml:367` | 11 | 12 | 4 | 3 | 1 | 432.66 | 58.29 |
| [`storage.sqlite.columnInt`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnint-function-columnint-stmt-index-src-storage-sqlite-ml-1907800401) | `src/storage/sqlite.ml:346` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`storage.sqlite.columnText`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntext-function-columntext-stmt-index-src-storage-sqlite-ml-1806795015) | `src/storage/sqlite.ml:353` | 10 | 10 | 3 | 2 | 1 | 407.27 | 59.51 |
| [`storage.sqlite.columnType`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntype-function-columntype-stmt-index-src-storage-sqlite-ml-2053533667) | `src/storage/sqlite.ml:334` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`storage.sqlite.exec`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-exec-function-exec-db-sql-src-storage-sqlite-ml-663612415) | `src/storage/sqlite.ml:273` | 4 | 2 | 1 | 0 | 0 | 161.42 | 71.27 |
| [`storage.sqlite.finalize`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-finalize-function-finalize-stmt-src-storage-sqlite-ml-588523931) | `src/storage/sqlite.ml:324` | 6 | 5 | 2 | 1 | 1 | 124 | 68.1 |
| [`storage.sqlite.lastInsertId`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-lastinsertid-function-lastinsertid-db-src-storage-sqlite-ml-305198923) | `src/storage/sqlite.ml:387` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`storage.sqlite.open`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-open-function-open-path-src-storage-sqlite-ml-840512800) | `src/storage/sqlite.ml:246` | 13 | 11 | 3 | 3 | 2 | 612.02 | 55.78 |
| [`storage.sqlite.prepare`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-prepare-function-prepare-db-sql-src-storage-sqlite-ml-1749141417) | `src/storage/sqlite.ml:281` | 8 | 8 | 3 | 2 | 1 | 512.68 | 60.92 |
| [`storage.sqlite.queryRow`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-queryrow-function-queryrow-db-sql-parameters-src-storage-sqlite-ml-633997743) | `src/storage/sqlite.ml:396` | 25 | 17 | 6 | 8 | 2 | 856.15 | 48.16 |
| [`storage.sqlite.run`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-run-function-run-db-sql-parameters-src-storage-sqlite-ml-1793898965) | `src/storage/sqlite.ml:426` | 11 | 8 | 2 | 1 | 1 | 279.68 | 59.88 |
| [`storage.sqlite.step`](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-step-function-step-stmt-src-storage-sqlite-ml-1015103371) | `src/storage/sqlite.ml:316` | 5 | 4 | 3 | 2 | 1 | 195.04 | 68.31 |
| [`terminal.vt._clearGlyph`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-clearglyph-function-clearglyph-s-row-col-src-terminal-vt-ml-35076256) | `src/terminal/vt.ml:358` | 8 | 4 | 4 | 3 | 1 | 371.38 | 61.77 |
| [`terminal.vt._putChar`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-putchar-function-putchar-s-cp-src-terminal-vt-ml-1330200597) | `src/terminal/vt.ml:370` | 26 | 22 | 11 | 10 | 1 | 1247.35 | 45.98 |
| [`terminal.vt._resizeCells`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resizecells-function-resizecells-cells-oldcols-oldrows-cols-rows-src-terminal-vt-ml-385545886) | `src/terminal/vt.ml:922` | 15 | 14 | 7 | 9 | 3 | 608.76 | 53.91 |
| [`terminal.vt.blankCell`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-blankcell-function-blankcell-src-terminal-vt-ml-168442705) | `src/terminal/vt.ml:994` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`terminal.vt.feed`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-feed-function-feed-s-data-src-terminal-vt-ml-1184844878) | `src/terminal/vt.ml:844` | 69 | 50 | 36 | 93 | 5 | 3057.33 | 30.64 |
| [`terminal.vt.glyphText`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-glyphtext-function-glyphtext-cp-src-terminal-vt-ml-1627126980) | `src/terminal/vt.ml:1000` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`terminal.vt.historyCell`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-historycell-function-historycell-s-index-col-src-terminal-vt-ml-1711641928) | `src/terminal/vt.ml:986` | 6 | 6 | 5 | 4 | 1 | 330.34 | 64.72 |
| [`terminal.vt.inputBytes`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-inputbytes-function-inputbytes-code-src-terminal-vt-ml-1717691800) | `src/terminal/vt.ml:1006` | 18 | 16 | 8 | 7 | 1 | 504.02 | 52.62 |
| [`terminal.vt.line`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-line-function-line-s-row-src-terminal-vt-ml-647164602) | `src/terminal/vt.ml:312` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`terminal.vt.new`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-new-function-new-cols-80-rows-24-src-terminal-vt-ml-936376469) | `src/terminal/vt.ml:146` | 6 | 3 | 1 | 0 | 0 | 529.52 | 63.82 |
| [`terminal.vt.resize`](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resize-function-resize-s-cols-rows-src-terminal-vt-ml-295950320) | `src/terminal/vt.ml:942` | 20 | 23 | 10 | 11 | 2 | 1023.35 | 49.2 |
| [`ui.app._agentKeysWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-agentkeysworker-function-agentkeysworker-ignored-src-ui-app-ml-2141995896) | `src/ui/app.ml:915` | 3 | 1 | 1 | 0 | 0 | 43.19 | 78.01 |
| [`ui.app._aiChoice`](File-src-ui-app-ml-813605403.md#function-function-ui-app-aichoice-function-aichoice-state-id-key-x-width-y-114-src-ui-app-ml-1095323338) | `src/ui/app.ml:3136` | 5 | 3 | 1 | 0 | 0 | 282.03 | 67.46 |
| [`ui.app._aiForm`](File-src-ui-app-ml-813605403.md#function-function-ui-app-aiform-function-aiform-tab-title-height-src-ui-app-ml-1929928377) | `src/ui/app.ml:3121` | 7 | 5 | 1 | 0 | 0 | 418.76 | 63.07 |
| [`ui.app._aiModeText`](File-src-ui-app-ml-813605403.md#function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149) | `src/ui/app.ml:3626` | 7 | 8 | 4 | 3 | 1 | 250.36 | 64.23 |
| [`ui.app._aiSessionOpen`](File-src-ui-app-ml-813605403.md#function-function-ui-app-aisessionopen-function-aisessionopen-call-deadline-src-ui-app-ml-858755127) | `src/ui/app.ml:3846` | 22 | 21 | 5 | 4 | 1 | 1408.29 | 48 |
| [`ui.app._authenticate`](File-src-ui-app-ml-813605403.md#function-function-ui-app-authenticate-function-authenticate-t-profile-remember-browser-deadline-src-ui-app-ml-1530393225) | `src/ui/app.ml:2497` | 60 | 57 | 24 | 33 | 3 | 4072.68 | 32.71 |
| [`ui.app._canGrantClient`](File-src-ui-app-ml-813605403.md#function-function-ui-app-cangrantclient-function-cangrantclient-tab-src-ui-app-ml-902884642) | `src/ui/app.ml:3144` | 5 | 3 | 1 | 0 | 0 | 166.91 | 69.06 |
| [`ui.app._changeMasterPassword`](File-src-ui-app-ml-813605403.md#function-function-ui-app-changemasterpassword-function-changemasterpassword-form-src-ui-app-ml-544041245) | `src/ui/app.ml:1764` | 48 | 37 | 10 | 10 | 2 | 1795.56 | 39.19 |
| [`ui.app._changePasswordWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-changepasswordworker-function-changepasswordworker-request-src-ui-app-ml-893975544) | `src/ui/app.ml:1731` | 3 | 1 | 1 | 0 | 0 | 130.8 | 74.64 |
| [`ui.app._clientWidth`](File-src-ui-app-ml-813605403.md#function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211) | `src/ui/app.ml:629` | 4 | 2 | 1 | 0 | 0 | 41.51 | 75.4 |
| [`ui.app._closeLog`](File-src-ui-app-ml-813605403.md#function-function-ui-app-closelog-function-closelog-tab-src-ui-app-ml-50728152) | `src/ui/app.ml:2333` | 9 | 9 | 3 | 2 | 1 | 264.7 | 61.82 |
| [`ui.app._confirmConnection`](File-src-ui-app-ml-813605403.md#function-function-ui-app-confirmconnection-function-confirmconnection-scope-src-ui-app-ml-1527437511) | `src/ui/app.ml:4075` | 7 | 6 | 2 | 1 | 1 | 277.43 | 64.19 |
| [`ui.app._confirmConnectionScope`](File-src-ui-app-ml-813605403.md#function-function-ui-app-confirmconnectionscope-function-confirmconnectionscope-call-deadline-src-ui-app-ml-2134253309) | `src/ui/app.ml:4088` | 31 | 39 | 24 | 29 | 2 | 1668.2 | 41.68 |
| [`ui.app._confirmHostKey`](File-src-ui-app-ml-813605403.md#function-function-ui-app-confirmhostkey-function-confirmhostkey-app-transporthandle-host-port-deadline-src-ui-app-ml-71657810) | `src/ui/app.ml:2367` | 19 | 17 | 6 | 7 | 2 | 1042.48 | 50.17 |
| [`ui.app._connectionChoices`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionchoices-function-connectionchoices-state-tab-top-src-ui-app-ml-483246490) | `src/ui/app.ml:3215` | 19 | 14 | 3 | 2 | 1 | 1005.96 | 50.68 |
| [`ui.app._connectionHost`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionhost-function-connectionhost-t-profile-expected-deadline-src-ui-app-ml-286819846) | `src/ui/app.ml:2563` | 11 | 10 | 6 | 5 | 1 | 528.54 | 57.41 |
| [`ui.app._connectionPhase`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionphase-function-connectionphase-request-browser-void-deadline-0-src-ui-app-ml-403265720) | `src/ui/app.ml:2472` | 10 | 9 | 4 | 3 | 1 | 456.51 | 59.03 |
| [`ui.app._connectionWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionworker-function-connectionworker-request-src-ui-app-ml-1174978710) | `src/ui/app.ml:2452` | 15 | 21 | 9 | 8 | 1 | 1471.97 | 50.95 |
| [`ui.app._connectProfile`](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectprofile-function-connectprofile-profile-deadline-0-src-ui-app-ml-68640865) | `src/ui/app.ml:2602` | 99 | 85 | 21 | 24 | 3 | 5431.75 | 27.49 |
| [`ui.app._contentRect`](File-src-ui-app-ml-813605403.md#function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091) | `src/ui/app.ml:641` | 10 | 10 | 3 | 2 | 1 | 383.37 | 59.69 |
| [`ui.app._databasePath`](File-src-ui-app-ml-813605403.md#function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185) | `src/ui/app.ml:4317` | 6 | 5 | 2 | 1 | 1 | 244.42 | 66.03 |
| [`ui.app._ensureAiServer`](File-src-ui-app-ml-813605403.md#function-function-ui-app-ensureaiserver-function-ensureaiserver-src-ui-app-ml-1169655555) | `src/ui/app.ml:3062` | 11 | 9 | 3 | 2 | 1 | 294.41 | 59.59 |
| [`ui.app._loadSettings`](File-src-ui-app-ml-813605403.md#function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355) | `src/ui/app.ml:457` | 13 | 12 | 3 | 2 | 1 | 387.74 | 57.17 |
| [`ui.app._logEntry`](File-src-ui-app-ml-813605403.md#function-function-ui-app-logentry-function-logentry-tab-kind-text-src-ui-app-ml-413072083) | `src/ui/app.ml:2301` | 12 | 11 | 5 | 4 | 1 | 437.52 | 57.29 |
| [`ui.app._logEvent`](File-src-ui-app-ml-813605403.md#function-function-ui-app-logevent-function-logevent-tab-text-src-ui-app-ml-581167897) | `src/ui/app.ml:2317` | 3 | 1 | 1 | 0 | 0 | 62.27 | 76.89 |
| [`ui.app._logInterruptedTyping`](File-src-ui-app-ml-813605403.md#function-function-ui-app-loginterruptedtyping-function-loginterruptedtyping-tab-src-ui-app-ml-1623028458) | `src/ui/app.ml:2323` | 7 | 4 | 2 | 1 | 1 | 148.68 | 66.09 |
| [`ui.app._logsDirectory`](File-src-ui-app-ml-813605403.md#function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927) | `src/ui/app.ml:2256` | 5 | 4 | 2 | 1 | 1 | 213.62 | 68.17 |
| [`ui.app._mcpPoll`](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171) | `src/ui/app.ml:4170` | 44 | 39 | 17 | 27 | 5 | 2136.79 | 38.55 |
| [`ui.app._mcpTabAccess`](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcptabaccess-function-mcptabaccess-tab-writing-src-ui-app-ml-706456412) | `src/ui/app.ml:3034` | 7 | 7 | 4 | 3 | 1 | 280.54 | 63.89 |
| [`ui.app._openAuthenticated`](File-src-ui-app-ml-813605403.md#function-function-ui-app-openauthenticated-function-openauthenticated-profile-expected-browser-void-deadline-0-src-ui-app-ml-514189725) | `src/ui/app.ml:2580` | 18 | 21 | 9 | 9 | 2 | 1190.51 | 49.87 |
| [`ui.app._openLogs`](File-src-ui-app-ml-813605403.md#function-function-ui-app-openlogs-function-openlogs-src-ui-app-ml-1398659091) | `src/ui/app.ml:2263` | 19 | 18 | 4 | 3 | 1 | 567.9 | 52.28 |
| [`ui.app._openSftpForBrowser`](File-src-ui-app-ml-813605403.md#function-function-ui-app-opensftpforbrowser-function-opensftpforbrowser-browser-tab-src-ui-app-ml-295063116) | `src/ui/app.ml:2982` | 28 | 25 | 15 | 14 | 1 | 1411.75 | 44.36 |
| [`ui.app._pickAiAction`](File-src-ui-app-ml-813605403.md#function-function-ui-app-pickaiaction-function-pickaiaction-state-id-src-ui-app-ml-1358726895) | `src/ui/app.ml:3188` | 22 | 15 | 12 | 13 | 2 | 730.42 | 49.05 |
| [`ui.app._pollUpdate`](File-src-ui-app-ml-813605403.md#function-function-ui-app-pollupdate-function-pollupdate-src-ui-app-ml-2024407417) | `src/ui/app.ml:4216` | 14 | 14 | 5 | 5 | 2 | 659.02 | 54.59 |
| [`ui.app._profileAgentKeys`](File-src-ui-app-ml-813605403.md#function-function-ui-app-profileagentkeys-function-profileagentkeys-src-ui-app-ml-582809821) | `src/ui/app.ml:920` | 10 | 8 | 3 | 2 | 1 | 283.63 | 60.61 |
| [`ui.app._pumpDesktop`](File-src-ui-app-ml-813605403.md#function-function-ui-app-pumpdesktop-function-pumpdesktop-src-ui-app-ml-949482675) | `src/ui/app.ml:4238` | 49 | 46 | 32 | 52 | 5 | 2113.74 | 35.54 |
| [`ui.app._reapSftpDial`](File-src-ui-app-ml-813605403.md#function-function-ui-app-reapsftpdial-function-reapsftpdial-src-ui-app-ml-627764035) | `src/ui/app.ml:1717` | 11 | 12 | 4 | 3 | 1 | 335.2 | 59.06 |
| [`ui.app._recoverLogs`](File-src-ui-app-ml-813605403.md#function-function-ui-app-recoverlogs-function-recoverlogs-directory-days-0-src-ui-app-ml-2071857018) | `src/ui/app.ml:1750` | 11 | 8 | 2 | 1 | 1 | 449.26 | 58.44 |
| [`ui.app._recoverLogWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-recoverlogworker-function-recoverlogworker-request-src-ui-app-ml-2012788286) | `src/ui/app.ml:1737` | 9 | 7 | 3 | 3 | 2 | 466.76 | 60.09 |
| [`ui.app._refreshAiForm`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshaiform-function-refreshaiform-state-src-ui-app-ml-2113328660) | `src/ui/app.ml:3152` | 31 | 29 | 7 | 11 | 3 | 1521.02 | 44.24 |
| [`ui.app._refreshConnectedClock`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799) | `src/ui/app.ml:2238` | 13 | 15 | 6 | 5 | 1 | 432.43 | 56.44 |
| [`ui.app._refreshTabAiCaption`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshtabaicaption-function-refreshtabaicaption-src-ui-app-ml-1853146711) | `src/ui/app.ml:3057` | 3 | 1 | 1 | 0 | 0 | 74.01 | 76.37 |
| [`ui.app._revokeSudo`](File-src-ui-app-ml-813605403.md#function-function-ui-app-revokesudo-function-revokesudo-profileid-src-ui-app-ml-1471384931) | `src/ui/app.ml:3366` | 12 | 8 | 3 | 3 | 2 | 232.19 | 59.49 |
| [`ui.app._run`](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-path-src-ui-app-ml-2024260914) | `src/ui/app.ml:4399` | 97 | 105 | 30 | 47 | 3 | 7116.63 | 25.65 |
| [`ui.app._setAiMode`](File-src-ui-app-ml-813605403.md#function-function-ui-app-setaimode-function-setaimode-choice-src-ui-app-ml-49508970) | `src/ui/app.ml:3666` | 30 | 24 | 13 | 17 | 3 | 873.55 | 45.43 |
| [`ui.app._setConnectionPrompt`](File-src-ui-app-ml-813605403.md#function-function-ui-app-setconnectionprompt-function-setconnectionprompt-tab-choice-src-ui-app-ml-1518322115) | `src/ui/app.ml:3239` | 27 | 26 | 10 | 18 | 4 | 1021.54 | 46.36 |
| [`ui.app._setTabMcp`](File-src-ui-app-ml-813605403.md#function-function-ui-app-settabmcp-function-settabmcp-tab-choice-src-ui-app-ml-1913324087) | `src/ui/app.ml:3103` | 13 | 13 | 5 | 4 | 1 | 501.49 | 56.12 |
| [`ui.app._showSftpForTab`](File-src-ui-app-ml-813605403.md#function-function-ui-app-showsftpfortab-function-showsftpfortab-tab-src-ui-app-ml-1030739776) | `src/ui/app.ml:3013` | 9 | 10 | 5 | 4 | 1 | 463.64 | 59.84 |
| [`ui.app._showStatistics`](File-src-ui-app-ml-813605403.md#function-function-ui-app-showstatistics-function-showstatistics-tab-src-ui-app-ml-1342251660) | `src/ui/app.ml:3025` | 5 | 4 | 2 | 1 | 1 | 176.42 | 68.75 |
| [`ui.app._showTabMcp`](File-src-ui-app-ml-813605403.md#function-function-ui-app-showtabmcp-function-showtabmcp-tab-src-ui-app-ml-1313191144) | `src/ui/app.ml:3269` | 18 | 17 | 3 | 2 | 1 | 1343.3 | 50.31 |
| [`ui.app._showTabMenu`](File-src-ui-app-ml-813605403.md#function-function-ui-app-showtabmenu-function-showtabmenu-tabindex-accessonly-false-src-ui-app-ml-310561260) | `src/ui/app.ml:3291` | 35 | 39 | 19 | 21 | 2 | 2474.18 | 40 |
| [`ui.app._stopUnusedAiServer`](File-src-ui-app-ml-813605403.md#function-function-ui-app-stopunusedaiserver-function-stopunusedaiserver-src-ui-app-ml-1898674467) | `src/ui/app.ml:3076` | 23 | 21 | 7 | 7 | 2 | 526.87 | 50.3 |
| [`ui.app._sudoProfile`](File-src-ui-app-ml-813605403.md#function-function-ui-app-sudoprofile-function-sudoprofile-tab-src-ui-app-ml-2084898470) | `src/ui/app.ml:3381` | 11 | 13 | 12 | 11 | 1 | 766.13 | 55.47 |
| [`ui.app._tabAiCaption`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabaicaption-function-tabaicaption-tab-src-ui-app-ml-1772728710) | `src/ui/app.ml:3052` | 3 | 1 | 1 | 0 | 0 | 104 | 75.33 |
| [`ui.app._tabMode`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabmode-function-tabmode-tab-src-ui-app-ml-1332345842) | `src/ui/app.ml:3044` | 5 | 4 | 2 | 1 | 1 | 123.19 | 69.85 |
| [`ui.app._tabStates`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851) | `src/ui/app.ml:2025` | 12 | 7 | 3 | 3 | 2 | 204.33 | 59.88 |
| [`ui.app._tabTitles`](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499) | `src/ui/app.ml:2014` | 8 | 5 | 2 | 1 | 1 | 160.54 | 64.59 |
| [`ui.app._waitWorker`](File-src-ui-app-ml-813605403.md#function-function-ui-app-waitworker-function-waitworker-worker-pumpterminals-browser-void-request-void-progress-void-src-ui-app-ml-950315123) | `src/ui/app.ml:1678` | 33 | 27 | 10 | 17 | 3 | 1080.96 | 44.29 |
| [`ui.app.refreshKeys`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537) | `src/ui/app.ml:1082` | 15 | 14 | 4 | 3 | 1 | 566.19 | 54.53 |
| [`ui.app.refreshProfiles`](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205) | `src/ui/app.ml:810` | 14 | 13 | 4 | 3 | 1 | 408.6 | 56.18 |
| [`ui.app.run`](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670) | `src/ui/app.ml:4376` | 17 | 14 | 2 | 1 | 1 | 715.19 | 52.9 |
| [`ui.app.syncClientSize`](File-src-ui-app-ml-813605403.md#function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931) | `src/ui/app.ml:733` | 11 | 10 | 3 | 2 | 1 | 190.16 | 60.92 |
| [`ui.button._onClick`](File-src-ui-button-ml-376236744.md#function-function-ui-button-onclick-function-onclick-state-event-src-ui-button-ml-294001862) | `src/ui/button.ml:26` | 4 | 2 | 1 | 0 | 0 | 60.92 | 74.24 |
| [`ui.button.applyPalette`](File-src-ui-button-ml-376236744.md#function-function-ui-button-applypalette-function-applypalette-control-kind-src-ui-button-ml-506746928) | `src/ui/button.ml:34` | 10 | 6 | 3 | 2 | 1 | 515.5 | 58.79 |
| [`ui.button.create`](File-src-ui-button-ml-376236744.md#function-function-ui-button-create-function-create-app-parent-id-x-y-width-height-text-kind-src-ui-button-ml-1594735032) | `src/ui/button.ml:55` | 8 | 6 | 1 | 0 | 0 | 513.83 | 61.18 |
| [`ui.button.move`](File-src-ui-button-ml-376236744.md#function-function-ui-button-move-function-move-state-x-y-width-height-src-ui-button-ml-310145504) | `src/ui/button.ml:86` | 3 | 1 | 1 | 0 | 0 | 138.97 | 74.45 |
| [`ui.button.setText`](File-src-ui-button-ml-376236744.md#function-function-ui-button-settext-function-settext-state-text-src-ui-button-ml-2038455907) | `src/ui/button.ml:68` | 3 | 1 | 1 | 0 | 0 | 81.41 | 76.08 |
| [`ui.button.show`](File-src-ui-button-ml-376236744.md#function-function-ui-button-show-function-show-state-visible-src-ui-button-ml-20342220) | `src/ui/button.ml:93` | 3 | 1 | 1 | 0 | 0 | 83.76 | 75.99 |
| [`ui.button.takeClick`](File-src-ui-button-ml-376236744.md#function-function-ui-button-takeclick-function-takeclick-state-src-ui-button-ml-1110834908) | `src/ui/button.ml:74` | 5 | 3 | 1 | 0 | 0 | 68.11 | 71.78 |
| [`ui.chrome._right`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-right-function-right-state-src-ui-chrome-ml-1924261378) | `src/ui/chrome.ml:169` | 5 | 4 | 2 | 1 | 1 | 125.1 | 69.8 |
| [`ui.chrome._tabButton`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-tabbutton-function-tabbutton-window-x-width-caption-fill-color-pad-8-src-ui-chrome-ml-1305895171) | `src/ui/chrome.ml:193` | 6 | 4 | 1 | 0 | 0 | 479.22 | 64.12 |
| [`ui.chrome._tabWidth`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-tabwidth-function-tabwidth-state-index-src-ui-chrome-ml-1182218302) | `src/ui/chrome.ml:178` | 6 | 6 | 3 | 2 | 1 | 237.74 | 65.98 |
| [`ui.chrome.create`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-create-function-create-window-src-ui-chrome-ml-1695264465) | `src/ui/chrome.ml:70` | 3 | 1 | 1 | 0 | 0 | 100 | 75.45 |
| [`ui.chrome.headerHeight`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822) | `src/ui/chrome.ml:76` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`ui.chrome.move`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020) | `src/ui/chrome.ml:92` | 6 | 4 | 1 | 0 | 0 | 130.8 | 68.07 |
| [`ui.chrome.onEvent`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-onevent-function-onevent-state-event-src-ui-chrome-ml-1165034596) | `src/ui/chrome.ml:277` | 41 | 35 | 28 | 42 | 4 | 2126.45 | 37.75 |
| [`ui.chrome.render`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-render-function-render-state-src-ui-chrome-ml-323149062) | `src/ui/chrome.ml:202` | 70 | 73 | 23 | 38 | 3 | 4751.94 | 30.91 |
| [`ui.chrome.setAction`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556) | `src/ui/chrome.ml:134` | 5 | 4 | 2 | 1 | 1 | 125.1 | 69.8 |
| [`ui.chrome.setActive`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976) | `src/ui/chrome.ml:114` | 16 | 14 | 7 | 6 | 1 | 686.53 | 52.93 |
| [`ui.chrome.setStatus`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875) | `src/ui/chrome.ml:144` | 6 | 5 | 3 | 2 | 1 | 182.66 | 66.79 |
| [`ui.chrome.setTabs`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585) | `src/ui/chrome.ml:104` | 6 | 5 | 2 | 1 | 1 | 231.89 | 66.19 |
| [`ui.chrome.statusHeight`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034) | `src/ui/chrome.ml:82` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`ui.chrome.takeClick`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084) | `src/ui/chrome.ml:153` | 5 | 3 | 1 | 0 | 0 | 74.01 | 71.53 |
| [`ui.chrome.takeMenu`](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298) | `src/ui/chrome.ml:161` | 5 | 3 | 1 | 0 | 0 | 74.01 | 71.53 |
| [`ui.form._dispose`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-dispose-function-dispose-state-src-ui-form-ml-134733094) | `src/ui/form.ml:279` | 7 | 4 | 2 | 1 | 1 | 169.46 | 65.69 |
| [`ui.form._fieldStyle`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-fieldstyle-function-fieldstyle-control-fontsize-src-ui-form-ml-1703477834) | `src/ui/form.ml:143` | 7 | 5 | 1 | 0 | 0 | 254.19 | 64.59 |
| [`ui.form._focusField`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-focusfield-function-focusfield-state-control-src-ui-form-ml-1019609517) | `src/ui/form.ml:135` | 4 | 3 | 2 | 1 | 1 | 100 | 72.59 |
| [`ui.form._idle`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-idle-function-idle-state-src-ui-form-ml-1774813228) | `src/ui/form.ml:242` | 17 | 14 | 7 | 8 | 2 | 564.29 | 52.95 |
| [`ui.form._nextId`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-nextid-function-nextid-state-src-ui-form-ml-1333339052) | `src/ui/form.ml:49` | 4 | 2 | 1 | 0 | 0 | 81.41 | 73.35 |
| [`ui.form._onAction`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-onaction-function-onaction-action-event-src-ui-form-ml-1374519097) | `src/ui/form.ml:235` | 4 | 2 | 1 | 0 | 0 | 78.14 | 73.48 |
| [`ui.form._onDismiss`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-ondismiss-function-ondismiss-ui-event-src-ui-form-ml-1427920177) | `src/ui/form.ml:304` | 3 | 1 | 1 | 0 | 0 | 34.87 | 78.66 |
| [`ui.form.addButton`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467) | `src/ui/form.ml:269` | 7 | 6 | 2 | 1 | 1 | 557.41 | 62.07 |
| [`ui.form.alert`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-alert-function-alert-app-owner-title-message-src-ui-form-ml-169573906) | `src/ui/form.ml:351` | 8 | 7 | 2 | 1 | 1 | 506.88 | 61.09 |
| [`ui.form.ask`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-ask-function-ask-app-owner-state-handler-onidle-void-src-ui-form-ml-383021528) | `src/ui/form.ml:293` | 7 | 5 | 1 | 0 | 0 | 265.93 | 64.45 |
| [`ui.form.combo`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808) | `src/ui/form.ml:186` | 4 | 2 | 1 | 0 | 0 | 391.73 | 68.58 |
| [`ui.form.comboIndex`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-comboindex-function-comboindex-control-src-ui-form-ml-907706382) | `src/ui/form.ml:222` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`ui.form.confirm`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirm-function-confirm-app-owner-title-message-oktext-kind-src-ui-form-ml-1830800885) | `src/ui/form.ml:315` | 9 | 8 | 2 | 1 | 1 | 714.88 | 58.93 |
| [`ui.form.confirmDetail`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirmdetail-function-confirmdetail-app-owner-title-message-detail-oktext-kind-src-ui-form-ml-1069475070) | `src/ui/form.ml:335` | 10 | 9 | 2 | 1 | 1 | 836.28 | 57.45 |
| [`ui.form.create`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-create-function-create-owner-title-subtitle-width-height-showheading-true-src-ui-form-ml-91332883) | `src/ui/form.ml:61` | 12 | 10 | 3 | 3 | 2 | 850.86 | 55.54 |
| [`ui.form.edit`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-fontsize-14-src-ui-form-ml-526709273) | `src/ui/form.ml:160` | 18 | 13 | 3 | 2 | 1 | 950.05 | 51.36 |
| [`ui.form.label`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-label-function-label-state-value-x-y-width-height-kind-src-ui-form-ml-1773638205) | `src/ui/form.ml:88` | 23 | 16 | 8 | 7 | 1 | 908.66 | 48.5 |
| [`ui.form.listbox`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023) | `src/ui/form.ml:199` | 4 | 2 | 1 | 0 | 0 | 398.51 | 68.52 |
| [`ui.form.listIndex`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listindex-function-listindex-control-src-ui-form-ml-1811236462) | `src/ui/form.ml:216` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`ui.form.setLabel`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabel-function-setlabel-state-control-value-src-ui-form-ml-218176208) | `src/ui/form.ml:116` | 3 | 1 | 1 | 0 | 0 | 83.76 | 75.99 |
| [`ui.form.setLabelKind`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabelkind-function-setlabelkind-state-control-kind-src-ui-form-ml-1449922941) | `src/ui/form.ml:124` | 7 | 9 | 5 | 4 | 1 | 441.84 | 62.37 |
| [`ui.form.setList`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlist-function-setlist-state-control-items-selected-src-ui-form-ml-929646944) | `src/ui/form.ml:209` | 4 | 2 | 1 | 0 | 0 | 136 | 71.79 |
| [`ui.form.showText`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-showtext-function-showtext-app-owner-title-subtitle-content-src-ui-form-ml-62323536) | `src/ui/form.ml:366` | 8 | 7 | 2 | 1 | 1 | 517.66 | 61.03 |
| [`ui.form.text`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-text-function-text-control-src-ui-form-ml-467740386) | `src/ui/form.ml:228` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`ui.form.window`](File-src-ui-form-ml-1023373182.md#function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714) | `src/ui/form.ml:76` | 3 | 1 | 1 | 0 | 0 | 41.21 | 78.15 |
| [`ui.logs._cell`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-cell-function-cell-list-x-y-width-height-text-color-size-weight-src-ui-logs-ml-1138396696) | `src/ui/logs.ml:489` | 4 | 3 | 2 | 1 | 1 | 331.71 | 68.95 |
| [`ui.logs._entryText`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-entrytext-function-entrytext-entry-src-ui-logs-ml-290945463) | `src/ui/logs.ml:369` | 12 | 12 | 7 | 6 | 1 | 722.57 | 55.5 |
| [`ui.logs._field`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-field-function-field-app-parent-id-multiline-src-ui-logs-ml-1698989690) | `src/ui/logs.ml:89` | 16 | 12 | 2 | 1 | 1 | 911.65 | 52.74 |
| [`ui.logs._filter`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-filter-function-filter-view-src-ui-logs-ml-145310780) | `src/ui/logs.ml:220` | 24 | 24 | 6 | 7 | 2 | 1284 | 47.32 |
| [`ui.logs._header`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-header-function-header-list-width-src-ui-logs-ml-1087080419) | `src/ui/logs.ml:497` | 14 | 13 | 4 | 3 | 1 | 1044.39 | 53.32 |
| [`ui.logs._load`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-load-function-load-view-v-profiles-src-ui-logs-ml-1464877838) | `src/ui/logs.ml:285` | 17 | 15 | 3 | 2 | 1 | 678.28 | 52.93 |
| [`ui.logs._pollIndex`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-pollindex-function-pollindex-view-src-ui-logs-ml-800158698) | `src/ui/logs.ml:305` | 37 | 31 | 11 | 15 | 3 | 1643.75 | 41.79 |
| [`ui.logs._read`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-read-function-read-view-v-src-ui-logs-ml-1033527996) | `src/ui/logs.ml:386` | 22 | 18 | 4 | 5 | 2 | 1224 | 48.56 |
| [`ui.logs._row`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-row-function-row-list-row-y-widths-primary-secondary-muted-src-ui-logs-ml-724504898) | `src/ui/logs.ml:520` | 9 | 6 | 2 | 1 | 1 | 886.09 | 58.28 |
| [`ui.logs._scanRows`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-scanrows-function-scanrows-request-src-ui-logs-ml-525812816) | `src/ui/logs.ml:248` | 32 | 28 | 8 | 13 | 3 | 1676.55 | 43.51 |
| [`ui.logs._visibility`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-visibility-function-visibility-view-src-ui-logs-ml-1702018380) | `src/ui/logs.ml:128` | 15 | 13 | 1 | 0 | 0 | 733.49 | 54.15 |
| [`ui.logs.create`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-create-function-create-app-parent-window-src-ui-logs-ml-1363019440) | `src/ui/logs.ml:110` | 15 | 13 | 1 | 0 | 0 | 1442.21 | 52.09 |
| [`ui.logs.hide`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-hide-function-hide-view-src-ui-logs-ml-968686566) | `src/ui/logs.ml:146` | 28 | 25 | 3 | 2 | 1 | 960.61 | 47.14 |
| [`ui.logs.layout`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-layout-function-layout-view-rect-src-ui-logs-ml-832844888) | `src/ui/logs.ml:178` | 39 | 40 | 9 | 9 | 2 | 2495.3 | 40.3 |
| [`ui.logs.onEvent`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-onevent-function-onevent-view-event-src-ui-logs-ml-1797837522) | `src/ui/logs.ml:474` | 4 | 4 | 4 | 3 | 1 | 235.02 | 69.73 |
| [`ui.logs.open`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-open-function-open-view-v-directory-profiles-rect-src-ui-logs-ml-821694239) | `src/ui/logs.ml:349` | 17 | 15 | 1 | 0 | 0 | 944.6 | 52.19 |
| [`ui.logs.render`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-render-function-render-view-src-ui-logs-ml-625240754) | `src/ui/logs.ml:532` | 30 | 26 | 6 | 8 | 2 | 1680.06 | 44.39 |
| [`ui.logs.tick`](File-src-ui-logs-ml-272995869.md#function-function-ui-logs-tick-function-tick-view-v-profiles-rect-settings-src-ui-logs-ml-1500596975) | `src/ui/logs.ml:415` | 55 | 52 | 20 | 24 | 2 | 3011.22 | 34.99 |
| [`ui.logsettings._action`](File-src-ui-logsettings-ml-1496193627.md#function-function-ui-logsettings-action-function-action-ui-id-src-ui-logsettings-ml-116515240) | `src/ui/logsettings.ml:15` | 13 | 13 | 5 | 4 | 1 | 477.02 | 56.27 |
| [`ui.logsettings.show`](File-src-ui-logsettings-ml-1496193627.md#function-function-ui-logsettings-show-function-show-app-owner-v-settings-src-ui-logsettings-ml-19814352) | `src/ui/logsettings.ml:34` | 36 | 35 | 8 | 8 | 2 | 3764.81 | 39.94 |
| [`ui.prompt._confirm`](File-src-ui-prompt-ml-211496722.md#function-function-ui-prompt-confirm-function-confirm-state-id-src-ui-prompt-ml-893892183) | `src/ui/prompt.ml:27` | 5 | 3 | 1 | 0 | 0 | 114.45 | 70.2 |
| [`ui.prompt.ask`](File-src-ui-prompt-ml-211496722.md#function-function-ui-prompt-ask-function-ask-app-owner-title-message-password-true-src-ui-prompt-ml-2104598426) | `src/ui/prompt.ml:39` | 15 | 15 | 3 | 2 | 1 | 1155.11 | 52.5 |
| [`ui.sftp._action`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-action-function-action-ui-id-src-ui-sftp-ml-240032670) | `src/ui/sftp.ml:372` | 6 | 5 | 2 | 1 | 1 | 192.57 | 66.76 |
| [`ui.sftp._baseName`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-basename-function-basename-path-src-ui-sftp-ml-2075578642) | `src/ui/sftp.ml:288` | 6 | 5 | 2 | 1 | 1 | 261.34 | 65.83 |
| [`ui.sftp._confirmUpload`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-confirmupload-function-confirmupload-browser-job-info-src-ui-sftp-ml-1791319984) | `src/ui/sftp.ml:161` | 21 | 15 | 6 | 8 | 2 | 921.52 | 49.59 |
| [`ui.sftp._connect`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-connect-function-connect-browser-src-ui-sftp-ml-582996967) | `src/ui/sftp.ml:200` | 18 | 13 | 6 | 6 | 2 | 796.18 | 51.5 |
| [`ui.sftp._displayName`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-displayname-function-displayname-name-src-ui-sftp-ml-1773422560) | `src/ui/sftp.ml:134` | 3 | 1 | 1 | 0 | 0 | 140.65 | 74.42 |
| [`ui.sftp._download`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-download-function-download-browser-entry-remote-src-ui-sftp-ml-419909651) | `src/ui/sftp.ml:309` | 16 | 13 | 6 | 6 | 2 | 890.57 | 52.27 |
| [`ui.sftp._idle`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-idle-function-idle-ui-src-ui-sftp-ml-631725982) | `src/ui/sftp.ml:243` | 41 | 36 | 17 | 24 | 4 | 2314.15 | 38.97 |
| [`ui.sftp._measureTransfer`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-measuretransfer-function-measuretransfer-browser-job-src-ui-sftp-ml-1660954720) | `src/ui/sftp.ml:222` | 9 | 9 | 5 | 4 | 1 | 465.29 | 59.83 |
| [`ui.sftp._onAction`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-onaction-function-onaction-ui-id-src-ui-sftp-ml-847265341) | `src/ui/sftp.ml:329` | 39 | 32 | 16 | 17 | 2 | 1686.94 | 40.54 |
| [`ui.sftp._showList`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-showlist-function-showlist-browser-result-src-ui-sftp-ml-751822666) | `src/ui/sftp.ml:141` | 15 | 15 | 6 | 8 | 2 | 1017.52 | 52.48 |
| [`ui.sftp._start`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-start-function-start-browser-kind-remote-local-replace-false-progress-void-src-ui-sftp-ml-924729925) | `src/ui/sftp.ml:117` | 14 | 12 | 3 | 2 | 1 | 641.69 | 54.94 |
| [`ui.sftp._transferIdle`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-transferidle-function-transferidle-browser-src-ui-sftp-ml-1995299475) | `src/ui/sftp.ml:234` | 6 | 4 | 1 | 0 | 0 | 102.8 | 68.8 |
| [`ui.sftp._upload`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-upload-function-upload-browser-src-ui-sftp-ml-356363867) | `src/ui/sftp.ml:297` | 7 | 6 | 2 | 1 | 1 | 326.98 | 63.69 |
| [`ui.sftp._worker`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-worker-function-worker-job-src-ui-sftp-ml-446323314) | `src/ui/sftp.ml:98` | 11 | 8 | 4 | 3 | 1 | 663.86 | 56.98 |
| [`ui.sftp.openingCancelled`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-openingcancelled-function-openingcancelled-browser-src-ui-sftp-ml-1179768595) | `src/ui/sftp.ml:186` | 11 | 9 | 6 | 5 | 1 | 447.7 | 57.91 |
| [`ui.sftp.setStatus`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-setstatus-function-setstatus-browser-text-src-ui-sftp-ml-166385560) | `src/ui/sftp.ml:89` | 6 | 3 | 2 | 1 | 1 | 154.29 | 67.43 |
| [`ui.sftp.show`](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-show-function-show-app-owner-label-connect-context-meter-pump-src-ui-sftp-ml-1821652203) | `src/ui/sftp.ml:387` | 38 | 34 | 5 | 5 | 2 | 3689 | 39.89 |
| [`ui.stats._create`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-create-function-create-owner-meter-subtitle-src-ui-stats-ml-1311973885) | `src/ui/stats.ml:197` | 24 | 22 | 1 | 0 | 0 | 2919.66 | 45.49 |
| [`ui.stats._graph`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-graph-function-graph-graph-meter-series-overlay-color-minimum-src-ui-stats-ml-1006263224) | `src/ui/stats.ml:146` | 24 | 20 | 8 | 10 | 3 | 1356 | 46.88 |
| [`ui.stats._modalIdle`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-modalidle-function-modalidle-state-src-ui-stats-ml-498847092) | `src/ui/stats.ml:273` | 6 | 4 | 1 | 0 | 0 | 134.89 | 67.98 |
| [`ui.stats._plot`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-plot-function-plot-graph-meter-series-limit-color-src-ui-stats-ml-1024332165) | `src/ui/stats.ml:115` | 23 | 18 | 6 | 7 | 2 | 1012.86 | 48.44 |
| [`ui.stats._update`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-update-function-update-view-src-ui-stats-ml-1438239088) | `src/ui/stats.ml:173` | 19 | 20 | 4 | 3 | 1 | 2256.99 | 48.09 |
| [`ui.stats._value`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-value-function-value-sample-series-src-ui-stats-ml-1523107562) | `src/ui/stats.ml:101` | 7 | 9 | 5 | 4 | 1 | 254.19 | 64.05 |
| [`ui.stats.close`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-close-function-close-src-ui-stats-ml-495231) | `src/ui/stats.ml:223` | 8 | 7 | 2 | 1 | 1 | 162.52 | 64.55 |
| [`ui.stats.closeFor`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-closefor-function-closefor-meter-src-ui-stats-ml-469475484) | `src/ui/stats.ml:234` | 4 | 3 | 3 | 2 | 1 | 108.42 | 72.21 |
| [`ui.stats.open`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-open-function-open-owner-meter-subtitle-src-ui-stats-ml-1297911907) | `src/ui/stats.ml:243` | 19 | 15 | 4 | 3 | 1 | 766.36 | 51.37 |
| [`ui.stats.rate`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-rate-function-rate-amount-src-ui-stats-ml-170651447) | `src/ui/stats.ml:94` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`ui.stats.recordToolCall`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-recordtoolcall-function-recordtoolcall-incoming-outgoing-src-ui-stats-ml-1418092137) | `src/ui/stats.ml:69` | 9 | 7 | 1 | 0 | 0 | 130.8 | 64.23 |
| [`ui.stats.showDuringTransfer`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-showduringtransfer-function-showduringtransfer-owner-meter-subtitle-idle-context-src-ui-stats-ml-782871252) | `src/ui/stats.ml:286` | 7 | 5 | 1 | 0 | 0 | 323.33 | 63.86 |
| [`ui.stats.tick`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-tick-function-tick-src-ui-stats-ml-953925179) | `src/ui/stats.ml:264` | 6 | 6 | 4 | 3 | 1 | 264.4 | 65.53 |
| [`ui.stats.volume`](File-src-ui-stats-ml-709487531.md#function-function-ui-stats-volume-function-volume-amount-src-ui-stats-ml-593967415) | `src/ui/stats.ml:81` | 10 | 6 | 4 | 4 | 2 | 287.53 | 60.43 |
| [`ui.table._badge`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-badge-function-badge-state-x-y-os-src-ui-table-ml-538726445) | `src/ui/table.ml:323` | 5 | 3 | 1 | 0 | 0 | 485.8 | 65.81 |
| [`ui.table._badgeColor`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-badgecolor-function-badgecolor-osid-src-ui-table-ml-2083575660) | `src/ui/table.ml:190` | 13 | 21 | 11 | 10 | 1 | 998.35 | 53.22 |
| [`ui.table._badgeLabel`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-badgelabel-function-badgelabel-osid-src-ui-table-ml-829736974) | `src/ui/table.ml:206` | 13 | 21 | 11 | 10 | 1 | 490.47 | 55.38 |
| [`ui.table._clampFirst`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-clampfirst-function-clampfirst-state-height-src-ui-table-ml-810843839) | `src/ui/table.ml:266` | 6 | 6 | 3 | 2 | 1 | 199.65 | 66.52 |
| [`ui.table._fill`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-fill-function-fill-state-x-y-width-height-color-src-ui-table-ml-1198201053) | `src/ui/table.ml:81` | 3 | 1 | 1 | 0 | 0 | 183.48 | 73.61 |
| [`ui.table._fitColumns`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-fitcolumns-function-fitcolumns-state-width-src-ui-table-ml-1883540880) | `src/ui/table.ml:103` | 74 | 80 | 25 | 34 | 2 | 4120.33 | 30.55 |
| [`ui.table._hit`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-hit-function-hit-state-x-y-src-ui-table-ml-1463881875) | `src/ui/table.ml:537` | 3 | 1 | 1 | 0 | 0 | 126.71 | 74.73 |
| [`ui.table._maxFirst`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-maxfirst-function-maxfirst-state-height-src-ui-table-ml-1650572497) | `src/ui/table.ml:256` | 6 | 5 | 2 | 1 | 1 | 162.52 | 67.28 |
| [`ui.table._osLabel`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-oslabel-function-oslabel-osname-osid-src-ui-table-ml-676157809) | `src/ui/table.ml:223` | 19 | 28 | 14 | 14 | 2 | 834.06 | 49.77 |
| [`ui.table._profileHeader`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-profileheader-function-profileheader-state-availwidth-src-ui-table-ml-615430361) | `src/ui/table.ml:332` | 17 | 15 | 1 | 0 | 0 | 1344.21 | 51.12 |
| [`ui.table._profileRow`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-profilerow-function-profilerow-state-row-y-widths-namecolor-middlecolor-lastcolor-src-ui-table-ml-1914990203) | `src/ui/table.ml:359` | 25 | 21 | 2 | 1 | 1 | 1563.21 | 46.87 |
| [`ui.table._rgb`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-rgb-function-rgb-r-g-b-src-ui-table-ml-1716404424) | `src/ui/table.ml:70` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`ui.table._scrollBy`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-scrollby-function-scrollby-state-lines-height-src-ui-table-ml-320973272) | `src/ui/table.ml:311` | 6 | 4 | 1 | 0 | 0 | 137.61 | 67.92 |
| [`ui.table._select`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-select-function-select-state-index-src-ui-table-ml-267792164) | `src/ui/table.ml:295` | 11 | 12 | 5 | 4 | 1 | 441.62 | 58.09 |
| [`ui.table._text`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-text-function-text-state-x-y-width-height-text-color-size-weight-400-center-false-src-ui-table-ml-403002603) | `src/ui/table.ml:96` | 3 | 1 | 1 | 0 | 0 | 310.23 | 72.01 |
| [`ui.table._visibleRows`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-visiblerows-function-visiblerows-height-src-ui-table-ml-91834810) | `src/ui/table.ml:247` | 5 | 4 | 2 | 1 | 1 | 114.45 | 70.07 |
| [`ui.table.create`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-create-function-create-window-x-y-width-height-src-ui-table-ml-42659131) | `src/ui/table.ml:473` | 3 | 1 | 1 | 0 | 0 | 103.61 | 75.35 |
| [`ui.table.move`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492) | `src/ui/table.ml:512` | 9 | 7 | 1 | 0 | 0 | 200.16 | 62.94 |
| [`ui.table.onEvent`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-onevent-function-onevent-state-event-src-ui-table-ml-819155676) | `src/ui/table.ml:544` | 57 | 62 | 35 | 56 | 3 | 3778.55 | 31.94 |
| [`ui.table.render`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-render-function-render-state-header-void-paintrow-void-emptykey-profiles-empty-src-ui-table-ml-23776739) | `src/ui/table.ml:395` | 61 | 61 | 16 | 25 | 3 | 4987.43 | 33.01 |
| [`ui.table.scrollbarGeometry`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-scrollbargeometry-function-scrollbargeometry-rows-visible-first-trackheight-src-ui-table-ml-775219632) | `src/ui/table.ml:278` | 13 | 16 | 8 | 7 | 1 | 575 | 55.3 |
| [`ui.table.selected`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934) | `src/ui/table.ml:494` | 3 | 1 | 1 | 0 | 0 | 33 | 78.82 |
| [`ui.table.setRows`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831) | `src/ui/table.ml:480` | 11 | 7 | 4 | 3 | 1 | 318.58 | 59.22 |
| [`ui.table.show`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692) | `src/ui/table.ml:525` | 7 | 6 | 2 | 1 | 1 | 157.17 | 65.92 |
| [`ui.table.takeActivated`](File-src-ui-table-ml-2035537134.md#function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342) | `src/ui/table.ml:500` | 5 | 3 | 1 | 0 | 0 | 65.73 | 71.89 |
| [`ui.terminal._absCell`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-abscell-function-abscell-screen-line-col-src-ui-terminal-ml-586995159) | `src/ui/terminal.ml:307` | 8 | 9 | 4 | 3 | 1 | 411.2 | 61.46 |
| [`ui.terminal._appendInput`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-appendinput-function-appendinput-state-data-src-ui-terminal-ml-1063259678) | `src/ui/terminal.ml:185` | 5 | 4 | 3 | 2 | 1 | 187.98 | 68.43 |
| [`ui.terminal._bgColor`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-bgcolor-function-bgcolor-cell-src-ui-terminal-ml-1827127105) | `src/ui/terminal.ml:177` | 4 | 3 | 2 | 1 | 1 | 141.78 | 71.53 |
| [`ui.terminal._cellClass`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-cellclass-function-cellclass-cp-src-ui-terminal-ml-1866045334) | `src/ui/terminal.ml:318` | 9 | 13 | 10 | 9 | 1 | 348.29 | 60.04 |
| [`ui.terminal._cellFor`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-cellfor-function-cellfor-screen-back-row-col-src-ui-terminal-ml-2091940848) | `src/ui/terminal.ml:284` | 11 | 10 | 4 | 4 | 2 | 464.08 | 58.07 |
| [`ui.terminal._cellFromPoint`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-cellfrompoint-function-cellfrompoint-state-x-y-src-ui-terminal-ml-1462531897) | `src/ui/terminal.ml:684` | 6 | 5 | 3 | 2 | 1 | 532.5 | 63.53 |
| [`ui.terminal._clamp`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-clamp-function-clamp-value-first-last-src-ui-terminal-ml-22172060) | `src/ui/terminal.ml:572` | 5 | 5 | 3 | 2 | 1 | 118.03 | 69.84 |
| [`ui.terminal._colorRef`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-colorref-function-colorref-r-g-bl-src-ui-terminal-ml-1432934990) | `src/ui/terminal.ml:108` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`ui.terminal._colors`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-colors-function-colors-cell-src-ui-terminal-ml-1066404123) | `src/ui/terminal.ml:845` | 6 | 5 | 2 | 1 | 1 | 210.91 | 66.48 |
| [`ui.terminal._copy`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-copy-function-copy-state-src-ui-terminal-ml-591091470) | `src/ui/terminal.ml:693` | 5 | 4 | 2 | 1 | 1 | 178.38 | 68.72 |
| [`ui.terminal._fgColor`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-fgcolor-function-fgcolor-cell-src-ui-terminal-ml-1784485905) | `src/ui/terminal.ml:158` | 16 | 14 | 6 | 6 | 2 | 760.95 | 52.75 |
| [`ui.terminal._indexedColor`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-indexedcolor-function-indexedcolor-index-src-ui-terminal-ml-1558269861) | `src/ui/terminal.ml:143` | 12 | 9 | 4 | 3 | 1 | 466.15 | 57.24 |
| [`ui.terminal._key`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-key-function-key-state-event-src-ui-terminal-ml-1318925998) | `src/ui/terminal.ml:733` | 32 | 38 | 39 | 49 | 2 | 2443.41 | 38.2 |
| [`ui.terminal._layout`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-layout-function-layout-state-src-ui-terminal-ml-244755856) | `src/ui/terminal.ml:580` | 16 | 13 | 3 | 2 | 1 | 676.53 | 53.51 |
| [`ui.terminal._level`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-level-function-level-n-src-ui-terminal-ml-989000345) | `src/ui/terminal.ml:135` | 5 | 5 | 3 | 2 | 1 | 129.27 | 69.56 |
| [`ui.terminal._lineAt`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-lineat-function-lineat-state-row-src-ui-terminal-ml-1026625870) | `src/ui/terminal.ml:299` | 3 | 1 | 1 | 0 | 0 | 93.77 | 75.65 |
| [`ui.terminal._modifier`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-modifier-function-modifier-shift-ctrl-alt-src-ui-terminal-ml-1564610965) | `src/ui/terminal.ml:195` | 7 | 8 | 4 | 3 | 1 | 191.82 | 65.04 |
| [`ui.terminal._palette`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-palette-function-palette-index-src-ui-terminal-ml-1405435303) | `src/ui/terminal.ml:114` | 18 | 31 | 16 | 15 | 1 | 1291.36 | 48.68 |
| [`ui.terminal._paste`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-paste-function-paste-state-src-ui-terminal-ml-269319874) | `src/ui/terminal.ml:713` | 5 | 4 | 3 | 2 | 1 | 216.22 | 68 |
| [`ui.terminal._pasteText`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-pastetext-function-pastetext-text-src-ui-terminal-ml-1754116982) | `src/ui/terminal.ml:426` | 19 | 15 | 6 | 11 | 3 | 565 | 52.03 |
| [`ui.terminal._queue`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-queue-function-queue-state-data-src-ui-terminal-ml-1231525610) | `src/ui/terminal.ml:702` | 8 | 6 | 3 | 2 | 1 | 206.44 | 63.69 |
| [`ui.terminal._rowEnd`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-rowend-function-rowend-screen-line-src-ui-terminal-ml-1785897639) | `src/ui/terminal.ml:467` | 8 | 6 | 3 | 3 | 2 | 210.91 | 63.62 |
| [`ui.terminal._scroll`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-scroll-function-scroll-state-offset-src-ui-terminal-ml-1378339421) | `src/ui/terminal.ml:722` | 7 | 6 | 2 | 1 | 1 | 218.51 | 64.92 |
| [`ui.terminal._selBounds`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-selbounds-function-selbounds-state-src-ui-terminal-ml-1862578702) | `src/ui/terminal.ml:348` | 13 | 10 | 4 | 3 | 1 | 347.83 | 57.37 |
| [`ui.terminal._selectionColumns`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-selectioncolumns-function-selectioncolumns-state-line-src-ui-terminal-ml-1606988864) | `src/ui/terminal.ml:365` | 12 | 16 | 8 | 7 | 1 | 670.9 | 55.59 |
| [`ui.terminal._selectionText`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-selectiontext-function-selectiontext-state-src-ui-terminal-ml-367669910) | `src/ui/terminal.ml:380` | 43 | 38 | 13 | 23 | 3 | 1579.6 | 40.22 |
| [`ui.terminal._wordBounds`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-wordbounds-function-wordbounds-state-line-col-src-ui-terminal-ml-1217893078) | `src/ui/terminal.ml:332` | 13 | 10 | 6 | 5 | 1 | 610.37 | 55.39 |
| [`ui.terminal.contains`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-contains-function-contains-state-x-y-src-ui-terminal-ml-1481131365) | `src/ui/terminal.ml:770` | 3 | 1 | 1 | 0 | 0 | 236.35 | 72.84 |
| [`ui.terminal.create`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-create-function-create-window-x-y-width-height-src-ui-terminal-ml-567257573) | `src/ui/terminal.ml:603` | 5 | 3 | 1 | 0 | 0 | 269.34 | 67.6 |
| [`ui.terminal.destroy`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-destroy-function-destroy-state-src-ui-terminal-ml-1662725354) | `src/ui/terminal.ml:672` | 7 | 6 | 2 | 1 | 1 | 146.95 | 66.12 |
| [`ui.terminal.focus`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-focus-function-focus-state-src-ui-terminal-ml-895908398) | `src/ui/terminal.ml:650` | 6 | 5 | 2 | 1 | 1 | 129.27 | 67.97 |
| [`ui.terminal.keyText`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-keytext-function-keytext-key-shift-ctrl-alt-src-ui-terminal-ml-820890144) | `src/ui/terminal.ml:208` | 51 | 92 | 46 | 67 | 2 | 3620.93 | 31.65 |
| [`ui.terminal.move`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-move-function-move-state-x-y-width-height-src-ui-terminal-ml-836148684) | `src/ui/terminal.ml:638` | 9 | 9 | 6 | 5 | 1 | 347.84 | 60.58 |
| [`ui.terminal.onEvent`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-onevent-function-onevent-state-event-src-ui-terminal-ml-546910724) | `src/ui/terminal.ml:777` | 65 | 61 | 26 | 40 | 3 | 3755.23 | 31.93 |
| [`ui.terminal.promptLine`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-promptline-function-promptline-state-src-ui-terminal-ml-470787150) | `src/ui/terminal.ml:455` | 8 | 9 | 5 | 4 | 1 | 286.73 | 62.42 |
| [`ui.terminal.render`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-render-function-render-state-src-ui-terminal-ml-1502955302) | `src/ui/terminal.ml:854` | 58 | 52 | 22 | 44 | 5 | 4292.5 | 33.14 |
| [`ui.terminal.screen`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-screen-function-screen-state-src-ui-terminal-ml-1195927586) | `src/ui/terminal.ml:448` | 4 | 3 | 2 | 1 | 1 | 74.01 | 73.51 |
| [`ui.terminal.scrollbarGeometry`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-scrollbargeometry-function-scrollbargeometry-history-rows-offset-trackheight-src-ui-terminal-ml-1624299663) | `src/ui/terminal.ml:265` | 13 | 16 | 8 | 7 | 1 | 600.28 | 55.17 |
| [`ui.terminal.setFont`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-setfont-function-setfont-state-face-size-src-ui-terminal-ml-1398801636) | `src/ui/terminal.ml:613` | 8 | 9 | 4 | 3 | 1 | 291.43 | 62.51 |
| [`ui.terminal.show`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-show-function-show-state-visible-src-ui-terminal-ml-1215819272) | `src/ui/terminal.ml:660` | 9 | 9 | 3 | 2 | 1 | 227.43 | 62.28 |
| [`ui.terminal.takeInput`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takeinput-function-takeinput-state-src-ui-terminal-ml-1663774536) | `src/ui/terminal.ml:545` | 12 | 11 | 4 | 3 | 1 | 371.33 | 57.93 |
| [`ui.terminal.takeSizeDirty`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takesizedirty-function-takesizedirty-state-src-ui-terminal-ml-884722542) | `src/ui/terminal.ml:560` | 6 | 5 | 2 | 1 | 1 | 112 | 68.41 |
| [`ui.terminal.updateDpi`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-updatedpi-function-updatedpi-state-src-ui-terminal-ml-484340686) | `src/ui/terminal.ml:625` | 6 | 4 | 1 | 0 | 0 | 438.86 | 64.39 |
| [`ui.terminal.visibleText`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-visibletext-function-visibletext-state-maxlines-maxbytes-0-src-ui-terminal-ml-2017716455) | `src/ui/terminal.ml:481` | 31 | 30 | 15 | 21 | 3 | 1347.13 | 43.54 |
| [`ui.terminal.write`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-write-function-write-state-data-src-ui-terminal-ml-300611560) | `src/ui/terminal.ml:516` | 26 | 23 | 9 | 14 | 3 | 1013.76 | 46.88 |
| [`ui.unlock._confirm`](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-confirm-function-confirm-state-id-src-ui-unlock-ml-1843763847) | `src/ui/unlock.ml:97` | 7 | 6 | 2 | 1 | 1 | 274.02 | 64.23 |
| [`ui.unlock._padlock`](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-padlock-function-padlock-app-state-src-ui-unlock-ml-2022286637) | `src/ui/unlock.ml:49` | 12 | 10 | 1 | 0 | 0 | 1311.1 | 54.49 |
| [`ui.unlock._rounded`](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-rounded-function-rounded-canvas-y-width-height-insets-color-src-ui-unlock-ml-1157788736) | `src/ui/unlock.ml:35` | 10 | 7 | 2 | 1 | 1 | 610 | 58.41 |
| [`ui.unlock.ask`](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603) | `src/ui/unlock.ml:70` | 23 | 19 | 3 | 2 | 1 | 1658.87 | 47.35 |
| [`vault.vault.create`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-create-function-create-path-password-src-vault-vault-ml-1286835969) | `src/vault/vault.ml:217` | 34 | 27 | 9 | 8 | 1 | 1642.65 | 42.87 |
| [`vault.vault.getProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getprofilesecret-function-getprofilesecret-vault-profileid-field-src-vault-vault-ml-602463601) | `src/vault/vault.ml:513` | 10 | 10 | 3 | 2 | 1 | 539.11 | 58.66 |
| [`vault.vault.getSetting`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getsetting-function-getsetting-vault-key-fallback-src-vault-vault-ml-1456904206) | `src/vault/vault.ml:548` | 8 | 9 | 5 | 4 | 1 | 435 | 61.15 |
| [`vault.vault.hasProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-hasprofilesecret-function-hasprofilesecret-vault-profileid-field-src-vault-vault-ml-867455025) | `src/vault/vault.ml:528` | 6 | 5 | 2 | 1 | 1 | 304.23 | 65.37 |
| [`vault.vault.lock`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-lock-function-lock-vault-src-vault-vault-ml-1356143581) | `src/vault/vault.ml:305` | 11 | 9 | 3 | 2 | 1 | 313.82 | 59.4 |
| [`vault.vault.openWithKey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-openwithkey-function-openwithkey-key-nonce-sealed-aad-src-vault-vault-ml-1999980015) | `src/vault/vault.ml:356` | 3 | 1 | 1 | 0 | 0 | 124 | 74.8 |
| [`vault.vault.planPasswordChange`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-planpasswordchange-function-planpasswordchange-vault-currentpassword-newpassword-src-vault-vault-ml-86900870) | `src/vault/vault.ml:383` | 13 | 10 | 5 | 4 | 1 | 542.84 | 55.88 |
| [`vault.vault.rekeyAbort`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyabort-function-rekeyabort-vault-src-vault-vault-ml-423456021) | `src/vault/vault.ml:476` | 4 | 2 | 1 | 0 | 0 | 85.95 | 73.19 |
| [`vault.vault.rekeyCommit`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeycommit-function-rekeycommit-vault-plan-src-vault-vault-ml-1277612960) | `src/vault/vault.ml:463` | 10 | 9 | 2 | 1 | 1 | 375 | 59.89 |
| [`vault.vault.rekeyMeta`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeymeta-function-rekeymeta-vault-plan-src-vault-vault-ml-93871452) | `src/vault/vault.ml:450` | 8 | 6 | 2 | 1 | 1 | 443.97 | 61.49 |
| [`vault.vault.rekeyProfileSecrets`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyprofilesecrets-function-rekeyprofilesecrets-vault-plan-src-vault-vault-ml-198723126) | `src/vault/vault.ml:411` | 34 | 30 | 8 | 11 | 2 | 1818.76 | 42.69 |
| [`vault.vault.rekeyStart`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeystart-function-rekeystart-vault-src-vault-vault-ml-852908585) | `src/vault/vault.ml:399` | 7 | 7 | 3 | 2 | 1 | 247.59 | 64.4 |
| [`vault.vault.sealWithKey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-sealwithkey-function-sealwithkey-key-plaintext-aad-src-vault-vault-ml-1387470741) | `src/vault/vault.ml:345` | 5 | 3 | 1 | 0 | 0 | 200.67 | 68.5 |
| [`vault.vault.setProfileSecret`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setprofilesecret-function-setprofilesecret-vault-profileid-field-value-src-vault-vault-ml-1640676258) | `src/vault/vault.ml:496` | 12 | 12 | 4 | 3 | 1 | 686.48 | 56.06 |
| [`vault.vault.setSetting`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setsetting-function-setsetting-vault-key-value-src-vault-vault-ml-886656057) | `src/vault/vault.ml:561` | 7 | 7 | 3 | 2 | 1 | 307.67 | 63.74 |
| [`vault.vault.subkey`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkey-function-subkey-vault-purpose-src-vault-vault-ml-1751639813) | `src/vault/vault.ml:326` | 5 | 4 | 2 | 1 | 1 | 175.69 | 68.77 |
| [`vault.vault.subkeyWith`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkeywith-function-subkeywith-masterkey-salt-purpose-src-vault-vault-ml-519918106) | `src/vault/vault.ml:337` | 3 | 1 | 1 | 0 | 0 | 105.49 | 75.29 |
| [`vault.vault.unlock`](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-unlock-function-unlock-path-password-src-vault-vault-ml-2009542561) | `src/vault/vault.ml:255` | 44 | 37 | 8 | 7 | 1 | 1856.99 | 40.19 |

## Code duplication

A clone group is an exact sequence of 6 normalized, contiguous code lines found more than once. Comments and formatting whitespace are ignored. Duplicated-line totals count overlapping windows only once.

Found 48 clone group(s). At most 48 groups are shown.

<details>
<summary>Clone 1 — 2 occurrences</summary>

    end if
    if keyHandle != 0 then BCryptDestroyKey ( keyHandle ) end if
    if provider != 0 then BCryptCloseAlgorithmProvider ( provider , 0 ) end if
    _zero ( providerBytes )
    _zero ( keyBytes )
    _zero ( resultLength )

- [`src/crypto/cngfile.ml:204`](File-src-crypto-cngfile-ml-2092990283.md)
- [`src/crypto/cngfile.ml:294`](File-src-crypto-cngfile-ml-2092990283.md)

</details>

<details>
<summary>Clone 2 — 2 occurrences</summary>

    function _putU32 ( buffer , offset , value )
    buffer [ offset ] = value & 0xFF
    buffer [ offset + 1 ] = ( value >> 8 ) & 0xFF
    buffer [ offset + 2 ] = ( value >> 16 ) & 0xFF
    buffer [ offset + 3 ] = ( value >> 24 ) & 0xFF
    end function

- [`src/crypto/cngfile.ml:62`](File-src-crypto-cngfile-ml-2092990283.md)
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

- [`src/crypto/cngfile.ml:77`](File-src-crypto-cngfile-ml-2092990283.md)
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

- [`src/crypto/cngfile.ml:78`](File-src-crypto-cngfile-ml-2092990283.md)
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
- [`src/ssh/keyexport.ml:154`](File-src-ssh-keyexport-ml-1348135629.md)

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
- [`src/ssh/keyexport.ml:155`](File-src-ssh-keyexport-ml-1348135629.md)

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

- [`src/ssh/auth.ml:264`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:46`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:80`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:91`](File-src-ssh-transport-ml-815528325.md)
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

- [`src/ssh/auth.ml:265`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:47`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:81`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:92`](File-src-ssh-transport-ml-815528325.md)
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

- [`src/ssh/auth.ml:266`](File-src-ssh-auth-ml-540181426.md)
- [`src/ssh/hostkey.ml:48`](File-src-ssh-hostkey-ml-1577477113.md)
- [`src/ssh/session.ml:82`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/transport.ml:93`](File-src-ssh-transport-ml-815528325.md)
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

- [`src/ssh/clientkey.ml:59`](File-src-ssh-clientkey-ml-881228504.md)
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

- [`src/ssh/clientkey.ml:60`](File-src-ssh-clientkey-ml-881228504.md)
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

- [`src/ssh/clientkey.ml:61`](File-src-ssh-clientkey-ml-881228504.md)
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

- [`src/ssh/clientkey.ml:62`](File-src-ssh-clientkey-ml-881228504.md)
- [`src/ssh/hostkey.ml:86`](File-src-ssh-hostkey-ml-1577477113.md)

</details>

<details>
<summary>Clone 15 — 2 occurrences</summary>

    import std . bytes as b
    import std . crypto as crypto
    import std . encoding . base64 as base64
    import std . encoding . hex as hex
    import std . string as strings
    import crypto . keyformats as formats

- [`src/ssh/keyexport.ml:16`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:16`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 16 — 2 occurrences</summary>

    import std . crypto as crypto
    import std . encoding . base64 as base64
    import std . encoding . hex as hex
    import std . string as strings
    import crypto . keyformats as formats
    import crypto . cngfile as cngfile

- [`src/ssh/keyexport.ml:17`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:17`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 17 — 2 occurrences</summary>

    import std . encoding . base64 as base64
    import std . encoding . hex as hex
    import std . string as strings
    import crypto . keyformats as formats
    import crypto . cngfile as cngfile
    import crypto . der as der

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

- [`src/ssh/keyexport.ml:189`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyexport.ml:346`](File-src-ssh-keyexport-ml-1348135629.md)

</details>

<details>
<summary>Clone 19 — 2 occurrences</summary>

    import std . encoding . hex as hex
    import std . string as strings
    import crypto . keyformats as formats
    import crypto . cngfile as cngfile
    import crypto . der as der
    import crypto . pem as pem

- [`src/ssh/keyexport.ml:19`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:19`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 20 — 2 occurrences</summary>

    seed = bytes ( passphrase )
    first = cngfile . sha1 ( wire . u32 ( 0 ) + seed )
    if typeof ( first ) == "error" then return first end if
    second = cngfile . sha1 ( wire . u32 ( 1 ) + seed )
    if typeof ( second ) == "error" then return second end if
    material = first + second

- [`src/ssh/keyexport.ml:366`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:431`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 21 — 2 occurrences</summary>

    first = cngfile . sha1 ( wire . u32 ( 0 ) + seed )
    if typeof ( first ) == "error" then return first end if
    second = cngfile . sha1 ( wire . u32 ( 1 ) + seed )
    if typeof ( second ) == "error" then return second end if
    material = first + second
    key = b . sub ( material , 0 , 32 )

- [`src/ssh/keyexport.ml:367`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:432`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 22 — 2 occurrences</summary>

    if typeof ( first ) == "error" then return first end if
    second = cngfile . sha1 ( wire . u32 ( 1 ) + seed )
    if typeof ( second ) == "error" then return second end if
    material = first + second
    key = b . sub ( material , 0 , 32 )
    crypto . secureZero ( seed )

- [`src/ssh/keyexport.ml:368`](File-src-ssh-keyexport-ml-1348135629.md)
- [`src/ssh/keyimport.ml:433`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 23 — 2 occurrences</summary>

    if typeof ( key ) == "error" then return key end if
    checked = rsakey . selfTest ( key )
    if typeof ( checked ) == "error" then
    rsakey . wipe ( key )
    return checked
    end if

- [`src/ssh/keyimport.ml:574`](File-src-ssh-keyimport-ml-541329316.md)
- [`src/ssh/keyimport.ml:73`](File-src-ssh-keyimport-ml-541329316.md)

</details>

<details>
<summary>Clone 24 — 2 occurrences</summary>

    r = der . reader ( encoded )
    if typeof ( r ) == "error" then return r end if
    body = der . sequence ( r )
    if typeof ( body ) == "error" then return body end if
    version = der . integer ( body )
    if typeof ( version ) == "error" then return version end if

- [`src/ssh/keyimport.ml:86`](File-src-ssh-keyimport-ml-541329316.md)
- [`src/ssh/rsakey.ml:139`](File-src-ssh-rsakey-ml-1541376219.md)

</details>

<details>
<summary>Clone 25 — 2 occurrences</summary>

    if kind == 93 then
    r = wire . reader ( _slice ( packet , 1 , len ( packet ) - 1 ) )
    recipient = wire . readU32 ( r )
    amount = wire . readU32 ( r )
    if recipient != ch . localId or typeof ( amount ) != "int" then return _error ( "malformed window adjust" ) end if
    granted = _grantWindow ( ch , amount )

- [`src/ssh/session.ml:110`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/session.ml:421`](File-src-ssh-session-ml-550306554.md)

</details>

<details>
<summary>Clone 26 — 2 occurrences</summary>

    r = wire . reader ( _slice ( packet , 1 , len ( packet ) - 1 ) )
    recipient = wire . readU32 ( r )
    amount = wire . readU32 ( r )
    if recipient != ch . localId or typeof ( amount ) != "int" then return _error ( "malformed window adjust" ) end if
    granted = _grantWindow ( ch , amount )
    if typeof ( granted ) == "error" then return granted end if

- [`src/ssh/session.ml:111`](File-src-ssh-session-ml-550306554.md)
- [`src/ssh/session.ml:422`](File-src-ssh-session-ml-550306554.md)

</details>

<details>
<summary>Clone 27 — 3 occurrences</summary>

    if typeof ( stmt ) == "error" then return stmt end if
    items = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )

- [`src/storage/hostkeys.ml:90`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:113`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:184`](File-src-storage-profiles-ml-1275066173.md)

</details>

<details>
<summary>Clone 28 — 3 occurrences</summary>

    items = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc

- [`src/storage/hostkeys.ml:91`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:114`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:185`](File-src-storage-profiles-ml-1275066173.md)

</details>

<details>
<summary>Clone 29 — 5 occurrences</summary>

    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc
    end if

- [`src/storage/hostkeys.ml:92`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:115`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/keys.ml:150`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:186`](File-src-storage-profiles-ml-1275066173.md)
- [`src/vault/vault.ml:415`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 30 — 5 occurrences</summary>

    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc
    end if
    if rc == sqlite . SQLITE_DONE then break end if

- [`src/storage/hostkeys.ml:93`](File-src-storage-hostkeys-ml-2088291033.md)
- [`src/storage/keys.ml:116`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/keys.ml:151`](File-src-storage-keys-ml-1654973639.md)
- [`src/storage/profiles.ml:187`](File-src-storage-profiles-ml-1275066173.md)
- [`src/vault/vault.ml:416`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 31 — 2 occurrences</summary>

    if typeof ( stmt ) == "error" then return stmt end if
    rows = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )

- [`src/storage/keys.ml:148`](File-src-storage-keys-ml-1654973639.md)
- [`src/vault/vault.ml:413`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 32 — 2 occurrences</summary>

    rows = [ ]
    while true
    rc = try ( sqlite . step ( stmt ) )
    if typeof ( rc ) == "error" then
    sqlite . finalize ( stmt )
    return rc

- [`src/storage/keys.ml:149`](File-src-storage-keys-ml-1654973639.md)
- [`src/vault/vault.ml:414`](File-src-vault-vault-ml-1920187336.md)

</details>

<details>
<summary>Clone 33 — 2 occurrences</summary>

    _blankSpan ( s , row , 0 , s . cols )
    row = row + 1
    end while
    s . dirty = true
    return 0
    end function

- [`src/terminal/vt.ml:231`](File-src-terminal-vt-ml-1987677264.md)
- [`src/terminal/vt.ml:256`](File-src-terminal-vt-ml-1987677264.md)

</details>

<details>
<summary>Clone 34 — 2 occurrences</summary>

    end if
    end if
    i = i + 1
    end while
    return 0
    end function

- [`src/terminal/vt.ml:552`](File-src-terminal-vt-ml-1987677264.md)
- [`src/ui/app.ml:3421`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 35 — 3 occurrences</summary>

    index = darkform . listIndex ( form . list )
    if index < 0 or index >= len ( form . items ) then
    _keyStatus ( form , i18n . t ( "keys.select_first" ) , "error" )
    return ""
    end if
    record = form . items [ index ]

- [`src/ui/app.ml:1494`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1552`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:1574`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 36 — 3 occurrences</summary>

    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi

- [`src/ui/app.ml:2072`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2113`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:4329`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 37 — 3 occurrences</summary>

    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings

- [`src/ui/app.ml:2073`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2114`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:4330`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 38 — 2 occurrences</summary>

    global _bEdit
    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings
    global _bFiles

- [`src/ui/app.ml:2074`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:4331`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 39 — 2 occurrences</summary>

    global _bDelete
    global _bKeys
    global _bAi
    global _bSettings
    global _bFiles
    global _bStats

- [`src/ui/app.ml:2075`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:4332`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 40 — 3 occurrences</summary>

    global _hint
    global _bConnect
    global _bNew
    global _bEdit
    global _bDelete
    global _bKeys

- [`src/ui/app.ml:2112`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:4328`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:658`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 41 — 2 occurrences</summary>

    appsession . dispose ( tab . sess )
    tab . sess = void
    tab . closed = true
    tab . title = tab . title + i18n . t ( "status.disconnected_suffix" )
    _closeLog ( tab )
    _syncChrome ( )

- [`src/ui/app.ml:2724`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:3575`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 42 — 2 occurrences</summary>

    if tab is void then return 0 end if
    profile = _profileById ( tab . profileId )
    if not profiles . sameTarget ( profile , tab . connectionProfile ) then
    _setStatus ( i18n . t ( "status.profile_changed" ) , "error" )
    return 0
    end if

- [`src/ui/app.ml:2752`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2767`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 43 — 2 occurrences</summary>

    if not tab . closed then
    appsession . dispose ( tab . sess )
    tab . sess = void
    tab . closed = true
    _closeLog ( tab )
    end if

- [`src/ui/app.ml:2779`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:2806`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 44 — 2 occurrences</summary>

    i = 0
    while i < len ( values )
    if values [ i ] == value then return i end if
    i = i + 1
    end while
    return 0

- [`src/ui/app.ml:501`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:511`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 45 — 2 occurrences</summary>

    while i < len ( values )
    if values [ i ] == value then return i end if
    i = i + 1
    end while
    return 0
    end function

- [`src/ui/app.ml:502`](File-src-ui-app-ml-813605403.md)
- [`src/ui/app.ml:512`](File-src-ui-app-ml-813605403.md)

</details>

<details>
<summary>Clone 46 — 2 occurrences</summary>

    nameW = widths [ 0 ]
    middleW = widths [ 1 ]
    lastW = widths [ 2 ]
    osW = widths [ 3 ]
    fpW = widths [ 4 ]
    lastX = nameW + middleW

- [`src/ui/table.ml:334`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/table.ml:360`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 47 — 2 occurrences</summary>

    middleW = widths [ 1 ]
    lastW = widths [ 2 ]
    osW = widths [ 3 ]
    fpW = widths [ 4 ]
    lastX = nameW + middleW
    osX = lastX + lastW

- [`src/ui/table.ml:335`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/table.ml:361`](File-src-ui-table-ml-2035537134.md)

</details>

<details>
<summary>Clone 48 — 2 occurrences</summary>

    lastW = widths [ 2 ]
    osW = widths [ 3 ]
    fpW = widths [ 4 ]
    lastX = nameW + middleW
    osX = lastX + lastW
    fpX = osX + osW

- [`src/ui/table.ml:336`](File-src-ui-table-ml-2035537134.md)
- [`src/ui/table.ml:362`](File-src-ui-table-ml-2035537134.md)

</details>


## Definitions

- **Cognitive complexity:** decision complexity weighted by nesting; logical `and`/`or` operators add one.
- **Cyclomatic complexity:** one plus decisions from conditions, loops, switch cases, and logical `and`/`or` operators.
- **Documentation coverage:** percentage of documented API summaries, parameter contracts, fields, constants, globals, and enum variants. Empty categories report 100% and do not affect the overall ratio.
- **Halstead metrics:** operators and operands are counted from MiniLang lexical tokens. Estimated defects are volume divided by 3,000.
- **Maintainability index:** normalized 0–100 index based on Halstead volume, cyclomatic complexity, and source lines. Project MI is source-line weighted across files.
- **SLOC:** non-empty lines containing MiniLang tokens after conditional preprocessing; comment-only lines are excluded.
