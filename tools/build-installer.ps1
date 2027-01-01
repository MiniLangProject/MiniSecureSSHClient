param(
    [string]$Version = "",
    [string]$CompilerRoot = "",
    [string]$MiniGuiRoot = "",
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

# Builds the Windows setup: the GUI executable, the publish directory and the Inno
# Setup package. The version comes from the VERSION file and must match
# `const APP_VERSION` in src\app\version.ml, because that constant is what the
# running application compares against the release tag.

function Get-VersionInfo([string]$VersionText) {
    $parts = @($VersionText.Split("."))
    while ($parts.Count -lt 4) {
        $parts += "0"
    }
    return ($parts[0..3] -join ".")
}

function Find-InnoSetupCompiler {
    $candidates = @()
    if (-not [string]::IsNullOrWhiteSpace(${env:ProgramFiles(x86)})) {
        $candidates += (Join-Path ${env:ProgramFiles(x86)} "Inno Setup 6\ISCC.exe")
    }
    if (-not [string]::IsNullOrWhiteSpace($env:ProgramFiles)) {
        $candidates += (Join-Path $env:ProgramFiles "Inno Setup 6\ISCC.exe")
    }
    if (-not [string]::IsNullOrWhiteSpace($env:LOCALAPPDATA)) {
        $candidates += (Join-Path $env:LOCALAPPDATA "Programs\Inno Setup 6\ISCC.exe")
    }

    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate) {
            return $candidate
        }
    }

    $command = Get-Command "ISCC.exe" -ErrorAction SilentlyContinue
    if ($command) {
        return $command.Source
    }

    return $null
}

function Read-CompiledVersion([string]$VersionSource) {
    $text = Get-Content -LiteralPath $VersionSource -Raw
    $match = [regex]::Match($text, 'const\s+APP_VERSION\s*=\s*"([0-9]+\.[0-9]+\.[0-9]+)"')
    if (-not $match.Success) {
        throw "APP_VERSION not found in $VersionSource"
    }
    return $match.Groups[1].Value
}

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$versionFile = Join-Path $repoRoot "VERSION"
$versionSource = Join-Path $repoRoot "src\app\version.ml"

if ([string]::IsNullOrWhiteSpace($Version)) {
    if (-not (Test-Path -LiteralPath $versionFile)) {
        throw "VERSION file is missing: $versionFile"
    }
    $Version = (Get-Content -LiteralPath $versionFile -Raw).Trim()
}

if ($Version -notmatch '^[0-9]+\.[0-9]+\.[0-9]+$') {
    throw "VERSION must be MAJOR.MINOR.PATCH, got '$Version'"
}

$compiledVersion = Read-CompiledVersion $versionSource
if ($compiledVersion -ne $Version) {
    throw "src\app\version.ml declares $compiledVersion but VERSION says $Version. Bump both together."
}

if ([string]::IsNullOrWhiteSpace($CompilerRoot)) {
    $CompilerRoot = $env:MINILANG_COMPILER
}
if ([string]::IsNullOrWhiteSpace($CompilerRoot)) {
    $CompilerRoot = "K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML"
}
$compiler = Join-Path $CompilerRoot "build\mlc_win64.exe"
if (-not (Test-Path -LiteralPath $compiler)) {
    throw "MiniLang compiler not found: $compiler (set -CompilerRoot or MINILANG_COMPILER)"
}

if ([string]::IsNullOrWhiteSpace($MiniGuiRoot)) {
    $MiniGuiRoot = $env:MINIGUI_ROOT
}
if ([string]::IsNullOrWhiteSpace($MiniGuiRoot)) {
    $MiniGuiRoot = "K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniGui"
}
if (-not (Test-Path -LiteralPath $MiniGuiRoot)) {
    throw "MiniGui not found: $MiniGuiRoot (set -MiniGuiRoot or MINIGUI_ROOT)"
}

$iscc = Find-InnoSetupCompiler
if ([string]::IsNullOrWhiteSpace($iscc)) {
    throw "Inno Setup 6 was not found. Install it with: winget install --id JRSoftware.InnoSetup -e --accept-package-agreements --accept-source-agreements"
}

$publishDir = Join-Path $repoRoot "artifacts\publish\win-x64"
$installerDir = Join-Path $repoRoot "artifacts\installer"
$scriptPath = Join-Path $repoRoot "installer\MiniSecureSSHClient.iss"

$resolvedArtifacts = [System.IO.Path]::GetFullPath((Join-Path $repoRoot "artifacts"))
$resolvedPublish = [System.IO.Path]::GetFullPath($publishDir)
if (-not $resolvedPublish.StartsWith($resolvedArtifacts, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Refusing to clear a publish directory outside artifacts: $resolvedPublish"
}

if (-not $SkipBuild) {
    if (Test-Path -LiteralPath $resolvedPublish) {
        Remove-Item -LiteralPath $resolvedPublish -Recurse -Force
    }
    New-Item -ItemType Directory -Path $resolvedPublish -Force | Out-Null

    $appTarget = Join-Path $resolvedPublish "msssh.exe"

    & $compiler (Join-Path $repoRoot "src\app\main.ml") $appTarget -I (Join-Path $repoRoot "src") -I $MiniGuiRoot -I $CompilerRoot --subsystem windows --pack
    if ($LASTEXITCODE -ne 0) { throw "building msssh.exe failed with exit code $LASTEXITCODE" }

    # The compiler keeps its object pipeline under `<output>\tmp`; those files are
    # build internals, not part of the installed product.
    $tmpDir = Join-Path $resolvedPublish "tmp"
    if (Test-Path -LiteralPath $tmpDir) { Remove-Item -LiteralPath $tmpDir -Recurse -Force }

    Copy-Item -LiteralPath (Join-Path $repoRoot "LICENSE") -Destination (Join-Path $resolvedPublish "LICENSE.txt") -Force
    Copy-Item -LiteralPath (Join-Path $repoRoot "README.md") -Destination (Join-Path $resolvedPublish "README.md") -Force
    Copy-Item -LiteralPath (Join-Path $repoRoot "VERSION") -Destination (Join-Path $resolvedPublish "VERSION") -Force

    # The UI reads its catalogues from `lang\*.json` next to the executable. A new
    # language is a new file there, so the whole directory is shipped as it is.
    $langSource = Join-Path $repoRoot "lang"
    if (-not (Test-Path -LiteralPath $langSource)) {
        throw "language directory not found: $langSource"
    }
    $langTarget = Join-Path $resolvedPublish "lang"
    New-Item -ItemType Directory -Path $langTarget -Force | Out-Null
    Copy-Item -Path (Join-Path $langSource "*.json") -Destination $langTarget -Force

    $formats = Join-Path $repoRoot "build\windows-x64\native"
    foreach ($item in @("msssh_keys.dll", "KeyFormats-NOTICES.txt")) {
        $path = Join-Path $formats $item
        if (-not (Test-Path -LiteralPath $path)) {
            throw "Missing $item. Run python3 tools/build-keyformats.py windows in WSL first."
        }
        Copy-Item -LiteralPath $path -Destination $resolvedPublish -Force
    }

    # MiniGui loads these two native libraries from the application directory at
    # startup; without them the window subsystem image exits with 0xC0000135.
    $nativeDir = Join-Path $MiniGuiRoot "build\native\windows-x64"
    foreach ($dll in @("minigui_desktop.dll", "minigui_extra.dll")) {
        $source = Join-Path $nativeDir $dll
        if (-not (Test-Path -LiteralPath $source)) {
            throw "MiniGui runtime library not found: $source"
        }
        Copy-Item -LiteralPath $source -Destination (Join-Path $resolvedPublish $dll) -Force
    }
}

foreach ($required in @("msssh.exe", "LICENSE.txt", "msssh_keys.dll", "KeyFormats-NOTICES.txt", "minigui_desktop.dll", "minigui_extra.dll")) {
    $path = Join-Path $resolvedPublish $required
    if (-not (Test-Path -LiteralPath $path)) {
        throw "publish directory is incomplete, missing $required"
    }
}

foreach ($catalogue in @("german.json", "english.json")) {
    $path = Join-Path $resolvedPublish ("lang\" + $catalogue)
    if (-not (Test-Path -LiteralPath $path)) {
        throw "publish directory is incomplete, missing lang\$catalogue"
    }
}

New-Item -ItemType Directory -Path $installerDir -Force | Out-Null

$versionInfo = Get-VersionInfo $Version
$isccArgs = @(
    "/DAppVersion=$Version",
    "/DAppVersionInfo=$versionInfo",
    "/DSourceDir=$resolvedPublish",
    "/DOutputDir=$installerDir",
    $scriptPath
)

& $iscc @isccArgs
if ($LASTEXITCODE -ne 0) {
    throw "Inno Setup failed with exit code $LASTEXITCODE"
}

$setupPath = Join-Path $installerDir "MiniSecureSSHClient-$Version-win-x64-setup.exe"
if (-not (Test-Path -LiteralPath $setupPath)) {
    throw "Setup was not written: $setupPath"
}

$setup = Get-Item -LiteralPath $setupPath
$digest = (Get-FileHash -LiteralPath $setupPath -Algorithm SHA256).Hash.ToLowerInvariant()
Write-Host "Setup:  $($setup.FullName)"
Write-Host "Size:   $($setup.Length) bytes"
Write-Host "SHA256: $digest"
