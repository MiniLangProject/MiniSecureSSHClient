# Packaging rehearsal for the Inno Setup package.
#
# Builds a copy of installer\MiniSecureSSHClient.iss with the lowest privilege
# level, a throwaway AppId and a throwaway install directory, so the file list,
# the uninstall key, preservation of unmanaged files and the uninstaller can be
# exercised without an elevation prompt. The first run advances the test
# wizard through its Finish page and checks the actual post-install launch.
# The released setup keeps PrivilegesRequired=admin and installs into {autopf}.
#
# The script defaults to artifacts\publish\win-x64 from tools\build-installer.ps1.
# Pass -PublishDir to verify an isolated release staging directory.

param(
    [string]$WorkDir = (Join-Path $env:TEMP "msssh-installer-verify"),
    [string]$PublishDir = ""
)

$ErrorActionPreference = "Stop"

$repo = Split-Path -Parent $PSScriptRoot
$iscc = "C:\Users\$env:USERNAME\AppData\Local\Programs\Inno Setup 6\ISCC.exe"
$resolved = Get-Command ISCC.exe -ErrorAction SilentlyContinue
if ($resolved) { $iscc = $resolved.Source } elseif (-not (Test-Path -LiteralPath $iscc)) {
    throw "ISCC.exe not found; install Inno Setup 6 or put it on PATH"
}

$version = (Get-Content -LiteralPath (Join-Path $repo "VERSION") -Raw).Trim()
if ([string]::IsNullOrWhiteSpace($PublishDir)) {
    $PublishDir = Join-Path $repo "artifacts\publish\win-x64"
}
$publish = [IO.Path]::GetFullPath($PublishDir)
if (-not (Test-Path -LiteralPath $publish)) { throw "missing $publish; run tools\build-installer.ps1 first" }

$failures = 0
function Check($name, $condition) {
    if ($condition) {
        Write-Host ("PASS  " + $name)
    }
    else {
        Write-Host ("FAIL  " + $name)
        $script:failures = $script:failures + 1
    }
}

# Throwaway identity: never the released AppId, never HKCU of a real install.
$testGuid = [guid]::NewGuid().ToString().ToUpperInvariant()
$installDir = Join-Path $env:LOCALAPPDATA ("MiniSecureSSHClientVerify-" + $testGuid)
$uninstallKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{" + $testGuid + "}_is1"
$testGroup = "MiniSecureSSHClient Verify $testGuid"
$shortcutPath = Join-Path ([Environment]::GetFolderPath('Programs')) "$testGroup\MiniSecureSSHClient.lnk"
$testAppData = Join-Path $WorkDir ("appdata-" + $testGuid)
$installedExe = Join-Path $installDir "msssh.exe"

$source = Get-Content -LiteralPath (Join-Path $repo "installer\MiniSecureSSHClient.iss") -Raw
$test = $source
$test = $test -replace 'PrivilegesRequired=admin', 'PrivilegesRequired=lowest'
$test = $test -replace 'DefaultGroupName=MiniSecureSSHClient', "DefaultGroupName=$testGroup"
$test = $test -replace '(?m)^LicenseFile=.*$', "DisableWelcomePage=yes`r`nDisableDirPage=yes`r`nDisableReadyPage=yes"
$test += @'

procedure CurPageChanged(CurPageID: Integer);
begin
  if (CurPageID = wpSelectTasks) or (CurPageID = wpFinished) then
    PostMessage(WizardForm.NextButton.Handle, $00F5, 0, 0); { BM_CLICK }
end;
'@
$test = $test -replace '\{autopf\}', '{localappdata}'
$test = $test -replace 'B4C8F1D2-6A3E-4E9B-9C57-2F8D1A6E0C43', $testGuid
$test = $test -replace 'OutputBaseFilename=MiniSecureSSHClient-\{#AppVersion\}-win-x64-setup', 'OutputBaseFilename=MiniSecureSSHClient-verify-setup'

New-Item -ItemType Directory -Path $WorkDir -Force | Out-Null
$testScript = Join-Path $repo "installer\.verify-installer-$testGuid.iss"
Set-Content -LiteralPath $testScript -Value $test -Encoding UTF8
try {
    & $iscc "/DAppVersion=$version" "/DAppVersionInfo=$version.0" "/DSourceDir=$publish" "/DOutputDir=$WorkDir" $testScript | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "ISCC failed with $LASTEXITCODE" }
}
finally {
    Remove-Item -LiteralPath $testScript -Force -ErrorAction SilentlyContinue
}
$setup = Join-Path $WorkDir "MiniSecureSSHClient-verify-setup.exe"
if (-not (Test-Path -LiteralPath $setup)) { throw "test setup missing: $setup" }

function Install-Setup([switch]$Launch) {
    $runArgs = @("/NORESTART", "/SP-", ('/DIR="' + $installDir + '"'))
    if ($Launch) {
        $runArgs += ('/LOG="' + (Join-Path $WorkDir 'finish.log') + '"')
    }
    else {
        $runArgs += @("/VERYSILENT", "/SUPPRESSMSGBOXES")
    }

    $oldAppData = $env:APPDATA
    try {
        $env:APPDATA = $testAppData
        New-Item -ItemType Directory -Force -Path $testAppData | Out-Null
        $proc = Start-Process -FilePath $setup -ArgumentList $runArgs -WindowStyle Hidden -PassThru
    }
    finally { $env:APPDATA = $oldAppData }

    if (-not $proc.WaitForExit(35000)) {
        Stop-Process -InputObject $proc -Force
        throw "The test setup did not finish in 35 seconds"
    }
    return $proc.ExitCode
}

function Stop-LaunchedApp {
    for ($i = 0; $i -lt 50; $i++) {
        $running = Get-Process -Name msssh -ErrorAction SilentlyContinue |
            Where-Object Path -eq $installedExe | Select-Object -First 1
        if ($running) {
            if ($running.WaitForExit(5000)) { return $false }
            Stop-Process -InputObject $running -Force
            return $true
        }
        Start-Sleep -Milliseconds 200
    }
    return $false
}

function Start-InstalledApp {
    if (-not (Test-Path -LiteralPath $shortcutPath)) { return $false }
    $oldAppData = $env:APPDATA
    try {
        $env:APPDATA = $testAppData
        Start-Process -FilePath $shortcutPath -WorkingDirectory $installDir -WindowStyle Hidden
    }
    finally { $env:APPDATA = $oldAppData }
    return (Stop-LaunchedApp)
}

Write-Host "install"
Check "installer exit code 0" ((Install-Setup -Launch) -eq 0)
Check "Finish launches the installed application" (Stop-LaunchedApp)
foreach ($name in @("msssh.exe", "msssh_keys.dll", "KeyFormats-NOTICES.txt", "minigui_desktop.dll", "minigui_extra.dll", "msssh.ico", "LICENSE.txt", "README.md", "VERSION")) {
    Check "installed $name" (Test-Path -LiteralPath (Join-Path $installDir $name))
}
foreach ($name in @("german.json", "english.json")) {
    Check "installed lang\$name" (Test-Path -LiteralPath (Join-Path $installDir ("lang\" + $name)))
}
Check "legacy bridge is absent" (-not (Test-Path -LiteralPath (Join-Path $installDir "msssh-mcp.exe")))
Check "uninstall entry registered" (Test-Path -LiteralPath $uninstallKey)
if (Test-Path -LiteralPath $uninstallKey) {
    $entry = Get-ItemProperty -LiteralPath $uninstallKey
    Check "uninstall entry names version $version" ($entry.DisplayVersion -eq $version)
    Check "uninstall entry points at the install dir" ($entry.InstallLocation.TrimEnd('\') -eq $installDir.TrimEnd('\'))
}
Check "Start menu shortcut is installed" (Test-Path -LiteralPath $shortcutPath)
if (Test-Path -LiteralPath $shortcutPath) {
    $shell = New-Object -ComObject WScript.Shell
    $shortcut = $shell.CreateShortcut($shortcutPath)
    Check "Start menu shortcut targets the installed app" ($shortcut.TargetPath -eq $installedExe)
    Check "Start menu shortcut uses the install directory" ($shortcut.WorkingDirectory -eq $installDir)
}

Write-Host "upgrade over the same installation"
$stale = Join-Path $installDir "stale-from-old-version.txt"
Set-Content -LiteralPath $stale -Value "stale" -Encoding ASCII
Check "second installer exit code 0" ((Install-Setup) -eq 0)
Check "upgrade preserves an unmanaged file" ((Get-Content -LiteralPath $stale -Raw).Trim() -eq "stale")
Remove-Item -LiteralPath $stale -ErrorAction Stop
Check "installed application starts after the upgrade" (Start-InstalledApp)

Write-Host "uninstall"
$uninstaller = Get-ChildItem -LiteralPath $installDir -Filter "unins*.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $uninstaller) { throw "no uninstaller in $installDir" }
$u = Start-Process -FilePath $uninstaller.FullName -ArgumentList @("/VERYSILENT", "/SUPPRESSMSGBOXES", "/NORESTART") -WindowStyle Hidden -Wait -PassThru
Check "uninstaller exit code 0" ($u.ExitCode -eq 0)
# The uninstaller relaunches itself from %TEMP% to delete the last file, so the
# directory disappears a moment after the process ends.
$gone = $false
for ($i = 0; $i -lt 120 -and -not $gone; $i++) {
    Start-Sleep -Milliseconds 250
    $gone = -not (Test-Path -LiteralPath $installDir)
}
if (-not $gone) {
    Write-Host "      leftovers:"
    Get-ChildItem -LiteralPath $installDir -Force -Recurse | ForEach-Object { Write-Host ("      " + $_.FullName) }
}
Check "install directory removed" $gone
Check "uninstall entry removed" (-not (Test-Path -LiteralPath $uninstallKey))
Check "test shortcut removed" (-not (Test-Path -LiteralPath $shortcutPath))

if ($failures -gt 0) {
    Write-Host ("installer verification failed: " + $failures + " check(s)")
    exit 1
}
Write-Host "installer verification passed"
exit 0
