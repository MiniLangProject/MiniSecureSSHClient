# SPDX-License-Identifier: Apache-2.0
# Generate the three desktop references from the same sources and settings.
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string]$CompilerRoot,
    [Parameter(Mandatory)] [string]$MiniGuiRoot,
    [string]$MiniDoc = 'minidoc',
    [string]$OutputRoot = (Join-Path $PSScriptRoot '../docs/api')
)

$ErrorActionPreference = 'Stop'
$exe = (Get-Command $MiniDoc -CommandType Application).Source
$compiler = (Resolve-Path -LiteralPath $CompilerRoot).Path
$gui = (Resolve-Path -LiteralPath $MiniGuiRoot).Path
$output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)

Push-Location (Split-Path -Parent $PSScriptRoot)
try {
    foreach ($platform in 'windows', 'linux', 'minux') {
        # Preserve the original Windows URLs used by older links.
        $dir = if ($platform -eq 'windows') { $output } else { Join-Path $output $platform }
        $markdown = Join-Path $dir 'markdown'
        & $exe --config minidoc.toml -I $compiler -I $gui --target "$platform-x64" `
            --html-out (Join-Path $dir 'html') --md-out $markdown
        if ($LASTEXITCODE -ne 0) { throw "MiniDoc failed for $platform-x64 (exit $LASTEXITCODE)" }

        # Strict mode checks contracts. Fields, constants and globals also count.
        $metrics = Get-Content -LiteralPath (Join-Path $markdown 'Metrics.md') -Raw
        if ($metrics -notmatch '(?m)^\| Overall \| (\d+) \| (\d+) \|' -or
            $Matches[1] -eq '0' -or $Matches[1] -ne $Matches[2]) {
            throw "Check documentation coverage for $platform-x64 in $markdown/Metrics.md"
        }
        Write-Output "$platform-x64 documented $($Matches[1]) of $($Matches[2]) items."
    }
}
finally {
    Pop-Location
}
