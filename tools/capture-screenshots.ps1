# Drives build\msssh.exe through a throwaway vault and a local SSH peer and
# captures the windows with PrintWindow - that also works while the console
# session is locked, where a screen grab would only show the lock screen.
#
# The run creates the vault (password below), two client keys, three demo
# profiles and one live session, then writes the PNGs used in README.md:
#
#   tools\dev-peer.ps1 -Port 2223            # or any peer with tester/testpass
#   tools\capture-screenshots.ps1 -Port 2223
#
# Only fake data ends up in the images: 127.0.0.1, 192.0.2.10 and 198.51.100.7
# are the local peer and TEST-NET-1/2 addresses. The vault lives in
# %TEMP%\opencode\appdata_shots and is deleted at the start of every run.

param(
  [string]$Exe = '',
  [string]$OutDir = '',
  [string]$AppData = "$env:TEMP\opencode\appdata_shots",
  [string]$Password = 'screenshot-pass-1234',
  [int]$Port = 2223,
  [int]$Settle = 500,
  [switch]$Discover
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ($Exe -eq '') { $Exe = Join-Path $root 'build\msssh.exe' }
if ($OutDir -eq '') { $OutDir = Join-Path $root 'docs\images' }

Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Drawing;
using System.Drawing.Imaging;
public class S {
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageW(IntPtr h, uint msg, IntPtr w, string l);
  [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr h, uint msg, IntPtr w, IntPtr l);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassNameW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr dc, uint flags);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool RedrawWindow(IntPtr h, IntPtr r, IntPtr rg, uint flags);
  [DllImport("user32.dll")] public static extern IntPtr SetFocus(IntPtr h);
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
  public static List<IntPtr> Top() { var l = new List<IntPtr>(); EnumWindows(delegate(IntPtr h, IntPtr i) { l.Add(h); return true; }, IntPtr.Zero); return l; }
  public static List<IntPtr> Kids(IntPtr h) { var l = new List<IntPtr>(); EnumChildWindows(h, delegate(IntPtr c, IntPtr i) { l.Add(c); return true; }, IntPtr.Zero); return l; }
  public static string Text(IntPtr h) { var sb = new StringBuilder(1024); GetWindowTextW(h, sb, 1024); return sb.ToString(); }
  public static string Cls(IntPtr h) { var sb = new StringBuilder(256); GetClassNameW(h, sb, 256); return sb.ToString(); }
  public static uint Pid(IntPtr h) { uint p; GetWindowThreadProcessId(h, out p); return p; }
  public static void SetText(IntPtr h, string s) { SendMessageW(h, 0x000C, IntPtr.Zero, s); }
  public static void Press(IntPtr h) {
    RECT r; if (!GetWindowRect(h, out r)) return;
    int x = Math.Max(1, (r.Right - r.Left) / 2), y = Math.Max(1, (r.Bottom - r.Top) / 2);
    IntPtr lp = (IntPtr)((y << 16) | (x & 0xFFFF));
    SendMessage(h, 0x0201, (IntPtr)1, lp);
    SendMessage(h, 0x0202, IntPtr.Zero, lp);
  }
  public static void Key(IntPtr h, int vk) { SendMessage(h, 0x0100, (IntPtr)vk, (IntPtr)1); }
  public static void Char(IntPtr h, int code) { SendMessage(h, 0x0102, (IntPtr)code, (IntPtr)1); }
  public static void SelectCombo(IntPtr h, int index) { SendMessage(h, 0x014E, (IntPtr)index, IntPtr.Zero); }
  public static string Capture(IntPtr h, string path) {
    RECT r; if (!GetWindowRect(h, out r)) return "no-rect";
    int w = Math.Max(1, r.Right - r.Left), ht = Math.Max(1, r.Bottom - r.Top);
    using (Bitmap bmp = new Bitmap(w, ht, PixelFormat.Format32bppArgb)) {
      using (Graphics g = Graphics.FromImage(bmp)) { IntPtr dc = g.GetHdc(); PrintWindow(h, dc, 2); g.ReleaseHdc(dc); }
      if (path != null && path.Length > 0) {
        System.IO.Directory.CreateDirectory(System.IO.Path.GetDirectoryName(path));
        bmp.Save(path, ImageFormat.Png);
      }
      long lit = 0;
      for (int y = 0; y < ht; y += 4) for (int x = 0; x < w; x += 4) { Color c = bmp.GetPixel(x, y); if (c.R + c.G + c.B > 60) lit++; }
      return "w=" + w + " h=" + ht + " lit=" + lit;
    }
  }
}
"@

function Dump($hwnd, $label) {
  "--- $label ---"
  foreach ($h in [S]::Kids($hwnd)) {
    if ([S]::IsWindowVisible($h)) {
      "{0,-24} '{1}'" -f [S]::Cls($h), ([S]::Text($h) -replace "`r?`n", ' | ')
    }
  }
}

function TopClass($cls) {
  foreach ($h in [S]::Top()) { if ([S]::IsWindowVisible($h) -and [S]::Cls($h) -eq $cls) { return $h } }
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
  foreach ($h in [S]::Top()) { if ([S]::IsWindowVisible($h) -and [S]::Text($h) -eq $title) { return $h } }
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

function WaitForm($title, $timeoutMs = 15000) {
  $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
  while ([DateTime]::UtcNow -lt $deadline) {
    foreach ($h in [S]::Top()) {
      if ([S]::IsWindowVisible($h) -and [S]::Cls($h) -eq 'MiniSecureForm' -and [S]::Text($h) -like $title) { return $h }
    }
    Start-Sleep -Milliseconds 200
  }
  return [IntPtr]::Zero
}

function Kids($parent, $cls) {
  $list = @()
  foreach ($h in [S]::Kids($parent)) {
    if ([S]::IsWindowVisible($h) -and [S]::Cls($h) -ieq $cls) { $list += $h }
  }
  return $list
}

function Kid($parent, $pattern) {
  foreach ($h in [S]::Kids($parent)) {
    if ([S]::IsWindowVisible($h) -and [S]::Text($h) -like $pattern) { return $h }
  }
  return [IntPtr]::Zero
}

function Shot($hwnd, $name) {
  $path = Join-Path $OutDir $name
  $tmp = Join-Path $env:TEMP ("shot_" + [guid]::NewGuid().ToString('N') + ".png")
  $prev = ''
  $settled = $false
  for ($i = 0; $i -lt 8 -and -not $settled; $i++) {
    [S]::RedrawWindow($hwnd, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
    Start-Sleep -Milliseconds $Settle
    $info = [S]::Capture($hwnd, $tmp)
    $hash = (Get-FileHash -Algorithm SHA256 $tmp).Hash
    if ($prev -ne '' -and $hash -eq $prev) { $settled = $true }
    $prev = $hash
    Write-Host ("  capture " + $i + ": " + $info + " settled=" + $settled)
  }
  Copy-Item -Force $tmp $path
  Remove-Item -Force $tmp -ErrorAction SilentlyContinue
  Write-Host ("shot " + $name)
  return $path
}

function Status($main) {
  $last = ''
  foreach ($h in [S]::Kids($main)) {
    if ([S]::Cls($h) -eq 'Static' -and [S]::IsWindowVisible($h)) { $last = [S]::Text($h) }
  }
  return $last
}

if (Test-Path $AppData) { Remove-Item -Recurse -Force $AppData }
New-Item -ItemType Directory -Force $AppData | Out-Null
New-Item -ItemType Directory -Force $OutDir | Out-Null
$env:APPDATA = $AppData

$proc = Start-Process -FilePath $Exe -PassThru
if ($proc.HasExited) { Write-Host 'FAIL: app exited at start'; exit 1 }

# --- 1. unlock dialog -------------------------------------------------------
$dlg = WaitClass 'MiniSecureUnlock' 20000
if ($dlg -eq [IntPtr]::Zero) { Write-Host 'FAIL: no unlock dialog'; Stop-Process -Id $proc.Id -Force; exit 1 }
if ($Discover) { Dump $dlg 'unlock' }
Shot $dlg 'unlock.png'

# --- 2. create the vault ----------------------------------------------------
$edits = Kids $dlg 'Edit'
[S]::SetText($edits[0], '')
[S]::Press((Kid $dlg 'Entsperren'))
$create = [IntPtr]::Zero
for ($i = 0; $i -lt 40 -and $create -eq [IntPtr]::Zero; $i++) {
  Start-Sleep -Milliseconds 250
  $d = TopClass 'MiniSecureUnlock'
  if ($d -ne [IntPtr]::Zero) {
    $b = Kid $d 'Anlegen'
    if ($b -ne [IntPtr]::Zero) { $create = $b; $dlg = $d }
  }
}
if ($create -eq [IntPtr]::Zero) { Write-Host 'FAIL: create mode missing'; Stop-Process -Id $proc.Id -Force; exit 1 }
$edits = Kids $dlg 'Edit'
[S]::SetText($edits[0], $Password)
[S]::SetText($edits[1], $Password)
[S]::Press($create)
$closed = $false
for ($i = 0; $i -lt 100 -and -not $closed; $i++) { Start-Sleep -Milliseconds 200; $closed = (TopClass 'MiniSecureUnlock') -eq [IntPtr]::Zero }
if (-not $closed) { Write-Host 'FAIL: unlock did not close'; Stop-Process -Id $proc.Id -Force; exit 1 }

$main = WaitTitle 'MiniSecureSSHClient' 15000
Write-Host ("main window: " + $main)
if ($Discover) { Dump $main 'main' }

# --- 3. two client keys -----------------------------------------------------
[S]::Press((Kid $main 'SSH-Schl*'))
$keys = WaitForm 'SSH-Schl*' 10000
Write-Host ("key dialog: " + $keys)
if ($keys -eq [IntPtr]::Zero) { Write-Host 'FAIL: key dialog missing'; Stop-Process -Id $proc.Id -Force; exit 1 }

foreach ($label in @('deploy@staging', 'backup@nightly')) {
  [S]::Press((Kid $keys 'Neuer Schl*'))
  $promptDlg = WaitClass 'MiniSecurePrompt' 8000
  if ($promptDlg -eq [IntPtr]::Zero) { Write-Host ('FAIL: prompt for ' + $label); break }
  if ($Discover) { Dump $promptDlg ('prompt ' + $label) }
  $promptEdit = (Kids $promptDlg 'Edit')[0]
  [S]::SetText($promptEdit, $label)
  Start-Sleep -Milliseconds 300
  [S]::Press((Kid $promptDlg 'OK'))
  Start-Sleep -Milliseconds 1200
}
Start-Sleep -Milliseconds 1500
$keyList = (Kids $keys 'ListBox')[0]
if ($keyList -ne [IntPtr]::Zero) {
  Write-Host ("key list items: " + [S]::SendMessage($keyList, 0x018B, [IntPtr]::Zero, [IntPtr]::Zero))
  [S]::RedrawWindow($keyList, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
}
[S]::RedrawWindow($keys, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
Start-Sleep -Milliseconds 800
Shot $keys 'keys.png'
[S]::Press((Kid $keys 'Schlie*'))
Start-Sleep -Milliseconds 800

# --- 4. profiles ------------------------------------------------------------
function New-Profile($main, $name, $host_, $portText, $user, $secret, $authIndex, $keyIndex) {
  [S]::Press((Kid $main 'Neues Profil'))
  $form = WaitForm 'Neues Profil' 10000
  if ($form -eq [IntPtr]::Zero) { Write-Host 'FAIL: profile dialog missing'; return $false }
  if ($Discover) { Dump $form ('profile ' + $name) }
  $fields = Kids $form 'Edit'
  [S]::SetText($fields[0], $name)
  [S]::SetText($fields[1], $host_)
  [S]::SetText($fields[2], $portText)
  [S]::SetText($fields[3], $user)
  [S]::SetText($fields[4], $secret)
  $combos = Kids $form 'ComboBox'
  if ($combos.Count -ge 2) {
    [S]::SelectCombo($combos[0], $authIndex)
    Start-Sleep -Milliseconds 250
    [S]::SelectCombo($combos[1], $keyIndex)
    Start-Sleep -Milliseconds 250
  }
  [S]::RedrawWindow($form, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
  Start-Sleep -Milliseconds 400
  if ($name -eq 'Staging') { Shot $form 'profile.png' }
  [S]::Press((Kid $form 'Speichern'))
  Start-Sleep -Milliseconds 1000
  return $true
}

New-Profile $main 'Lokal (WSL)' '127.0.0.1' "$Port" 'tester' 'testpass' 0 0 | Out-Null
New-Profile $main 'Staging' '192.0.2.10' '22' 'deploy' '' 1 1 | Out-Null
New-Profile $main 'Backup' '198.51.100.7' '22' 'backup' 'nightly-secret' 0 0 | Out-Null
Start-Sleep -Milliseconds 800

# --- 5. profile table (Lokal selected) --------------------------------------
$table = (Kids $main 'MiniSecureTable')[0]
[S]::SetFocus($table) | Out-Null
[S]::Key($table, 36)   # VK_HOME
Start-Sleep -Milliseconds 200
[S]::Key($table, 40)   # VK_DOWN -> "Lokal (WSL)"
Start-Sleep -Milliseconds 400
[S]::RedrawWindow($main, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
Start-Sleep -Milliseconds 500
Shot $main 'profiles.png'

# --- 6. settings ------------------------------------------------------------
[S]::Press((Kid $main 'Einstellungen'))
$settings = WaitForm 'Einstellungen' 12000
Write-Host ("settings dialog: " + $settings)
if ($settings -ne [IntPtr]::Zero) {
  if ($Discover) { Dump $settings 'settings' }
  Start-Sleep -Milliseconds 600
  [S]::RedrawWindow($settings, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
  Start-Sleep -Milliseconds 400
  Shot $settings 'settings.png'
  [S]::Press((Kid $settings 'Abbrechen'))
  Start-Sleep -Milliseconds 800
}

# --- 7. connect to the local peer -------------------------------------------
[S]::Press((Kid $main 'Verbinden'))
$box = [IntPtr]::Zero
for ($i = 0; $i -lt 60 -and $box -eq [IntPtr]::Zero; $i++) {
  Start-Sleep -Milliseconds 300
  foreach ($h in [S]::Top()) {
    if ([S]::IsWindowVisible($h) -and [S]::Pid($h) -eq $proc.Id -and [S]::Cls($h) -eq '#32770') { $box = $h }
  }
}
Write-Host ("host key box: " + $box)
if ($box -ne [IntPtr]::Zero) {
  if ($Discover) { Dump $box 'hostkey' }
  [S]::RedrawWindow($box, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
  Start-Sleep -Milliseconds 300
  Shot $box 'hostkey.png'
  $yes = Kid $box '&Ja'
  if ($yes -eq [IntPtr]::Zero) { $yes = Kid $box '&Yes' }
  if ($yes -ne [IntPtr]::Zero) { [S]::Press($yes) } else { [S]::SendMessage($box, 0x0111, [IntPtr]6, [IntPtr]::Zero) | Out-Null }
  Start-Sleep -Seconds 3
}

$term = [IntPtr]::Zero
for ($i = 0; $i -lt 60 -and $term -eq [IntPtr]::Zero; $i++) {
  Start-Sleep -Milliseconds 400
  $t = Kids $main 'MiniSecureTerminal'
  if ($t.Count -gt 0) { $term = $t[0] }
}
Write-Host ("terminal: " + $term + " status: '" + (Status $main) + "'")
if ($term -ne [IntPtr]::Zero) {
  Start-Sleep -Seconds 2
  # neutralise the peer prompt (it would otherwise show this PC's name)
  $setup = @("export PS1='tester@demo-box:~$ '", 'clear')
  foreach ($line in $setup) {
    foreach ($ch in $line.ToCharArray()) { [S]::Char($term, [int]$ch) }
    [S]::Char($term, 13)
    Start-Sleep -Milliseconds 900
  }
  Start-Sleep -Seconds 1
  $lines = @('uname -sr', 'ls -l / | head -n 20', 'echo "session over AES-256-GCM"')
  foreach ($line in $lines) {
    foreach ($ch in $line.ToCharArray()) { [S]::Char($term, [int]$ch) }
    [S]::Char($term, 13)
    Start-Sleep -Milliseconds 1400
  }
  Start-Sleep -Seconds 1
  [S]::RedrawWindow($main, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
  Start-Sleep -Milliseconds 500
  Shot $main 'terminal.png'
}

Start-Sleep -Milliseconds 500
Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
Write-Host 'done'
