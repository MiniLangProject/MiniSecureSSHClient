# Verify the release prompt with a scratch build and a fresh vault.
# Decline the browser action after checking the version and release-page text.

param(
    [string]$OfferVersion = "0.9.0",
    [string]$Compiler = "K:\KI-Projekte\Anwendungsentwicklung mit KI\MiniLangCompilerOptimization\MiniLangCompilerML\build\mlc_win64.exe",
    [string]$Password = "verify-only-1",
    [string]$WorkDir = (Join-Path $env:TEMP ("msssh-update-verify-" + [guid]::NewGuid().ToString("N"))),
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

$repo = Split-Path -Parent $PSScriptRoot
# mlc_win64.exe sits in <compiler root>\build; MiniGui is its sibling.
$compilerRoot = Split-Path -Parent (Split-Path -Parent $Compiler)
$minigui = Join-Path (Split-Path -Parent $compilerRoot) "MiniGui"
$exe = Join-Path $repo "build\msssh-verify-update.exe"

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

Add-Type -TypeDefinition @"
using System;
using System.Text;
using System.Runtime.InteropServices;
public class U {
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageW(IntPtr h, uint msg, IntPtr w, string l);
  [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr h, uint msg, IntPtr w, IntPtr l);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassNameW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindowAsync(IntPtr h, int cmd);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
  static IntPtr[] Collect(bool top, IntPtr parent) {
    IntPtr[] buffer = new IntPtr[512];
    int count = 0;
    EnumProc callback = delegate(IntPtr h, IntPtr i) { if (count < buffer.Length) { buffer[count] = h; count++; } return true; };
    if (top) EnumWindows(callback, IntPtr.Zero); else EnumChildWindows(parent, callback, IntPtr.Zero);
    IntPtr[] result = new IntPtr[count];
    Array.Copy(buffer, result, count);
    return result;
  }
  public static IntPtr[] Top() { return Collect(true, IntPtr.Zero); }
  public static uint Pid(IntPtr h) { uint pid; GetWindowThreadProcessId(h, out pid); return pid; }
  public static IntPtr[] Kids(IntPtr h) { return Collect(false, h); }
  public static string Text(IntPtr h) { var sb = new StringBuilder(4096); GetWindowTextW(h, sb, 4096); return sb.ToString(); }
  public static string Cls(IntPtr h) { var sb = new StringBuilder(256); GetClassNameW(h, sb, 256); return sb.ToString(); }
  public static void SetText(IntPtr h, string s) { SendMessageW(h, 0x000C, IntPtr.Zero, s); }
  public static void Press(IntPtr h) {
    RECT r; if (!GetWindowRect(h, out r)) return;
    int x = Math.Max(1, (r.Right - r.Left) / 2), y = Math.Max(1, (r.Bottom - r.Top) / 2);
    IntPtr lp = (IntPtr)((y << 16) | (x & 0xFFFF));
    SendMessage(h, 0x0201, (IntPtr)1, lp);
    SendMessage(h, 0x0202, IntPtr.Zero, lp);
  }
}
"@

function TopClass($cls) {
    foreach ($h in [U]::Top()) { if ([U]::Pid($h) -eq $proc.Id -and [U]::IsWindowVisible($h) -and [U]::Cls($h) -eq $cls) { return $h } }
    return [IntPtr]::Zero
}

function WaitClass($cls, $timeoutMs = 15000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        $h = TopClass $cls
        if ($h -ne [IntPtr]::Zero) { return $h }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function TopTitle($title) {
    foreach ($h in [U]::Top()) {
        if ([U]::Pid($h) -eq $proc.Id -and [U]::IsWindowVisible($h) -and [U]::Cls($h) -eq "#32770" -and [U]::Text($h) -eq $title) { return $h }
    }
    return [IntPtr]::Zero
}

function WaitTitle($title, $timeoutMs = 15000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        $h = TopTitle $title
        if ($h -ne [IntPtr]::Zero) { return $h }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function KidsOfClass($parent, $cls) {
    $list = @()
    foreach ($h in [U]::Kids($parent)) {
        if ([U]::IsWindowVisible($h) -and [U]::Cls($h) -ieq $cls) { $list += $h }
    }
    return $list
}

function KidText($parent, $pattern) {
    foreach ($h in [U]::Kids($parent)) {
        if ([U]::IsWindowVisible($h) -and [U]::Text($h) -like $pattern) { return $h }
    }
    return [IntPtr]::Zero
}

function DialogText($hwnd) {
    $parts = @()
    foreach ($h in [U]::Kids($hwnd)) {
        if (-not [U]::IsWindowVisible($h)) { continue }
        $t = [U]::Text($h)
        if ($t.Length -gt 0) { $parts += $t }
    }
    return ($parts -join " ")
}

# --- build a scratch binary that reports the older version -------------------
if (-not $SkipBuild) {
    $versionFile = Join-Path $repo "src\app\version.ml"
    $original = Get-Content -LiteralPath $versionFile -Raw
    if ($original -notmatch 'const APP_VERSION = "([0-9.]+)"') { throw "APP_VERSION not found in $versionFile" }
    $built = $original -replace 'const APP_VERSION = "[0-9.]+"', ('const APP_VERSION = "' + $OfferVersion + '"')
    try {
        Set-Content -LiteralPath $versionFile -Value $built -NoNewline
        & $Compiler (Join-Path $repo "src\app\main.ml") $exe -I (Join-Path $repo "src") -I $minigui -I $compilerRoot --subsystem windows --pack | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "compiler failed with $LASTEXITCODE" }
    }
    finally {
        Set-Content -LiteralPath $versionFile -Value $original -NoNewline
    }
    Write-Host ("built " + $exe + " reporting " + $OfferVersion)
}
if (-not (Test-Path -LiteralPath $exe)) { throw "missing $exe" }

# --- published release ------------------------------------------------------
$headers = @{ "User-Agent" = "MiniSecureSSHClient-verify-update"; "Accept" = "application/vnd.github+json" }
$release = Invoke-RestMethod -Uri "https://api.github.com/repos/MiniLangProject/MiniSecureSSHClient/releases/latest" -Headers $headers
$tag = [string]$release.tag_name
$asset = $release.assets | Where-Object { $_.name -like "*-win-x64-setup.exe" } | Select-Object -First 1
if (-not $asset) { throw "release $tag has no setup asset" }
$digest = ([string]$asset.digest) -replace '^sha256:', ''
Write-Host ("latest release " + $tag + " asset " + $asset.name + " digest " + $digest)

# --- drive the application --------------------------------------------------
if (Test-Path -LiteralPath $WorkDir) { throw "Verify-update work directory must be new." }
New-Item -ItemType Directory -Path $WorkDir -Force | Out-Null
$appData = Join-Path $WorkDir "appdata"
New-Item -ItemType Directory -Path $appData -Force | Out-Null
$env:APPDATA = $appData
$proc = Start-Process -FilePath $exe -WindowStyle Hidden -PassThru
$dlg = WaitClass 'MiniSecureUnlock' 20000
if ($dlg -eq [IntPtr]::Zero) { Stop-Process -Id $proc.Id -Force; throw "no unlock dialog" }

# An empty vault switches the dialog to create mode.
$unlockButton = KidText $dlg 'Entsperren'
if ($unlockButton -ne [IntPtr]::Zero) { [U]::Press($unlockButton) }
$create = [IntPtr]::Zero
for ($i = 0; $i -lt 40 -and $create -eq [IntPtr]::Zero; $i++) {
    Start-Sleep -Milliseconds 250
    $d = TopClass 'MiniSecureUnlock'
    if ($d -ne [IntPtr]::Zero) {
        $b = KidText $d 'Anlegen'
        if ($b -ne [IntPtr]::Zero) { $create = $b; $dlg = $d }
    }
}
if ($create -eq [IntPtr]::Zero) { Stop-Process -Id $proc.Id -Force; throw "create mode missing" }
$edits = KidsOfClass $dlg 'Edit'
[U]::SetText($edits[0], $Password)
[U]::SetText($edits[1], $Password)
[U]::Press($create)
$closed = $false
for ($i = 0; $i -lt 100 -and -not $closed; $i++) {
    Start-Sleep -Milliseconds 200
    $closed = (TopClass 'MiniSecureUnlock') -eq [IntPtr]::Zero
}
if (-not $closed) { Stop-Process -Id $proc.Id -Force; throw "unlock dialog did not close" }

$main = [IntPtr]::Zero
for ($i = 0; $i -lt 100 -and $main -eq [IntPtr]::Zero; $i++) {
    Start-Sleep -Milliseconds 200
    foreach ($h in [U]::Top()) {
        if ([U]::Pid($h) -eq $proc.Id -and [U]::Text($h) -eq ("MiniSecureSSHClient " + $OfferVersion)) { $main = $h }
    }
}
Check ("main window reports version " + $OfferVersion) ($main -ne [IntPtr]::Zero)
if ($main -eq [IntPtr]::Zero) {
    foreach ($h in [U]::Top()) { if ([U]::Pid($h) -eq $proc.Id) { Write-Host ("window: " + [U]::Text($h)) } }
    Stop-Process -Id $proc.Id -Force
    throw "main window missing"
}
[U]::ShowWindowAsync($main, 4) | Out-Null

$offer = WaitTitle 'Update verfügbar' 90000
Check "update offer appears" ($offer -ne [IntPtr]::Zero)
if ($offer -eq [IntPtr]::Zero) {
    Stop-Process -Id $proc.Id -Force
    exit 1
}
$offerText = DialogText $offer
Check ("offer names the published version " + $tag) ($offerText -like ("*" + $tag.TrimStart('v', 'V') + "*"))
Check ("offer names the installed version " + $OfferVersion) ($offerText -like ("*" + $OfferVersion + "*"))
Check "offer opens the official release page in the browser" ($offerText -like "*GitHub-Release-Seite*")
[U]::SendMessage($offer, 0x0111, [IntPtr]7, [IntPtr]::Zero) | Out-Null
Start-Sleep -Milliseconds 500
Check "application keeps running after declining the offer" ($null -ne (Get-Process -Id $proc.Id -ErrorAction SilentlyContinue))
Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
$proc.WaitForExit(10000) | Out-Null

if ($failures -gt 0) {
    Write-Host ("update verification failed: " + $failures + " check(s)")
    exit 1
}
Write-Host "update verification passed"
exit 0
