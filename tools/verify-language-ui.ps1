# Graphical check of the language switch (M11).
#
# Drives the packaged executable through a throwaway vault in a throwaway
# APPDATA, opens `Einstellungen`, selects English and saves. It then proves
# three things that no headless test can: the shell chrome is repainted in the
# new language, the next dialog is built from the new catalogue, and the stored
# code is applied again after a restart. Screenshots are written to -OutDir for
# a manual look.
#
#   tools\verify-language-ui.ps1                                   # packaged build
#   tools\verify-language-ui.ps1 -Exe build\msssh-debug.exe        # debug build
#
# The script prints one PASS/FAIL line per check and exits non-zero on failure.
# All data stays in %TEMP%; the vault password is a throwaway.

param(
    [string]$Exe = '',
    [string]$OutDir = "$env:TEMP\opencode\language-ui",
    [string]$AppData = "$env:TEMP\opencode\appdata_language_ui",
    [string]$Password = 'language-check-1234',
    [int]$Settle = 400
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ($Exe -eq '') { $Exe = Join-Path $root 'artifacts\publish\win-x64\msssh.exe' }
if (-not (Test-Path -LiteralPath $Exe)) { throw "executable not found: $Exe" }

Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Drawing;
using System.Drawing.Imaging;
public class Lang {
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageW(IntPtr h, uint msg, IntPtr w, string l);
  [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr h, uint msg, IntPtr w, IntPtr l);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassNameW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool RedrawWindow(IntPtr h, IntPtr r, IntPtr rg, uint flags);
  [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr dc, uint flags);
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
  public static void SelectCombo(IntPtr h, int index) { SendMessage(h, 0x014E, (IntPtr)index, IntPtr.Zero); }
  public static void Capture(IntPtr h, string path) {
    RECT r; if (!GetWindowRect(h, out r)) return;
    int w = Math.Max(1, r.Right - r.Left), ht = Math.Max(1, r.Bottom - r.Top);
    using (Bitmap bmp = new Bitmap(w, ht, PixelFormat.Format32bppArgb)) {
      using (Graphics g = Graphics.FromImage(bmp)) { IntPtr dc = g.GetHdc(); PrintWindow(h, dc, 2); g.ReleaseHdc(dc); }
      System.IO.Directory.CreateDirectory(System.IO.Path.GetDirectoryName(path));
      bmp.Save(path, ImageFormat.Png);
    }
  }
}
"@

$failures = 0
function Check($name, $condition) {
    if ($condition) { Write-Host ("PASS  " + $name) }
    else { Write-Host ("FAIL  " + $name); $script:failures = $script:failures + 1 }
}

function Kids($parent, $cls) {
    $list = @()
    foreach ($h in [Lang]::Kids($parent)) {
        if ([Lang]::IsWindowVisible($h) -and [Lang]::Cls($h) -ieq $cls) { $list += $h }
    }
    return $list
}

function Kid($parent, $pattern) {
    foreach ($h in [Lang]::Kids($parent)) {
        if ([Lang]::IsWindowVisible($h) -and [Lang]::Text($h) -like $pattern) { return $h }
    }
    return [IntPtr]::Zero
}

function Form($title, $timeoutMs = 12000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [Lang]::Top()) {
            if ([Lang]::IsWindowVisible($h) -and [Lang]::Cls($h) -eq 'MiniSecureForm' -and [Lang]::Text($h) -eq $title) { return $h }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function TopClass($className, $processId, $timeoutMs = 20000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [Lang]::Top()) {
            if ([Lang]::IsWindowVisible($h) -and [Lang]::Cls($h) -eq $className) {
                if ($processId -eq 0 -or [Lang]::Pid($h) -eq $processId) { return $h }
            }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function MainWindow($processId, $timeoutMs = 20000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [Lang]::Top()) {
            if ([Lang]::IsWindowVisible($h) -and [Lang]::Pid($h) -eq $processId -and [Lang]::Text($h) -like 'MiniSecureSSHClient*') { return $h }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function Shot($hwnd, $name) {
    if ($hwnd -eq [IntPtr]::Zero) { return }
    [Lang]::RedrawWindow($hwnd, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
    Start-Sleep -Milliseconds $Settle
    $path = Join-Path $OutDir $name
    [Lang]::Capture($hwnd, $path)
    Write-Host ("      shot " + $path)
}

if (Test-Path -LiteralPath $AppData) { Remove-Item -LiteralPath $AppData -Recurse -Force }
New-Item -ItemType Directory -Path $AppData -Force | Out-Null
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
$oldAppData = $env:APPDATA
$env:APPDATA = $AppData

$proc = Start-Process -FilePath $Exe -PassThru
try {
    # --- create the throwaway vault ------------------------------------------
    $unlock = TopClass 'MiniSecureUnlock' $proc.Id
    Check "unlock dialog opens" ($unlock -ne [IntPtr]::Zero)
    if ($unlock -eq [IntPtr]::Zero) { throw "no unlock dialog" }
    # The unlock window paints its title itself; its native button captions are
    # readable through WM_GETTEXT.
    Check "unlock dialog starts in German" ((Kid $unlock 'Beenden') -ne [IntPtr]::Zero)

    $edits = Kids $unlock 'Edit'
    [Lang]::SetText($edits[0], '')
    [Lang]::Press((Kid $unlock 'Entsperren'))
    $create = [IntPtr]::Zero
    for ($i = 0; $i -lt 40 -and $create -eq [IntPtr]::Zero; $i++) {
        Start-Sleep -Milliseconds 250
        $dialog = TopClass 'MiniSecureUnlock' $proc.Id 500
        if ($dialog -ne [IntPtr]::Zero) {
            $button = Kid $dialog 'Anlegen'
            if ($button -ne [IntPtr]::Zero) { $create = $button; $unlock = $dialog }
        }
    }
    Check "create-vault mode appears" ($create -ne [IntPtr]::Zero)
    if ($create -eq [IntPtr]::Zero) { throw "create mode missing" }
    $edits = Kids $unlock 'Edit'
    [Lang]::SetText($edits[0], $Password)
    [Lang]::SetText($edits[1], $Password)
    [Lang]::Press($create)

    $main = MainWindow $proc.Id
    Check "main window opens" ($main -ne [IntPtr]::Zero)
    if ($main -eq [IntPtr]::Zero) { throw "no main window" }
    $settingsButton = Kid $main 'Einstellungen'
    Check "toolbar shows the German settings button" ($settingsButton -ne [IntPtr]::Zero)

    # --- switch the language -------------------------------------------------
    [Lang]::Press($settingsButton)
    $settings = Form 'Einstellungen'
    Check "settings dialog opens in German" ($settings -ne [IntPtr]::Zero)
    if ($settings -eq [IntPtr]::Zero) { throw "no settings dialog" }
    Shot $settings 'settings-de.png'
    $combos = Kids $settings 'ComboBox'
    Check "settings dialog carries five combo boxes" ($combos.Count -eq 5)
    [Lang]::SelectCombo($combos[2], 1)   # 0 face, 1 size, 2 language -> English
    Start-Sleep -Milliseconds $Settle
    Shot $settings 'settings-de-english-selected.png'
    [Lang]::Press((Kid $settings 'Speichern'))
    Start-Sleep -Milliseconds 1500

    # The window text of the owner-drawn buttons stays as it was created; the
    # painted caption comes from the button state, so the screenshots and the
    # language file are the evidence, plus the title of the next dialog.
    Shot $main 'main-en.png'
    [Lang]::Press($settingsButton)
    $settingsEn = Form 'Settings'
    Check "next dialog is built in English" ($settingsEn -ne [IntPtr]::Zero)
    if ($settingsEn -ne [IntPtr]::Zero) {
        Shot $settingsEn 'settings-en.png'
        Check "English dialog has English buttons" (((Kid $settingsEn 'Save') -ne [IntPtr]::Zero) -and ((Kid $settingsEn 'Cancel') -ne [IntPtr]::Zero))
        [Lang]::Press((Kid $settingsEn 'Cancel'))
        Start-Sleep -Milliseconds 600
    }

    $stored = Join-Path $AppData 'MiniSecureSSHClient\language.txt'
    Check "language.txt exists" (Test-Path -LiteralPath $stored)
    if (Test-Path -LiteralPath $stored) {
        Check "language.txt stores en" ((Get-Content -LiteralPath $stored -Raw).Trim() -eq 'en')
    }
}
finally {
    Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 500
}

# --- restart: the stored code must win over the default ----------------------
$proc = Start-Process -FilePath $Exe -PassThru
try {
    $unlock = TopClass 'MiniSecureUnlock' $proc.Id
    Check "unlock dialog opens after the restart" ($unlock -ne [IntPtr]::Zero)
    if ($unlock -ne [IntPtr]::Zero) {
        $englishQuit = (Kid $unlock 'Quit') -ne [IntPtr]::Zero
        Write-Host ("      English quit button: " + $englishQuit)
        Check "restart uses the stored English catalogue" $englishQuit
        Shot $unlock 'unlock-en.png'
    }
}
finally {
    Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
    $env:APPDATA = $oldAppData
}

if ($failures -gt 0) {
    Write-Host ("language UI verification failed: " + $failures + " check(s)")
    exit 1
}
Write-Host "language UI verification passed"
exit 0
