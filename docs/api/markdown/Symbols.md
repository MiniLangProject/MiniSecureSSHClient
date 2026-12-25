# All symbols

[Home](README.md)

| Symbol | Kind | Signature |
| --- | --- | --- |
| [app.channel._copy](File-src-app-channel-ml-397047760.md#extern_function-extern-function-app-channel-copy-extern-function-copy-dest-as-ptr-source-as-ptr-count-as-i64-from-kernel32-dll-symbol-rtlmovememory-returns-void-src-app-channel-ml-1649548048) | `extern_function` | `extern function _copy(dest as ptr, source as ptr, count as i64) from "kernel32.dll" symbol "RtlMoveMemory" returns void` |
| [app.channel._error](File-src-app-channel-ml-397047760.md#function-function-app-channel-error-function-error-message-src-app-channel-ml-652590710) | `function` | `function _error(message)` |
| [app.channel._readLoop](File-src-app-channel-ml-397047760.md#function-function-app-channel-readloop-function-readloop-sess-src-app-channel-ml-32427119) | `function` | `function _readLoop(sess)` |
| [app.channel._ringTake](File-src-app-channel-ml-397047760.md#function-function-app-channel-ringtake-function-ringtake-ring-limit-src-app-channel-ml-1467662600) | `function` | `function _ringTake(ring, limit)` |
| [app.channel._ringWrite](File-src-app-channel-ml-397047760.md#function-function-app-channel-ringwrite-function-ringwrite-ring-data-src-app-channel-ml-889420977) | `function` | `function _ringWrite(ring, data)` |
| [app.channel._writeLoop](File-src-app-channel-ml-397047760.md#function-function-app-channel-writeloop-function-writeloop-sess-src-app-channel-ml-169483741) | `function` | `function _writeLoop(sess)` |
| [app.channel.ByteRing](Type-app-channel-bytering-520915209.md) | `struct` | `struct ByteRing` |
| [app.channel.ByteRing.data](Type-app-channel-bytering-520915209.md#field-field-app-channel-bytering-data-data-src-app-channel-ml-578881650) | `field` | `data` |
| [app.channel.ByteRing.start](Type-app-channel-bytering-520915209.md#field-field-app-channel-bytering-start-start-src-app-channel-ml-58419802) | `field` | `start` |
| [app.channel.ByteRing.used](Type-app-channel-bytering-520915209.md#field-field-app-channel-bytering-used-used-src-app-channel-ml-377836064) | `field` | `used` |
| [app.channel.close](File-src-app-channel-ml-397047760.md#function-function-app-channel-close-function-close-sess-src-app-channel-ml-840725605) | `function` | `function close(sess)` |
| [app.channel.consume](File-src-app-channel-ml-397047760.md#function-function-app-channel-consume-function-consume-sess-count-src-app-channel-ml-388821212) | `function` | `function consume(sess, count)` |
| [app.channel.dimensions](File-src-app-channel-ml-397047760.md#function-function-app-channel-dimensions-function-dimensions-sess-src-app-channel-ml-449728165) | `function` | `function dimensions(sess)` |
| [app.channel.dispose](File-src-app-channel-ml-397047760.md#function-function-app-channel-dispose-function-dispose-sess-src-app-channel-ml-407136739) | `function` | `function dispose(sess)` |
| [app.channel.errorMessage](File-src-app-channel-ml-397047760.md#function-function-app-channel-errormessage-function-errormessage-sess-src-app-channel-ml-1197064293) | `function` | `function errorMessage(sess)` |
| [app.channel.feed](File-src-app-channel-ml-397047760.md#function-function-app-channel-feed-function-feed-sess-autocredit-true-src-app-channel-ml-2052196376) | `function` | `function feed(sess, autoCredit = true)` |
| [app.channel.FEED_BYTES](File-src-app-channel-ml-397047760.md#constant-constant-app-channel-feed-bytes-const-feed-bytes-16384-src-app-channel-ml-1557834998) | `constant` | `const FEED_BYTES = 16384` |
| [app.channel.hasOutput](File-src-app-channel-ml-397047760.md#function-function-app-channel-hasoutput-function-hasoutput-sess-src-app-channel-ml-1404274231) | `function` | `function hasOutput(sess)` |
| [app.channel.isOpen](File-src-app-channel-ml-397047760.md#function-function-app-channel-isopen-function-isopen-sess-src-app-channel-ml-1772612605) | `function` | `function isOpen(sess)` |
| [app.channel.pending](File-src-app-channel-ml-397047760.md#function-function-app-channel-pending-function-pending-sess-src-app-channel-ml-1455432243) | `function` | `function pending(sess)` |
| [app.channel.QUEUE_LIMIT](File-src-app-channel-ml-397047760.md#constant-constant-app-channel-queue-limit-const-queue-limit-1048576-src-app-channel-ml-429551507) | `constant` | `const QUEUE_LIMIT = 1048576` |
| [app.channel.readerLoop](File-src-app-channel-ml-397047760.md#function-function-app-channel-readerloop-function-readerloop-sess-src-app-channel-ml-1202974625) | `function` | `function readerLoop(sess)` |
| [app.channel.resize](File-src-app-channel-ml-397047760.md#function-function-app-channel-resize-function-resize-sess-columns-rows-src-app-channel-ml-543815101) | `function` | `function resize(sess, columns, rows)` |
| [app.channel.send](File-src-app-channel-ml-397047760.md#function-function-app-channel-send-function-send-sess-data-src-app-channel-ml-321313545) | `function` | `function send(sess, data)` |
| [app.channel.SshSession](Type-app-channel-sshsession-1973352267.md) | `struct` | `struct SshSession` |
| [app.channel.SshSession.channel](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-channel-channel-src-app-channel-ml-836133636) | `field` | `channel` |
| [app.channel.SshSession.columns](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-columns-columns-src-app-channel-ml-1219695280) | `field` | `columns` |
| [app.channel.SshSession.credit](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-credit-credit-src-app-channel-ml-13296610) | `field` | `credit` |
| [app.channel.SshSession.errorText](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-errortext-errortext-src-app-channel-ml-2087638404) | `field` | `errorText` |
| [app.channel.SshSession.events](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-events-events-src-app-channel-ml-304925178) | `field` | `events` |
| [app.channel.SshSession.incoming](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-incoming-incoming-src-app-channel-ml-224216332) | `field` | `incoming` |
| [app.channel.SshSession.lock](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-lock-lock-src-app-channel-ml-1838165146) | `field` | `lock` |
| [app.channel.SshSession.outgoing](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-outgoing-outgoing-src-app-channel-ml-1685764852) | `field` | `outgoing` |
| [app.channel.SshSession.reader](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-reader-reader-src-app-channel-ml-410033226) | `field` | `reader` |
| [app.channel.SshSession.resizePending](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-resizepending-resizepending-src-app-channel-ml-1174604068) | `field` | `resizePending` |
| [app.channel.SshSession.rows](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-rows-rows-src-app-channel-ml-1544022550) | `field` | `rows` |
| [app.channel.SshSession.sawEnd](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-sawend-sawend-src-app-channel-ml-988900156) | `field` | `sawEnd` |
| [app.channel.SshSession.state](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-state-state-src-app-channel-ml-939915616) | `field` | `state` |
| [app.channel.SshSession.wake](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-wake-wake-src-app-channel-ml-541692276) | `field` | `wake` |
| [app.channel.SshSession.writer](Type-app-channel-sshsession-1973352267.md#field-field-app-channel-sshsession-writer-writer-src-app-channel-ml-1377123858) | `field` | `writer` |
| [app.channel.start](File-src-app-channel-ml-397047760.md#function-function-app-channel-start-function-start-channel-src-app-channel-ml-1242126602) | `function` | `function start(channel)` |
| [app.channel.state](File-src-app-channel-ml-397047760.md#function-function-app-channel-state-function-state-sess-src-app-channel-ml-126439999) | `function` | `function state(sess)` |
| [app.channel.takeEvents](File-src-app-channel-ml-397047760.md#function-function-app-channel-takeevents-function-takeevents-sess-src-app-channel-ml-1161770877) | `function` | `function takeEvents(sess)` |
| [app.channel.writerLoop](File-src-app-channel-ml-397047760.md#function-function-app-channel-writerloop-function-writerloop-sess-src-app-channel-ml-332825141) | `function` | `function writerLoop(sess)` |
| [app.probe.fromBanner](File-src-app-probe-ml-909885535.md#function-function-app-probe-frombanner-function-frombanner-serverversion-src-app-probe-ml-322120616) | `function` | `function fromBanner(serverVersion)` |
| [app.probe.fromLoginText](File-src-app-probe-ml-909885535.md#function-function-app-probe-fromlogintext-function-fromlogintext-text-src-app-probe-ml-139738130) | `function` | `function fromLoginText(text)` |
| [app.sudopolicy.allowed](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-allowed-function-allowed-allowlist-command-src-app-sudopolicy-ml-1484201619) | `function` | `function allowed(allowlist, command)` |
| [app.sudopolicy.countdown](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-countdown-function-countdown-now-until-src-app-sudopolicy-ml-1765158991) | `function` | `function countdown(now, until)` |
| [app.sudopolicy.isPromptLine](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-ispromptline-function-ispromptline-text-src-app-sudopolicy-ml-1174683120) | `function` | `function isPromptLine(text)` |
| [app.sudopolicy.mask](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-mask-function-mask-text-secret-src-app-sudopolicy-ml-1789650852) | `function` | `function mask(text, secret)` |
| [app.sudopolicy.modeFromIndex](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-modefromindex-function-modefromindex-index-src-app-sudopolicy-ml-1446445981) | `function` | `function modeFromIndex(index)` |
| [app.sudopolicy.modeIndex](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-modeindex-function-modeindex-mode-src-app-sudopolicy-ml-964280070) | `function` | `function modeIndex(mode)` |
| [app.sudopolicy.passwordPromptPending](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-passwordpromptpending-function-passwordpromptpending-expectat-cursorline-src-app-sudopolicy-ml-249495201) | `function` | `function passwordPromptPending(expectAt, cursorLine)` |
| [app.sudopolicy.sudoTarget](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-sudotarget-function-sudotarget-line-src-app-sudopolicy-ml-1846653763) | `function` | `function sudoTarget(line)` |
| [app.sudopolicy.windowIndex](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-windowindex-function-windowindex-seconds-src-app-sudopolicy-ml-586622072) | `function` | `function windowIndex(seconds)` |
| [app.sudopolicy.windowSeconds](File-src-app-sudopolicy-ml-284352244.md#function-function-app-sudopolicy-windowseconds-function-windowseconds-index-src-app-sudopolicy-ml-1648876033) | `function` | `function windowSeconds(index)` |
| [app.update._checkWorker](File-src-app-update-ml-1118156502.md#function-function-app-update-checkworker-function-checkworker-delayms-src-app-update-ml-2097558106) | `function` | `function _checkWorker(delayMs)` |
| [app.update._fetchRelease](File-src-app-update-ml-1118156502.md#function-function-app-update-fetchrelease-function-fetchrelease-session-src-app-update-ml-220044387) | `function` | `function _fetchRelease(session)` |
| [app.update._info](File-src-app-update-ml-1118156502.md#global-global-app-update-info-synchronized-info-src-app-update-ml-49485521) | `global` | `synchronized _info` |
| [app.update._readRelease](File-src-app-update-ml-1118156502.md#function-function-app-update-readrelease-function-readrelease-request-src-app-update-ml-1630569860) | `function` | `function _readRelease(request)` |
| [app.update._shellExecute](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-shellexecute-extern-function-shellexecute-owner-as-ptr-operation-as-wstr-file-as-wstr-parameters-as-ptr-directory-as-ptr-show-as-int-from-shell32-dll-symbol-shellexecutew-returns-ptr-src-app-update-ml-2080412061) | `extern_function` | `extern function _shellExecute(owner as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr` |
| [app.update._started](File-src-app-update-ml-1118156502.md#global-global-app-update-started-synchronized-started-src-app-update-ml-1406300867) | `global` | `synchronized _started` |
| [app.update.API_PATH](File-src-app-update-ml-1118156502.md#constant-constant-app-update-api-path-const-api-path-repos-version-repository-releases-latest-src-app-update-ml-612017086) | `constant` | `const API_PATH = "/repos/" + version.REPOSITORY + "/releases/latest"` |
| [app.update.API_URL](File-src-app-update-ml-1118156502.md#constant-constant-app-update-api-url-const-api-url-https-api-github-com-api-path-src-app-update-ml-1941890512) | `constant` | `const API_URL = "https://api.github.com" + API_PATH` |
| [app.update.available](File-src-app-update-ml-1118156502.md#function-function-app-update-available-function-available-src-app-update-ml-36947923) | `function` | `function available()` |
| [app.update.compareVersions](File-src-app-update-ml-1118156502.md#function-function-app-update-compareversions-function-compareversions-left-right-src-app-update-ml-1947658360) | `function` | `function compareVersions(left, right)` |
| [app.update.fetchLatest](File-src-app-update-ml-1118156502.md#function-function-app-update-fetchlatest-function-fetchlatest-src-app-update-ml-396020103) | `function` | `function fetchLatest()` |
| [app.update.GetTickCount64](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-gettickcount64-extern-function-gettickcount64-from-kernel32-dll-returns-u64-src-app-update-ml-818992434) | `extern_function` | `extern function GetTickCount64() from "kernel32.dll" returns u64` |
| [app.update.MAX_JSON_BYTES](File-src-app-update-ml-1118156502.md#constant-constant-app-update-max-json-bytes-const-max-json-bytes-1048576-src-app-update-ml-566037701) | `constant` | `const MAX_JSON_BYTES = 1048576` |
| [app.update.normalizeDigest](File-src-app-update-ml-1118156502.md#function-function-app-update-normalizedigest-function-normalizedigest-text-src-app-update-ml-1630088626) | `function` | `function normalizeDigest(text)` |
| [app.update.openRelease](File-src-app-update-ml-1118156502.md#function-function-app-update-openrelease-function-openrelease-info-src-app-update-ml-851408547) | `function` | `function openRelease(info)` |
| [app.update.parseRelease](File-src-app-update-ml-1118156502.md#function-function-app-update-parserelease-function-parserelease-text-src-app-update-ml-1826335200) | `function` | `function parseRelease(text)` |
| [app.update.parseVersion](File-src-app-update-ml-1118156502.md#function-function-app-update-parseversion-function-parseversion-text-src-app-update-ml-2087815472) | `function` | `function parseVersion(text)` |
| [app.update.RELEASE_ROOT](File-src-app-update-ml-1118156502.md#constant-constant-app-update-release-root-const-release-root-https-github-com-version-repository-releases-src-app-update-ml-847974221) | `constant` | `const RELEASE_ROOT = "https://github.com/" + version.REPOSITORY + "/releases"` |
| [app.update.startCheck](File-src-app-update-ml-1118156502.md#function-function-app-update-startcheck-function-startcheck-delayms-2500-src-app-update-ml-1633771122) | `function` | `function startCheck(delayMs = 2500)` |
| [app.update.TIMEOUT_MS](File-src-app-update-ml-1118156502.md#constant-constant-app-update-timeout-ms-const-timeout-ms-8000-src-app-update-ml-1955098484) | `constant` | `const TIMEOUT_MS = 8000` |
| [app.update.UpdateInfo](Type-app-update-updateinfo-173707178.md) | `struct` | `struct UpdateInfo` |
| [app.update.UpdateInfo.assetName](Type-app-update-updateinfo-173707178.md#field-field-app-update-updateinfo-assetname-assetname-src-app-update-ml-1463276291) | `field` | `assetName` |
| [app.update.UpdateInfo.digest](Type-app-update-updateinfo-173707178.md#field-field-app-update-updateinfo-digest-digest-src-app-update-ml-434634587) | `field` | `digest` |
| [app.update.UpdateInfo.htmlUrl](Type-app-update-updateinfo-173707178.md#field-field-app-update-updateinfo-htmlurl-htmlurl-src-app-update-ml-973637999) | `field` | `htmlUrl` |
| [app.update.UpdateInfo.version](Type-app-update-updateinfo-173707178.md#field-field-app-update-updateinfo-version-version-src-app-update-ml-1588756955) | `field` | `version` |
| [app.update.WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY](File-src-app-update-ml-1118156502.md#constant-constant-app-update-winhttp-access-type-automatic-proxy-const-winhttp-access-type-automatic-proxy-4-src-app-update-ml-801739804) | `constant` | `const WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY = 4` |
| [app.update.WINHTTP_FLAG_SECURE](File-src-app-update-ml-1118156502.md#constant-constant-app-update-winhttp-flag-secure-const-winhttp-flag-secure-8388608-src-app-update-ml-50503249) | `constant` | `const WINHTTP_FLAG_SECURE = 8388608` |
| [app.update.WINHTTP_OPTION_REDIRECT_POLICY](File-src-app-update-ml-1118156502.md#constant-constant-app-update-winhttp-option-redirect-policy-const-winhttp-option-redirect-policy-88-src-app-update-ml-1460471636) | `constant` | `const WINHTTP_OPTION_REDIRECT_POLICY = 88` |
| [app.update.WINHTTP_QUERY_STATUS_CODE_NUMBER](File-src-app-update-ml-1118156502.md#constant-constant-app-update-winhttp-query-status-code-number-const-winhttp-query-status-code-number-536870931-src-app-update-ml-628014566) | `constant` | `const WINHTTP_QUERY_STATUS_CODE_NUMBER = 536870931` |
| [app.update.WinHttpCloseHandle](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpclosehandle-extern-function-winhttpclosehandle-handle-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-334923755) | `extern_function` | `extern function WinHttpCloseHandle(handle as ptr) from "winhttp.dll" returns bool` |
| [app.update.WinHttpConnect](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpconnect-extern-function-winhttpconnect-session-as-ptr-name-as-wstr-port-as-u32-reserved-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-1973731311) | `extern_function` | `extern function WinHttpConnect(session as ptr, name as wstr, port as u32, reserved as u32) from "winhttp.dll" returns ptr` |
| [app.update.WinHttpOpen](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpopen-extern-function-winhttpopen-agent-as-wstr-accesstype-as-u32-proxy-as-ptr-bypass-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-1495477007) | `extern_function` | `extern function WinHttpOpen(agent as wstr, accessType as u32, proxy as ptr, bypass as ptr, flags as u32) from "winhttp.dll" returns ptr` |
| [app.update.WinHttpOpenRequest](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpopenrequest-extern-function-winhttpopenrequest-connecthandle-as-ptr-verb-as-wstr-objectname-as-wstr-versiontext-as-ptr-referrer-as-ptr-accepttypes-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-app-update-ml-535793938) | `extern_function` | `extern function WinHttpOpenRequest(connectHandle as ptr, verb as wstr, objectName as wstr, versionText as ptr, referrer as ptr, acceptTypes as ptr, flags as u32) from "winhttp.dll" returns ptr` |
| [app.update.WinHttpQueryHeaders](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpqueryheaders-extern-function-winhttpqueryheaders-request-as-ptr-level-as-u32-name-as-ptr-buffer-as-bytes-length-as-bytes-index-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-489575241) | `extern_function` | `extern function WinHttpQueryHeaders(request as ptr, level as u32, name as ptr, buffer as bytes, length as bytes, index as ptr) from "winhttp.dll" returns bool` |
| [app.update.WinHttpReadData](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpreaddata-extern-function-winhttpreaddata-request-as-ptr-buffer-as-ptr-count-as-u32-readcount-as-bytes-from-winhttp-dll-returns-bool-src-app-update-ml-1208528713) | `extern_function` | `extern function WinHttpReadData(request as ptr, buffer as ptr, count as u32, readCount as bytes) from "winhttp.dll" returns bool` |
| [app.update.WinHttpReceiveResponse](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpreceiveresponse-extern-function-winhttpreceiveresponse-request-as-ptr-reserved-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-977709892) | `extern_function` | `extern function WinHttpReceiveResponse(request as ptr, reserved as ptr) from "winhttp.dll" returns bool` |
| [app.update.WinHttpSendRequest](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpsendrequest-extern-function-winhttpsendrequest-request-as-ptr-headers-as-wstr-headerlength-as-u32-optional-as-ptr-optionallength-as-u32-totallength-as-u32-context-as-ptr-from-winhttp-dll-returns-bool-src-app-update-ml-1840494334) | `extern_function` | `extern function WinHttpSendRequest(request as ptr, headers as wstr, headerLength as u32, optional as ptr, optionalLength as u32, totalLength as u32, context as ptr) from "winhttp.dll" returns bool` |
| [app.update.WinHttpSetOption](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpsetoption-extern-function-winhttpsetoption-handle-as-ptr-option-as-u32-buffer-as-bytes-length-as-u32-from-winhttp-dll-returns-bool-src-app-update-ml-1616542345) | `extern_function` | `extern function WinHttpSetOption(handle as ptr, option as u32, buffer as bytes, length as u32) from "winhttp.dll" returns bool` |
| [app.update.WinHttpSetTimeouts](File-src-app-update-ml-1118156502.md#extern_function-extern-function-app-update-winhttpsettimeouts-extern-function-winhttpsettimeouts-handle-as-ptr-resolvems-as-i32-connectms-as-i32-sendms-as-i32-receivems-as-i32-from-winhttp-dll-returns-bool-src-app-update-ml-52904954) | `extern_function` | `extern function WinHttpSetTimeouts(handle as ptr, resolveMs as i32, connectMs as i32, sendMs as i32, receiveMs as i32) from "winhttp.dll" returns bool` |
| [app.version.APP_VERSION](File-src-app-version-ml-1578317913.md#constant-constant-app-version-app-version-const-app-version-1-5-1-src-app-version-ml-900906507) | `constant` | `const APP_VERSION = "1.5.1"` |
| [app.version.REPOSITORY](File-src-app-version-ml-1578317913.md#constant-constant-app-version-repository-const-repository-minilangproject-minisecuresshclient-src-app-version-ml-1619441850) | `constant` | `const REPOSITORY = "MiniLangProject/MiniSecureSSHClient"` |
| [crypto.cngfile.aesCbc](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-aescbc-function-aescbc-encrypting-key-iv-input-src-crypto-cngfile-ml-1667159782) | `function` | `function aesCbc(encrypting, key, iv, input)` |
| [crypto.cngfile.hmacSha1](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-hmacsha1-function-hmacsha1-key-data-src-crypto-cngfile-ml-1066354570) | `function` | `function hmacSha1(key, data)` |
| [crypto.cngfile.pbkdf2](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-pbkdf2-function-pbkdf2-hashname-password-salt-iterations-length-src-crypto-cngfile-ml-1286113613) | `function` | `function pbkdf2(hashName, password, salt, iterations, length)` |
| [crypto.cngfile.rsaSignPkcs1](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-rsasignpkcs1-function-rsasignpkcs1-n-e-d-p-q-dp-dq-qinv-digest-hashname-src-crypto-cngfile-ml-1603142781) | `function` | `function rsaSignPkcs1(n, e, d, p, q, dp, dq, qinv, digest, hashName)` |
| [crypto.cngfile.sha1](File-src-crypto-cngfile-ml-2092990283.md#function-function-crypto-cngfile-sha1-function-sha1-data-src-crypto-cngfile-ml-2010923955) | `function` | `function sha1(data)` |
| [crypto.der.bitString](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-bitstring-function-bitstring-r-src-crypto-der-ml-1301422751) | `function` | `function bitString(r)` |
| [crypto.der.context](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-context-function-context-r-number-src-crypto-der-ml-2045708410) | `function` | `function context(r, number)` |
| [crypto.der.expect](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-expect-function-expect-r-tag-src-crypto-der-ml-691760249) | `function` | `function expect(r, tag)` |
| [crypto.der.integer](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-integer-function-integer-r-src-crypto-der-ml-1835869575) | `function` | `function integer(r)` |
| [crypto.der.nullValue](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-nullvalue-function-nullvalue-r-src-crypto-der-ml-1012478403) | `function` | `function nullValue(r)` |
| [crypto.der.octetString](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-octetstring-function-octetstring-r-src-crypto-der-ml-1199664899) | `function` | `function octetString(r)` |
| [crypto.der.oid](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-oid-function-oid-r-src-crypto-der-ml-987017355) | `function` | `function oid(r)` |
| [crypto.der.oidEncode](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-oidencode-function-oidencode-text-src-crypto-der-ml-100926310) | `function` | `function oidEncode(text)` |
| [crypto.der.peekTag](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-peektag-function-peektag-r-src-crypto-der-ml-678666089) | `function` | `function peekTag(r)` |
| [crypto.der.read](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-read-function-read-r-src-crypto-der-ml-1195609211) | `function` | `function read(r)` |
| [crypto.der.reader](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-reader-function-reader-data-src-crypto-der-ml-1791886163) | `function` | `function reader(data)` |
| [crypto.der.Reader](Type-crypto-der-reader-556179058.md) | `struct` | `struct Reader` |
| [crypto.der.Reader.data](Type-crypto-der-reader-556179058.md#field-field-crypto-der-reader-data-data-src-crypto-der-ml-1398320231) | `field` | `data` |
| [crypto.der.Reader.pos](Type-crypto-der-reader-556179058.md#field-field-crypto-der-reader-pos-pos-src-crypto-der-ml-1337751899) | `field` | `pos` |
| [crypto.der.remaining](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-remaining-function-remaining-r-src-crypto-der-ml-1523447475) | `function` | `function remaining(r)` |
| [crypto.der.sequence](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-sequence-function-sequence-r-src-crypto-der-ml-1900386435) | `function` | `function sequence(r)` |
| [crypto.der.writeBitString](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writebitstring-function-writebitstring-raw-src-crypto-der-ml-818709723) | `function` | `function writeBitString(raw)` |
| [crypto.der.writeContext](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writecontext-function-writecontext-number-content-src-crypto-der-ml-132958879) | `function` | `function writeContext(number, content)` |
| [crypto.der.writeContextPrimitive](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writecontextprimitive-function-writecontextprimitive-number-content-src-crypto-der-ml-1774341961) | `function` | `function writeContextPrimitive(number, content)` |
| [crypto.der.writeInteger](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writeinteger-function-writeinteger-raw-src-crypto-der-ml-289260987) | `function` | `function writeInteger(raw)` |
| [crypto.der.writeNull](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writenull-function-writenull-src-crypto-der-ml-1468740935) | `function` | `function writeNull()` |
| [crypto.der.writeOctetString](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writeoctetstring-function-writeoctetstring-raw-src-crypto-der-ml-1439165519) | `function` | `function writeOctetString(raw)` |
| [crypto.der.writeSequence](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writesequence-function-writesequence-content-src-crypto-der-ml-260902406) | `function` | `function writeSequence(content)` |
| [crypto.der.writeTlv](File-src-crypto-der-ml-1978921390.md#function-function-crypto-der-writetlv-function-writetlv-tag-content-src-crypto-der-ml-1218438128) | `function` | `function writeTlv(tag, content)` |
| [crypto.gcm._lock](File-src-crypto-gcm-ml-1817441504.md#global-global-crypto-gcm-lock-lock-src-crypto-gcm-ml-1648063875) | `global` | `_lock` |
| [crypto.gcm.open](File-src-crypto-gcm-ml-1817441504.md#function-function-crypto-gcm-open-function-open-key-nonce-sealed-aad-taglength-src-crypto-gcm-ml-360975787) | `function` | `function open(key, nonce, sealed, aad, tagLength)` |
| [crypto.gcm.seal](File-src-crypto-gcm-ml-1817441504.md#function-function-crypto-gcm-seal-function-seal-key-nonce-plaintext-aad-taglength-src-crypto-gcm-ml-1133794492) | `function` | `function seal(key, nonce, plaintext, aad, tagLength)` |
| [crypto.pem.Block](Type-crypto-pem-block-1495422235.md) | `struct` | `struct Block` |
| [crypto.pem.Block.body](Type-crypto-pem-block-1495422235.md#field-field-crypto-pem-block-body-body-src-crypto-pem-ml-629942145) | `field` | `body` |
| [crypto.pem.Block.headers](Type-crypto-pem-block-1495422235.md#field-field-crypto-pem-block-headers-headers-src-crypto-pem-ml-878663249) | `field` | `headers` |
| [crypto.pem.Block.label](Type-crypto-pem-block-1495422235.md#field-field-crypto-pem-block-label-label-src-crypto-pem-ml-2060305169) | `field` | `label` |
| [crypto.pem.legacyEncrypted](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-legacyencrypted-function-legacyencrypted-block-src-crypto-pem-ml-1020206370) | `function` | `function legacyEncrypted(block)` |
| [crypto.pem.parse](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-parse-function-parse-text-src-crypto-pem-ml-590265064) | `function` | `function parse(text)` |
| [crypto.pem.render](File-src-crypto-pem-ml-1631329257.md#function-function-crypto-pem-render-function-render-label-body-src-crypto-pem-ml-786863197) | `function` | `function render(label, body)` |
| [crypto.pfx.importKey](File-src-crypto-pfx-ml-764567697.md#function-function-crypto-pfx-importkey-function-importkey-data-password-src-crypto-pfx-ml-1917484184) | `function` | `function importKey(data, password)` |
| [crypto.pfx.isPfx](File-src-crypto-pfx-ml-764567697.md#function-function-crypto-pfx-ispfx-function-ispfx-data-src-crypto-pfx-ml-318728227) | `function` | `function isPfx(data)` |
| [i18n._catalogues](File-src-i18n-ml-1091605221.md#global-global-i18n-catalogues-catalogues-src-i18n-ml-1722662456) | `global` | `_catalogues` |
| [i18n._dir](File-src-i18n-ml-1091605221.md#global-global-i18n-dir-dir-src-i18n-ml-1794352888) | `global` | `_dir` |
| [i18n._fallback](File-src-i18n-ml-1091605221.md#global-global-i18n-fallback-fallback-src-i18n-ml-2077238028) | `global` | `_fallback` |
| [i18n._language](File-src-i18n-ml-1091605221.md#global-global-i18n-language-language-src-i18n-ml-810092040) | `global` | `_language` |
| [i18n._strings](File-src-i18n-ml-1091605221.md#global-global-i18n-strings-strings-src-i18n-ml-74941294) | `global` | `_strings` |
| [i18n.available](File-src-i18n-ml-1091605221.md#function-function-i18n-available-function-available-src-i18n-ml-679597786) | `function` | `function available()` |
| [i18n.DEFAULT_LANGUAGE](File-src-i18n-ml-1091605221.md#constant-constant-i18n-default-language-const-default-language-de-src-i18n-ml-1268801224) | `constant` | `const DEFAULT_LANGUAGE = "de"` |
| [i18n.directory](File-src-i18n-ml-1091605221.md#function-function-i18n-directory-function-directory-src-i18n-ml-799138298) | `function` | `function directory()` |
| [i18n.DIRECTORY_NAME](File-src-i18n-ml-1091605221.md#constant-constant-i18n-directory-name-const-directory-name-lang-src-i18n-ml-1045173091) | `constant` | `const DIRECTORY_NAME = "lang"` |
| [i18n.f1](File-src-i18n-ml-1091605221.md#function-function-i18n-f1-function-f1-key-a-src-i18n-ml-55336410) | `function` | `function f1(key, a)` |
| [i18n.f2](File-src-i18n-ml-1091605221.md#function-function-i18n-f2-function-f2-key-a-b-src-i18n-ml-1594546310) | `function` | `function f2(key, a, b)` |
| [i18n.f3](File-src-i18n-ml-1091605221.md#function-function-i18n-f3-function-f3-key-a-b-c-src-i18n-ml-1556276331) | `function` | `function f3(key, a, b, c)` |
| [i18n.f4](File-src-i18n-ml-1091605221.md#function-function-i18n-f4-function-f4-key-a-b-c-d-src-i18n-ml-1424824683) | `function` | `function f4(key, a, b, c, d)` |
| [i18n.FALLBACK_LANGUAGE](File-src-i18n-ml-1091605221.md#constant-constant-i18n-fallback-language-const-fallback-language-en-src-i18n-ml-1700963522) | `constant` | `const FALLBACK_LANGUAGE = "en"` |
| [i18n.fill](File-src-i18n-ml-1091605221.md#function-function-i18n-fill-function-fill-template-values-src-i18n-ml-205047948) | `function` | `function fill(template, values)` |
| [i18n.has](File-src-i18n-ml-1091605221.md#function-function-i18n-has-function-has-key-src-i18n-ml-389098303) | `function` | `function has(key)` |
| [i18n.init](File-src-i18n-ml-1091605221.md#function-function-i18n-init-function-init-directory-src-i18n-ml-1174240624) | `function` | `function init(directory = "")` |
| [i18n.keysOf](File-src-i18n-ml-1091605221.md#function-function-i18n-keysof-function-keysof-code-src-i18n-ml-1519286211) | `function` | `function keysOf(code)` |
| [i18n.language](File-src-i18n-ml-1091605221.md#function-function-i18n-language-function-language-src-i18n-ml-310442464) | `function` | `function language()` |
| [i18n.languageName](File-src-i18n-ml-1091605221.md#function-function-i18n-languagename-function-languagename-code-src-i18n-ml-1330956871) | `function` | `function languageName(code)` |
| [i18n.languages](File-src-i18n-ml-1091605221.md#function-function-i18n-languages-function-languages-src-i18n-ml-877307970) | `function` | `function languages()` |
| [i18n.load](File-src-i18n-ml-1091605221.md#function-function-i18n-load-function-load-directory-src-i18n-ml-760415600) | `function` | `function load(directory = "")` |
| [i18n.saveCode](File-src-i18n-ml-1091605221.md#function-function-i18n-savecode-function-savecode-code-src-i18n-ml-1472943139) | `function` | `function saveCode(code)` |
| [i18n.setLanguage](File-src-i18n-ml-1091605221.md#function-function-i18n-setlanguage-function-setlanguage-code-src-i18n-ml-582711599) | `function` | `function setLanguage(code)` |
| [i18n.storedCode](File-src-i18n-ml-1091605221.md#function-function-i18n-storedcode-function-storedcode-src-i18n-ml-1166483496) | `function` | `function storedCode()` |
| [i18n.t](File-src-i18n-ml-1091605221.md#function-function-i18n-t-function-t-key-src-i18n-ml-1853172167) | `function` | `function t(key)` |
| [log.passwordchange._checkLog](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-checklog-function-checklog-v-id-path-src-log-passwordchange-ml-1350936307) | `function` | `function _checkLog(v, id, path)` |
| [log.passwordchange._commit](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-commit-function-commit-v-directory-plan-src-log-passwordchange-ml-225691287) | `function` | `function _commit(v, directory, plan)` |
| [log.passwordchange._logPath](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-logpath-function-logpath-directory-id-src-log-passwordchange-ml-629120783) | `function` | `function _logPath(directory, id)` |
| [log.passwordchange._stage](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-stage-function-stage-v-directory-plan-src-log-passwordchange-ml-645963123) | `function` | `function _stage(v, directory, plan)` |
| [log.passwordchange.change](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-change-function-change-v-directory-current-fresh-src-log-passwordchange-ml-523019483) | `function` | `function change(v, directory, current, fresh)` |
| [log.passwordchange.recover](File-src-log-passwordchange-ml-855080747.md#function-function-log-passwordchange-recover-function-recover-v-directory-src-log-passwordchange-ml-1308621122) | `function` | `function recover(v, directory)` |
| [log.sessionlog._readFrame](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-readframe-function-readframe-reader-src-log-sessionlog-ml-1220769444) | `function` | `function _readFrame(reader)` |
| [log.sessionlog._rewrite](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rewrite-function-rewrite-reader-output-newkey-src-log-sessionlog-ml-1316926216) | `function` | `function _rewrite(reader, output, newKey)` |
| [log.sessionlog._sealFrame](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-sealframe-function-sealframe-key-aad-plaintext-src-log-sessionlog-ml-580083497) | `function` | `function _sealFrame(key, aad, plaintext)` |
| [log.sessionlog.append](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-append-function-append-log-kind-text-src-log-sessionlog-ml-1311804390) | `function` | `function append(log, kind, text)` |
| [log.sessionlog.close](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-close-function-close-log-src-log-sessionlog-ml-753011337) | `function` | `function close(log)` |
| [log.sessionlog.closeReader](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-closereader-function-closereader-reader-src-log-sessionlog-ml-1575429446) | `function` | `function closeReader(reader)` |
| [log.sessionlog.Entry](Type-log-sessionlog-entry-2080641261.md) | `struct` | `struct Entry` |
| [log.sessionlog.Entry.atMillis](Type-log-sessionlog-entry-2080641261.md#field-field-log-sessionlog-entry-atmillis-atmillis-src-log-sessionlog-ml-1745916410) | `field` | `atMillis` |
| [log.sessionlog.Entry.kind](Type-log-sessionlog-entry-2080641261.md#field-field-log-sessionlog-entry-kind-kind-src-log-sessionlog-ml-1965306336) | `field` | `kind` |
| [log.sessionlog.Entry.text](Type-log-sessionlog-entry-2080641261.md#field-field-log-sessionlog-entry-text-text-src-log-sessionlog-ml-1023997890) | `field` | `text` |
| [log.sessionlog.MAX_LEGACY_ENTRY_BYTES](File-src-log-sessionlog-ml-149548410.md#constant-constant-log-sessionlog-max-legacy-entry-bytes-const-max-legacy-entry-bytes-4-max-entry-bytes-src-log-sessionlog-ml-2146551147) | `constant` | `const MAX_LEGACY_ENTRY_BYTES = 4 * MAX_ENTRY_BYTES` |
| [log.sessionlog.nextEntry](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-nextentry-function-nextentry-reader-src-log-sessionlog-ml-817530934) | `function` | `function nextEntry(reader)` |
| [log.sessionlog.open](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-open-function-open-v-sessionid-path-src-log-sessionlog-ml-105102693) | `function` | `function open(v, sessionId, path)` |
| [log.sessionlog.openReader](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-openreader-function-openreader-v-sessionid-path-src-log-sessionlog-ml-822703773) | `function` | `function openReader(v, sessionId, path)` |
| [log.sessionlog.read](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-read-function-read-v-sessionid-path-src-log-sessionlog-ml-1250748361) | `function` | `function read(v, sessionId, path)` |
| [log.sessionlog.Reader](Type-log-sessionlog-reader-1996251132.md) | `struct` | `struct Reader` |
| [log.sessionlog.Reader.aad](Type-log-sessionlog-reader-1996251132.md#field-field-log-sessionlog-reader-aad-aad-src-log-sessionlog-ml-592323949) | `field` | `aad` |
| [log.sessionlog.Reader.input](Type-log-sessionlog-reader-1996251132.md#field-field-log-sessionlog-reader-input-input-src-log-sessionlog-ml-871960113) | `field` | `input` |
| [log.sessionlog.Reader.key](Type-log-sessionlog-reader-1996251132.md#field-field-log-sessionlog-reader-key-key-src-log-sessionlog-ml-1865650841) | `field` | `key` |
| [log.sessionlog.Reader.offset](Type-log-sessionlog-reader-1996251132.md#field-field-log-sessionlog-reader-offset-offset-src-log-sessionlog-ml-926940995) | `field` | `offset` |
| [log.sessionlog.rekey](File-src-log-sessionlog-ml-149548410.md#function-function-log-sessionlog-rekey-function-rekey-v-sessionid-path-outpath-newmasterkey-newsalt-src-log-sessionlog-ml-356373459) | `function` | `function rekey(v, sessionId, path, outPath, newMasterKey, newSalt)` |
| [log.sessionlog.SessionLog](Type-log-sessionlog-sessionlog-1652706553.md) | `struct` | `struct SessionLog` |
| [log.sessionlog.SessionLog.key](Type-log-sessionlog-sessionlog-1652706553.md#field-field-log-sessionlog-sessionlog-key-key-src-log-sessionlog-ml-340558900) | `field` | `key` |
| [log.sessionlog.SessionLog.path](Type-log-sessionlog-sessionlog-1652706553.md#field-field-log-sessionlog-sessionlog-path-path-src-log-sessionlog-ml-1525784278) | `field` | `path` |
| [log.sessionlog.SessionLog.sessionId](Type-log-sessionlog-sessionlog-1652706553.md#field-field-log-sessionlog-sessionlog-sessionid-sessionid-src-log-sessionlog-ml-813428860) | `field` | `sessionId` |
| [mcp.http._decimal](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-decimal-function-decimal-value-src-mcp-http-ml-1463507184) | `function` | `function _decimal(value)` |
| [mcp.http._error](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-error-function-error-message-src-mcp-http-ml-1328613718) | `function` | `function _error(message)` |
| [mcp.http._header](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-header-function-header-lines-name-src-mcp-http-ml-908380883) | `function` | `function _header(lines, name)` |
| [mcp.http._readRequest](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-readrequest-function-readrequest-sock-port-src-mcp-http-ml-1136075276) | `function` | `function _readRequest(sock, port)` |
| [mcp.http._reserveGeneration](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-reservegeneration-function-reservegeneration-server-src-mcp-http-ml-1119911296) | `function` | `function _reserveGeneration(server)` |
| [mcp.http._respond](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-respond-function-respond-sock-code-reason-body-contenttype-application-json-sessiontoken-src-mcp-http-ml-268803029) | `function` | `function _respond(sock, code, reason, body, contentType = "application/json", sessionToken = "")` |
| [mcp.http._running](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-running-function-running-server-src-mcp-http-ml-1063146552) | `function` | `function _running(server)` |
| [mcp.http._serve](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-serve-function-serve-server-src-mcp-http-ml-1268038552) | `function` | `function _serve(server)` |
| [mcp.http._session](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-session-function-session-server-src-mcp-http-ml-1984269932) | `function` | `function _session(server)` |
| [mcp.http._setRunning](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-setrunning-function-setrunning-server-value-src-mcp-http-ml-1256962363) | `function` | `function _setRunning(server, value)` |
| [mcp.http._tokenFor](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-tokenfor-function-tokenfor-server-generation-src-mcp-http-ml-1402702444) | `function` | `function _tokenFor(server, generation)` |
| [mcp.http.active](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-active-function-active-server-generation-src-mcp-http-ml-1240877706) | `function` | `function active(server, generation)` |
| [mcp.http.authorize](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-authorize-function-authorize-server-generation-src-mcp-http-ml-30539976) | `function` | `function authorize(server, generation)` |
| [mcp.http.DEADLINE_MS](File-src-mcp-http-ml-1663551526.md#constant-constant-mcp-http-deadline-ms-const-deadline-ms-180000-src-mcp-http-ml-1575784235) | `constant` | `const DEADLINE_MS = 180000` |
| [mcp.http.MAX_BODY](File-src-mcp-http-ml-1663551526.md#constant-constant-mcp-http-max-body-const-max-body-65536-src-mcp-http-ml-737982553) | `constant` | `const MAX_BODY = 65536` |
| [mcp.http.MAX_HEADER](File-src-mcp-http-ml-1663551526.md#constant-constant-mcp-http-max-header-const-max-header-8192-src-mcp-http-ml-1788314748) | `constant` | `const MAX_HEADER = 8192` |
| [mcp.http.PATH](File-src-mcp-http-ml-1663551526.md#constant-constant-mcp-http-path-const-path-mcp-src-mcp-http-ml-783100359) | `constant` | `const PATH = "/mcp"` |
| [mcp.http.PORT](File-src-mcp-http-ml-1663551526.md#constant-constant-mcp-http-port-const-port-42871-src-mcp-http-ml-427112062) | `constant` | `const PORT = 42871` |
| [mcp.http.Request](Type-mcp-http-request-1916101252.md) | `struct` | `struct Request` |
| [mcp.http.Request.client](Type-mcp-http-request-1916101252.md#field-field-mcp-http-request-client-client-src-mcp-http-ml-144063487) | `field` | `client` |
| [mcp.http.Request.deadline](Type-mcp-http-request-1916101252.md#field-field-mcp-http-request-deadline-deadline-src-mcp-http-ml-1697327649) | `field` | `deadline` |
| [mcp.http.Request.generation](Type-mcp-http-request-1916101252.md#field-field-mcp-http-request-generation-generation-src-mcp-http-ml-768872345) | `field` | `generation` |
| [mcp.http.Request.line](Type-mcp-http-request-1916101252.md#field-field-mcp-http-request-line-line-src-mcp-http-ml-753731969) | `field` | `line` |
| [mcp.http.Request.reply](Type-mcp-http-request-1916101252.md#field-field-mcp-http-request-reply-reply-src-mcp-http-ml-1059888669) | `field` | `reply` |
| [mcp.http.respond](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-respond-function-respond-request-answer-src-mcp-http-ml-1610798320) | `function` | `function respond(request, answer)` |
| [mcp.http.serveLoop](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-serveloop-function-serveloop-server-src-mcp-http-ml-429644902) | `function` | `function serveLoop(server)` |
| [mcp.http.Server](Type-mcp-http-server-676007384.md) | `struct` | `struct Server` |
| [mcp.http.Server.generation](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-generation-generation-src-mcp-http-ml-1934075433) | `field` | `generation` |
| [mcp.http.Server.listener](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-listener-listener-src-mcp-http-ml-64497185) | `field` | `listener` |
| [mcp.http.Server.lock](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-lock-lock-src-mcp-http-ml-1964331599) | `field` | `lock` |
| [mcp.http.Server.nextGeneration](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-nextgeneration-nextgeneration-src-mcp-http-ml-1522063043) | `field` | `nextGeneration` |
| [mcp.http.Server.port](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-port-port-src-mcp-http-ml-1489057899) | `field` | `port` |
| [mcp.http.Server.requests](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-requests-requests-src-mcp-http-ml-2066614849) | `field` | `requests` |
| [mcp.http.Server.running](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-running-running-src-mcp-http-ml-851154645) | `field` | `running` |
| [mcp.http.Server.thread](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-thread-thread-src-mcp-http-ml-364328673) | `field` | `thread` |
| [mcp.http.Server.token](Type-mcp-http-server-676007384.md#field-field-mcp-http-server-token-token-src-mcp-http-ml-840752177) | `field` | `token` |
| [mcp.http.start](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-start-function-start-port-port-src-mcp-http-ml-749013506) | `function` | `function start(port = PORT)` |
| [mcp.http.stop](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-stop-function-stop-server-src-mcp-http-ml-1059502456) | `function` | `function stop(server)` |
| [mcp.http.take](File-src-mcp-http-ml-1663551526.md#function-function-mcp-http-take-function-take-server-src-mcp-http-ml-133672708) | `function` | `function take(server)` |
| [mcp.protocol.argumentInt](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumentint-function-argumentint-call-key-fallback-src-mcp-protocol-ml-1669222584) | `function` | `function argumentInt(call, key, fallback)` |
| [mcp.protocol.argumentText](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-argumenttext-function-argumenttext-call-key-src-mcp-protocol-ml-325645118) | `function` | `function argumentText(call, key)` |
| [mcp.protocol.Call](Type-mcp-protocol-call-538405463.md) | `struct` | `struct Call` |
| [mcp.protocol.Call.arguments](Type-mcp-protocol-call-538405463.md#field-field-mcp-protocol-call-arguments-arguments-src-mcp-protocol-ml-65760362) | `field` | `arguments` |
| [mcp.protocol.Call.id](Type-mcp-protocol-call-538405463.md#field-field-mcp-protocol-call-id-id-src-mcp-protocol-ml-623357012) | `field` | `id` |
| [mcp.protocol.Call.method](Type-mcp-protocol-call-538405463.md#field-field-mcp-protocol-call-method-method-src-mcp-protocol-ml-1522610420) | `field` | `method` |
| [mcp.protocol.Call.name](Type-mcp-protocol-call-538405463.md#field-field-mcp-protocol-call-name-name-src-mcp-protocol-ml-425962888) | `field` | `name` |
| [mcp.protocol.failure](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-failure-function-failure-id-code-message-src-mcp-protocol-ml-1039291810) | `function` | `function failure(id, code, message)` |
| [mcp.protocol.initializeResult](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-initializeresult-function-initializeresult-src-mcp-protocol-ml-756946157) | `function` | `function initializeResult()` |
| [mcp.protocol.INTERNAL_ERROR](File-src-mcp-protocol-ml-2110800522.md#constant-constant-mcp-protocol-internal-error-const-internal-error-32603-src-mcp-protocol-ml-1373684009) | `constant` | `const INTERNAL_ERROR = -32603` |
| [mcp.protocol.METHOD_NOT_FOUND](File-src-mcp-protocol-ml-2110800522.md#constant-constant-mcp-protocol-method-not-found-const-method-not-found-32601-src-mcp-protocol-ml-177737343) | `constant` | `const METHOD_NOT_FOUND = -32601` |
| [mcp.protocol.ok](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-ok-function-ok-id-result-src-mcp-protocol-ml-706142269) | `function` | `function ok(id, result)` |
| [mcp.protocol.parse](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-parse-function-parse-line-src-mcp-protocol-ml-181401385) | `function` | `function parse(line)` |
| [mcp.protocol.PARSE_ERROR](File-src-mcp-protocol-ml-2110800522.md#constant-constant-mcp-protocol-parse-error-const-parse-error-32700-src-mcp-protocol-ml-393093537) | `constant` | `const PARSE_ERROR = -32700` |
| [mcp.protocol.tabAllows](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-taballows-function-taballows-mode-grantgeneration-activegeneration-writing-src-mcp-protocol-ml-386265202) | `function` | `function tabAllows(mode, grantGeneration, activeGeneration, writing)` |
| [mcp.protocol.textResult](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-textresult-function-textresult-text-iserror-src-mcp-protocol-ml-334853958) | `function` | `function textResult(text, isError)` |
| [mcp.protocol.tools](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-tools-function-tools-src-mcp-protocol-ml-845819639) | `function` | `function tools()` |
| [mcp.protocol.toolsResult](File-src-mcp-protocol-ml-2110800522.md#function-function-mcp-protocol-toolsresult-function-toolsresult-src-mcp-protocol-ml-1505917473) | `function` | `function toolsResult()` |
| [ssh.agent._algorithm](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-algorithm-function-algorithm-blob-src-ssh-agent-ml-2115946678) | `function` | `function _algorithm(blob)` |
| [ssh.agent._all](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-all-function-all-handle-buffer-writing-src-ssh-agent-ml-882852085) | `function` | `function _all(handle, buffer, writing)` |
| [ssh.agent._error](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-error-function-error-message-src-ssh-agent-ml-1638237418) | `function` | `function _error(message)` |
| [ssh.agent._exchange](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-exchange-function-exchange-payload-src-ssh-agent-ml-307070527) | `function` | `function _exchange(payload)` |
| [ssh.agent._request](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-request-function-request-handle-payload-src-ssh-agent-ml-6082585) | `function` | `function _request(handle, payload)` |
| [ssh.agent.find](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-find-function-find-fingerprint-src-ssh-agent-ml-698100777) | `function` | `function find(fingerprint)` |
| [ssh.agent.identities](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-identities-function-identities-src-ssh-agent-ml-857458437) | `function` | `function identities()` |
| [ssh.agent.IDENTITIES_ANSWER](File-src-ssh-agent-ml-307366409.md#constant-constant-ssh-agent-identities-answer-const-identities-answer-12-src-ssh-agent-ml-1433215761) | `constant` | `const IDENTITIES_ANSWER = 12` |
| [ssh.agent.Identity](Type-ssh-agent-identity-1235839298.md) | `struct` | `struct Identity` |
| [ssh.agent.Identity.algorithm](Type-ssh-agent-identity-1235839298.md#field-field-ssh-agent-identity-algorithm-algorithm-src-ssh-agent-ml-1964891842) | `field` | `algorithm` |
| [ssh.agent.Identity.blob](Type-ssh-agent-identity-1235839298.md#field-field-ssh-agent-identity-blob-blob-src-ssh-agent-ml-1618741588) | `field` | `blob` |
| [ssh.agent.Identity.comment](Type-ssh-agent-identity-1235839298.md#field-field-ssh-agent-identity-comment-comment-src-ssh-agent-ml-749500446) | `field` | `comment` |
| [ssh.agent.Identity.fingerprint](Type-ssh-agent-identity-1235839298.md#field-field-ssh-agent-identity-fingerprint-fingerprint-src-ssh-agent-ml-1777715354) | `field` | `fingerprint` |
| [ssh.agent.MAX_FRAME](File-src-ssh-agent-ml-307366409.md#constant-constant-ssh-agent-max-frame-const-max-frame-262144-src-ssh-agent-ml-595289183) | `constant` | `const MAX_FRAME = 262144` |
| [ssh.agent.MAX_IDENTITIES](File-src-ssh-agent-ml-307366409.md#constant-constant-ssh-agent-max-identities-const-max-identities-512-src-ssh-agent-ml-128639404) | `constant` | `const MAX_IDENTITIES = 512` |
| [ssh.agent.REQUEST_IDENTITIES](File-src-ssh-agent-ml-307366409.md#constant-constant-ssh-agent-request-identities-const-request-identities-11-src-ssh-agent-ml-1111985660) | `constant` | `const REQUEST_IDENTITIES = 11` |
| [ssh.agent.sign](File-src-ssh-agent-ml-307366409.md#function-function-ssh-agent-sign-function-sign-identity-authrequest-src-ssh-agent-ml-427663248) | `function` | `function sign(identity, authRequest)` |
| [ssh.agent.SIGN_REQUEST](File-src-ssh-agent-ml-307366409.md#constant-constant-ssh-agent-sign-request-const-sign-request-13-src-ssh-agent-ml-1373457788) | `constant` | `const SIGN_REQUEST = 13` |
| [ssh.agent.SIGN_RESPONSE](File-src-ssh-agent-ml-307366409.md#constant-constant-ssh-agent-sign-response-const-sign-response-14-src-ssh-agent-ml-1291194631) | `constant` | `const SIGN_RESPONSE = 14` |
| [ssh.agentio._cancel](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-cancel-extern-function-cancel-handle-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-cancelioex-returns-bool-src-ssh-agentio-ml-1391701101) | `extern_function` | `extern function _cancel(handle as ptr, overlapped as bytes) from "kernel32.dll" symbol "CancelIoEx" returns bool` |
| [ssh.agentio._closeHandle](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-closehandle-extern-function-closehandle-handle-as-ptr-from-kernel32-dll-symbol-closehandle-returns-bool-src-ssh-agentio-ml-1794231911) | `extern_function` | `extern function _closeHandle(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool` |
| [ssh.agentio._createEvent](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-createevent-extern-function-createevent-security-as-ptr-manualreset-as-bool-signaled-as-bool-name-as-ptr-from-kernel32-dll-symbol-createeventw-returns-ptr-src-ssh-agentio-ml-1378704403) | `extern_function` | `extern function _createEvent(security as ptr, manualReset as bool, signaled as bool, name as ptr) from "kernel32.dll" symbol "CreateEventW" returns ptr` |
| [ssh.agentio._error](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-error-function-error-message-src-ssh-agentio-ml-783919450) | `function` | `function _error(message)` |
| [ssh.agentio._lastError](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-lasterror-extern-function-lasterror-from-kernel32-dll-symbol-getlasterror-returns-u32-src-ssh-agentio-ml-993765165) | `extern_function` | `extern function _lastError() from "kernel32.dll" symbol "GetLastError" returns u32` |
| [ssh.agentio._pipeOpen](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-pipeopen-extern-function-pipeopen-path-as-wstr-access-as-u32-share-as-u32-security-as-ptr-mode-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-symbol-createfilew-returns-ptr-src-ssh-agentio-ml-552043136) | `extern_function` | `extern function _pipeOpen(path as wstr, access as u32, share as u32, security as ptr, mode as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr` |
| [ssh.agentio._read](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-read-extern-function-read-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-readfile-returns-bool-src-ssh-agentio-ml-572262259) | `extern_function` | `extern function _read(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "ReadFile" returns bool` |
| [ssh.agentio._result](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-result-extern-function-result-handle-as-ptr-overlapped-as-bytes-count-as-bytes-wait-as-bool-from-kernel32-dll-symbol-getoverlappedresult-returns-bool-src-ssh-agentio-ml-1710529798) | `extern_function` | `extern function _result(handle as ptr, overlapped as bytes, count as bytes, wait as bool) from "kernel32.dll" symbol "GetOverlappedResult" returns bool` |
| [ssh.agentio._wait](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-wait-extern-function-wait-handle-as-ptr-milliseconds-as-u32-from-kernel32-dll-symbol-waitforsingleobject-returns-u32-src-ssh-agentio-ml-477909130) | `extern_function` | `extern function _wait(handle as ptr, milliseconds as u32) from "kernel32.dll" symbol "WaitForSingleObject" returns u32` |
| [ssh.agentio._waitPipe](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-waitpipe-extern-function-waitpipe-path-as-wstr-milliseconds-as-u32-from-kernel32-dll-symbol-waitnamedpipew-returns-bool-src-ssh-agentio-ml-166224581) | `extern_function` | `extern function _waitPipe(path as wstr, milliseconds as u32) from "kernel32.dll" symbol "WaitNamedPipeW" returns bool` |
| [ssh.agentio._write](File-src-ssh-agentio-ml-1737395705.md#extern_function-extern-function-ssh-agentio-write-extern-function-write-handle-as-ptr-buffer-as-ptr-length-as-u32-count-as-ptr-overlapped-as-bytes-from-kernel32-dll-symbol-writefile-returns-bool-src-ssh-agentio-ml-2117119966) | `extern_function` | `extern function _write(handle as ptr, buffer as ptr, length as u32, count as ptr, overlapped as bytes) from "kernel32.dll" symbol "WriteFile" returns bool` |
| [ssh.agentio.close](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-close-function-close-handle-src-ssh-agentio-ml-839533091) | `function` | `function close(handle)` |
| [ssh.agentio.ERROR_IO_PENDING](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-error-io-pending-const-error-io-pending-997-src-ssh-agentio-ml-1881227345) | `constant` | `const ERROR_IO_PENDING = 997` |
| [ssh.agentio.ERROR_PIPE_BUSY](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-error-pipe-busy-const-error-pipe-busy-231-src-ssh-agentio-ml-195237338) | `constant` | `const ERROR_PIPE_BUSY = 231` |
| [ssh.agentio.IO_TIMEOUT](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-io-timeout-const-io-timeout-15000-src-ssh-agentio-ml-1854852032) | `constant` | `const IO_TIMEOUT = 15000` |
| [ssh.agentio.open](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-open-function-open-src-ssh-agentio-ml-1485675881) | `function` | `function open()` |
| [ssh.agentio.OPENSSH_PIPE](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-openssh-pipe-const-openssh-pipe-pipe-prefix-openssh-ssh-agent-src-ssh-agentio-ml-1357375089) | `constant` | `const OPENSSH_PIPE = PIPE_PREFIX + "openssh-ssh-agent"` |
| [ssh.agentio.PIPE_ACCESS](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-pipe-access-const-pipe-access-3221225472-src-ssh-agentio-ml-393508836) | `constant` | `const PIPE_ACCESS = 3221225472` |
| [ssh.agentio.PIPE_FLAGS](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-pipe-flags-const-pipe-flags-1074855936-src-ssh-agentio-ml-63055520) | `constant` | `const PIPE_FLAGS = 1074855936` |
| [ssh.agentio.PIPE_PREFIX](File-src-ssh-agentio-ml-1737395705.md#constant-constant-ssh-agentio-pipe-prefix-const-pipe-prefix-pipe-src-ssh-agentio-ml-488124910) | `constant` | `const PIPE_PREFIX = "\\\\\\\\.\\\\pipe\\\\"` |
| [ssh.agentio.transfer](File-src-ssh-agentio-ml-1737395705.md#function-function-ssh-agentio-transfer-function-transfer-handle-data-offset-length-writing-src-ssh-agentio-ml-1393536034) | `function` | `function transfer(handle, data, offset, length, writing)` |
| [ssh.auth._publicKeyProbe](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-publickeyprobe-function-publickeyprobe-t-user-algorithm-keyblob-src-ssh-auth-ml-922973949) | `function` | `function _publicKeyProbe(t, user, algorithm, keyBlob)` |
| [ssh.auth._sendSigned](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-sendsigned-function-sendsigned-t-user-algorithm-keyblob-signatureblob-src-ssh-auth-ml-827749852) | `function` | `function _sendSigned(t, user, algorithm, keyBlob, signatureBlob)` |
| [ssh.auth.agentLogin](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-agentlogin-function-agentlogin-t-user-fingerprint-src-ssh-auth-ml-2115848038) | `function` | `function agentLogin(t, user, fingerprint)` |
| [ssh.auth.Attempt](Type-ssh-auth-attempt-356647416.md) | `struct` | `struct Attempt` |
| [ssh.auth.Attempt.message](Type-ssh-auth-attempt-356647416.md#field-field-ssh-auth-attempt-message-message-src-ssh-auth-ml-1547466453) | `field` | `message` |
| [ssh.auth.Attempt.methods](Type-ssh-auth-attempt-356647416.md#field-field-ssh-auth-attempt-methods-methods-src-ssh-auth-ml-1549845105) | `field` | `methods` |
| [ssh.auth.Attempt.success](Type-ssh-auth-attempt-356647416.md#field-field-ssh-auth-attempt-success-success-src-ssh-auth-ml-1691142725) | `field` | `success` |
| [ssh.auth.login](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-login-function-login-t-user-privatekey-publickey-src-ssh-auth-ml-954946890) | `function` | `function login(t, user, privateKey, publicKey)` |
| [ssh.auth.Login](Type-ssh-auth-login-1163213160.md) | `struct` | `struct Login` |
| [ssh.auth.Login.message](Type-ssh-auth-login-1163213160.md#field-field-ssh-auth-login-message-message-src-ssh-auth-ml-1302237073) | `field` | `message` |
| [ssh.auth.Login.method](Type-ssh-auth-login-1163213160.md#field-field-ssh-auth-login-method-method-src-ssh-auth-ml-393253131) | `field` | `method` |
| [ssh.auth.Login.methods](Type-ssh-auth-login-1163213160.md#field-field-ssh-auth-login-methods-methods-src-ssh-auth-ml-540871533) | `field` | `methods` |
| [ssh.auth.Login.success](Type-ssh-auth-login-1163213160.md#field-field-ssh-auth-login-success-success-src-ssh-auth-ml-1049295713) | `field` | `success` |
| [ssh.auth.loginRsa](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-loginrsa-function-loginrsa-t-user-privatekey-src-ssh-auth-ml-396223192) | `function` | `function loginRsa(t, user, privateKey)` |
| [ssh.auth.password](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-password-function-password-t-user-secret-src-ssh-auth-ml-577334674) | `function` | `function password(t, user, secret)` |
| [ssh.auth.passwordOffered](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordoffered-function-passwordoffered-methods-src-ssh-auth-ml-937355177) | `function` | `function passwordOffered(methods)` |
| [ssh.auth.passwordOn](File-src-ssh-auth-ml-540181426.md#function-function-ssh-auth-passwordon-function-passwordon-t-user-secret-src-ssh-auth-ml-387327958) | `function` | `function passwordOn(t, user, secret)` |
| [ssh.clientkey.close](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-close-function-close-key-src-ssh-clientkey-ml-1347637910) | `function` | `function close(key)` |
| [ssh.clientkey.fingerprint](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-fingerprint-function-fingerprint-blob-src-ssh-clientkey-ml-1407596340) | `function` | `function fingerprint(blob)` |
| [ssh.clientkey.generate](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-generate-function-generate-label-comment-src-ssh-clientkey-ml-1183925817) | `function` | `function generate(label, comment = "")` |
| [ssh.clientkey.KeyPair](Type-ssh-clientkey-keypair-974695508.md) | `struct` | `struct KeyPair` |
| [ssh.clientkey.KeyPair.algorithm](Type-ssh-clientkey-keypair-974695508.md#field-field-ssh-clientkey-keypair-algorithm-algorithm-src-ssh-clientkey-ml-1489664053) | `field` | `algorithm` |
| [ssh.clientkey.KeyPair.comment](Type-ssh-clientkey-keypair-974695508.md#field-field-ssh-clientkey-keypair-comment-comment-src-ssh-clientkey-ml-1698172985) | `field` | `comment` |
| [ssh.clientkey.KeyPair.label](Type-ssh-clientkey-keypair-974695508.md#field-field-ssh-clientkey-keypair-label-label-src-ssh-clientkey-ml-2004083205) | `field` | `label` |
| [ssh.clientkey.KeyPair.privateKey](Type-ssh-clientkey-keypair-974695508.md#field-field-ssh-clientkey-keypair-privatekey-privatekey-src-ssh-clientkey-ml-618518789) | `field` | `privateKey` |
| [ssh.clientkey.KeyPair.publicBlob](Type-ssh-clientkey-keypair-974695508.md#field-field-ssh-clientkey-keypair-publicblob-publicblob-src-ssh-clientkey-ml-1126944117) | `field` | `publicBlob` |
| [ssh.clientkey.KeyPair.publicKey](Type-ssh-clientkey-keypair-974695508.md#field-field-ssh-clientkey-keypair-publickey-publickey-src-ssh-clientkey-ml-1728064889) | `field` | `publicKey` |
| [ssh.clientkey.publicPoint](File-src-ssh-clientkey-ml-881228504.md#function-function-ssh-clientkey-publicpoint-function-publicpoint-blob-src-ssh-clientkey-ml-1688639710) | `function` | `function publicPoint(blob)` |
| [ssh.hostkey.describe](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-describe-function-describe-blob-src-ssh-hostkey-ml-238493490) | `function` | `function describe(blob)` |
| [ssh.hostkey.HostKey](Type-ssh-hostkey-hostkey-1539078585.md) | `struct` | `struct HostKey` |
| [ssh.hostkey.HostKey.algorithm](Type-ssh-hostkey-hostkey-1539078585.md#field-field-ssh-hostkey-hostkey-algorithm-algorithm-src-ssh-hostkey-ml-2145229291) | `field` | `algorithm` |
| [ssh.hostkey.HostKey.blob](Type-ssh-hostkey-hostkey-1539078585.md#field-field-ssh-hostkey-hostkey-blob-blob-src-ssh-hostkey-ml-714966181) | `field` | `blob` |
| [ssh.hostkey.HostKey.fingerprint](Type-ssh-hostkey-hostkey-1539078585.md#field-field-ssh-hostkey-hostkey-fingerprint-fingerprint-src-ssh-hostkey-ml-1997748547) | `field` | `fingerprint` |
| [ssh.hostkey.verify](File-src-ssh-hostkey-ml-1577477113.md#function-function-ssh-hostkey-verify-function-verify-keyblob-signatureblob-data-src-ssh-hostkey-ml-1048210820) | `function` | `function verify(keyBlob, signatureBlob, data)` |
| [ssh.keyexport.openssh](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-openssh-function-openssh-key-comment-src-ssh-keyexport-ml-2113194464) | `function` | `function openssh(key, comment = "")` |
| [ssh.keyexport.pkcs1Pem](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-pkcs1pem-function-pkcs1pem-key-src-ssh-keyexport-ml-310154106) | `function` | `function pkcs1Pem(key)` |
| [ssh.keyexport.pkcs8Pem](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-pkcs8pem-function-pkcs8pem-key-passphrase-src-ssh-keyexport-ml-455113381) | `function` | `function pkcs8Pem(key, passphrase = "")` |
| [ssh.keyexport.ppk](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-ppk-function-ppk-key-comment-passphrase-src-ssh-keyexport-ml-616322833) | `function` | `function ppk(key, comment = "", passphrase = "")` |
| [ssh.keyexport.publicLine](File-src-ssh-keyexport-ml-1348135629.md#function-function-ssh-keyexport-publicline-function-publicline-key-comment-src-ssh-keyexport-ml-865830484) | `function` | `function publicLine(key, comment = "")` |
| [ssh.keyfile.cleanLabel](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-cleanlabel-function-cleanlabel-text-src-ssh-keyfile-ml-1748392730) | `function` | `function cleanLabel(text)` |
| [ssh.keyfile.close](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-close-function-close-key-src-ssh-keyfile-ml-315843926) | `function` | `function close(key)` |
| [ssh.keyfile.ecdsaKey](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-ecdsakey-function-ecdsakey-label-rawscalar-blob-comment-format-src-ssh-keyfile-ml-444997522) | `function` | `function ecdsaKey(label, rawScalar, blob, comment, format)` |
| [ssh.keyfile.ecPublicParts](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-ecpublicparts-function-ecpublicparts-blob-src-ssh-keyfile-ml-1840795480) | `function` | `function ecPublicParts(blob)` |
| [ssh.keyfile.ERR_ENCRYPTION](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-encryption-const-err-encryption-4905-src-ssh-keyfile-ml-1349194376) | `constant` | `const ERR_ENCRYPTION = 4905` |
| [ssh.keyfile.ERR_FORMAT](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-format-const-err-format-4903-src-ssh-keyfile-ml-532573250) | `constant` | `const ERR_FORMAT = 4903` |
| [ssh.keyfile.ERR_KEY_TYPE](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-key-type-const-err-key-type-4907-src-ssh-keyfile-ml-2115069340) | `constant` | `const ERR_KEY_TYPE = 4907` |
| [ssh.keyfile.ERR_MALFORMED](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-malformed-const-err-malformed-4904-src-ssh-keyfile-ml-753445269) | `constant` | `const ERR_MALFORMED = 4904` |
| [ssh.keyfile.ERR_NOT_EXPORTABLE](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-not-exportable-const-err-not-exportable-4906-src-ssh-keyfile-ml-1411693997) | `constant` | `const ERR_NOT_EXPORTABLE = 4906` |
| [ssh.keyfile.ERR_PASSPHRASE_REQUIRED](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-passphrase-required-const-err-passphrase-required-4901-src-ssh-keyfile-ml-1596212672) | `constant` | `const ERR_PASSPHRASE_REQUIRED = 4901` |
| [ssh.keyfile.ERR_PASSPHRASE_WRONG](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-passphrase-wrong-const-err-passphrase-wrong-4902-src-ssh-keyfile-ml-487284645) | `constant` | `const ERR_PASSPHRASE_WRONG = 4902` |
| [ssh.keyfile.ERR_TOO_LARGE](File-src-ssh-keyfile-ml-1029528877.md#constant-constant-ssh-keyfile-err-too-large-const-err-too-large-4908-src-ssh-keyfile-ml-1553549845) | `constant` | `const ERR_TOO_LARGE = 4908` |
| [ssh.keyfile.KeyData](Type-ssh-keyfile-keydata-1575969019.md) | `struct` | `struct KeyData` |
| [ssh.keyfile.KeyData.algorithm](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-algorithm-algorithm-src-ssh-keyfile-ml-691264905) | `field` | `algorithm` |
| [ssh.keyfile.KeyData.comment](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-comment-comment-src-ssh-keyfile-ml-1735479093) | `field` | `comment` |
| [ssh.keyfile.KeyData.format](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-format-format-src-ssh-keyfile-ml-1402100351) | `field` | `format` |
| [ssh.keyfile.KeyData.label](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-label-label-src-ssh-keyfile-ml-93309193) | `field` | `label` |
| [ssh.keyfile.KeyData.privateKey](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-privatekey-privatekey-src-ssh-keyfile-ml-148764577) | `field` | `privateKey` |
| [ssh.keyfile.KeyData.publicBlob](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-publicblob-publicblob-src-ssh-keyfile-ml-1015614585) | `field` | `publicBlob` |
| [ssh.keyfile.KeyData.publicKey](Type-ssh-keyfile-keydata-1575969019.md#field-field-ssh-keyfile-keydata-publickey-publickey-src-ssh-keyfile-ml-1324661133) | `field` | `publicKey` |
| [ssh.keyfile.scalar](File-src-ssh-keyfile-ml-1029528877.md#function-function-ssh-keyfile-scalar-function-scalar-raw-src-ssh-keyfile-ml-1385207283) | `function` | `function scalar(raw)` |
| [ssh.keyimport.detect](File-src-ssh-keyimport-ml-541329316.md#function-function-ssh-keyimport-detect-function-detect-data-src-ssh-keyimport-ml-1557056343) | `function` | `function detect(data)` |
| [ssh.keyimport.parse](File-src-ssh-keyimport-ml-541329316.md#function-function-ssh-keyimport-parse-function-parse-data-passphrase-src-ssh-keyimport-ml-1680907266) | `function` | `function parse(data, passphrase = "")` |
| [ssh.rsakey.fromComponents](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-fromcomponents-function-fromcomponents-n-e-d-p-q-qinv-dp-void-dq-void-src-ssh-rsakey-ml-1838372862) | `function` | `function fromComponents(n, e, d, p, q, qinv, dp = void, dq = void)` |
| [ssh.rsakey.fromDer](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-fromder-function-fromder-encoded-src-ssh-rsakey-ml-825705529) | `function` | `function fromDer(encoded)` |
| [ssh.rsakey.publicBlob](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-publicblob-function-publicblob-key-src-ssh-rsakey-ml-344112264) | `function` | `function publicBlob(key)` |
| [ssh.rsakey.publicParts](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-publicparts-function-publicparts-blob-src-ssh-rsakey-ml-491509086) | `function` | `function publicParts(blob)` |
| [ssh.rsakey.RsaKey](Type-ssh-rsakey-rsakey-958511911.md) | `struct` | `struct RsaKey` |
| [ssh.rsakey.RsaKey.d](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-d-d-src-ssh-rsakey-ml-356309135) | `field` | `d` |
| [ssh.rsakey.RsaKey.dp](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-dp-dp-src-ssh-rsakey-ml-781662295) | `field` | `dp` |
| [ssh.rsakey.RsaKey.dq](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-dq-dq-src-ssh-rsakey-ml-1166548437) | `field` | `dq` |
| [ssh.rsakey.RsaKey.e](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-e-e-src-ssh-rsakey-ml-2048967523) | `field` | `e` |
| [ssh.rsakey.RsaKey.n](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-n-n-src-ssh-rsakey-ml-1220029151) | `field` | `n` |
| [ssh.rsakey.RsaKey.p](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-p-p-src-ssh-rsakey-ml-1883838751) | `field` | `p` |
| [ssh.rsakey.RsaKey.q](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-q-q-src-ssh-rsakey-ml-936645515) | `field` | `q` |
| [ssh.rsakey.RsaKey.qinv](Type-ssh-rsakey-rsakey-958511911.md#field-field-ssh-rsakey-rsakey-qinv-qinv-src-ssh-rsakey-ml-1130379163) | `field` | `qinv` |
| [ssh.rsakey.selfTest](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-selftest-function-selftest-key-src-ssh-rsakey-ml-165913824) | `function` | `function selfTest(key)` |
| [ssh.rsakey.sign](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-sign-function-sign-key-digest-hashname-src-ssh-rsakey-ml-2128174757) | `function` | `function sign(key, digest, hashName)` |
| [ssh.rsakey.toDer](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-toder-function-toder-key-src-ssh-rsakey-ml-335550536) | `function` | `function toDer(key)` |
| [ssh.rsakey.wipe](File-src-ssh-rsakey-ml-1541376219.md#function-function-ssh-rsakey-wipe-function-wipe-key-src-ssh-rsakey-ml-1432219640) | `function` | `function wipe(key)` |
| [ssh.session.Channel](Type-ssh-session-channel-1586949994.md) | `struct` | `struct Channel` |
| [ssh.session.Channel.closed](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-closed-closed-src-ssh-session-ml-1213074689) | `field` | `closed` |
| [ssh.session.Channel.eofSeen](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-eofseen-eofseen-src-ssh-session-ml-535981721) | `field` | `eofSeen` |
| [ssh.session.Channel.exitCode](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-exitcode-exitcode-src-ssh-session-ml-778226463) | `field` | `exitCode` |
| [ssh.session.Channel.exitSignal](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-exitsignal-exitsignal-src-ssh-session-ml-1809233705) | `field` | `exitSignal` |
| [ssh.session.Channel.flowLock](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-flowlock-flowlock-src-ssh-session-ml-1651779839) | `field` | `flowLock` |
| [ssh.session.Channel.localId](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-localid-localid-src-ssh-session-ml-1654787489) | `field` | `localId` |
| [ssh.session.Channel.localWindow](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-localwindow-localwindow-src-ssh-session-ml-308106541) | `field` | `localWindow` |
| [ssh.session.Channel.outgoing](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-outgoing-outgoing-src-ssh-session-ml-2140312369) | `field` | `outgoing` |
| [ssh.session.Channel.pending](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-pending-pending-src-ssh-session-ml-1963356489) | `field` | `pending` |
| [ssh.session.Channel.remoteId](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-remoteid-remoteid-src-ssh-session-ml-2097435167) | `field` | `remoteId` |
| [ssh.session.Channel.remoteMaxPacket](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-remotemaxpacket-remotemaxpacket-src-ssh-session-ml-255975817) | `field` | `remoteMaxPacket` |
| [ssh.session.Channel.remoteWindow](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-remotewindow-remotewindow-src-ssh-session-ml-1473622497) | `field` | `remoteWindow` |
| [ssh.session.Channel.sendLock](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-sendlock-sendlock-src-ssh-session-ml-158571175) | `field` | `sendLock` |
| [ssh.session.Channel.transport](Type-ssh-session-channel-1586949994.md#field-field-ssh-session-channel-transport-transport-src-ssh-session-ml-1296423881) | `field` | `transport` |
| [ssh.session.close](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-close-function-close-ch-src-ssh-session-ml-608176508) | `function` | `function close(ch)` |
| [ssh.session.consume](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-consume-function-consume-ch-count-src-ssh-session-ml-513235303) | `function` | `function consume(ch, count)` |
| [ssh.session.Event](Type-ssh-session-event-1185591569.md) | `struct` | `struct Event` |
| [ssh.session.Event.code](Type-ssh-session-event-1185591569.md#field-field-ssh-session-event-code-code-src-ssh-session-ml-1435268678) | `field` | `code` |
| [ssh.session.Event.data](Type-ssh-session-event-1185591569.md#field-field-ssh-session-event-data-data-src-ssh-session-ml-2000399592) | `field` | `data` |
| [ssh.session.Event.kind](Type-ssh-session-event-1185591569.md#field-field-ssh-session-event-kind-kind-src-ssh-session-ml-1220932380) | `field` | `kind` |
| [ssh.session.MAX_OUTGOING](File-src-ssh-session-ml-550306554.md#constant-constant-ssh-session-max-outgoing-const-max-outgoing-1048576-src-ssh-session-ml-91627739) | `constant` | `const MAX_OUTGOING = 1048576` |
| [ssh.session.open](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-open-function-open-t-src-ssh-session-ml-745445997) | `function` | `function open(t)` |
| [ssh.session.pendingBytes](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-pendingbytes-function-pendingbytes-ch-src-ssh-session-ml-1649280324) | `function` | `function pendingBytes(ch)` |
| [ssh.session.read](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-read-function-read-ch-autocredit-true-src-ssh-session-ml-346342923) | `function` | `function read(ch, autoCredit = true)` |
| [ssh.session.requestPty](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestpty-function-requestpty-ch-term-columns-rows-src-ssh-session-ml-604043432) | `function` | `function requestPty(ch, term, columns, rows)` |
| [ssh.session.requestShell](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestshell-function-requestshell-ch-src-ssh-session-ml-1972401256) | `function` | `function requestShell(ch)` |
| [ssh.session.requestSubsystem](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-requestsubsystem-function-requestsubsystem-ch-name-src-ssh-session-ml-2142189167) | `function` | `function requestSubsystem(ch, name)` |
| [ssh.session.resize](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-resize-function-resize-ch-columns-rows-src-ssh-session-ml-973984098) | `function` | `function resize(ch, columns, rows)` |
| [ssh.session.write](File-src-ssh-session-ml-550306554.md#function-function-ssh-session-write-function-write-ch-data-src-ssh-session-ml-1268362646) | `function` | `function write(ch, data)` |
| [ssh.sftp._attributes](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-attributes-function-attributes-reader-src-ssh-sftp-ml-1030157004) | `function` | `function _attributes(reader)` |
| [ssh.sftp._checkCancel](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-checkcancel-function-checkcancel-transfer-src-ssh-sftp-ml-382689708) | `function` | `function _checkCancel(transfer)` |
| [ssh.sftp._closeHandle](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-closehandle-function-closehandle-client-handle-src-ssh-sftp-ml-1424893610) | `function` | `function _closeHandle(client, handle)` |
| [ssh.sftp._downloadBytes](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-downloadbytes-function-downloadbytes-client-handle-local-transfer-total-src-ssh-sftp-ml-596195184) | `function` | `function _downloadBytes(client, handle, local, transfer, total)` |
| [ssh.sftp._downloadOpened](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-downloadopened-function-downloadopened-client-remote-temporary-transfer-total-src-ssh-sftp-ml-104139636) | `function` | `function _downloadOpened(client, remote, temporary, transfer, total)` |
| [ssh.sftp._error](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-error-function-error-message-src-ssh-sftp-ml-362049668) | `function` | `function _error(message)` |
| [ssh.sftp._handle](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-handle-function-handle-reply-operation-src-ssh-sftp-ml-1109459052) | `function` | `function _handle(reply, operation)` |
| [ssh.sftp._increment](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-increment-function-increment-transfer-count-total-src-ssh-sftp-ml-557480161) | `function` | `function _increment(transfer, count, total)` |
| [ssh.sftp._installDownload](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-installdownload-function-installdownload-transfer-temporary-local-replace-src-ssh-sftp-ml-1307825572) | `function` | `function _installDownload(transfer, temporary, local, replace)` |
| [ssh.sftp._name](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-name-function-name-reader-src-ssh-sftp-ml-1191169348) | `function` | `function _name(reader)` |
| [ssh.sftp._openFile](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-openfile-function-openfile-client-path-mode-src-ssh-sftp-ml-1579487026) | `function` | `function _openFile(client, path, mode)` |
| [ssh.sftp._packet](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-packet-function-packet-client-src-ssh-sftp-ml-627186) | `function` | `function _packet(client)` |
| [ssh.sftp._readDir](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readdir-function-readdir-client-handle-transfer-src-ssh-sftp-ml-1825357223) | `function` | `function _readDir(client, handle, transfer)` |
| [ssh.sftp._readExact](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-readexact-function-readexact-client-size-src-ssh-sftp-ml-665404527) | `function` | `function _readExact(client, size)` |
| [ssh.sftp._rename](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-rename-function-rename-client-temporary-remote-replace-transfer-src-ssh-sftp-ml-929027430) | `function` | `function _rename(client, temporary, remote, replace, transfer)` |
| [ssh.sftp._request](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-request-function-request-client-kind-body-src-ssh-sftp-ml-1630159238) | `function` | `function _request(client, kind, body)` |
| [ssh.sftp._requireOk](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-requireok-function-requireok-reply-operation-src-ssh-sftp-ml-467826738) | `function` | `function _requireOk(reply, operation)` |
| [ssh.sftp._send](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-send-function-send-client-payload-src-ssh-sftp-ml-455779938) | `function` | `function _send(client, payload)` |
| [ssh.sftp._status](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-status-function-status-reply-src-ssh-sftp-ml-2092730483) | `function` | `function _status(reply)` |
| [ssh.sftp._uploadBytes](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-uploadbytes-function-uploadbytes-client-local-handle-transfer-src-ssh-sftp-ml-1252081172) | `function` | `function _uploadBytes(client, local, handle, transfer)` |
| [ssh.sftp._uploadOpened](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-uploadopened-function-uploadopened-client-local-temporary-remote-replace-transfer-src-ssh-sftp-ml-17629685) | `function` | `function _uploadOpened(client, local, temporary, remote, replace, transfer)` |
| [ssh.sftp.Attributes](Type-ssh-sftp-attributes-40074863.md) | `struct` | `struct Attributes` |
| [ssh.sftp.Attributes.kind](Type-ssh-sftp-attributes-40074863.md#field-field-ssh-sftp-attributes-kind-kind-src-ssh-sftp-ml-1679584391) | `field` | `kind` |
| [ssh.sftp.Attributes.size](Type-ssh-sftp-attributes-40074863.md#field-field-ssh-sftp-attributes-size-size-src-ssh-sftp-ml-1595820693) | `field` | `size` |
| [ssh.sftp.ATTRS](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-attrs-const-attrs-105-src-ssh-sftp-ml-343656506) | `constant` | `const ATTRS = 105` |
| [ssh.sftp.cancel](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-cancel-function-cancel-transfer-src-ssh-sftp-ml-1718401556) | `function` | `function cancel(transfer)` |
| [ssh.sftp.childPath](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-childpath-function-childpath-directory-name-src-ssh-sftp-ml-474168879) | `function` | `function childPath(directory, name)` |
| [ssh.sftp.CHUNK](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-chunk-const-chunk-32768-src-ssh-sftp-ml-600377290) | `constant` | `const CHUNK = 32768` |
| [ssh.sftp.Client](Type-ssh-sftp-client-938277625.md) | `struct` | `struct Client` |
| [ssh.sftp.Client.channel](Type-ssh-sftp-client-938277625.md#field-field-ssh-sftp-client-channel-channel-src-ssh-sftp-ml-850971525) | `field` | `channel` |
| [ssh.sftp.Client.nextId](Type-ssh-sftp-client-938277625.md#field-field-ssh-sftp-client-nextid-nextid-src-ssh-sftp-ml-1958388405) | `field` | `nextId` |
| [ssh.sftp.Client.offset](Type-ssh-sftp-client-938277625.md#field-field-ssh-sftp-client-offset-offset-src-ssh-sftp-ml-794481535) | `field` | `offset` |
| [ssh.sftp.Client.pending](Type-ssh-sftp-client-938277625.md#field-field-ssh-sftp-client-pending-pending-src-ssh-sftp-ml-86500269) | `field` | `pending` |
| [ssh.sftp.Client.posixRename](Type-ssh-sftp-client-938277625.md#field-field-ssh-sftp-client-posixrename-posixrename-src-ssh-sftp-ml-535828625) | `field` | `posixRename` |
| [ssh.sftp.CLOSE](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-close-const-close-4-src-ssh-sftp-ml-1221150506) | `constant` | `const CLOSE = 4` |
| [ssh.sftp.close](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-close-function-close-client-src-ssh-sftp-ml-1728441820) | `function` | `function close(client)` |
| [ssh.sftp.CREATE_NEW](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-create-new-const-create-new-2-8-32-src-ssh-sftp-ml-309051401) | `constant` | `const CREATE_NEW = 2 \| 8 \| 32` |
| [ssh.sftp.DATA](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-data-const-data-103-src-ssh-sftp-ml-1712236438) | `constant` | `const DATA = 103` |
| [ssh.sftp.download](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-download-function-download-client-remote-local-replace-transfer-src-ssh-sftp-ml-748286792) | `function` | `function download(client, remote, local, replace, transfer)` |
| [ssh.sftp.Entry](Type-ssh-sftp-entry-1260296722.md) | `struct` | `struct Entry` |
| [ssh.sftp.Entry.kind](Type-ssh-sftp-entry-1260296722.md#field-field-ssh-sftp-entry-kind-kind-src-ssh-sftp-ml-1858318570) | `field` | `kind` |
| [ssh.sftp.Entry.name](Type-ssh-sftp-entry-1260296722.md#field-field-ssh-sftp-entry-name-name-src-ssh-sftp-ml-599058380) | `field` | `name` |
| [ssh.sftp.Entry.size](Type-ssh-sftp-entry-1260296722.md#field-field-ssh-sftp-entry-size-size-src-ssh-sftp-ml-868654940) | `field` | `size` |
| [ssh.sftp.EXTENDED](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-extended-const-extended-200-src-ssh-sftp-ml-907952088) | `constant` | `const EXTENDED = 200` |
| [ssh.sftp.FX_EOF](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-fx-eof-const-fx-eof-1-src-ssh-sftp-ml-986405557) | `constant` | `const FX_EOF = 1` |
| [ssh.sftp.FX_NO_SUCH_FILE](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-fx-no-such-file-const-fx-no-such-file-2-src-ssh-sftp-ml-1314015400) | `constant` | `const FX_NO_SUCH_FILE = 2` |
| [ssh.sftp.HANDLE](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-handle-const-handle-102-src-ssh-sftp-ml-1799645733) | `constant` | `const HANDLE = 102` |
| [ssh.sftp.INIT](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-init-const-init-1-src-ssh-sftp-ml-1814801267) | `constant` | `const INIT = 1` |
| [ssh.sftp.list](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-list-function-list-client-directory-transfer-src-ssh-sftp-ml-843012406) | `function` | `function list(client, directory, transfer)` |
| [ssh.sftp.LSTAT](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-lstat-const-lstat-7-src-ssh-sftp-ml-1665341983) | `constant` | `const LSTAT = 7` |
| [ssh.sftp.MAX_FRAME](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-max-frame-const-max-frame-262144-src-ssh-sftp-ml-437660859) | `constant` | `const MAX_FRAME = 262144` |
| [ssh.sftp.MAX_LIST](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-max-list-const-max-list-5000-src-ssh-sftp-ml-1800235875) | `constant` | `const MAX_LIST = 5000` |
| [ssh.sftp.NAME](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-name-const-name-104-src-ssh-sftp-ml-954521877) | `constant` | `const NAME = 104` |
| [ssh.sftp.newTransfer](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-newtransfer-function-newtransfer-src-ssh-sftp-ml-1839012527) | `function` | `function newTransfer()` |
| [ssh.sftp.OPEN](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-open-const-open-3-src-ssh-sftp-ml-1145644101) | `constant` | `const OPEN = 3` |
| [ssh.sftp.open](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-open-function-open-t-src-ssh-sftp-ml-1065972701) | `function` | `function open(t)` |
| [ssh.sftp.OPENDIR](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-opendir-const-opendir-11-src-ssh-sftp-ml-71729284) | `constant` | `const OPENDIR = 11` |
| [ssh.sftp.POSIX_RENAME](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-posix-rename-const-posix-rename-posix-rename-openssh-com-src-ssh-sftp-ml-935735283) | `constant` | `const POSIX_RENAME = "posix-rename@openssh.com"` |
| [ssh.sftp.progress](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-progress-function-progress-transfer-src-ssh-sftp-ml-297930492) | `function` | `function progress(transfer)` |
| [ssh.sftp.READ](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-read-const-read-5-src-ssh-sftp-ml-266958663) | `constant` | `const READ = 5` |
| [ssh.sftp.READ_ONLY](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-read-only-const-read-only-1-src-ssh-sftp-ml-512261537) | `constant` | `const READ_ONLY = 1` |
| [ssh.sftp.READDIR](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-readdir-const-readdir-12-src-ssh-sftp-ml-740962201) | `constant` | `const READDIR = 12` |
| [ssh.sftp.REALPATH](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-realpath-const-realpath-16-src-ssh-sftp-ml-1029771205) | `constant` | `const REALPATH = 16` |
| [ssh.sftp.realPath](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-realpath-function-realpath-client-path-src-ssh-sftp-ml-1423950657) | `function` | `function realPath(client, path)` |
| [ssh.sftp.REMOVE](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-remove-const-remove-13-src-ssh-sftp-ml-1902486548) | `constant` | `const REMOVE = 13` |
| [ssh.sftp.RENAME](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-rename-const-rename-18-src-ssh-sftp-ml-1176753961) | `constant` | `const RENAME = 18` |
| [ssh.sftp.Reply](Type-ssh-sftp-reply-1827069382.md) | `struct` | `struct Reply` |
| [ssh.sftp.Reply.kind](Type-ssh-sftp-reply-1827069382.md#field-field-ssh-sftp-reply-kind-kind-src-ssh-sftp-ml-28712570) | `field` | `kind` |
| [ssh.sftp.Reply.reader](Type-ssh-sftp-reply-1827069382.md#field-field-ssh-sftp-reply-reader-reader-src-ssh-sftp-ml-969901304) | `field` | `reader` |
| [ssh.sftp.stat](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-stat-function-stat-client-path-src-ssh-sftp-ml-1113775801) | `function` | `function stat(client, path)` |
| [ssh.sftp.STATUS](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-status-const-status-101-src-ssh-sftp-ml-1164878036) | `constant` | `const STATUS = 101` |
| [ssh.sftp.TIMEOUT](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-timeout-const-timeout-15000-src-ssh-sftp-ml-1570858660) | `constant` | `const TIMEOUT = 15000` |
| [ssh.sftp.Transfer](Type-ssh-sftp-transfer-788798993.md) | `struct` | `struct Transfer` |
| [ssh.sftp.Transfer.canceled](Type-ssh-sftp-transfer-788798993.md#field-field-ssh-sftp-transfer-canceled-canceled-src-ssh-sftp-ml-870423067) | `field` | `canceled` |
| [ssh.sftp.Transfer.lock](Type-ssh-sftp-transfer-788798993.md#field-field-ssh-sftp-transfer-lock-lock-src-ssh-sftp-ml-1090618319) | `field` | `lock` |
| [ssh.sftp.Transfer.total](Type-ssh-sftp-transfer-788798993.md#field-field-ssh-sftp-transfer-total-total-src-ssh-sftp-ml-1053506921) | `field` | `total` |
| [ssh.sftp.Transfer.transferred](Type-ssh-sftp-transfer-788798993.md#field-field-ssh-sftp-transfer-transferred-transferred-src-ssh-sftp-ml-1632186737) | `field` | `transferred` |
| [ssh.sftp.upload](File-src-ssh-sftp-ml-228722083.md#function-function-ssh-sftp-upload-function-upload-client-local-remote-replace-transfer-src-ssh-sftp-ml-228014768) | `function` | `function upload(client, local, remote, replace, transfer)` |
| [ssh.sftp.VERSION](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-version-const-version-2-src-ssh-sftp-ml-985383204) | `constant` | `const VERSION = 2` |
| [ssh.sftp.WRITE](File-src-ssh-sftp-ml-228722083.md#constant-constant-ssh-sftp-write-const-write-6-src-ssh-sftp-ml-1059061932) | `constant` | `const WRITE = 6` |
| [ssh.transport._exchange](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchange-function-exchange-t-serverkex-src-ssh-transport-ml-471766396) | `function` | `function _exchange(t, serverKex)` |
| [ssh.transport._exchangeKeys](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-exchangekeys-function-exchangekeys-t-privatekey-initial-selectedhost-src-ssh-transport-ml-669800012) | `function` | `function _exchangeKeys(t, privateKey, initial, selectedHost)` |
| [ssh.transport._finishConnect](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-finishconnect-function-finishconnect-sock-address-deadline-src-ssh-transport-ml-1757021957) | `function` | `function _finishConnect(sock, address, deadline)` |
| [ssh.transport._handshake](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-handshake-function-handshake-t-src-ssh-transport-ml-1973380517) | `function` | `function _handshake(t)` |
| [ssh.transport._kexRead](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-kexread-function-kexread-t-expected-src-ssh-transport-ml-2147437073) | `function` | `function _kexRead(t, expected)` |
| [ssh.transport._verifiedKeys](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-verifiedkeys-function-verifiedkeys-t-hostkeyblob-signature-clientpublic-serverpublic-shared-initial-src-ssh-transport-ml-1563340732) | `function` | `function _verifiedKeys(t, hostKeyBlob, signature, clientPublic, serverPublic, shared, initial)` |
| [ssh.transport.close](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-close-function-close-t-src-ssh-transport-ml-1475560177) | `function` | `function close(t)` |
| [ssh.transport.connect](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-connect-function-connect-host-port-timeoutms-15000-src-ssh-transport-ml-1917383764) | `function` | `function connect(host, port, timeoutMs = 15000)` |
| [ssh.transport.interrupt](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-interrupt-function-interrupt-t-src-ssh-transport-ml-1722758375) | `function` | `function interrupt(t)` |
| [ssh.transport.KexInit](Type-ssh-transport-kexinit-1997239834.md) | `struct` | `struct KexInit` |
| [ssh.transport.KexInit.cipherClientToServer](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-cipherclienttoserver-cipherclienttoserver-src-ssh-transport-ml-1289129878) | `field` | `cipherClientToServer` |
| [ssh.transport.KexInit.cipherServerToClient](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-cipherservertoclient-cipherservertoclient-src-ssh-transport-ml-2039629094) | `field` | `cipherServerToClient` |
| [ssh.transport.KexInit.compressionClientToServer](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-compressionclienttoserver-compressionclienttoserver-src-ssh-transport-ml-2063833182) | `field` | `compressionClientToServer` |
| [ssh.transport.KexInit.compressionServerToClient](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-compressionservertoclient-compressionservertoclient-src-ssh-transport-ml-266338654) | `field` | `compressionServerToClient` |
| [ssh.transport.KexInit.follows](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-follows-follows-src-ssh-transport-ml-2045892566) | `field` | `follows` |
| [ssh.transport.KexInit.hostKey](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-hostkey-hostkey-src-ssh-transport-ml-233367214) | `field` | `hostKey` |
| [ssh.transport.KexInit.kex](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-kex-kex-src-ssh-transport-ml-42146986) | `field` | `kex` |
| [ssh.transport.KexInit.macClientToServer](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-macclienttoserver-macclienttoserver-src-ssh-transport-ml-2079093934) | `field` | `macClientToServer` |
| [ssh.transport.KexInit.macServerToClient](Type-ssh-transport-kexinit-1997239834.md#field-field-ssh-transport-kexinit-macservertoclient-macservertoclient-src-ssh-transport-ml-357463822) | `field` | `macServerToClient` |
| [ssh.transport.receive](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-receive-function-receive-t-src-ssh-transport-ml-1564353971) | `function` | `function receive(t)` |
| [ssh.transport.send](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-send-function-send-t-payload-src-ssh-transport-ml-627882775) | `function` | `function send(t, payload)` |
| [ssh.transport.setDeadline](File-src-ssh-transport-ml-815528325.md#function-function-ssh-transport-setdeadline-function-setdeadline-t-timeoutms-src-ssh-transport-ml-2114682654) | `function` | `function setDeadline(t, timeoutMs)` |
| [ssh.transport.Transport](Type-ssh-transport-transport-1465202537.md) | `struct` | `struct Transport` |
| [ssh.transport.Transport.clientKexInit](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-clientkexinit-clientkexinit-src-ssh-transport-ml-1748226123) | `field` | `clientKexInit` |
| [ssh.transport.Transport.clientVersion](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-clientversion-clientversion-src-ssh-transport-ml-381497907) | `field` | `clientVersion` |
| [ssh.transport.Transport.closed](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-closed-closed-src-ssh-transport-ml-894563127) | `field` | `closed` |
| [ssh.transport.Transport.deadline](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-deadline-deadline-src-ssh-transport-ml-2048882039) | `field` | `deadline` |
| [ssh.transport.Transport.decryptIv](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-decryptiv-decryptiv-src-ssh-transport-ml-1049373927) | `field` | `decryptIv` |
| [ssh.transport.Transport.decryptKey](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-decryptkey-decryptkey-src-ssh-transport-ml-356058887) | `field` | `decryptKey` |
| [ssh.transport.Transport.encryptIv](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-encryptiv-encryptiv-src-ssh-transport-ml-71748911) | `field` | `encryptIv` |
| [ssh.transport.Transport.encryptKey](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-encryptkey-encryptkey-src-ssh-transport-ml-1207651735) | `field` | `encryptKey` |
| [ssh.transport.Transport.hostKeyAlgorithm](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-hostkeyalgorithm-hostkeyalgorithm-src-ssh-transport-ml-1263056011) | `field` | `hostKeyAlgorithm` |
| [ssh.transport.Transport.hostKeyBlob](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-hostkeyblob-hostkeyblob-src-ssh-transport-ml-51931031) | `field` | `hostKeyBlob` |
| [ssh.transport.Transport.hostKeyFingerprint](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-hostkeyfingerprint-hostkeyfingerprint-src-ssh-transport-ml-146940545) | `field` | `hostKeyFingerprint` |
| [ssh.transport.Transport.inEncrypted](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-inencrypted-inencrypted-src-ssh-transport-ml-1029285787) | `field` | `inEncrypted` |
| [ssh.transport.Transport.inSeq](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-inseq-inseq-src-ssh-transport-ml-857884111) | `field` | `inSeq` |
| [ssh.transport.Transport.outEncrypted](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-outencrypted-outencrypted-src-ssh-transport-ml-267061959) | `field` | `outEncrypted` |
| [ssh.transport.Transport.outSeq](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-outseq-outseq-src-ssh-transport-ml-1191481805) | `field` | `outSeq` |
| [ssh.transport.Transport.sendLock](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-sendlock-sendlock-src-ssh-transport-ml-1423505249) | `field` | `sendLock` |
| [ssh.transport.Transport.serverKexInit](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-serverkexinit-serverkexinit-src-ssh-transport-ml-1456947891) | `field` | `serverKexInit` |
| [ssh.transport.Transport.serverVersion](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-serverversion-serverversion-src-ssh-transport-ml-2144306723) | `field` | `serverVersion` |
| [ssh.transport.Transport.sessionId](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-sessionid-sessionid-src-ssh-transport-ml-808810003) | `field` | `sessionId` |
| [ssh.transport.Transport.sock](Type-ssh-transport-transport-1465202537.md#field-field-ssh-transport-transport-sock-sock-src-ssh-transport-ml-1032679319) | `field` | `sock` |
| [ssh.wire.bool](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-bool-function-bool-value-src-ssh-wire-ml-113951798) | `function` | `function bool(value)` |
| [ssh.wire.byte](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-byte-function-byte-value-src-ssh-wire-ml-1094924454) | `function` | `function byte(value)` |
| [ssh.wire.mpint](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-mpint-function-mpint-raw-src-ssh-wire-ml-1757511315) | `function` | `function mpint(raw)` |
| [ssh.wire.mpintBytes](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-mpintbytes-function-mpintbytes-r-src-ssh-wire-ml-1928185363) | `function` | `function mpintBytes(r)` |
| [ssh.wire.nameList](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-namelist-function-namelist-names-src-ssh-wire-ml-1920781201) | `function` | `function nameList(names)` |
| [ssh.wire.readBool](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readbool-function-readbool-r-src-ssh-wire-ml-274664423) | `function` | `function readBool(r)` |
| [ssh.wire.readByte](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readbyte-function-readbyte-r-src-ssh-wire-ml-1578333635) | `function` | `function readByte(r)` |
| [ssh.wire.reader](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-reader-function-reader-data-src-ssh-wire-ml-194354389) | `function` | `function reader(data)` |
| [ssh.wire.Reader](Type-ssh-wire-reader-386686773.md) | `struct` | `struct Reader` |
| [ssh.wire.Reader.data](Type-ssh-wire-reader-386686773.md#field-field-ssh-wire-reader-data-data-src-ssh-wire-ml-953556233) | `field` | `data` |
| [ssh.wire.Reader.pos](Type-ssh-wire-reader-386686773.md#field-field-ssh-wire-reader-pos-pos-src-ssh-wire-ml-1248897721) | `field` | `pos` |
| [ssh.wire.readNameList](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readnamelist-function-readnamelist-r-src-ssh-wire-ml-1115980915) | `function` | `function readNameList(r)` |
| [ssh.wire.readString](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readstring-function-readstring-r-src-ssh-wire-ml-607944827) | `function` | `function readString(r)` |
| [ssh.wire.readText](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readtext-function-readtext-r-src-ssh-wire-ml-878266915) | `function` | `function readText(r)` |
| [ssh.wire.readU32](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-readu32-function-readu32-r-src-ssh-wire-ml-2133301795) | `function` | `function readU32(r)` |
| [ssh.wire.remaining](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-remaining-function-remaining-r-src-ssh-wire-ml-1573754107) | `function` | `function remaining(r)` |
| [ssh.wire.string](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-string-function-string-data-src-ssh-wire-ml-1266356837) | `function` | `function string(data)` |
| [ssh.wire.text](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-text-function-text-value-src-ssh-wire-ml-8868418) | `function` | `function text(value)` |
| [ssh.wire.u32](File-src-ssh-wire-ml-1784833683.md#function-function-ssh-wire-u32-function-u32-value-src-ssh-wire-ml-1431105286) | `function` | `function u32(value)` |
| [storage.hostkeys.HostKeyRecord](Type-storage-hostkeys-hostkeyrecord-441132880.md) | `struct` | `struct HostKeyRecord` |
| [storage.hostkeys.HostKeyRecord.fingerprint](Type-storage-hostkeys-hostkeyrecord-441132880.md#field-field-storage-hostkeys-hostkeyrecord-fingerprint-fingerprint-src-storage-hostkeys-ml-1423145130) | `field` | `fingerprint` |
| [storage.hostkeys.HostKeyRecord.hostKey](Type-storage-hostkeys-hostkeyrecord-441132880.md#field-field-storage-hostkeys-hostkeyrecord-hostkey-hostkey-src-storage-hostkeys-ml-1911644194) | `field` | `hostKey` |
| [storage.hostkeys.HostKeyRecord.keyType](Type-storage-hostkeys-hostkeyrecord-441132880.md#field-field-storage-hostkeys-hostkeyrecord-keytype-keytype-src-storage-hostkeys-ml-1538620726) | `field` | `keyType` |
| [storage.hostkeys.list](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-list-function-list-v-src-storage-hostkeys-ml-213908727) | `function` | `function list(v)` |
| [storage.hostkeys.lookup](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-lookup-function-lookup-v-host-port-src-storage-hostkeys-ml-1731997764) | `function` | `function lookup(v, host, port)` |
| [storage.hostkeys.remember](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-remember-function-remember-v-host-port-keytype-fingerprint-src-storage-hostkeys-ml-1686939719) | `function` | `function remember(v, host, port, keyType, fingerprint)` |
| [storage.hostkeys.remove](File-src-storage-hostkeys-ml-2088291033.md#function-function-storage-hostkeys-remove-function-remove-v-host-port-src-storage-hostkeys-ml-13296900) | `function` | `function remove(v, host, port)` |
| [storage.keys.create](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-create-function-create-v-key-src-storage-keys-ml-241542038) | `function` | `function create(v, key)` |
| [storage.keys.fingerprint](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-fingerprint-function-fingerprint-record-src-storage-keys-ml-931067018) | `function` | `function fingerprint(record)` |
| [storage.keys.get](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-get-function-get-v-id-src-storage-keys-ml-601322108) | `function` | `function get(v, id)` |
| [storage.keys.inUse](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-inuse-function-inuse-v-id-src-storage-keys-ml-1011253040) | `function` | `function inUse(v, id)` |
| [storage.keys.KeyRecord](Type-storage-keys-keyrecord-689858660.md) | `struct` | `struct KeyRecord` |
| [storage.keys.KeyRecord.comment](Type-storage-keys-keyrecord-689858660.md#field-field-storage-keys-keyrecord-comment-comment-src-storage-keys-ml-296599904) | `field` | `comment` |
| [storage.keys.KeyRecord.createdAt](Type-storage-keys-keyrecord-689858660.md#field-field-storage-keys-keyrecord-createdat-createdat-src-storage-keys-ml-1538578912) | `field` | `createdAt` |
| [storage.keys.KeyRecord.id](Type-storage-keys-keyrecord-689858660.md#field-field-storage-keys-keyrecord-id-id-src-storage-keys-ml-845527686) | `field` | `id` |
| [storage.keys.KeyRecord.keyType](Type-storage-keys-keyrecord-689858660.md#field-field-storage-keys-keyrecord-keytype-keytype-src-storage-keys-ml-1570879880) | `field` | `keyType` |
| [storage.keys.KeyRecord.label](Type-storage-keys-keyrecord-689858660.md#field-field-storage-keys-keyrecord-label-label-src-storage-keys-ml-1834545204) | `field` | `label` |
| [storage.keys.KeyRecord.publicBlob](Type-storage-keys-keyrecord-689858660.md#field-field-storage-keys-keyrecord-publicblob-publicblob-src-storage-keys-ml-325004548) | `field` | `publicBlob` |
| [storage.keys.list](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-list-function-list-v-src-storage-keys-ml-1128185583) | `function` | `function list(v)` |
| [storage.keys.loadPrivate](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-loadprivate-function-loadprivate-v-id-src-storage-keys-ml-526152146) | `function` | `function loadPrivate(v, id)` |
| [storage.keys.publicLine](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-publicline-function-publicline-record-src-storage-keys-ml-612029198) | `function` | `function publicLine(record)` |
| [storage.keys.rekey](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-rekey-function-rekey-v-plan-src-storage-keys-ml-741815178) | `function` | `function rekey(v, plan)` |
| [storage.keys.remove](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-remove-function-remove-v-id-src-storage-keys-ml-1331242152) | `function` | `function remove(v, id)` |
| [storage.keys.rename](File-src-storage-keys-ml-1654973639.md#function-function-storage-keys-rename-function-rename-v-id-label-src-storage-keys-ml-35811692) | `function` | `function rename(v, id, label)` |
| [storage.profiles.create](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-create-function-create-v-name-host-port-username-authmethod-keyid-void-agentfingerprint-src-storage-profiles-ml-2058147839) | `function` | `function create(v, name, host, port, username, authMethod, keyId = void, agentFingerprint = "")` |
| [storage.profiles.get](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-get-function-get-v-id-src-storage-profiles-ml-23159896) | `function` | `function get(v, id)` |
| [storage.profiles.list](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-list-function-list-v-src-storage-profiles-ml-1383120415) | `function` | `function list(v)` |
| [storage.profiles.Profile](Type-storage-profiles-profile-206288281.md) | `struct` | `struct Profile` |
| [storage.profiles.Profile.agentFingerprint](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-agentfingerprint-agentfingerprint-src-storage-profiles-ml-1665020065) | `field` | `agentFingerprint` |
| [storage.profiles.Profile.authMethod](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-authmethod-authmethod-src-storage-profiles-ml-757605413) | `field` | `authMethod` |
| [storage.profiles.Profile.createdAt](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-createdat-createdat-src-storage-profiles-ml-250274619) | `field` | `createdAt` |
| [storage.profiles.Profile.host](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-host-host-src-storage-profiles-ml-2086102163) | `field` | `host` |
| [storage.profiles.Profile.hostFingerprint](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-hostfingerprint-hostfingerprint-src-storage-profiles-ml-1355136679) | `field` | `hostFingerprint` |
| [storage.profiles.Profile.id](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-id-id-src-storage-profiles-ml-1512508041) | `field` | `id` |
| [storage.profiles.Profile.keyId](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-keyid-keyid-src-storage-profiles-ml-887605007) | `field` | `keyId` |
| [storage.profiles.Profile.lastConnectedAt](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-lastconnectedat-lastconnectedat-src-storage-profiles-ml-349809063) | `field` | `lastConnectedAt` |
| [storage.profiles.Profile.name](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-name-name-src-storage-profiles-ml-364359029) | `field` | `name` |
| [storage.profiles.Profile.notes](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-notes-notes-src-storage-profiles-ml-1342322791) | `field` | `notes` |
| [storage.profiles.Profile.osId](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-osid-osid-src-storage-profiles-ml-160802989) | `field` | `osId` |
| [storage.profiles.Profile.osName](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-osname-osname-src-storage-profiles-ml-1196329637) | `field` | `osName` |
| [storage.profiles.Profile.port](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-port-port-src-storage-profiles-ml-250404349) | `field` | `port` |
| [storage.profiles.Profile.sudoAllowlist](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-sudoallowlist-sudoallowlist-src-storage-profiles-ml-1911524999) | `field` | `sudoAllowlist` |
| [storage.profiles.Profile.sudoMode](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-sudomode-sudomode-src-storage-profiles-ml-1985139415) | `field` | `sudoMode` |
| [storage.profiles.Profile.sudoWindowSeconds](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-sudowindowseconds-sudowindowseconds-src-storage-profiles-ml-1574743943) | `field` | `sudoWindowSeconds` |
| [storage.profiles.Profile.updatedAt](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-updatedat-updatedat-src-storage-profiles-ml-1973892751) | `field` | `updatedAt` |
| [storage.profiles.Profile.username](Type-storage-profiles-profile-206288281.md#field-field-storage-profiles-profile-username-username-src-storage-profiles-ml-529292567) | `field` | `username` |
| [storage.profiles.remove](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-remove-function-remove-v-id-src-storage-profiles-ml-874326332) | `function` | `function remove(v, id)` |
| [storage.profiles.setAuth](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setauth-function-setauth-v-id-authmethod-keyid-agentfingerprint-src-storage-profiles-ml-25234283) | `function` | `function setAuth(v, id, authMethod, keyId, agentFingerprint = "")` |
| [storage.profiles.setConnectionInfo](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setconnectioninfo-function-setconnectioninfo-v-id-connectedat-osid-osname-fingerprint-src-storage-profiles-ml-2028476372) | `function` | `function setConnectionInfo(v, id, connectedAt, osId, osName, fingerprint)` |
| [storage.profiles.setSudoPolicy](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-setsudopolicy-function-setsudopolicy-v-id-mode-allowlist-windowseconds-src-storage-profiles-ml-1895504837) | `function` | `function setSudoPolicy(v, id, mode, allowlist, windowSeconds)` |
| [storage.profiles.update](File-src-storage-profiles-ml-1275066173.md#function-function-storage-profiles-update-function-update-v-profile-src-storage-profiles-ml-1266600832) | `function` | `function update(v, profile)` |
| [storage.sqlite.changes](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-changes-function-changes-db-src-storage-sqlite-ml-469459769) | `function` | `function changes(db)` |
| [storage.sqlite.close](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-close-function-close-db-src-storage-sqlite-ml-781388867) | `function` | `function close(db)` |
| [storage.sqlite.COLUMN_INTEGER](File-src-storage-sqlite-ml-92013215.md#constant-constant-storage-sqlite-column-integer-const-column-integer-1-src-storage-sqlite-ml-1881096813) | `constant` | `const COLUMN_INTEGER = 1` |
| [storage.sqlite.COLUMN_TEXT](File-src-storage-sqlite-ml-92013215.md#constant-constant-storage-sqlite-column-text-const-column-text-3-src-storage-sqlite-ml-1776029735) | `constant` | `const COLUMN_TEXT = 3` |
| [storage.sqlite.columnBlob](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnblob-function-columnblob-stmt-index-src-storage-sqlite-ml-182201915) | `function` | `function columnBlob(stmt, index)` |
| [storage.sqlite.columnInt](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columnint-function-columnint-stmt-index-src-storage-sqlite-ml-1907800401) | `function` | `function columnInt(stmt, index)` |
| [storage.sqlite.columnText](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntext-function-columntext-stmt-index-src-storage-sqlite-ml-1806795015) | `function` | `function columnText(stmt, index)` |
| [storage.sqlite.columnType](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-columntype-function-columntype-stmt-index-src-storage-sqlite-ml-2053533667) | `function` | `function columnType(stmt, index)` |
| [storage.sqlite.Db](Type-storage-sqlite-db-1433913396.md) | `struct` | `struct Db` |
| [storage.sqlite.Db.handle](Type-storage-sqlite-db-1433913396.md#field-field-storage-sqlite-db-handle-handle-src-storage-sqlite-ml-1861813676) | `field` | `handle` |
| [storage.sqlite.exec](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-exec-function-exec-db-sql-src-storage-sqlite-ml-663612415) | `function` | `function exec(db, sql)` |
| [storage.sqlite.finalize](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-finalize-function-finalize-stmt-src-storage-sqlite-ml-588523931) | `function` | `function finalize(stmt)` |
| [storage.sqlite.lastInsertId](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-lastinsertid-function-lastinsertid-db-src-storage-sqlite-ml-305198923) | `function` | `function lastInsertId(db)` |
| [storage.sqlite.open](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-open-function-open-path-src-storage-sqlite-ml-840512800) | `function` | `function open(path)` |
| [storage.sqlite.prepare](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-prepare-function-prepare-db-sql-src-storage-sqlite-ml-1749141417) | `function` | `function prepare(db, sql)` |
| [storage.sqlite.queryRow](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-queryrow-function-queryrow-db-sql-parameters-src-storage-sqlite-ml-633997743) | `function` | `function queryRow(db, sql, parameters)` |
| [storage.sqlite.run](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-run-function-run-db-sql-parameters-src-storage-sqlite-ml-1793898965) | `function` | `function run(db, sql, parameters)` |
| [storage.sqlite.SQLITE_DONE](File-src-storage-sqlite-ml-92013215.md#constant-constant-storage-sqlite-sqlite-done-const-sqlite-done-101-src-storage-sqlite-ml-1618949726) | `constant` | `const SQLITE_DONE = 101` |
| [storage.sqlite.step](File-src-storage-sqlite-ml-92013215.md#function-function-storage-sqlite-step-function-step-stmt-src-storage-sqlite-ml-1015103371) | `function` | `function step(stmt)` |
| [storage.sqlite.Stmt](Type-storage-sqlite-stmt-2126078152.md) | `struct` | `struct Stmt` |
| [storage.sqlite.Stmt.db](Type-storage-sqlite-stmt-2126078152.md#field-field-storage-sqlite-stmt-db-db-src-storage-sqlite-ml-400268920) | `field` | `db` |
| [storage.sqlite.Stmt.handle](Type-storage-sqlite-stmt-2126078152.md#field-field-storage-sqlite-stmt-handle-handle-src-storage-sqlite-ml-1530957784) | `field` | `handle` |
| [terminal.vt._clearGlyph](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-clearglyph-function-clearglyph-s-row-col-src-terminal-vt-ml-35076256) | `function` | `function _clearGlyph(s, row, col)` |
| [terminal.vt._putChar](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-putchar-function-putchar-s-cp-src-terminal-vt-ml-1330200597) | `function` | `function _putChar(s, cp)` |
| [terminal.vt._resizeCells](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resizecells-function-resizecells-cells-oldcols-oldrows-cols-rows-src-terminal-vt-ml-385545886) | `function` | `function _resizeCells(cells, oldCols, oldRows, cols, rows)` |
| [terminal.vt.blankCell](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-blankcell-function-blankcell-src-terminal-vt-ml-168442705) | `function` | `function blankCell()` |
| [terminal.vt.Cell](Type-terminal-vt-cell-2072211855.md) | `struct` | `struct Cell` |
| [terminal.vt.Cell.bg](Type-terminal-vt-cell-2072211855.md#field-field-terminal-vt-cell-bg-bg-src-terminal-vt-ml-894958718) | `field` | `bg` |
| [terminal.vt.Cell.cp](Type-terminal-vt-cell-2072211855.md#field-field-terminal-vt-cell-cp-cp-src-terminal-vt-ml-647804254) | `field` | `cp` |
| [terminal.vt.Cell.fg](Type-terminal-vt-cell-2072211855.md#field-field-terminal-vt-cell-fg-fg-src-terminal-vt-ml-1540627086) | `field` | `fg` |
| [terminal.vt.Cell.flags](Type-terminal-vt-cell-2072211855.md#field-field-terminal-vt-cell-flags-flags-src-terminal-vt-ml-1770959256) | `field` | `flags` |
| [terminal.vt.DEFAULT_BG](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-default-bg-const-default-bg-257-src-terminal-vt-ml-2024357568) | `constant` | `const DEFAULT_BG = 257` |
| [terminal.vt.DEFAULT_FG](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-default-fg-const-default-fg-256-src-terminal-vt-ml-1531274197) | `constant` | `const DEFAULT_FG = 256` |
| [terminal.vt.F_BOLD](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-f-bold-const-f-bold-1-src-terminal-vt-ml-1327087673) | `constant` | `const F_BOLD = 1` |
| [terminal.vt.F_DIM](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-f-dim-const-f-dim-8-src-terminal-vt-ml-602454730) | `constant` | `const F_DIM = 8` |
| [terminal.vt.F_REVERSE](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-f-reverse-const-f-reverse-4-src-terminal-vt-ml-102896654) | `constant` | `const F_REVERSE = 4` |
| [terminal.vt.F_UNDERLINE](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-f-underline-const-f-underline-2-src-terminal-vt-ml-1818930468) | `constant` | `const F_UNDERLINE = 2` |
| [terminal.vt.feed](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-feed-function-feed-s-data-src-terminal-vt-ml-1184844878) | `function` | `function feed(s, data)` |
| [terminal.vt.glyphText](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-glyphtext-function-glyphtext-cp-src-terminal-vt-ml-1627126980) | `function` | `function glyphText(cp)` |
| [terminal.vt.historyCell](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-historycell-function-historycell-s-index-col-src-terminal-vt-ml-1711641928) | `function` | `function historyCell(s, index, col)` |
| [terminal.vt.inputBytes](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-inputbytes-function-inputbytes-code-src-terminal-vt-ml-1717691800) | `function` | `function inputBytes(code)` |
| [terminal.vt.line](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-line-function-line-s-row-src-terminal-vt-ml-647164602) | `function` | `function line(s, row)` |
| [terminal.vt.MAX_CSI_PARAMS](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-max-csi-params-const-max-csi-params-32-src-terminal-vt-ml-1677288955) | `constant` | `const MAX_CSI_PARAMS = 32` |
| [terminal.vt.new](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-new-function-new-cols-80-rows-24-src-terminal-vt-ml-936376469) | `function` | `function new(cols = 80, rows = 24)` |
| [terminal.vt.resize](File-src-terminal-vt-ml-1987677264.md#function-function-terminal-vt-resize-function-resize-s-cols-rows-src-terminal-vt-ml-295950320) | `function` | `function resize(s, cols, rows)` |
| [terminal.vt.Screen](Type-terminal-vt-screen-1206161679.md) | `struct` | `struct Screen` |
| [terminal.vt.Screen.altActive](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-altactive-altactive-src-terminal-vt-ml-803621888) | `field` | `altActive` |
| [terminal.vt.Screen.autoWrap](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-autowrap-autowrap-src-terminal-vt-ml-1042830754) | `field` | `autoWrap` |
| [terminal.vt.Screen.cells](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-cells-cells-src-terminal-vt-ml-1783291468) | `field` | `cells` |
| [terminal.vt.Screen.charset](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-charset-charset-src-terminal-vt-ml-1272658664) | `field` | `charset` |
| [terminal.vt.Screen.cols](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-cols-cols-src-terminal-vt-ml-1012850746) | `field` | `cols` |
| [terminal.vt.Screen.csiParams](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-csiparams-csiparams-src-terminal-vt-ml-90609624) | `field` | `csiParams` |
| [terminal.vt.Screen.csiPrivate](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-csiprivate-csiprivate-src-terminal-vt-ml-628114932) | `field` | `csiPrivate` |
| [terminal.vt.Screen.csiValue](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-csivalue-csivalue-src-terminal-vt-ml-1962988340) | `field` | `csiValue` |
| [terminal.vt.Screen.cursorCol](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-cursorcol-cursorcol-src-terminal-vt-ml-351193856) | `field` | `cursorCol` |
| [terminal.vt.Screen.cursorRow](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-cursorrow-cursorrow-src-terminal-vt-ml-877307252) | `field` | `cursorRow` |
| [terminal.vt.Screen.cursorVisible](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-cursorvisible-cursorvisible-src-terminal-vt-ml-1938502444) | `field` | `cursorVisible` |
| [terminal.vt.Screen.dirty](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-dirty-dirty-src-terminal-vt-ml-1187552704) | `field` | `dirty` |
| [terminal.vt.Screen.escByte](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-escbyte-escbyte-src-terminal-vt-ml-1614694456) | `field` | `escByte` |
| [terminal.vt.Screen.historySize](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-historysize-historysize-src-terminal-vt-ml-729184980) | `field` | `historySize` |
| [terminal.vt.Screen.historyStart](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-historystart-historystart-src-terminal-vt-ml-2121904724) | `field` | `historyStart` |
| [terminal.vt.Screen.mainCells](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-maincells-maincells-src-terminal-vt-ml-1306640084) | `field` | `mainCells` |
| [terminal.vt.Screen.mainCol](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-maincol-maincol-src-terminal-vt-ml-818182992) | `field` | `mainCol` |
| [terminal.vt.Screen.mainRow](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-mainrow-mainrow-src-terminal-vt-ml-2128306752) | `field` | `mainRow` |
| [terminal.vt.Screen.mainWrap](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-mainwrap-mainwrap-src-terminal-vt-ml-1090773534) | `field` | `mainWrap` |
| [terminal.vt.Screen.penBg](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-penbg-penbg-src-terminal-vt-ml-1231857408) | `field` | `penBg` |
| [terminal.vt.Screen.penFg](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-penfg-penfg-src-terminal-vt-ml-1947072352) | `field` | `penFg` |
| [terminal.vt.Screen.penFlags](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-penflags-penflags-src-terminal-vt-ml-46691424) | `field` | `penFlags` |
| [terminal.vt.Screen.rows](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-rows-rows-src-terminal-vt-ml-727921838) | `field` | `rows` |
| [terminal.vt.Screen.rowsScrolled](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-rowsscrolled-rowsscrolled-src-terminal-vt-ml-1901684798) | `field` | `rowsScrolled` |
| [terminal.vt.Screen.savedBg](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-savedbg-savedbg-src-terminal-vt-ml-602894100) | `field` | `savedBg` |
| [terminal.vt.Screen.savedCol](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-savedcol-savedcol-src-terminal-vt-ml-1218356370) | `field` | `savedCol` |
| [terminal.vt.Screen.savedFg](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-savedfg-savedfg-src-terminal-vt-ml-1021780924) | `field` | `savedFg` |
| [terminal.vt.Screen.savedFlags](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-savedflags-savedflags-src-terminal-vt-ml-568272068) | `field` | `savedFlags` |
| [terminal.vt.Screen.savedRow](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-savedrow-savedrow-src-terminal-vt-ml-1617656502) | `field` | `savedRow` |
| [terminal.vt.Screen.scrollback](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-scrollback-scrollback-src-terminal-vt-ml-1664451116) | `field` | `scrollback` |
| [terminal.vt.Screen.scrollBottom](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-scrollbottom-scrollbottom-src-terminal-vt-ml-386977140) | `field` | `scrollBottom` |
| [terminal.vt.Screen.scrollTop](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-scrolltop-scrolltop-src-terminal-vt-ml-1560630168) | `field` | `scrollTop` |
| [terminal.vt.Screen.state](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-state-state-src-terminal-vt-ml-1468359928) | `field` | `state` |
| [terminal.vt.Screen.utf8Code](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-utf8code-utf8code-src-terminal-vt-ml-799676844) | `field` | `utf8Code` |
| [terminal.vt.Screen.utf8Need](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-utf8need-utf8need-src-terminal-vt-ml-1515025686) | `field` | `utf8Need` |
| [terminal.vt.Screen.utf8Value](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-utf8value-utf8value-src-terminal-vt-ml-2014265180) | `field` | `utf8Value` |
| [terminal.vt.Screen.wrapPending](Type-terminal-vt-screen-1206161679.md#field-field-terminal-vt-screen-wrappending-wrappending-src-terminal-vt-ml-452308968) | `field` | `wrapPending` |
| [terminal.vt.ST_TEXT](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-st-text-const-st-text-0-src-terminal-vt-ml-2054581106) | `constant` | `const ST_TEXT = 0` |
| [terminal.vt.WIDE_TAIL](File-src-terminal-vt-ml-1987677264.md#constant-constant-terminal-vt-wide-tail-const-wide-tail-0-src-terminal-vt-ml-1509761674) | `constant` | `const WIDE_TAIL = 0` |
| [ui.app._active](File-src-ui-app-ml-813605403.md#global-global-ui-app-active-active-src-ui-app-ml-1165437849) | `global` | `_active` |
| [ui.app._agentKeysWorker](File-src-ui-app-ml-813605403.md#function-function-ui-app-agentkeysworker-function-agentkeysworker-ignored-src-ui-app-ml-2141995896) | `function` | `function _agentKeysWorker(_ignored)` |
| [ui.app._aiConnection](File-src-ui-app-ml-813605403.md#global-global-ui-app-aiconnection-aiconnection-src-ui-app-ml-91947089) | `global` | `_aiConnection` |
| [ui.app._aiDeniedConnection](File-src-ui-app-ml-813605403.md#global-global-ui-app-aideniedconnection-aideniedconnection-src-ui-app-ml-99151933) | `global` | `_aiDeniedConnection` |
| [ui.app._aiMode](File-src-ui-app-ml-813605403.md#global-global-ui-app-aimode-aimode-src-ui-app-ml-1836627689) | `global` | `_aiMode` |
| [ui.app._aiModeText](File-src-ui-app-ml-813605403.md#function-function-ui-app-aimodetext-function-aimodetext-src-ui-app-ml-1032908149) | `function` | `function _aiModeText()` |
| [ui.app._aiServer](File-src-ui-app-ml-813605403.md#global-global-ui-app-aiserver-aiserver-src-ui-app-ml-1608011741) | `global` | `_aiServer` |
| [ui.app._app](File-src-ui-app-ml-813605403.md#global-global-ui-app-app-app-src-ui-app-ml-608757193) | `global` | `_app` |
| [ui.app._appendMcpMenu](File-src-ui-app-ml-813605403.md#function-function-ui-app-appendmcpmenu-function-appendmcpmenu-menu-tab-src-ui-app-ml-1138995141) | `function` | `function _appendMcpMenu(menu, tab)` |
| [ui.app._applyGlobalTabAccess](File-src-ui-app-ml-813605403.md#function-function-ui-app-applyglobaltabaccess-function-applyglobaltabaccess-src-ui-app-ml-137229437) | `function` | `function _applyGlobalTabAccess()` |
| [ui.app._authenticate](File-src-ui-app-ml-813605403.md#function-function-ui-app-authenticate-function-authenticate-t-profile-remember-src-ui-app-ml-1501354341) | `function` | `function _authenticate(t, profile, remember)` |
| [ui.app._bAi](File-src-ui-app-ml-813605403.md#global-global-ui-app-bai-bai-src-ui-app-ml-733068375) | `global` | `_bAi` |
| [ui.app._bConnect](File-src-ui-app-ml-813605403.md#global-global-ui-app-bconnect-bconnect-src-ui-app-ml-1460173725) | `global` | `_bConnect` |
| [ui.app._bDelete](File-src-ui-app-ml-813605403.md#global-global-ui-app-bdelete-bdelete-src-ui-app-ml-658210949) | `global` | `_bDelete` |
| [ui.app._bEdit](File-src-ui-app-ml-813605403.md#global-global-ui-app-bedit-bedit-src-ui-app-ml-1920315423) | `global` | `_bEdit` |
| [ui.app._bFiles](File-src-ui-app-ml-813605403.md#global-global-ui-app-bfiles-bfiles-src-ui-app-ml-1996925489) | `global` | `_bFiles` |
| [ui.app._bKeys](File-src-ui-app-ml-813605403.md#global-global-ui-app-bkeys-bkeys-src-ui-app-ml-1218951515) | `global` | `_bKeys` |
| [ui.app._bNew](File-src-ui-app-ml-813605403.md#global-global-ui-app-bnew-bnew-src-ui-app-ml-623907525) | `global` | `_bNew` |
| [ui.app._bSettings](File-src-ui-app-ml-813605403.md#global-global-ui-app-bsettings-bsettings-src-ui-app-ml-446344657) | `global` | `_bSettings` |
| [ui.app._bTabAi](File-src-ui-app-ml-813605403.md#global-global-ui-app-btabai-btabai-src-ui-app-ml-776170929) | `global` | `_bTabAi` |
| [ui.app._changeMasterPassword](File-src-ui-app-ml-813605403.md#function-function-ui-app-changemasterpassword-function-changemasterpassword-form-src-ui-app-ml-544041245) | `function` | `function _changeMasterPassword(form)` |
| [ui.app._changePasswordWorker](File-src-ui-app-ml-813605403.md#function-function-ui-app-changepasswordworker-function-changepasswordworker-request-src-ui-app-ml-893975544) | `function` | `function _changePasswordWorker(request)` |
| [ui.app._chrome](File-src-ui-app-ml-813605403.md#global-global-ui-app-chrome-chrome-src-ui-app-ml-1463881341) | `global` | `_chrome` |
| [ui.app._clientWidth](File-src-ui-app-ml-813605403.md#function-function-ui-app-clientwidth-function-clientwidth-src-ui-app-ml-498236211) | `function` | `function _clientWidth()` |
| [ui.app._clockTick](File-src-ui-app-ml-813605403.md#global-global-ui-app-clocktick-clocktick-src-ui-app-ml-1443974241) | `global` | `_clockTick` |
| [ui.app._closeLog](File-src-ui-app-ml-813605403.md#function-function-ui-app-closelog-function-closelog-tab-src-ui-app-ml-50728152) | `function` | `function _closeLog(tab)` |
| [ui.app._connectionHost](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionhost-function-connectionhost-t-profile-expected-src-ui-app-ml-2033975186) | `function` | `function _connectionHost(t, profile, expected)` |
| [ui.app._connectionPhase](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionphase-function-connectionphase-request-src-ui-app-ml-327114312) | `function` | `function _connectionPhase(request)` |
| [ui.app._connectionWorker](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectionworker-function-connectionworker-request-src-ui-app-ml-1174978710) | `function` | `function _connectionWorker(request)` |
| [ui.app._connectProfile](File-src-ui-app-ml-813605403.md#function-function-ui-app-connectprofile-function-connectprofile-profile-src-ui-app-ml-1132021752) | `function` | `function _connectProfile(profile)` |
| [ui.app._contentRect](File-src-ui-app-ml-813605403.md#function-function-ui-app-contentrect-function-contentrect-src-ui-app-ml-1060915091) | `function` | `function _contentRect()` |
| [ui.app._databasePath](File-src-ui-app-ml-813605403.md#function-function-ui-app-databasepath-function-databasepath-src-ui-app-ml-228419185) | `function` | `function _databasePath()` |
| [ui.app._dbPath](File-src-ui-app-ml-813605403.md#global-global-ui-app-dbpath-dbpath-src-ui-app-ml-265397801) | `global` | `_dbPath` |
| [ui.app._exportForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-exportform-exportform-src-ui-app-ml-1450325477) | `global` | `_exportForm` |
| [ui.app._exportPassForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-exportpassform-exportpassform-src-ui-app-ml-1515290849) | `global` | `_exportPassForm` |
| [ui.app._globalTabMode](File-src-ui-app-ml-813605403.md#function-function-ui-app-globaltabmode-function-globaltabmode-src-ui-app-ml-1712738867) | `function` | `function _globalTabMode()` |
| [ui.app._hint](File-src-ui-app-ml-813605403.md#global-global-ui-app-hint-hint-src-ui-app-ml-652743121) | `global` | `_hint` |
| [ui.app._keyForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-keyform-keyform-src-ui-app-ml-661231713) | `global` | `_keyForm` |
| [ui.app._lastHeight](File-src-ui-app-ml-813605403.md#global-global-ui-app-lastheight-lastheight-src-ui-app-ml-1698356969) | `global` | `_lastHeight` |
| [ui.app._lastWidth](File-src-ui-app-ml-813605403.md#global-global-ui-app-lastwidth-lastwidth-src-ui-app-ml-2041739183) | `global` | `_lastWidth` |
| [ui.app._loadSettings](File-src-ui-app-ml-813605403.md#function-function-ui-app-loadsettings-function-loadsettings-src-ui-app-ml-1661056355) | `function` | `function _loadSettings()` |
| [ui.app._logEvent](File-src-ui-app-ml-813605403.md#function-function-ui-app-logevent-function-logevent-tab-text-src-ui-app-ml-581167897) | `function` | `function _logEvent(tab, text)` |
| [ui.app._logsDirectory](File-src-ui-app-ml-813605403.md#function-function-ui-app-logsdirectory-function-logsdirectory-src-ui-app-ml-1741607927) | `function` | `function _logsDirectory()` |
| [ui.app._mcpPoll](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcppoll-function-mcppoll-src-ui-app-ml-1663387171) | `function` | `function _mcpPoll()` |
| [ui.app._mcpTabAccess](File-src-ui-app-ml-813605403.md#function-function-ui-app-mcptabaccess-function-mcptabaccess-tab-writing-src-ui-app-ml-706456412) | `function` | `function _mcpTabAccess(tab, writing)` |
| [ui.app._nameForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-nameform-nameform-src-ui-app-ml-2137260285) | `global` | `_nameForm` |
| [ui.app._nextSessionId](File-src-ui-app-ml-813605403.md#global-global-ui-app-nextsessionid-nextsessionid-src-ui-app-ml-976319139) | `global` | `_nextSessionId` |
| [ui.app._openAuthenticated](File-src-ui-app-ml-813605403.md#function-function-ui-app-openauthenticated-function-openauthenticated-profile-expected-src-ui-app-ml-480457577) | `function` | `function _openAuthenticated(profile, expected = "")` |
| [ui.app._passwordForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-passwordform-passwordform-src-ui-app-ml-1589373921) | `global` | `_passwordForm` |
| [ui.app._pickTabMcpAction](File-src-ui-app-ml-813605403.md#function-function-ui-app-picktabmcpaction-function-picktabmcpaction-ui-id-src-ui-app-ml-1985477023) | `function` | `function _pickTabMcpAction(_ui, id)` |
| [ui.app._pollUpdate](File-src-ui-app-ml-813605403.md#function-function-ui-app-pollupdate-function-pollupdate-src-ui-app-ml-2024407417) | `function` | `function _pollUpdate()` |
| [ui.app._profileAgentKeys](File-src-ui-app-ml-813605403.md#function-function-ui-app-profileagentkeys-function-profileagentkeys-src-ui-app-ml-582809821) | `function` | `function _profileAgentKeys()` |
| [ui.app._profileForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-profileform-profileform-src-ui-app-ml-1051879809) | `global` | `_profileForm` |
| [ui.app._profileList](File-src-ui-app-ml-813605403.md#global-global-ui-app-profilelist-profilelist-src-ui-app-ml-1123672081) | `global` | `_profileList` |
| [ui.app._profiles](File-src-ui-app-ml-813605403.md#global-global-ui-app-profiles-profiles-src-ui-app-ml-1901306873) | `global` | `_profiles` |
| [ui.app._recoverLogWorker](File-src-ui-app-ml-813605403.md#function-function-ui-app-recoverlogworker-function-recoverlogworker-request-src-ui-app-ml-2012788286) | `function` | `function _recoverLogWorker(request)` |
| [ui.app._refreshConnectedClock](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshconnectedclock-function-refreshconnectedclock-src-ui-app-ml-1389167799) | `function` | `function _refreshConnectedClock()` |
| [ui.app._revokeSudo](File-src-ui-app-ml-813605403.md#function-function-ui-app-revokesudo-function-revokesudo-profileid-src-ui-app-ml-1471384931) | `function` | `function _revokeSudo(profileId)` |
| [ui.app._run](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-path-src-ui-app-ml-2024260914) | `function` | `function _run(path)` |
| [ui.app._sessions](File-src-ui-app-ml-813605403.md#global-global-ui-app-sessions-sessions-src-ui-app-ml-489967909) | `global` | `_sessions` |
| [ui.app._setTabMcp](File-src-ui-app-ml-813605403.md#function-function-ui-app-settabmcp-function-settabmcp-tab-mode-src-ui-app-ml-217289307) | `function` | `function _setTabMcp(tab, mode)` |
| [ui.app._settingsFontFace](File-src-ui-app-ml-813605403.md#global-global-ui-app-settingsfontface-settingsfontface-src-ui-app-ml-673251241) | `global` | `_settingsFontFace` |
| [ui.app._settingsFontSize](File-src-ui-app-ml-813605403.md#global-global-ui-app-settingsfontsize-settingsfontsize-src-ui-app-ml-1614093921) | `global` | `_settingsFontSize` |
| [ui.app._settingsForm](File-src-ui-app-ml-813605403.md#global-global-ui-app-settingsform-settingsform-src-ui-app-ml-1836216113) | `global` | `_settingsForm` |
| [ui.app._settingsTimeoutSeconds](File-src-ui-app-ml-813605403.md#global-global-ui-app-settingstimeoutseconds-settingstimeoutseconds-src-ui-app-ml-290635253) | `global` | `_settingsTimeoutSeconds` |
| [ui.app._showSftpForTab](File-src-ui-app-ml-813605403.md#function-function-ui-app-showsftpfortab-function-showsftpfortab-tab-src-ui-app-ml-1030739776) | `function` | `function _showSftpForTab(tab)` |
| [ui.app._showTabMcp](File-src-ui-app-ml-813605403.md#function-function-ui-app-showtabmcp-function-showtabmcp-tab-src-ui-app-ml-1313191144) | `function` | `function _showTabMcp(tab)` |
| [ui.app._statusKind](File-src-ui-app-ml-813605403.md#global-global-ui-app-statuskind-statuskind-src-ui-app-ml-371032841) | `global` | `_statusKind` |
| [ui.app._sudoProfile](File-src-ui-app-ml-813605403.md#function-function-ui-app-sudoprofile-function-sudoprofile-tab-src-ui-app-ml-2084898470) | `function` | `function _sudoProfile(tab)` |
| [ui.app._tabStates](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabstates-function-tabstates-src-ui-app-ml-230932851) | `function` | `function _tabStates()` |
| [ui.app._tabTitles](File-src-ui-app-ml-813605403.md#function-function-ui-app-tabtitles-function-tabtitles-src-ui-app-ml-154516499) | `function` | `function _tabTitles()` |
| [ui.app._typingMode](File-src-ui-app-ml-813605403.md#global-global-ui-app-typingmode-typingmode-src-ui-app-ml-1278775773) | `global` | `_typingMode` |
| [ui.app._typingSeed](File-src-ui-app-ml-813605403.md#global-global-ui-app-typingseed-typingseed-src-ui-app-ml-815305013) | `global` | `_typingSeed` |
| [ui.app._updatePrompted](File-src-ui-app-ml-813605403.md#global-global-ui-app-updateprompted-updateprompted-src-ui-app-ml-1446136513) | `global` | `_updatePrompted` |
| [ui.app._vault](File-src-ui-app-ml-813605403.md#global-global-ui-app-vault-vault-src-ui-app-ml-373252335) | `global` | `_vault` |
| [ui.app._waitWorker](File-src-ui-app-ml-813605403.md#function-function-ui-app-waitworker-function-waitworker-worker-pumpterminals-src-ui-app-ml-10937524) | `function` | `function _waitWorker(worker, pumpTerminals)` |
| [ui.app._win](File-src-ui-app-ml-813605403.md#global-global-ui-app-win-win-src-ui-app-ml-1280105147) | `global` | `_win` |
| [ui.app.Authenticated](Type-ui-app-authenticated-2058994079.md) | `struct` | `struct Authenticated` |
| [ui.app.Authenticated.method](Type-ui-app-authenticated-2058994079.md#field-field-ui-app-authenticated-method-method-src-ui-app-ml-1101344693) | `field` | `method` |
| [ui.app.Authenticated.transport](Type-ui-app-authenticated-2058994079.md#field-field-ui-app-authenticated-transport-transport-src-ui-app-ml-1883597763) | `field` | `transport` |
| [ui.app.CMD_MCP_NONE](File-src-ui-app-ml-813605403.md#constant-constant-ui-app-cmd-mcp-none-const-cmd-mcp-none-1006-src-ui-app-ml-632485065) | `constant` | `const CMD_MCP_NONE = 1006` |
| [ui.app.CMD_MCP_READ](File-src-ui-app-ml-813605403.md#constant-constant-ui-app-cmd-mcp-read-const-cmd-mcp-read-1007-src-ui-app-ml-2063858794) | `constant` | `const CMD_MCP_READ = 1007` |
| [ui.app.CMD_MCP_WRITE](File-src-ui-app-ml-813605403.md#constant-constant-ui-app-cmd-mcp-write-const-cmd-mcp-write-1008-src-ui-app-ml-233110981) | `constant` | `const CMD_MCP_WRITE = 1008` |
| [ui.app.CMD_SFTP](File-src-ui-app-ml-813605403.md#constant-constant-ui-app-cmd-sftp-const-cmd-sftp-1005-src-ui-app-ml-228144000) | `constant` | `const CMD_SFTP = 1005` |
| [ui.app.ExportForm](Type-ui-app-exportform-2080020860.md) | `struct` | `struct ExportForm` |
| [ui.app.ExportForm.combo](Type-ui-app-exportform-2080020860.md#field-field-ui-app-exportform-combo-combo-src-ui-app-ml-790056716) | `field` | `combo` |
| [ui.app.ExportForm.form](Type-ui-app-exportform-2080020860.md#field-field-ui-app-exportform-form-form-src-ui-app-ml-2098698820) | `field` | `form` |
| [ui.app.ExportPassForm](Type-ui-app-exportpassform-1897975913.md) | `struct` | `struct ExportPassForm` |
| [ui.app.ExportPassForm.firstEdit](Type-ui-app-exportpassform-1897975913.md#field-field-ui-app-exportpassform-firstedit-firstedit-src-ui-app-ml-334323633) | `field` | `firstEdit` |
| [ui.app.ExportPassForm.form](Type-ui-app-exportpassform-1897975913.md#field-field-ui-app-exportpassform-form-form-src-ui-app-ml-1593855041) | `field` | `form` |
| [ui.app.ExportPassForm.passphrase](Type-ui-app-exportpassform-1897975913.md#field-field-ui-app-exportpassform-passphrase-passphrase-src-ui-app-ml-714153137) | `field` | `passphrase` |
| [ui.app.ExportPassForm.repeatEdit](Type-ui-app-exportpassform-1897975913.md#field-field-ui-app-exportpassform-repeatedit-repeatedit-src-ui-app-ml-1748277983) | `field` | `repeatEdit` |
| [ui.app.ExportPassForm.statusIndex](Type-ui-app-exportpassform-1897975913.md#field-field-ui-app-exportpassform-statusindex-statusindex-src-ui-app-ml-241683889) | `field` | `statusIndex` |
| [ui.app.KeyForm](Type-ui-app-keyform-1464091737.md) | `struct` | `struct KeyForm` |
| [ui.app.KeyForm.form](Type-ui-app-keyform-1464091737.md#field-field-ui-app-keyform-form-form-src-ui-app-ml-372680337) | `field` | `form` |
| [ui.app.KeyForm.items](Type-ui-app-keyform-1464091737.md#field-field-ui-app-keyform-items-items-src-ui-app-ml-128337581) | `field` | `items` |
| [ui.app.KeyForm.list](Type-ui-app-keyform-1464091737.md#field-field-ui-app-keyform-list-list-src-ui-app-ml-572593649) | `field` | `list` |
| [ui.app.KeyForm.statusIndex](Type-ui-app-keyform-1464091737.md#field-field-ui-app-keyform-statusindex-statusindex-src-ui-app-ml-1221495425) | `field` | `statusIndex` |
| [ui.app.MF_CHECKED](File-src-ui-app-ml-813605403.md#constant-constant-ui-app-mf-checked-const-mf-checked-8-src-ui-app-ml-1611884880) | `constant` | `const MF_CHECKED = 8` |
| [ui.app.NameForm](Type-ui-app-nameform-1964657981.md) | `struct` | `struct NameForm` |
| [ui.app.NameForm.edit](Type-ui-app-nameform-1964657981.md#field-field-ui-app-nameform-edit-edit-src-ui-app-ml-760726185) | `field` | `edit` |
| [ui.app.NameForm.form](Type-ui-app-nameform-1964657981.md#field-field-ui-app-nameform-form-form-src-ui-app-ml-835766321) | `field` | `form` |
| [ui.app.NameForm.statusIndex](Type-ui-app-nameform-1964657981.md#field-field-ui-app-nameform-statusindex-statusindex-src-ui-app-ml-1870178977) | `field` | `statusIndex` |
| [ui.app.PasswordForm](Type-ui-app-passwordform-1392605423.md) | `struct` | `struct PasswordForm` |
| [ui.app.PasswordForm.currentEdit](Type-ui-app-passwordform-1392605423.md#field-field-ui-app-passwordform-currentedit-currentedit-src-ui-app-ml-452402247) | `field` | `currentEdit` |
| [ui.app.PasswordForm.errorIndex](Type-ui-app-passwordform-1392605423.md#field-field-ui-app-passwordform-errorindex-errorindex-src-ui-app-ml-1626398287) | `field` | `errorIndex` |
| [ui.app.PasswordForm.form](Type-ui-app-passwordform-1392605423.md#field-field-ui-app-passwordform-form-form-src-ui-app-ml-1154513183) | `field` | `form` |
| [ui.app.PasswordForm.newEdit](Type-ui-app-passwordform-1392605423.md#field-field-ui-app-passwordform-newedit-newedit-src-ui-app-ml-1535729775) | `field` | `newEdit` |
| [ui.app.PasswordForm.repeatEdit](Type-ui-app-passwordform-1392605423.md#field-field-ui-app-passwordform-repeatedit-repeatedit-src-ui-app-ml-787564869) | `field` | `repeatEdit` |
| [ui.app.ProfileForm](Type-ui-app-profileform-209000371.md) | `struct` | `struct ProfileForm` |
| [ui.app.ProfileForm.allowlistEdit](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-allowlistedit-allowlistedit-src-ui-app-ml-1243629483) | `field` | `allowlistEdit` |
| [ui.app.ProfileForm.authBox](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-authbox-authbox-src-ui-app-ml-464327087) | `field` | `authBox` |
| [ui.app.ProfileForm.errorIndex](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-errorindex-errorindex-src-ui-app-ml-1116964287) | `field` | `errorIndex` |
| [ui.app.ProfileForm.form](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-form-form-src-ui-app-ml-2139848655) | `field` | `form` |
| [ui.app.ProfileForm.hostEdit](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-hostedit-hostedit-src-ui-app-ml-133179763) | `field` | `hostEdit` |
| [ui.app.ProfileForm.keyBox](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-keybox-keybox-src-ui-app-ml-804608351) | `field` | `keyBox` |
| [ui.app.ProfileForm.keyIds](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-keyids-keyids-src-ui-app-ml-847048901) | `field` | `keyIds` |
| [ui.app.ProfileForm.nameEdit](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-nameedit-nameedit-src-ui-app-ml-1280501613) | `field` | `nameEdit` |
| [ui.app.ProfileForm.portEdit](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-portedit-portedit-src-ui-app-ml-2129699237) | `field` | `portEdit` |
| [ui.app.ProfileForm.profileId](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-profileid-profileid-src-ui-app-ml-1749186571) | `field` | `profileId` |
| [ui.app.ProfileForm.secretEdit](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-secretedit-secretedit-src-ui-app-ml-1000657663) | `field` | `secretEdit` |
| [ui.app.ProfileForm.sudoModeBox](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-sudomodebox-sudomodebox-src-ui-app-ml-356314247) | `field` | `sudoModeBox` |
| [ui.app.ProfileForm.sudoWindowBox](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-sudowindowbox-sudowindowbox-src-ui-app-ml-1443466815) | `field` | `sudoWindowBox` |
| [ui.app.ProfileForm.userEdit](Type-ui-app-profileform-209000371.md#field-field-ui-app-profileform-useredit-useredit-src-ui-app-ml-977949361) | `field` | `userEdit` |
| [ui.app.refreshKeys](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshkeys-function-refreshkeys-src-ui-app-ml-1256941537) | `function` | `function refreshKeys()` |
| [ui.app.refreshProfiles](File-src-ui-app-ml-813605403.md#function-function-ui-app-refreshprofiles-function-refreshprofiles-src-ui-app-ml-1390761205) | `function` | `function refreshProfiles()` |
| [ui.app.run](File-src-ui-app-ml-813605403.md#function-function-ui-app-run-function-run-args-src-ui-app-ml-1136260670) | `function` | `function run(args)` |
| [ui.app.SettingsForm](Type-ui-app-settingsform-1686874539.md) | `struct` | `struct SettingsForm` |
| [ui.app.SettingsForm.errorIndex](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-errorindex-errorindex-src-ui-app-ml-2094749207) | `field` | `errorIndex` |
| [ui.app.SettingsForm.faceBox](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-facebox-facebox-src-ui-app-ml-282785975) | `field` | `faceBox` |
| [ui.app.SettingsForm.form](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-form-form-src-ui-app-ml-1903674695) | `field` | `form` |
| [ui.app.SettingsForm.hostKeys](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-hostkeys-hostkeys-src-ui-app-ml-690114467) | `field` | `hostKeys` |
| [ui.app.SettingsForm.hostList](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-hostlist-hostlist-src-ui-app-ml-1605254103) | `field` | `hostList` |
| [ui.app.SettingsForm.languageBox](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-languagebox-languagebox-src-ui-app-ml-1091266291) | `field` | `languageBox` |
| [ui.app.SettingsForm.sizeBox](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-sizebox-sizebox-src-ui-app-ml-1384331255) | `field` | `sizeBox` |
| [ui.app.SettingsForm.timeoutBox](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-timeoutbox-timeoutbox-src-ui-app-ml-1259225135) | `field` | `timeoutBox` |
| [ui.app.SettingsForm.typingBox](Type-ui-app-settingsform-1686874539.md#field-field-ui-app-settingsform-typingbox-typingbox-src-ui-app-ml-1322712119) | `field` | `typingBox` |
| [ui.app.syncClientSize](File-src-ui-app-ml-813605403.md#function-function-ui-app-syncclientsize-function-syncclientsize-src-ui-app-ml-824742931) | `function` | `function syncClientSize()` |
| [ui.app.Tab](Type-ui-app-tab-1379355963.md) | `struct` | `struct Tab` |
| [ui.app.Tab.closed](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-closed-closed-src-ui-app-ml-182173027) | `field` | `closed` |
| [ui.app.Tab.connectedAt](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-connectedat-connectedat-src-ui-app-ml-1096396259) | `field` | `connectedAt` |
| [ui.app.Tab.connectionProfile](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-connectionprofile-connectionprofile-src-ui-app-ml-183813379) | `field` | `connectionProfile` |
| [ui.app.Tab.diagnostic](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-diagnostic-diagnostic-src-ui-app-ml-35120549) | `field` | `diagnostic` |
| [ui.app.Tab.index](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-index-index-src-ui-app-ml-113212383) | `field` | `index` |
| [ui.app.Tab.log](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-log-log-src-ui-app-ml-1046993667) | `field` | `log` |
| [ui.app.Tab.logFailed](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-logfailed-logfailed-src-ui-app-ml-2140726223) | `field` | `logFailed` |
| [ui.app.Tab.mcpGeneration](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-mcpgeneration-mcpgeneration-src-ui-app-ml-236826779) | `field` | `mcpGeneration` |
| [ui.app.Tab.mcpMode](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-mcpmode-mcpmode-src-ui-app-ml-714989579) | `field` | `mcpMode` |
| [ui.app.Tab.osDeadline](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-osdeadline-osdeadline-src-ui-app-ml-1746512891) | `field` | `osDeadline` |
| [ui.app.Tab.pendingCommand](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-pendingcommand-pendingcommand-src-ui-app-ml-1076014611) | `field` | `pendingCommand` |
| [ui.app.Tab.profileId](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-profileid-profileid-src-ui-app-ml-647868703) | `field` | `profileId` |
| [ui.app.Tab.sess](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sess-sess-src-ui-app-ml-1937689139) | `field` | `sess` |
| [ui.app.Tab.sessionId](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sessionid-sessionid-src-ui-app-ml-511431127) | `field` | `sessionId` |
| [ui.app.Tab.sudoAllowedUntil](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoalloweduntil-sudoalloweduntil-src-ui-app-ml-658835685) | `field` | `sudoAllowedUntil` |
| [ui.app.Tab.sudoExpectAt](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoexpectat-sudoexpectat-src-ui-app-ml-142986785) | `field` | `sudoExpectAt` |
| [ui.app.Tab.sudoExpectCommand](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoexpectcommand-sudoexpectcommand-src-ui-app-ml-679403639) | `field` | `sudoExpectCommand` |
| [ui.app.Tab.sudoExpectOrigin](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoexpectorigin-sudoexpectorigin-src-ui-app-ml-330353627) | `field` | `sudoExpectOrigin` |
| [ui.app.Tab.sudoPrivate](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoprivate-sudoprivate-src-ui-app-ml-1556857971) | `field` | `sudoPrivate` |
| [ui.app.Tab.sudoProfile](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoprofile-sudoprofile-src-ui-app-ml-1113088547) | `field` | `sudoProfile` |
| [ui.app.Tab.sudoSeenRow](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoseenrow-sudoseenrow-src-ui-app-ml-1448305659) | `field` | `sudoSeenRow` |
| [ui.app.Tab.sudoSeenText](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudoseentext-sudoseentext-src-ui-app-ml-127336741) | `field` | `sudoSeenText` |
| [ui.app.Tab.sudoSendAt](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudosendat-sudosendat-src-ui-app-ml-2026083351) | `field` | `sudoSendAt` |
| [ui.app.Tab.sudoSendCommand](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-sudosendcommand-sudosendcommand-src-ui-app-ml-747330263) | `field` | `sudoSendCommand` |
| [ui.app.Tab.summary](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-summary-summary-src-ui-app-ml-1253438219) | `field` | `summary` |
| [ui.app.Tab.term](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-term-term-src-ui-app-ml-588883299) | `field` | `term` |
| [ui.app.Tab.title](Type-ui-app-tab-1379355963.md#field-field-ui-app-tab-title-title-src-ui-app-ml-1914560011) | `field` | `title` |
| [ui.button._classNameBytes](File-src-ui-button-ml-376236744.md#global-global-ui-button-classnamebytes-classnamebytes-src-ui-button-ml-241546051) | `global` | `_classNameBytes` |
| [ui.button._classRegistered](File-src-ui-button-ml-376236744.md#global-global-ui-button-classregistered-classregistered-src-ui-button-ml-379856701) | `global` | `_classRegistered` |
| [ui.button._procPtr](File-src-ui-button-ml-376236744.md#global-global-ui-button-procptr-procptr-src-ui-button-ml-103465733) | `global` | `_procPtr` |
| [ui.button._states](File-src-ui-button-ml-376236744.md#global-global-ui-button-states-states-src-ui-button-ml-1392107935) | `global` | `_states` |
| [ui.button.Btn](Type-ui-button-btn-95741169.md) | `struct` | `struct Btn` |
| [ui.button.Btn.clicked](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-clicked-clicked-src-ui-button-ml-2086243998) | `field` | `clicked` |
| [ui.button.Btn.enabled](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-enabled-enabled-src-ui-button-ml-1771692318) | `field` | `enabled` |
| [ui.button.Btn.font](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-font-font-src-ui-button-ml-1164461460) | `field` | `font` |
| [ui.button.Btn.hover](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-hover-hover-src-ui-button-ml-1628047462) | `field` | `hover` |
| [ui.button.Btn.hwnd](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-hwnd-hwnd-src-ui-button-ml-1768991900) | `field` | `hwnd` |
| [ui.button.Btn.kind](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-kind-kind-src-ui-button-ml-1200441794) | `field` | `kind` |
| [ui.button.Btn.pressed](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-pressed-pressed-src-ui-button-ml-1350497222) | `field` | `pressed` |
| [ui.button.Btn.text](Type-ui-button-btn-95741169.md#field-field-ui-button-btn-text-text-src-ui-button-ml-1430188664) | `field` | `text` |
| [ui.button.create](File-src-ui-button-ml-376236744.md#function-function-ui-button-create-function-create-parent-x-y-width-height-text-kind-src-ui-button-ml-546106880) | `function` | `function create(parent, x, y, width, height, text, kind)` |
| [ui.button.destroy](File-src-ui-button-ml-376236744.md#function-function-ui-button-destroy-function-destroy-state-src-ui-button-ml-187187794) | `function` | `function destroy(state)` |
| [ui.button.move](File-src-ui-button-ml-376236744.md#function-function-ui-button-move-function-move-state-x-y-width-height-src-ui-button-ml-310145504) | `function` | `function move(state, x, y, width, height)` |
| [ui.button.setText](File-src-ui-button-ml-376236744.md#function-function-ui-button-settext-function-settext-state-text-src-ui-button-ml-2038455907) | `function` | `function setText(state, text)` |
| [ui.button.show](File-src-ui-button-ml-376236744.md#function-function-ui-button-show-function-show-state-visible-src-ui-button-ml-20342220) | `function` | `function show(state, visible)` |
| [ui.button.takeClick](File-src-ui-button-ml-376236744.md#function-function-ui-button-takeclick-function-takeclick-state-src-ui-button-ml-1110834908) | `function` | `function takeClick(state)` |
| [ui.chrome._classNameBytes](File-src-ui-chrome-ml-243430954.md#global-global-ui-chrome-classnamebytes-classnamebytes-src-ui-chrome-ml-1389317291) | `global` | `_classNameBytes` |
| [ui.chrome._classRegistered](File-src-ui-chrome-ml-243430954.md#global-global-ui-chrome-classregistered-classregistered-src-ui-chrome-ml-1924350805) | `global` | `_classRegistered` |
| [ui.chrome._procPtr](File-src-ui-chrome-ml-243430954.md#global-global-ui-chrome-procptr-procptr-src-ui-chrome-ml-1127920517) | `global` | `_procPtr` |
| [ui.chrome._states](File-src-ui-chrome-ml-243430954.md#global-global-ui-chrome-states-states-src-ui-chrome-ml-845952943) | `global` | `_states` |
| [ui.chrome.Chrome](Type-ui-chrome-chrome-566943275.md) | `struct` | `struct Chrome` |
| [ui.chrome.Chrome.actionHover](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-actionhover-actionhover-src-ui-chrome-ml-206189302) | `field` | `actionHover` |
| [ui.chrome.Chrome.actionVisible](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-actionvisible-actionvisible-src-ui-chrome-ml-1291284590) | `field` | `actionVisible` |
| [ui.chrome.Chrome.active](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-active-active-src-ui-chrome-ml-1361821386) | `field` | `active` |
| [ui.chrome.Chrome.fontStatus](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-fontstatus-fontstatus-src-ui-chrome-ml-607196220) | `field` | `fontStatus` |
| [ui.chrome.Chrome.fontTab](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-fonttab-fonttab-src-ui-chrome-ml-962747070) | `field` | `fontTab` |
| [ui.chrome.Chrome.fontTitle](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-fonttitle-fonttitle-src-ui-chrome-ml-219127366) | `field` | `fontTitle` |
| [ui.chrome.Chrome.height](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-height-height-src-ui-chrome-ml-586799120) | `field` | `height` |
| [ui.chrome.Chrome.hover](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-hover-hover-src-ui-chrome-ml-44677622) | `field` | `hover` |
| [ui.chrome.Chrome.hwnd](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-hwnd-hwnd-src-ui-chrome-ml-2122135092) | `field` | `hwnd` |
| [ui.chrome.Chrome.memBmp](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-membmp-membmp-src-ui-chrome-ml-1200846118) | `field` | `memBmp` |
| [ui.chrome.Chrome.memDC](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-memdc-memdc-src-ui-chrome-ml-1113494706) | `field` | `memDC` |
| [ui.chrome.Chrome.memH](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-memh-memh-src-ui-chrome-ml-1991198976) | `field` | `memH` |
| [ui.chrome.Chrome.memW](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-memw-memw-src-ui-chrome-ml-1465076030) | `field` | `memW` |
| [ui.chrome.Chrome.menuPending](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-menupending-menupending-src-ui-chrome-ml-1679747718) | `field` | `menuPending` |
| [ui.chrome.Chrome.pending](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-pending-pending-src-ui-chrome-ml-295656974) | `field` | `pending` |
| [ui.chrome.Chrome.states](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-states-states-src-ui-chrome-ml-976666402) | `field` | `states` |
| [ui.chrome.Chrome.statusKind](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-statuskind-statuskind-src-ui-chrome-ml-1263231190) | `field` | `statusKind` |
| [ui.chrome.Chrome.statusText](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-statustext-statustext-src-ui-chrome-ml-226696188) | `field` | `statusText` |
| [ui.chrome.Chrome.tabs](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-tabs-tabs-src-ui-chrome-ml-358988502) | `field` | `tabs` |
| [ui.chrome.Chrome.width](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-width-width-src-ui-chrome-ml-851676634) | `field` | `width` |
| [ui.chrome.Chrome.widths](Type-ui-chrome-chrome-566943275.md#field-field-ui-chrome-chrome-widths-widths-src-ui-chrome-ml-1037452748) | `field` | `widths` |
| [ui.chrome.create](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-create-function-create-parent-x-y-width-height-src-ui-chrome-ml-110318329) | `function` | `function create(parent, x, y, width, height)` |
| [ui.chrome.destroy](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-destroy-function-destroy-state-src-ui-chrome-ml-1857039682) | `function` | `function destroy(state)` |
| [ui.chrome.headerHeight](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-headerheight-function-headerheight-state-src-ui-chrome-ml-868262822) | `function` | `function headerHeight(state)` |
| [ui.chrome.move](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-move-function-move-state-x-y-width-height-src-ui-chrome-ml-1998559020) | `function` | `function move(state, x, y, width, height)` |
| [ui.chrome.setAction](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setaction-function-setaction-state-visible-src-ui-chrome-ml-127205556) | `function` | `function setAction(state, visible)` |
| [ui.chrome.setActive](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setactive-function-setactive-state-active-src-ui-chrome-ml-1796423976) | `function` | `function setActive(state, active)` |
| [ui.chrome.setStatus](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-setstatus-function-setstatus-state-kind-text-src-ui-chrome-ml-974367875) | `function` | `function setStatus(state, kind, text)` |
| [ui.chrome.setTabs](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-settabs-function-settabs-state-titles-states-active-src-ui-chrome-ml-126956585) | `function` | `function setTabs(state, titles, states, active)` |
| [ui.chrome.statusHeight](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-statusheight-function-statusheight-state-src-ui-chrome-ml-1953783034) | `function` | `function statusHeight(state)` |
| [ui.chrome.takeClick](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takeclick-function-takeclick-state-src-ui-chrome-ml-84608084) | `function` | `function takeClick(state)` |
| [ui.chrome.takeMenu](File-src-ui-chrome-ml-243430954.md#function-function-ui-chrome-takemenu-function-takemenu-state-src-ui-chrome-ml-972431298) | `function` | `function takeMenu(state)` |
| [ui.form._classNameBytes](File-src-ui-form-ml-1023373182.md#global-global-ui-form-classnamebytes-classnamebytes-src-ui-form-ml-350506123) | `global` | `_classNameBytes` |
| [ui.form._classRegistered](File-src-ui-form-ml-1023373182.md#global-global-ui-form-classregistered-classregistered-src-ui-form-ml-1571142485) | `global` | `_classRegistered` |
| [ui.form._fieldProcPtr](File-src-ui-form-ml-1023373182.md#global-global-ui-form-fieldprocptr-fieldprocptr-src-ui-form-ml-1091664863) | `global` | `_fieldProcPtr` |
| [ui.form._procPtr](File-src-ui-form-ml-1023373182.md#global-global-ui-form-procptr-procptr-src-ui-form-ml-1614752245) | `global` | `_procPtr` |
| [ui.form.addButton](File-src-ui-form-ml-1023373182.md#function-function-ui-form-addbutton-function-addbutton-state-x-y-width-height-caption-kind-id-src-ui-form-ml-2105893467) | `function` | `function addButton(state, x, y, width, height, caption, kind, id)` |
| [ui.form.alert](File-src-ui-form-ml-1023373182.md#function-function-ui-form-alert-function-alert-app-owner-title-message-src-ui-form-ml-169573906) | `function` | `function alert(app, owner, title, message)` |
| [ui.form.ask](File-src-ui-form-ml-1023373182.md#function-function-ui-form-ask-function-ask-app-owner-state-handler-onidle-void-src-ui-form-ml-383021528) | `function` | `function ask(app, owner, state, handler, onIdle = void)` |
| [ui.form.combo](File-src-ui-form-ml-1023373182.md#function-function-ui-form-combo-function-combo-state-x-y-width-items-selected-src-ui-form-ml-681634808) | `function` | `function combo(state, x, y, width, items, selected)` |
| [ui.form.comboIndex](File-src-ui-form-ml-1023373182.md#function-function-ui-form-comboindex-function-comboindex-handle-src-ui-form-ml-899114251) | `function` | `function comboIndex(handle)` |
| [ui.form.confirm](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirm-function-confirm-app-owner-title-message-oktext-kind-src-ui-form-ml-1830800885) | `function` | `function confirm(app, owner, title, message, okText, kind)` |
| [ui.form.confirmDetail](File-src-ui-form-ml-1023373182.md#function-function-ui-form-confirmdetail-function-confirmdetail-app-owner-title-message-detail-oktext-kind-src-ui-form-ml-1069475070) | `function` | `function confirmDetail(app, owner, title, message, detail, okText, kind)` |
| [ui.form.create](File-src-ui-form-ml-1023373182.md#function-function-ui-form-create-function-create-owner-title-subtitle-width-height-src-ui-form-ml-1168535733) | `function` | `function create(owner, title, subtitle, width, height)` |
| [ui.form.edit](File-src-ui-form-ml-1023373182.md#function-function-ui-form-edit-function-edit-state-x-y-width-height-value-kind-src-ui-form-ml-186407047) | `function` | `function edit(state, x, y, width, height, value, kind)` |
| [ui.form.Form](Type-ui-form-form-510741643.md) | `struct` | `struct Form` |
| [ui.form.Form.buttons](Type-ui-form-form-510741643.md#field-field-ui-form-form-buttons-buttons-src-ui-form-ml-1452679830) | `field` | `buttons` |
| [ui.form.Form.done](Type-ui-form-form-510741643.md#field-field-ui-form-form-done-done-src-ui-form-ml-213764426) | `field` | `done` |
| [ui.form.Form.editBrush](Type-ui-form-form-510741643.md#field-field-ui-form-form-editbrush-editbrush-src-ui-form-ml-1610595406) | `field` | `editBrush` |
| [ui.form.Form.fields](Type-ui-form-form-510741643.md#field-field-ui-form-form-fields-fields-src-ui-form-ml-1609378672) | `field` | `fields` |
| [ui.form.Form.fontBody](Type-ui-form-form-510741643.md#field-field-ui-form-form-fontbody-fontbody-src-ui-form-ml-1327577068) | `field` | `fontBody` |
| [ui.form.Form.fontError](Type-ui-form-form-510741643.md#field-field-ui-form-form-fonterror-fonterror-src-ui-form-ml-1816391170) | `field` | `fontError` |
| [ui.form.Form.fontHead](Type-ui-form-form-510741643.md#field-field-ui-form-form-fonthead-fonthead-src-ui-form-ml-461386532) | `field` | `fontHead` |
| [ui.form.Form.fontNote](Type-ui-form-form-510741643.md#field-field-ui-form-form-fontnote-fontnote-src-ui-form-ml-880988596) | `field` | `fontNote` |
| [ui.form.Form.fontSubtitle](Type-ui-form-form-510741643.md#field-field-ui-form-form-fontsubtitle-fontsubtitle-src-ui-form-ml-332797640) | `field` | `fontSubtitle` |
| [ui.form.Form.fontTitle](Type-ui-form-form-510741643.md#field-field-ui-form-form-fonttitle-fonttitle-src-ui-form-ml-1473919578) | `field` | `fontTitle` |
| [ui.form.Form.handler](Type-ui-form-form-510741643.md#field-field-ui-form-form-handler-handler-src-ui-form-ml-1990386858) | `field` | `handler` |
| [ui.form.Form.height](Type-ui-form-form-510741643.md#field-field-ui-form-form-height-height-src-ui-form-ml-818168708) | `field` | `height` |
| [ui.form.Form.hwnd](Type-ui-form-form-510741643.md#field-field-ui-form-form-hwnd-hwnd-src-ui-form-ml-1550770712) | `field` | `hwnd` |
| [ui.form.Form.labels](Type-ui-form-form-510741643.md#field-field-ui-form-form-labels-labels-src-ui-form-ml-567667768) | `field` | `labels` |
| [ui.form.Form.listBrush](Type-ui-form-form-510741643.md#field-field-ui-form-form-listbrush-listbrush-src-ui-form-ml-1146168578) | `field` | `listBrush` |
| [ui.form.Form.pressed](Type-ui-form-form-510741643.md#field-field-ui-form-form-pressed-pressed-src-ui-form-ml-751385034) | `field` | `pressed` |
| [ui.form.Form.result](Type-ui-form-form-510741643.md#field-field-ui-form-form-result-result-src-ui-form-ml-696061908) | `field` | `result` |
| [ui.form.Form.subtitle](Type-ui-form-form-510741643.md#field-field-ui-form-form-subtitle-subtitle-src-ui-form-ml-1739016466) | `field` | `subtitle` |
| [ui.form.Form.title](Type-ui-form-form-510741643.md#field-field-ui-form-form-title-title-src-ui-form-ml-1028903938) | `field` | `title` |
| [ui.form.Form.width](Type-ui-form-form-510741643.md#field-field-ui-form-form-width-width-src-ui-form-ml-1179077438) | `field` | `width` |
| [ui.form.FormButton](Type-ui-form-formbutton-1832660563.md) | `struct` | `struct FormButton` |
| [ui.form.FormButton.btn](Type-ui-form-formbutton-1832660563.md#field-field-ui-form-formbutton-btn-btn-src-ui-form-ml-1916541534) | `field` | `btn` |
| [ui.form.FormButton.id](Type-ui-form-formbutton-1832660563.md#field-field-ui-form-formbutton-id-id-src-ui-form-ml-1598933640) | `field` | `id` |
| [ui.form.FormField](Type-ui-form-formfield-983801909.md) | `struct` | `struct FormField` |
| [ui.form.FormField.handle](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-handle-handle-src-ui-form-ml-266180656) | `field` | `handle` |
| [ui.form.FormField.height](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-height-height-src-ui-form-ml-2041577730) | `field` | `height` |
| [ui.form.FormField.kind](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-kind-kind-src-ui-form-ml-115464284) | `field` | `kind` |
| [ui.form.FormField.proc](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-proc-proc-src-ui-form-ml-1493914832) | `field` | `proc` |
| [ui.form.FormField.width](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-width-width-src-ui-form-ml-2002950412) | `field` | `width` |
| [ui.form.FormField.x](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-x-x-src-ui-form-ml-246877344) | `field` | `x` |
| [ui.form.FormField.y](Type-ui-form-formfield-983801909.md#field-field-ui-form-formfield-y-y-src-ui-form-ml-1836819300) | `field` | `y` |
| [ui.form.FormLabel](Type-ui-form-formlabel-857065539.md) | `struct` | `struct FormLabel` |
| [ui.form.FormLabel.height](Type-ui-form-formlabel-857065539.md#field-field-ui-form-formlabel-height-height-src-ui-form-ml-482768332) | `field` | `height` |
| [ui.form.FormLabel.kind](Type-ui-form-formlabel-857065539.md#field-field-ui-form-formlabel-kind-kind-src-ui-form-ml-1812588070) | `field` | `kind` |
| [ui.form.FormLabel.text](Type-ui-form-formlabel-857065539.md#field-field-ui-form-formlabel-text-text-src-ui-form-ml-2035354052) | `field` | `text` |
| [ui.form.FormLabel.width](Type-ui-form-formlabel-857065539.md#field-field-ui-form-formlabel-width-width-src-ui-form-ml-2146960934) | `field` | `width` |
| [ui.form.FormLabel.x](Type-ui-form-formlabel-857065539.md#field-field-ui-form-formlabel-x-x-src-ui-form-ml-1988594530) | `field` | `x` |
| [ui.form.FormLabel.y](Type-ui-form-formlabel-857065539.md#field-field-ui-form-formlabel-y-y-src-ui-form-ml-1929396206) | `field` | `y` |
| [ui.form.label](File-src-ui-form-ml-1023373182.md#function-function-ui-form-label-function-label-state-text-x-y-width-height-kind-src-ui-form-ml-452382967) | `function` | `function label(state, text, x, y, width, height, kind)` |
| [ui.form.listbox](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listbox-function-listbox-state-x-y-width-height-items-selected-src-ui-form-ml-1543774023) | `function` | `function listbox(state, x, y, width, height, items, selected)` |
| [ui.form.listIndex](File-src-ui-form-ml-1023373182.md#function-function-ui-form-listindex-function-listindex-handle-src-ui-form-ml-656711787) | `function` | `function listIndex(handle)` |
| [ui.form.setLabel](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabel-function-setlabel-state-index-text-src-ui-form-ml-225592161) | `function` | `function setLabel(state, index, text)` |
| [ui.form.setLabelKind](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlabelkind-function-setlabelkind-state-index-kind-src-ui-form-ml-567347912) | `function` | `function setLabelKind(state, index, kind)` |
| [ui.form.setList](File-src-ui-form-ml-1023373182.md#function-function-ui-form-setlist-function-setlist-state-handle-items-selected-src-ui-form-ml-771553921) | `function` | `function setList(state, handle, items, selected)` |
| [ui.form.showText](File-src-ui-form-ml-1023373182.md#function-function-ui-form-showtext-function-showtext-app-owner-title-subtitle-content-src-ui-form-ml-62323536) | `function` | `function showText(app, owner, title, subtitle, content)` |
| [ui.form.text](File-src-ui-form-ml-1023373182.md#function-function-ui-form-text-function-text-handle-src-ui-form-ml-1378906175) | `function` | `function text(handle)` |
| [ui.form.window](File-src-ui-form-ml-1023373182.md#function-function-ui-form-window-function-window-state-src-ui-form-ml-88745714) | `function` | `function window(state)` |
| [ui.prompt._classNameBytes](File-src-ui-prompt-ml-211496722.md#global-global-ui-prompt-classnamebytes-classnamebytes-src-ui-prompt-ml-682458183) | `global` | `_classNameBytes` |
| [ui.prompt._classRegistered](File-src-ui-prompt-ml-211496722.md#global-global-ui-prompt-classregistered-classregistered-src-ui-prompt-ml-950064917) | `global` | `_classRegistered` |
| [ui.prompt._editProcPtr](File-src-ui-prompt-ml-211496722.md#global-global-ui-prompt-editprocptr-editprocptr-src-ui-prompt-ml-817450461) | `global` | `_editProcPtr` |
| [ui.prompt._procPtr](File-src-ui-prompt-ml-211496722.md#global-global-ui-prompt-procptr-procptr-src-ui-prompt-ml-125672565) | `global` | `_procPtr` |
| [ui.prompt._states](File-src-ui-prompt-ml-211496722.md#global-global-ui-prompt-states-states-src-ui-prompt-ml-1263902539) | `global` | `_states` |
| [ui.prompt.ask](File-src-ui-prompt-ml-211496722.md#function-function-ui-prompt-ask-function-ask-app-owner-title-prompt-password-true-src-ui-prompt-ml-1078118027) | `function` | `function ask(app, owner, title, prompt, password = true)` |
| [ui.prompt.Prompt](Type-ui-prompt-prompt-625579583.md) | `struct` | `struct Prompt` |
| [ui.prompt.Prompt.cancel](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-cancel-cancel-src-ui-prompt-ml-2075129546) | `field` | `cancel` |
| [ui.prompt.Prompt.confirmed](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-confirmed-confirmed-src-ui-prompt-ml-513059306) | `field` | `confirmed` |
| [ui.prompt.Prompt.done](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-done-done-src-ui-prompt-ml-1544508242) | `field` | `done` |
| [ui.prompt.Prompt.edit](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-edit-edit-src-ui-prompt-ml-1612978362) | `field` | `edit` |
| [ui.prompt.Prompt.editBrush](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-editbrush-editbrush-src-ui-prompt-ml-1730569766) | `field` | `editBrush` |
| [ui.prompt.Prompt.fontEdit](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-fontedit-fontedit-src-ui-prompt-ml-215527500) | `field` | `fontEdit` |
| [ui.prompt.Prompt.fontLabel](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-fontlabel-fontlabel-src-ui-prompt-ml-309430662) | `field` | `fontLabel` |
| [ui.prompt.Prompt.fontTitle](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-fonttitle-fonttitle-src-ui-prompt-ml-928934306) | `field` | `fontTitle` |
| [ui.prompt.Prompt.hwnd](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-hwnd-hwnd-src-ui-prompt-ml-2880748) | `field` | `hwnd` |
| [ui.prompt.Prompt.ok](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-ok-ok-src-ui-prompt-ml-1984878934) | `field` | `ok` |
| [ui.prompt.Prompt.oldEditProc](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-oldeditproc-oldeditproc-src-ui-prompt-ml-252468702) | `field` | `oldEditProc` |
| [ui.prompt.Prompt.prompt](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-prompt-prompt-src-ui-prompt-ml-1346396086) | `field` | `prompt` |
| [ui.prompt.Prompt.title](Type-ui-prompt-prompt-625579583.md#field-field-ui-prompt-prompt-title-title-src-ui-prompt-ml-1885385914) | `field` | `title` |
| [ui.sftp._action](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-action-function-action-ui-id-src-ui-sftp-ml-240032670) | `function` | `function _action(ui, id)` |
| [ui.sftp._baseName](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-basename-function-basename-path-src-ui-sftp-ml-2075578642) | `function` | `function _baseName(path)` |
| [ui.sftp._browser](File-src-ui-sftp-ml-53176863.md#global-global-ui-sftp-browser-browser-src-ui-sftp-ml-1001659785) | `global` | `_browser` |
| [ui.sftp._confirmUpload](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-confirmupload-function-confirmupload-browser-job-info-src-ui-sftp-ml-1791319984) | `function` | `function _confirmUpload(browser, job, info)` |
| [ui.sftp._displayName](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-displayname-function-displayname-name-src-ui-sftp-ml-1773422560) | `function` | `function _displayName(name)` |
| [ui.sftp._download](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-download-function-download-browser-entry-remote-src-ui-sftp-ml-419909651) | `function` | `function _download(browser, entry, remote)` |
| [ui.sftp._idle](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-idle-function-idle-ui-src-ui-sftp-ml-631725982) | `function` | `function _idle(_ui)` |
| [ui.sftp._onAction](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-onaction-function-onaction-ui-id-src-ui-sftp-ml-847265341) | `function` | `function _onAction(_ui, id)` |
| [ui.sftp._showList](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-showlist-function-showlist-browser-result-src-ui-sftp-ml-751822666) | `function` | `function _showList(browser, result)` |
| [ui.sftp._start](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-start-function-start-browser-kind-remote-local-replace-false-src-ui-sftp-ml-1665261539) | `function` | `function _start(browser, kind, remote, local = "", replace = false)` |
| [ui.sftp._status](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-status-function-status-browser-text-src-ui-sftp-ml-1390713722) | `function` | `function _status(browser, text)` |
| [ui.sftp._upload](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-upload-function-upload-browser-src-ui-sftp-ml-356363867) | `function` | `function _upload(browser)` |
| [ui.sftp._worker](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-worker-function-worker-job-src-ui-sftp-ml-446323314) | `function` | `function _worker(job)` |
| [ui.sftp.Browser](Type-ui-sftp-browser-2101727852.md) | `struct` | `struct Browser` |
| [ui.sftp.Browser.active](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-active-active-src-ui-sftp-ml-1256027730) | `field` | `active` |
| [ui.sftp.Browser.app](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-app-app-src-ui-sftp-ml-1749139350) | `field` | `app` |
| [ui.sftp.Browser.client](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-client-client-src-ui-sftp-ml-158133072) | `field` | `client` |
| [ui.sftp.Browser.directory](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-directory-directory-src-ui-sftp-ml-376729346) | `field` | `directory` |
| [ui.sftp.Browser.entries](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-entries-entries-src-ui-sftp-ml-2099666510) | `field` | `entries` |
| [ui.sftp.Browser.list](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-list-list-src-ui-sftp-ml-843904058) | `field` | `list` |
| [ui.sftp.Browser.pathLabel](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-pathlabel-pathlabel-src-ui-sftp-ml-1896895606) | `field` | `pathLabel` |
| [ui.sftp.Browser.state](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-state-state-src-ui-sftp-ml-2084974174) | `field` | `state` |
| [ui.sftp.Browser.status](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-status-status-src-ui-sftp-ml-455179362) | `field` | `status` |
| [ui.sftp.Browser.statusLabel](Type-ui-sftp-browser-2101727852.md#field-field-ui-sftp-browser-statuslabel-statuslabel-src-ui-sftp-ml-1719904582) | `field` | `statusLabel` |
| [ui.sftp.Operation](Type-ui-sftp-operation-1982586813.md) | `struct` | `struct Operation` |
| [ui.sftp.Operation.connection](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-connection-connection-src-ui-sftp-ml-1426272809) | `field` | `connection` |
| [ui.sftp.Operation.kind](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-kind-kind-src-ui-sftp-ml-1110970093) | `field` | `kind` |
| [ui.sftp.Operation.localPath](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-localpath-localpath-src-ui-sftp-ml-1280319393) | `field` | `localPath` |
| [ui.sftp.Operation.progress](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-progress-progress-src-ui-sftp-ml-2382651) | `field` | `progress` |
| [ui.sftp.Operation.remotePath](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-remotepath-remotepath-src-ui-sftp-ml-200575075) | `field` | `remotePath` |
| [ui.sftp.Operation.replace](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-replace-replace-src-ui-sftp-ml-159979377) | `field` | `replace` |
| [ui.sftp.Operation.thread](Type-ui-sftp-operation-1982586813.md#field-field-ui-sftp-operation-thread-thread-src-ui-sftp-ml-2032580057) | `field` | `thread` |
| [ui.sftp.show](File-src-ui-sftp-ml-53176863.md#function-function-ui-sftp-show-function-show-app-owner-client-label-src-ui-sftp-ml-1676774902) | `function` | `function show(app, owner, client, label)` |
| [ui.table._classNameBytes](File-src-ui-table-ml-2035537134.md#global-global-ui-table-classnamebytes-classnamebytes-src-ui-table-ml-1851451115) | `global` | `_classNameBytes` |
| [ui.table._classRegistered](File-src-ui-table-ml-2035537134.md#global-global-ui-table-classregistered-classregistered-src-ui-table-ml-1478322409) | `global` | `_classRegistered` |
| [ui.table._procPtr](File-src-ui-table-ml-2035537134.md#global-global-ui-table-procptr-procptr-src-ui-table-ml-2119714545) | `global` | `_procPtr` |
| [ui.table._states](File-src-ui-table-ml-2035537134.md#global-global-ui-table-states-states-src-ui-table-ml-696278847) | `global` | `_states` |
| [ui.table.create](File-src-ui-table-ml-2035537134.md#function-function-ui-table-create-function-create-parent-x-y-width-height-src-ui-table-ml-806072379) | `function` | `function create(parent, x, y, width, height)` |
| [ui.table.destroy](File-src-ui-table-ml-2035537134.md#function-function-ui-table-destroy-function-destroy-state-src-ui-table-ml-481008750) | `function` | `function destroy(state)` |
| [ui.table.move](File-src-ui-table-ml-2035537134.md#function-function-ui-table-move-function-move-state-x-y-width-height-src-ui-table-ml-1322315492) | `function` | `function move(state, x, y, width, height)` |
| [ui.table.selected](File-src-ui-table-ml-2035537134.md#function-function-ui-table-selected-function-selected-state-src-ui-table-ml-1127366934) | `function` | `function selected(state)` |
| [ui.table.setRows](File-src-ui-table-ml-2035537134.md#function-function-ui-table-setrows-function-setrows-state-rows-src-ui-table-ml-711763831) | `function` | `function setRows(state, rows)` |
| [ui.table.show](File-src-ui-table-ml-2035537134.md#function-function-ui-table-show-function-show-state-visible-src-ui-table-ml-1677832692) | `function` | `function show(state, visible)` |
| [ui.table.Table](Type-ui-table-table-2131154359.md) | `struct` | `struct Table` |
| [ui.table.Table.activated](Type-ui-table-table-2131154359.md#field-field-ui-table-table-activated-activated-src-ui-table-ml-877908902) | `field` | `activated` |
| [ui.table.Table.dragging](Type-ui-table-table-2131154359.md#field-field-ui-table-table-dragging-dragging-src-ui-table-ml-2143218120) | `field` | `dragging` |
| [ui.table.Table.first](Type-ui-table-table-2131154359.md#field-field-ui-table-table-first-first-src-ui-table-ml-1318887958) | `field` | `first` |
| [ui.table.Table.focused](Type-ui-table-table-2131154359.md#field-field-ui-table-table-focused-focused-src-ui-table-ml-1698173818) | `field` | `focused` |
| [ui.table.Table.fontBadge](Type-ui-table-table-2131154359.md#field-field-ui-table-table-fontbadge-fontbadge-src-ui-table-ml-588569194) | `field` | `fontBadge` |
| [ui.table.Table.fontHead](Type-ui-table-table-2131154359.md#field-field-ui-table-table-fonthead-fonthead-src-ui-table-ml-240862820) | `field` | `fontHead` |
| [ui.table.Table.fontRow](Type-ui-table-table-2131154359.md#field-field-ui-table-table-fontrow-fontrow-src-ui-table-ml-1387645706) | `field` | `fontRow` |
| [ui.table.Table.grab](Type-ui-table-table-2131154359.md#field-field-ui-table-table-grab-grab-src-ui-table-ml-328214990) | `field` | `grab` |
| [ui.table.Table.hover](Type-ui-table-table-2131154359.md#field-field-ui-table-table-hover-hover-src-ui-table-ml-1627418622) | `field` | `hover` |
| [ui.table.Table.hwnd](Type-ui-table-table-2131154359.md#field-field-ui-table-table-hwnd-hwnd-src-ui-table-ml-1407420304) | `field` | `hwnd` |
| [ui.table.Table.memBmp](Type-ui-table-table-2131154359.md#field-field-ui-table-table-membmp-membmp-src-ui-table-ml-463811406) | `field` | `memBmp` |
| [ui.table.Table.memDC](Type-ui-table-table-2131154359.md#field-field-ui-table-table-memdc-memdc-src-ui-table-ml-65609426) | `field` | `memDC` |
| [ui.table.Table.memH](Type-ui-table-table-2131154359.md#field-field-ui-table-table-memh-memh-src-ui-table-ml-1282224900) | `field` | `memH` |
| [ui.table.Table.memW](Type-ui-table-table-2131154359.md#field-field-ui-table-table-memw-memw-src-ui-table-ml-484846054) | `field` | `memW` |
| [ui.table.Table.rows](Type-ui-table-table-2131154359.md#field-field-ui-table-table-rows-rows-src-ui-table-ml-1432933708) | `field` | `rows` |
| [ui.table.Table.selected](Type-ui-table-table-2131154359.md#field-field-ui-table-table-selected-selected-src-ui-table-ml-756104676) | `field` | `selected` |
| [ui.table.takeActivated](File-src-ui-table-ml-2035537134.md#function-function-ui-table-takeactivated-function-takeactivated-state-src-ui-table-ml-252822342) | `function` | `function takeActivated(state)` |
| [ui.terminal._classNameBytes](File-src-ui-terminal-ml-503677160.md#global-global-ui-terminal-classnamebytes-classnamebytes-src-ui-terminal-ml-461009075) | `global` | `_classNameBytes` |
| [ui.terminal._classRegistered](File-src-ui-terminal-ml-503677160.md#global-global-ui-terminal-classregistered-classregistered-src-ui-terminal-ml-1862924217) | `global` | `_classRegistered` |
| [ui.terminal._modifiers](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-modifiers-function-modifiers-src-ui-terminal-ml-633514721) | `function` | `function _modifiers()` |
| [ui.terminal._procPtr](File-src-ui-terminal-ml-503677160.md#global-global-ui-terminal-procptr-procptr-src-ui-terminal-ml-339651825) | `global` | `_procPtr` |
| [ui.terminal._states](File-src-ui-terminal-ml-503677160.md#global-global-ui-terminal-states-states-src-ui-terminal-ml-728562511) | `global` | `_states` |
| [ui.terminal.create](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-create-function-create-parent-x-y-width-height-src-ui-terminal-ml-1359302613) | `function` | `function create(parent, x, y, width, height)` |
| [ui.terminal.destroy](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-destroy-function-destroy-state-src-ui-terminal-ml-1662725354) | `function` | `function destroy(state)` |
| [ui.terminal.focus](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-focus-function-focus-state-src-ui-terminal-ml-895908398) | `function` | `function focus(state)` |
| [ui.terminal.move](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-move-function-move-state-x-y-width-height-src-ui-terminal-ml-836148684) | `function` | `function move(state, x, y, width, height)` |
| [ui.terminal.promptLine](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-promptline-function-promptline-state-src-ui-terminal-ml-470787150) | `function` | `function promptLine(state)` |
| [ui.terminal.screen](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-screen-function-screen-state-src-ui-terminal-ml-1195927586) | `function` | `function screen(state)` |
| [ui.terminal.setFont](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-setfont-function-setfont-state-face-size-src-ui-terminal-ml-1398801636) | `function` | `function setFont(state, face, size)` |
| [ui.terminal.show](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-show-function-show-state-visible-src-ui-terminal-ml-1215819272) | `function` | `function show(state, visible)` |
| [ui.terminal.takeInput](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takeinput-function-takeinput-state-src-ui-terminal-ml-1663774536) | `function` | `function takeInput(state)` |
| [ui.terminal.takeSizeDirty](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-takesizedirty-function-takesizedirty-state-src-ui-terminal-ml-884722542) | `function` | `function takeSizeDirty(state)` |
| [ui.terminal.Term](Type-ui-terminal-term-544533581.md) | `struct` | `struct Term` |
| [ui.terminal.Term.cellH](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-cellh-cellh-src-ui-terminal-ml-406989918) | `field` | `cellH` |
| [ui.terminal.Term.cellW](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-cellw-cellw-src-ui-terminal-ml-911046330) | `field` | `cellW` |
| [ui.terminal.Term.cols](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-cols-cols-src-ui-terminal-ml-2037524436) | `field` | `cols` |
| [ui.terminal.Term.dragging](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-dragging-dragging-src-ui-terminal-ml-16923668) | `field` | `dragging` |
| [ui.terminal.Term.face](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-face-face-src-ui-terminal-ml-1284874184) | `field` | `face` |
| [ui.terminal.Term.focused](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-focused-focused-src-ui-terminal-ml-2057855558) | `field` | `focused` |
| [ui.terminal.Term.font](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-font-font-src-ui-terminal-ml-2050893108) | `field` | `font` |
| [ui.terminal.Term.fontHeight](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-fontheight-fontheight-src-ui-terminal-ml-1989561606) | `field` | `fontHeight` |
| [ui.terminal.Term.hwnd](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-hwnd-hwnd-src-ui-terminal-ml-1149245500) | `field` | `hwnd` |
| [ui.terminal.Term.input](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-input-input-src-ui-terminal-ml-308799542) | `field` | `input` |
| [ui.terminal.Term.memBmp](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-membmp-membmp-src-ui-terminal-ml-472556330) | `field` | `memBmp` |
| [ui.terminal.Term.memDC](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-memdc-memdc-src-ui-terminal-ml-1760389318) | `field` | `memDC` |
| [ui.terminal.Term.memH](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-memh-memh-src-ui-terminal-ml-1774094632) | `field` | `memH` |
| [ui.terminal.Term.memW](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-memw-memw-src-ui-terminal-ml-1712542594) | `field` | `memW` |
| [ui.terminal.Term.rows](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-rows-rows-src-ui-terminal-ml-1447857416) | `field` | `rows` |
| [ui.terminal.Term.sbDragging](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-sbdragging-sbdragging-src-ui-terminal-ml-1714917066) | `field` | `sbDragging` |
| [ui.terminal.Term.sbGrab](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-sbgrab-sbgrab-src-ui-terminal-ml-1504784560) | `field` | `sbGrab` |
| [ui.terminal.Term.scrollOffset](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-scrolloffset-scrolloffset-src-ui-terminal-ml-1015383238) | `field` | `scrollOffset` |
| [ui.terminal.Term.selActive](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-selactive-selactive-src-ui-terminal-ml-379426986) | `field` | `selActive` |
| [ui.terminal.Term.selAnchorCol](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-selanchorcol-selanchorcol-src-ui-terminal-ml-1722591884) | `field` | `selAnchorCol` |
| [ui.terminal.Term.selAnchorLine](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-selanchorline-selanchorline-src-ui-terminal-ml-956530618) | `field` | `selAnchorLine` |
| [ui.terminal.Term.selCol](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-selcol-selcol-src-ui-terminal-ml-1040554938) | `field` | `selCol` |
| [ui.terminal.Term.selLine](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-selline-selline-src-ui-terminal-ml-1663512074) | `field` | `selLine` |
| [ui.terminal.Term.sizeDirty](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-sizedirty-sizedirty-src-ui-terminal-ml-505784958) | `field` | `sizeDirty` |
| [ui.terminal.Term.skipChar](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-skipchar-skipchar-src-ui-terminal-ml-1181635168) | `field` | `skipChar` |
| [ui.terminal.Term.title](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-title-title-src-ui-terminal-ml-2030951978) | `field` | `title` |
| [ui.terminal.Term.vt](Type-ui-terminal-term-544533581.md#field-field-ui-terminal-term-vt-vt-src-ui-terminal-ml-1954985314) | `field` | `vt` |
| [ui.terminal.visibleText](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-visibletext-function-visibletext-state-maxlines-src-ui-terminal-ml-98390853) | `function` | `function visibleText(state, maxLines)` |
| [ui.terminal.write](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-write-function-write-state-data-src-ui-terminal-ml-300611560) | `function` | `function write(state, data)` |
| [ui.unlock._classNameBytes](File-src-ui-unlock-ml-1263041860.md#global-global-ui-unlock-classnamebytes-classnamebytes-src-ui-unlock-ml-1705162987) | `global` | `_classNameBytes` |
| [ui.unlock._classRegistered](File-src-ui-unlock-ml-1263041860.md#global-global-ui-unlock-classregistered-classregistered-src-ui-unlock-ml-1748001113) | `global` | `_classRegistered` |
| [ui.unlock._editProcPtr](File-src-ui-unlock-ml-1263041860.md#global-global-ui-unlock-editprocptr-editprocptr-src-ui-unlock-ml-1625921289) | `global` | `_editProcPtr` |
| [ui.unlock._procPtr](File-src-ui-unlock-ml-1263041860.md#global-global-ui-unlock-procptr-procptr-src-ui-unlock-ml-1617867169) | `global` | `_procPtr` |
| [ui.unlock.ask](File-src-ui-unlock-ml-1263041860.md#function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603) | `function` | `function ask(app, owner, createMode, title, hint, errorText, okText)` |
| [ui.unlock.Unlock](Type-ui-unlock-unlock-1816705395.md) | `struct` | `struct Unlock` |
| [ui.unlock.Unlock.cancel](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-cancel-cancel-src-ui-unlock-ml-1686945352) | `field` | `cancel` |
| [ui.unlock.Unlock.confirmed](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-confirmed-confirmed-src-ui-unlock-ml-316162248) | `field` | `confirmed` |
| [ui.unlock.Unlock.createMode](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-createmode-createmode-src-ui-unlock-ml-1525755842) | `field` | `createMode` |
| [ui.unlock.Unlock.done](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-done-done-src-ui-unlock-ml-1243841904) | `field` | `done` |
| [ui.unlock.Unlock.edit](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-edit-edit-src-ui-unlock-ml-1319841800) | `field` | `edit` |
| [ui.unlock.Unlock.editBrush](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-editbrush-editbrush-src-ui-unlock-ml-2107311324) | `field` | `editBrush` |
| [ui.unlock.Unlock.errorText](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-errortext-errortext-src-ui-unlock-ml-446850464) | `field` | `errorText` |
| [ui.unlock.Unlock.fontEdit](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-fontedit-fontedit-src-ui-unlock-ml-1937476466) | `field` | `fontEdit` |
| [ui.unlock.Unlock.fontError](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-fonterror-fonterror-src-ui-unlock-ml-485103080) | `field` | `fontError` |
| [ui.unlock.Unlock.fontHint](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-fonthint-fonthint-src-ui-unlock-ml-548745760) | `field` | `fontHint` |
| [ui.unlock.Unlock.fontLabel](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-fontlabel-fontlabel-src-ui-unlock-ml-1885933452) | `field` | `fontLabel` |
| [ui.unlock.Unlock.fontTitle](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-fonttitle-fonttitle-src-ui-unlock-ml-2007042624) | `field` | `fontTitle` |
| [ui.unlock.Unlock.hint](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-hint-hint-src-ui-unlock-ml-1596930054) | `field` | `hint` |
| [ui.unlock.Unlock.hwnd](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-hwnd-hwnd-src-ui-unlock-ml-1118415074) | `field` | `hwnd` |
| [ui.unlock.Unlock.ok](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-ok-ok-src-ui-unlock-ml-102421500) | `field` | `ok` |
| [ui.unlock.Unlock.okText](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-oktext-oktext-src-ui-unlock-ml-970711234) | `field` | `okText` |
| [ui.unlock.Unlock.oldEditProc](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-oldeditproc-oldeditproc-src-ui-unlock-ml-1036013028) | `field` | `oldEditProc` |
| [ui.unlock.Unlock.oldRepeatProc](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-oldrepeatproc-oldrepeatproc-src-ui-unlock-ml-493604736) | `field` | `oldRepeatProc` |
| [ui.unlock.Unlock.repeatEdit](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-repeatedit-repeatedit-src-ui-unlock-ml-1087748978) | `field` | `repeatEdit` |
| [ui.unlock.Unlock.title](Type-ui-unlock-unlock-1816705395.md#field-field-ui-unlock-unlock-title-title-src-ui-unlock-ml-1280918664) | `field` | `title` |
| [vault.vault.create](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-create-function-create-path-password-src-vault-vault-ml-1286835969) | `function` | `function create(path, password)` |
| [vault.vault.getProfileSecret](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getprofilesecret-function-getprofilesecret-vault-profileid-field-src-vault-vault-ml-602463601) | `function` | `function getProfileSecret(vault, profileId, field)` |
| [vault.vault.getSetting](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-getsetting-function-getsetting-vault-key-fallback-src-vault-vault-ml-1456904206) | `function` | `function getSetting(vault, key, fallback)` |
| [vault.vault.hasProfileSecret](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-hasprofilesecret-function-hasprofilesecret-vault-profileid-field-src-vault-vault-ml-867455025) | `function` | `function hasProfileSecret(vault, profileId, field)` |
| [vault.vault.lock](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-lock-function-lock-vault-src-vault-vault-ml-1356143581) | `function` | `function lock(vault)` |
| [vault.vault.openWithKey](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-openwithkey-function-openwithkey-key-nonce-sealed-aad-src-vault-vault-ml-1999980015) | `function` | `function openWithKey(key, nonce, sealed, aad)` |
| [vault.vault.PasswordPlan](Type-vault-vault-passwordplan-2122280655.md) | `struct` | `struct PasswordPlan` |
| [vault.vault.PasswordPlan.iterations](Type-vault-vault-passwordplan-2122280655.md#field-field-vault-vault-passwordplan-iterations-iterations-src-vault-vault-ml-1219701392) | `field` | `iterations` |
| [vault.vault.PasswordPlan.newKey](Type-vault-vault-passwordplan-2122280655.md#field-field-vault-vault-passwordplan-newkey-newkey-src-vault-vault-ml-1100928850) | `field` | `newKey` |
| [vault.vault.PasswordPlan.newSalt](Type-vault-vault-passwordplan-2122280655.md#field-field-vault-vault-passwordplan-newsalt-newsalt-src-vault-vault-ml-1172508592) | `field` | `newSalt` |
| [vault.vault.planPasswordChange](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-planpasswordchange-function-planpasswordchange-vault-currentpassword-newpassword-src-vault-vault-ml-86900870) | `function` | `function planPasswordChange(vault, currentPassword, newPassword)` |
| [vault.vault.rekeyAbort](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyabort-function-rekeyabort-vault-src-vault-vault-ml-423456021) | `function` | `function rekeyAbort(vault)` |
| [vault.vault.rekeyCommit](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeycommit-function-rekeycommit-vault-plan-src-vault-vault-ml-1277612960) | `function` | `function rekeyCommit(vault, plan)` |
| [vault.vault.rekeyMeta](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeymeta-function-rekeymeta-vault-plan-src-vault-vault-ml-93871452) | `function` | `function rekeyMeta(vault, plan)` |
| [vault.vault.rekeyProfileSecrets](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeyprofilesecrets-function-rekeyprofilesecrets-vault-plan-src-vault-vault-ml-198723126) | `function` | `function rekeyProfileSecrets(vault, plan)` |
| [vault.vault.rekeyStart](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-rekeystart-function-rekeystart-vault-src-vault-vault-ml-852908585) | `function` | `function rekeyStart(vault)` |
| [vault.vault.Sealed](Type-vault-vault-sealed-1967817389.md) | `struct` | `struct Sealed` |
| [vault.vault.Sealed.nonce](Type-vault-vault-sealed-1967817389.md#field-field-vault-vault-sealed-nonce-nonce-src-vault-vault-ml-1401521510) | `field` | `nonce` |
| [vault.vault.Sealed.sealed](Type-vault-vault-sealed-1967817389.md#field-field-vault-vault-sealed-sealed-sealed-src-vault-vault-ml-667593850) | `field` | `sealed` |
| [vault.vault.sealWithKey](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-sealwithkey-function-sealwithkey-key-plaintext-aad-src-vault-vault-ml-1387470741) | `function` | `function sealWithKey(key, plaintext, aad)` |
| [vault.vault.setProfileSecret](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setprofilesecret-function-setprofilesecret-vault-profileid-field-value-src-vault-vault-ml-1640676258) | `function` | `function setProfileSecret(vault, profileId, field, value)` |
| [vault.vault.setSetting](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-setsetting-function-setsetting-vault-key-value-src-vault-vault-ml-886656057) | `function` | `function setSetting(vault, key, value)` |
| [vault.vault.subkey](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkey-function-subkey-vault-purpose-src-vault-vault-ml-1751639813) | `function` | `function subkey(vault, purpose)` |
| [vault.vault.subkeyWith](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-subkeywith-function-subkeywith-masterkey-salt-purpose-src-vault-vault-ml-519918106) | `function` | `function subkeyWith(masterKey, salt, purpose)` |
| [vault.vault.unlock](File-src-vault-vault-ml-1920187336.md#function-function-vault-vault-unlock-function-unlock-path-password-src-vault-vault-ml-2009542561) | `function` | `function unlock(path, password)` |
| [vault.vault.Vault](Type-vault-vault-vault-1784756579.md) | `struct` | `struct Vault` |
| [vault.vault.Vault.db](Type-vault-vault-vault-1784756579.md#field-field-vault-vault-vault-db-db-src-vault-vault-ml-195211892) | `field` | `db` |
| [vault.vault.Vault.iterations](Type-vault-vault-vault-1784756579.md#field-field-vault-vault-vault-iterations-iterations-src-vault-vault-ml-848826132) | `field` | `iterations` |
| [vault.vault.Vault.masterKey](Type-vault-vault-vault-1784756579.md#field-field-vault-vault-vault-masterkey-masterkey-src-vault-vault-ml-1751384212) | `field` | `masterKey` |
| [vault.vault.Vault.salt](Type-vault-vault-vault-1784756579.md#field-field-vault-vault-vault-salt-salt-src-vault-vault-ml-803241076) | `field` | `salt` |
| [vault.vault.Vault.unlocked](Type-vault-vault-vault-1784756579.md#field-field-vault-vault-vault-unlocked-unlocked-src-vault-vault-ml-256664150) | `field` | `unlocked` |
