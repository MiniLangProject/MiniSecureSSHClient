# Verifies the two terminal quirks added in this milestone on a live session:
#
#   1. a double click selects the word under the cursor and copies it, and
#   2. the typing mode ("Tippmodus") delivers AI input character by character.
#
# The run starts the application twice with throwaway vaults (passwords below),
# creates one profile against a local SSH peer, connects and then drives the
# windows with SendMessage. A real mouse cannot be used because the console
# session is locked; the double click is dispatched as WM_LBUTTONDBLCLK, and the
# test additionally asserts that the terminal window class carries CS_DBLCLKS,
# so Windows itself would deliver that message.
#
# The first run keeps the typing mode off and measures how fast console.write
# reaches the console. The second run enables it in the settings dialog (the
# toolbar lives on the profile page, which is why each mode gets its own run)
# and samples the terminal while the write is in flight.
#
#   tools\dev-peer.ps1 -Port 2223            # or any peer with tester/testpass
#   tools\verify-terminal-features.ps1 -Port 2223
#
# -ConnectionOnly checks the SFTP browser and MCP tab grants against OpenSSH.
# Exit code 0 means every check passed. Use -Discover to dump the window tree.

param(
  [string]$Exe = '',
  [string]$Bridge = '',
  [string]$AppData = (Join-Path $env:TEMP ("msssh-terminal-verify-" + [guid]::NewGuid().ToString("N"))),
  [string]$Password = 'validate-pass-1234',
  [int]$Port = 2223,
  [switch]$ConnectionOnly,
  [switch]$Discover
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ($Exe -eq '') { $Exe = Join-Path $root 'build\msssh.exe' }
if ($Bridge -eq '') { $Bridge = Join-Path $root 'build\msssh-mcp.exe' }

Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public class T {
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageW(IntPtr h, uint msg, IntPtr w, string l);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageW(IntPtr h, uint msg, IntPtr w, StringBuilder l);
  [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr h, uint msg, IntPtr w, IntPtr l);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassNameW(IntPtr h, StringBuilder t, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindowAsync(IntPtr h, int cmd);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr dc, uint flags);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool RedrawWindow(IntPtr h, IntPtr r, IntPtr rg, uint flags);
  [DllImport("user32.dll")] public static extern IntPtr SetFocus(IntPtr h);
  [DllImport("user32.dll")] public static extern int GetClassLong(IntPtr h, int index);
  [DllImport("user32.dll")] public static extern IntPtr GetDC(IntPtr h);
  [DllImport("user32.dll")] public static extern int ReleaseDC(IntPtr h, IntPtr dc);
  [DllImport("gdi32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr CreateFontW(int h, int w, int esc, int orient, int weight, uint italic, uint underline, uint strike, uint charset, uint outPrec, uint clipPrec, uint quality, uint pitch, string face);
  [DllImport("gdi32.dll")] public static extern IntPtr SelectObject(IntPtr dc, IntPtr obj);
  [DllImport("gdi32.dll")] public static extern bool DeleteObject(IntPtr obj);
  [DllImport("gdi32.dll", CharSet=CharSet.Unicode)] public static extern bool GetTextExtentPoint32W(IntPtr dc, string s, int len, out SIZE size);
  [DllImport("user32.dll")] public static extern bool OpenClipboard(IntPtr h);
  [DllImport("user32.dll")] public static extern bool CloseClipboard();
  [DllImport("user32.dll")] public static extern IntPtr GetClipboardData(uint fmt);
  [DllImport("kernel32.dll")] public static extern IntPtr GlobalLock(IntPtr h);
  [DllImport("kernel32.dll")] public static extern bool GlobalUnlock(IntPtr h);
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
  [StructLayout(LayoutKind.Sequential)] public struct SIZE { public int cx, cy; }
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
  public static int ComboIndex(IntPtr h) { return (int)SendMessage(h, 0x0147, IntPtr.Zero, IntPtr.Zero); }
  // CB_GETLBTEXT: the combo boxes of the settings dialog are identified by their
  // items, not by their position in the child list.
  public static string ComboItem(IntPtr h, int index) {
    int len = (int)SendMessage(h, 0x0149, (IntPtr)index, IntPtr.Zero);
    if (len < 0) return "";
    StringBuilder sb = new StringBuilder(len + 2);
    SendMessageW(h, 0x0148, (IntPtr)index, sb);
    return sb.ToString();
  }
  // Down/up and then the double click, exactly the sequence Windows sends for a
  // double click on a window whose class has CS_DBLCLKS.
  public static void DoubleClickAt(IntPtr h, int x, int y) {
    IntPtr lp = (IntPtr)((y << 16) | (x & 0xFFFF));
    SendMessage(h, 0x0201, (IntPtr)1, lp);
    SendMessage(h, 0x0202, IntPtr.Zero, lp);
    SendMessage(h, 0x0203, (IntPtr)1, lp);
    SendMessage(h, 0x0202, IntPtr.Zero, lp);
  }
  // Cell metrics of the terminal font: same CreateFont call and same "M" extent
  // that terminal.ml uses to size its grid.
  public static int[] Cell(IntPtr hwnd, int px) {
    IntPtr dc = GetDC(hwnd);
    IntPtr font = CreateFontW(0 - px, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 49, "Consolas");
    IntPtr old = SelectObject(dc, font);
    SIZE sz; GetTextExtentPoint32W(dc, "M", 1, out sz);
    SelectObject(dc, old); DeleteObject(font); ReleaseDC(hwnd, dc);
    return new int[] { sz.cx, sz.cy + 2 };
  }
  public static string Clip() {
    for (int i = 0; i < 20; i++) {
      if (!OpenClipboard(IntPtr.Zero)) { System.Threading.Thread.Sleep(10); continue; }
      try {
        IntPtr h = GetClipboardData(13);
        if (h == IntPtr.Zero) return "";
        IntPtr p = GlobalLock(h);
        if (p == IntPtr.Zero) return "";
        try { return Marshal.PtrToStringUni(p) ?? ""; } finally { GlobalUnlock(h); }
      } finally { CloseClipboard(); }
    }
    return "<clipboard busy>";
  }
  public static string Capture(IntPtr h, string path) {
    RECT r; if (!GetWindowRect(h, out r)) return "no-rect";
    int w = Math.Max(1, r.Right - r.Left), ht = Math.Max(1, r.Bottom - r.Top);
    using (System.Drawing.Bitmap bmp = new System.Drawing.Bitmap(w, ht, System.Drawing.Imaging.PixelFormat.Format32bppArgb)) {
      using (System.Drawing.Graphics g = System.Drawing.Graphics.FromImage(bmp)) { IntPtr dc = g.GetHdc(); PrintWindow(h, dc, 2); g.ReleaseHdc(dc); }
      if (path != null && path.Length > 0) bmp.Save(path, System.Drawing.Imaging.ImageFormat.Png);
      long lit = 0;
      for (int y = 0; y < ht; y += 2) for (int x = 0; x < w; x += 2) { System.Drawing.Color c = bmp.GetPixel(x, y); if (c.R + c.G + c.B > 60) lit++; }
      return "" + lit;
    }
  }

  // Measures the fullest character row of the console: how many cells carry a
  // glyph, which column the last one sits in, how many glyph pixels fall into
  // the scrollbar strip, and whether the next row starts with a glyph. This is
  // how a full line proves it is not hidden behind the scrollbar.
  public static string FullLine(IntPtr h, int cellW, int cellH, int barX) {
    RECT r; if (!GetWindowRect(h, out r)) return "no-rect";
    int w = Math.Max(1, r.Right - r.Left), ht = Math.Max(1, r.Bottom - r.Top);
    using (System.Drawing.Bitmap bmp = new System.Drawing.Bitmap(w, ht, System.Drawing.Imaging.PixelFormat.Format32bppArgb)) {
      using (System.Drawing.Graphics g = System.Drawing.Graphics.FromImage(bmp)) { IntPtr dc = g.GetHdc(); PrintWindow(h, dc, 2); g.ReleaseHdc(dc); }
      int rows = ht / cellH, cols = barX / cellW;
      int bestRow = -1, bestCount = 0, bestLast = -1, bestBar = 0;
      for (int row = 0; row < rows; row++) {
        int count = 0, last = -1, bar = 0;
        for (int col = 0; col < cols; col++) {
          bool hit = false;
          for (int y = row * cellH; y < (row + 1) * cellH && y < ht && !hit; y++) {
            for (int x = col * cellW; x < (col + 1) * cellW && x < w; x++) {
              System.Drawing.Color c = bmp.GetPixel(x, y);
              if (c.R + c.G + c.B > 120) { hit = true; break; }
            }
          }
          if (hit) { count++; last = col; }
        }
        for (int y = row * cellH; y < (row + 1) * cellH && y < ht; y++) {
          for (int x = barX; x < w; x++) {
            System.Drawing.Color c = bmp.GetPixel(x, y);
            if (c.R + c.G + c.B > 120) bar++;
          }
        }
        if (count > bestCount) { bestCount = count; bestRow = row; bestLast = last; bestBar = bar; }
      }
      int nextFirst = 0;
      if (bestRow >= 0 && bestRow + 1 < rows) {
        for (int y = (bestRow + 1) * cellH; y < (bestRow + 2) * cellH && y < ht && nextFirst == 0; y++) {
          for (int x = 0; x < cellW && x < w; x++) {
            System.Drawing.Color c = bmp.GetPixel(x, y);
            if (c.R + c.G + c.B > 120) { nextFirst = 1; break; }
          }
        }
      }
      return bestCount + "," + bestLast + "," + bestBar + "," + nextFirst;
    }
  }
}
"@

$script:failures = 0
$script:targetProcessId = 0
function Check($name, $ok, $detail) {
  if ($ok) { Write-Host ("PASS  " + $name + "  " + $detail) }
  else { Write-Host ("FAIL  " + $name + "  " + $detail); $script:failures++ }
}

function TopClass($cls) {
  foreach ($h in [T]::Top()) { if ([T]::Pid($h) -eq $script:targetProcessId -and [T]::IsWindowVisible($h) -and [T]::Cls($h) -eq $cls) { return $h } }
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
  foreach ($h in [T]::Top()) { if ([T]::Pid($h) -eq $script:targetProcessId -and [T]::IsWindowVisible($h) -and [T]::Text($h) -eq $title) { return $h } }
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

function FormByTitle($title) {
  foreach ($h in [T]::Top()) {
    if ([T]::Pid($h) -eq $script:targetProcessId -and [T]::IsWindowVisible($h) -and [T]::Cls($h) -eq 'MiniSecureForm' -and [T]::Text($h) -like $title) { return $h }
  }
  return [IntPtr]::Zero
}

function WaitForm($title, $timeoutMs = 15000) {
  $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
  while ([DateTime]::UtcNow -lt $deadline) {
    $h = FormByTitle $title
    if ($h -ne [IntPtr]::Zero) { return $h }
    Start-Sleep -Milliseconds 200
  }
  return [IntPtr]::Zero
}

# Native message boxes (MiniGui.Dialog.showMessage) are plain #32770 windows.
function WaitBox($title, $timeoutMs = 10000) {
  $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
  while ([DateTime]::UtcNow -lt $deadline) {
    foreach ($h in [T]::Top()) {
      if ([T]::Pid($h) -eq $script:targetProcessId -and [T]::IsWindowVisible($h) -and [T]::Cls($h) -eq '#32770' -and [T]::Text($h) -like $title) { return $h }
    }
    Start-Sleep -Milliseconds 200
  }
  return [IntPtr]::Zero
}

function Kids($parent, $cls) {
  $list = @()
  foreach ($h in [T]::Kids($parent)) {
    if ([T]::IsWindowVisible($h) -and [T]::Cls($h) -ieq $cls) { $list += $h }
  }
  return $list
}

function Kid($parent, $pattern) {
  foreach ($h in [T]::Kids($parent)) {
    if ([T]::IsWindowVisible($h) -and [T]::Text($h) -like $pattern) { return $h }
  }
  return [IntPtr]::Zero
}

function PressYes($box) {
  $yes = Kid $box '&Ja'
  if ($yes -eq [IntPtr]::Zero) { $yes = Kid $box '&Yes' }
  if ($yes -ne [IntPtr]::Zero) { [T]::Press($yes) } else { [T]::SendMessage($box, 0x0111, [IntPtr]6, [IntPtr]::Zero) | Out-Null }
}

function TypeLine($term, $line) {
  foreach ($ch in $line.ToCharArray()) { [T]::Char($term, [int]$ch) }
  [T]::Char($term, 13)
}

# Diagnostic dump used by -Discover and whenever a wait fails.
function DumpWindows($label, $parent = [IntPtr]::Zero) {
  Write-Host ("--- " + $label + " ---")
  foreach ($h in [T]::Top()) {
    if ([T]::IsWindowVisible($h) -and ([T]::Cls($h) -eq 'MiniGuiWindow' -or [T]::Cls($h) -eq '#32770' -or [T]::Cls($h) -eq 'MiniSecureForm')) {
      Write-Host ("top  {0,-22} '{1}'" -f [T]::Cls($h), ([T]::Text($h) -replace "`r?`n", ' | '))
    }
  }
  if ($parent -ne [IntPtr]::Zero) {
    foreach ($h in [T]::Kids($parent)) {
      if ([T]::IsWindowVisible($h)) {
        Write-Host ("kid  {0,-22} '{1}'" -f [T]::Cls($h), ([T]::Text($h) -replace "`r?`n", ' | '))
      }
    }
  }
}

# --- application control ----------------------------------------------------
# Starts the application with a fresh vault and returns its process and window.
function Start-App($dataDir, $tag) {
  if (Test-Path -LiteralPath $dataDir) { throw "Test data directory must be new: $dataDir" }
  New-Item -ItemType Directory -Force $dataDir | Out-Null
  $env:APPDATA = $dataDir
  $proc = Start-Process -FilePath $Exe -WindowStyle Hidden -PassThru
  $script:targetProcessId = $proc.Id
  if ($proc.HasExited) { Write-Host ('FAIL: app exited at start (' + $tag + ')'); exit 1 }
  $dlg = WaitClass 'MiniSecureUnlock' 20000
  if ($dlg -eq [IntPtr]::Zero) { Write-Host ('FAIL: no unlock dialog (' + $tag + ')'); Stop-Process -Id $proc.Id -Force; exit 1 }
  $edits = Kids $dlg 'Edit'
  [T]::SetText($edits[0], '')
  [T]::Press((Kid $dlg 'Entsperren'))
  $create = [IntPtr]::Zero
  for ($i = 0; $i -lt 40 -and $create -eq [IntPtr]::Zero; $i++) {
    Start-Sleep -Milliseconds 250
    $d = TopClass 'MiniSecureUnlock'
    if ($d -ne [IntPtr]::Zero) {
      $b = Kid $d 'Anlegen'
      if ($b -ne [IntPtr]::Zero) { $create = $b; $dlg = $d }
    }
  }
  if ($create -eq [IntPtr]::Zero) { Write-Host ('FAIL: create mode missing (' + $tag + ')'); Stop-Process -Id $proc.Id -Force; exit 1 }
  $edits = Kids $dlg 'Edit'
  [T]::SetText($edits[0], $Password)
  [T]::SetText($edits[1], $Password)
  [T]::Press($create)
  $closed = $false
  for ($i = 0; $i -lt 100 -and -not $closed; $i++) { Start-Sleep -Milliseconds 200; $closed = (TopClass 'MiniSecureUnlock') -eq [IntPtr]::Zero }
  if (-not $closed) { Write-Host ('FAIL: unlock did not close (' + $tag + ')'); Stop-Process -Id $proc.Id -Force; exit 1 }
  $main = [IntPtr]::Zero
  foreach ($candidate in [T]::Top()) {
    if ([T]::Pid($candidate) -eq $proc.Id -and [T]::Text($candidate) -like 'MiniSecureSSHClient *') {
      $main = $candidate
      break
    }
  }
  if ($main -eq [IntPtr]::Zero) { Write-Host ('FAIL: no main window (' + $tag + ')'); Stop-Process -Id $proc.Id -Force; exit 1 }
  [T]::ShowWindowAsync($main, 4) | Out-Null
  for ($i = 0; $i -lt 50 -and (Kid $main 'Neues Profil') -eq [IntPtr]::Zero; $i++) {
    Start-Sleep -Milliseconds 100
  }
  return [pscustomobject]@{ Proc = $proc; Main = $main }
}

function New-Profile($main) {
  $button = Kid $main 'Neues Profil'
  if ($button -eq [IntPtr]::Zero) { Write-Host ('FAIL: profile button missing, status ' + (ChromeText $main)); return $false }
  [T]::Press($button)
  $form = WaitForm 'Neues Profil' 10000
  if ($form -eq [IntPtr]::Zero) { Write-Host 'FAIL: profile dialog missing'; return $false }
  $fields = Kids $form 'Edit'
  [T]::SetText($fields[0], 'Prüfpeer')
  [T]::SetText($fields[1], '127.0.0.1')
  [T]::SetText($fields[2], "$Port")
  [T]::SetText($fields[3], 'tester')
  [T]::SetText($fields[4], 'testpass')
  [T]::Press((Kid $form 'Speichern'))
  Start-Sleep -Milliseconds 1000
  return $true
}

# The chrome child window mirrors the status line in its window text; the AI
# button paints its own caption and never updates the window text, so the status
# is the only reliable way to read the current mode.
function ChromeText($main) {
  foreach ($h in [T]::Kids($main)) {
    if ([T]::IsWindowVisible($h) -and [T]::Cls($h) -eq 'MiniSecureChrome') { return [T]::Text($h) }
  }
  return ''
}

# The AI button is a MiniSecureButton on the profile page; the chrome next to it
# shows the status line and must not be mistaken for it.
function Enable-AllowAll($main) {
  $ki = [IntPtr]::Zero
  foreach ($h in [T]::Kids($main)) {
    if ([T]::IsWindowVisible($h) -and [T]::Cls($h) -eq 'MiniSecureButton' -and [T]::Text($h) -like 'KI:*') { $ki = $h; break }
  }
  if ($ki -eq [IntPtr]::Zero) { Write-Host 'FAIL: KI button missing'; return $false }
  for ($i = 0; $i -lt 4; $i++) {
    if ((ChromeText $main) -like 'KI-Modus: Alles*') { return $true }
    [T]::Press($ki)
    Start-Sleep -Milliseconds 700
    $box = WaitBox 'KI-Modus' 1200
    if ($box -ne [IntPtr]::Zero) { PressYes $box; Start-Sleep -Milliseconds 900 }
  }
  return ((ChromeText $main) -like 'KI-Modus: Alles*')
}

# Finds the combo box of the settings dialog by its items ("Aus", "An"), because
# the child order is not guaranteed to match the creation order.
function Find-TypingCombo($form) {
  foreach ($h in (Kids $form 'ComboBox')) {
    if (([T]::ComboItem($h, 0) -eq 'Aus') -and ([T]::ComboItem($h, 1) -eq 'An')) { return $h }
  }
  return [IntPtr]::Zero
}

# Turns "Tippmodus" on and reads the combo again to prove the value survived.
function Enable-Typing($main) {
  [T]::Press((Kid $main 'Einstellungen'))
  $form = WaitForm 'Einstellungen' 12000
  if ($form -eq [IntPtr]::Zero) { Write-Host 'FAIL: settings dialog missing'; return -1 }
  $combo = Find-TypingCombo $form
  if ($combo -eq [IntPtr]::Zero) { Write-Host 'FAIL: typing combo missing'; return -1 }
  Write-Host ("typing combo: items '" + [T]::ComboItem($combo, 0) + "'/'" + [T]::ComboItem($combo, 1) + "', current " + [T]::ComboIndex($combo))
  [T]::SelectCombo($combo, 1)
  Start-Sleep -Milliseconds 400
  Write-Host ("after select: " + [T]::ComboIndex($combo))
  [T]::Press((Kid $form 'Speichern'))
  Start-Sleep -Milliseconds 1400
  Write-Host ("after save: status '" + (ChromeText $main) + "', dialog still open: " + ([T]::IsWindowVisible($form)))
  [T]::Press((Kid $main 'Einstellungen'))
  $again = WaitForm 'Einstellungen' 12000
  $index = -1
  if ($again -ne [IntPtr]::Zero) {
    $check = Find-TypingCombo $again
    if ($check -ne [IntPtr]::Zero) { $index = [T]::ComboIndex($check) }
    [T]::Press((Kid $again 'Abbrechen'))
    Start-Sleep -Milliseconds 800
  }
  return $index
}

function Connect-Peer($main, $proc) {
  $table = (Kids $main 'MiniSecureTable')[0]
  [T]::SetFocus($table) | Out-Null
  [T]::Key($table, 36)   # VK_HOME
  Start-Sleep -Milliseconds 300
  [T]::Press((Kid $main 'Verbinden'))
  $box = [IntPtr]::Zero
  for ($i = 0; $i -lt 60 -and $box -eq [IntPtr]::Zero; $i++) {
    Start-Sleep -Milliseconds 300
    foreach ($h in [T]::Top()) {
      if ([T]::IsWindowVisible($h) -and [T]::Pid($h) -eq $proc.Id -and [T]::Cls($h) -eq '#32770') { $box = $h }
    }
  }
  if ($box -ne [IntPtr]::Zero) {
    $caption = [T]::Text($box)
    if ($caption -like 'Hostschl*ssel best*tigen') {
      PressYes $box
      Start-Sleep -Seconds 2
    }
    else {
      $messages = foreach ($child in [T]::Kids($box)) { [T]::Text($child) }
      Write-Host ('FAIL: unexpected connection dialog ' + $caption + ' ' + ($messages -join ' '))
      return [IntPtr]::Zero
    }
  }
  $term = [IntPtr]::Zero
  for ($i = 0; $i -lt 60 -and $term -eq [IntPtr]::Zero; $i++) {
    Start-Sleep -Milliseconds 400
    $t = Kids $main 'MiniSecureTerminal'
    if ($t.Count -gt 0) { $term = $t[0] }
  }
  if ($term -eq [IntPtr]::Zero) { Write-Host ('FAIL: no terminal, status ' + (ChromeText $main)); return $term }
  # The control is created before the shell lays out the content area, so its
  # client rect can still be the default 80x80 when it first appears. Measure and
  # click only once the real size is there.
  $rect = New-Object T+RECT
  for ($i = 0; $i -lt 60; $i++) {
    [T]::GetClientRect($term, [ref]$rect) | Out-Null
    if ($rect.Right -ge 400 -and $rect.Bottom -ge 200) { break }
    Start-Sleep -Milliseconds 250
  }
  Write-Host ("terminal client rect: " + $rect.Right + "x" + $rect.Bottom)
  return $term
}

function Start-Bridge {
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = $Bridge
  $psi.UseShellExecute = $false
  $psi.RedirectStandardInput = $true
  $psi.RedirectStandardOutput = $true
  $psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8
  $psi.RedirectStandardError = $true
  $psi.CreateNoWindow = $true
  return [System.Diagnostics.Process]::Start($psi)
}

# Sends one JSON-RPC line and waits for the answer, answering a confirmation
# dialog if the AI mode asks for one.
function Send-Tool($bridge, $request, $timeoutMs = 30000) {
  $clock = [Diagnostics.Stopwatch]::StartNew()
  $bridge.StandardInput.WriteLine($request)
  $bridge.StandardInput.Flush()
  $read = $bridge.StandardOutput.ReadLineAsync()
  $approved = 0
  while (-not $read.Wait(40)) {
    $connectionPrompt = TopTitle 'KI-Verbindung freigeben'
    if ($connectionPrompt -ne [IntPtr]::Zero) { PressYes $connectionPrompt }
    $dlg = FormByTitle 'KI-Aktion'
    if ($dlg -ne [IntPtr]::Zero) {
      $allow = Kid $dlg 'Erlauben'
      if ($allow -ne [IntPtr]::Zero) { [T]::Press($allow); $approved++ }
    }
    if ($clock.ElapsedMilliseconds -gt $timeoutMs) { break }
  }
  $clock.Stop()
  $text = ''
  if ($read.IsCompleted) { $text = $read.Result }
  return [pscustomobject]@{ Output = $text; Ms = $clock.ElapsedMilliseconds; Approvals = $approved }
}

function Session-Id($text) {
  if ($text -match 'session_id\\":(\d+)') { return [int]$matches[1] }
  return -1
}

function Set-TabAccess($main, $caption) {
  $button = Kid $main 'KI-Zugriff*'
  if ($button -eq [IntPtr]::Zero) { return $false }
  [T]::Press($button)
  $dialog = WaitForm 'KI-Zugriff*' 10000
  if ($dialog -eq [IntPtr]::Zero) { return $false }
  $choice = Kid $dialog $caption
  if ($choice -eq [IntPtr]::Zero) { return $false }
  [T]::Press($choice)
  Start-Sleep -Milliseconds 250
  return $true
}

function Test-SftpBrowser($main) {
  $button = Kid $main 'SFTP-Dateien'
  if ($button -eq [IntPtr]::Zero) { return $false }
  [T]::Press($button)
  $dialog = WaitForm 'SFTP-Dateien' 15000
  if ($dialog -eq [IntPtr]::Zero) { return $false }
  $list = (Kids $dialog 'LISTBOX')[0]
  $count = 0
  for ($i = 0; $list -and $i -lt 50; $i++) {
    $count = [T]::SendMessage($list, 0x018B, [IntPtr]::Zero, [IntPtr]::Zero).ToInt32()
    if ($count -gt 0) { break }
    Start-Sleep -Milliseconds 200
  }
  $close = Kid $dialog 'Schlie*en'
  if ($close -ne [IntPtr]::Zero) { [T]::Press($close) }
  return ($count -gt 0 -and $close -ne [IntPtr]::Zero)
}

function Write-Request($id, $sessionId, $text) {
  return '{"jsonrpc":"2.0","id":' + $id + ',"method":"tools/call","params":{"name":"console.write","arguments":{"session_id":' + $sessionId + ',"text":"' + $text + '\r"}}}'
}

$listRequest = '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"session.list","arguments":{}}}'

if ($ConnectionOnly) {
  $app = Start-App (Join-Path $AppData 'connection') 'connection'
  try {
    if (-not (New-Profile $app.Main)) { exit 1 }
    $connectionBridge = Start-Bridge
    try {
      $disabled = Send-Tool $connectionBridge $listRequest
      Check 'MCP is closed by default' ($disabled.Output -match '"isError":true') $disabled.Output
      if (-not (Enable-AllowAll $app.Main)) { throw ("could not enable MCP: " + (ChromeText $app.Main)) }
      $term = Connect-Peer $app.Main $app.Proc
      if ($term -eq [IntPtr]::Zero) { exit 1 }
      $hidden = Send-Tool $connectionBridge $listRequest
      Check 'MCP connection alone cannot see an ungranted tab' ($hidden.Output -match '"isError":false' -and (Session-Id $hidden.Output) -lt 0) $hidden.Output
      Check 'read access granted from the active tab' (Set-TabAccess $app.Main 'Lesen erlauben') ''
      $listed = Send-Tool $connectionBridge $listRequest
      $id = Session-Id $listed.Output
      Check 'tab with read access appears in the session list' ($id -ge 0) $listed.Output
      if ($id -ge 0) {
        $readRequest = '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"console.read","arguments":{"session_id":' + $id + '}}}'
        $read = Send-Tool $connectionBridge $readRequest
        Check 'read access permits console.read' ($read.Output -match '"isError":false') $read.Output
        $write = Send-Tool $connectionBridge (Write-Request 3 $id 'echo fixture')
        Check 'read access blocks console.write' ($write.Output -match 'has not granted the requested access') $write.Output
        Check 'write access granted from the active tab' (Set-TabAccess $app.Main 'Lesen und Schreiben') ''
        $write = Send-Tool $connectionBridge (Write-Request 4 $id 'echo fixture')
        Check 'write access permits console.write' ($write.Output -match '"isError":false' -and $write.Output -match 'sent_bytes') $write.Output
      }
      Check 'SFTP opens and lists the remote home' (Test-SftpBrowser $app.Main) ''
      Check 'read access revoked from the active tab' (Set-TabAccess $app.Main 'Entziehen') ''
      $revoked = Send-Tool $connectionBridge $listRequest
      Check 'revoked tab disappears from the session list' ($revoked.Output -match '"isError":false' -and (Session-Id $revoked.Output) -lt 0) $revoked.Output
      Check 'tab can be granted again before the bridge reconnects' (Set-TabAccess $app.Main 'Lesen erlauben') ''
      $connectionBridge.Kill()
      $connectionBridge.WaitForExit()
      $connectionBridge.Dispose()
      $connectionBridge = Start-Bridge
      $reconnected = Send-Tool $connectionBridge $listRequest
      Check 'a new MCP connection does not inherit tab access' ($reconnected.Output -match '"isError":false' -and (Session-Id $reconnected.Output) -lt 0) $reconnected.Output
      $openRequest = '{"jsonrpc":"2.0","id":5,"method":"tools/call","params":{"name":"session.open","arguments":{"profile_id":1}}}'
      $opened = Send-Tool $connectionBridge $openRequest
      Check 'MCP session.open asks in allow-all mode and starts without access' ($opened.Approvals -eq 1 -and (Session-Id $opened.Output) -gt $id -and $opened.Output -match '\\"access\\":\\"none') $opened.Output
    }
    finally {
      if (-not $connectionBridge.HasExited) { $connectionBridge.Kill() }
      $connectionBridge.Dispose()
    }
  }
  finally { Stop-Process -Id $app.Proc.Id -Force -ErrorAction SilentlyContinue }
  exit $script:failures
}

# --- run A: double click, and the write with the typing mode off ------------
$a = Start-App (Join-Path $AppData 'off') 'off'
if (-not (New-Profile $a.Main)) { Stop-Process -Id $a.Proc.Id -Force; exit 1 }
$allowOff = Enable-AllowAll $a.Main
Check 'run A reaches allow-all' $allowOff (ChromeText $a.Main)
$term = Connect-Peer $a.Main $a.Proc
if ($term -eq [IntPtr]::Zero) { Stop-Process -Id $a.Proc.Id -Force; exit 1 }
Start-Sleep -Seconds 2
TypeLine $term "export PS1='tester@demo-box:~$ '"
Start-Sleep -Milliseconds 900
TypeLine $term 'clear'
Start-Sleep -Milliseconds 900

$classStyle = [T]::GetClassLong($term, -26)     # GCL_STYLE
Check 'class carries CS_DBLCLKS' (($classStyle -band 0x8) -ne 0) ("GCL_STYLE=0x{0:X}" -f ($classStyle -band 0xFFFF))

$px = 16                                        # default terminal font size
$cell = [T]::Cell($term, $px)
$cellW = $cell[0]; $cellH = $cell[1]
$rect = New-Object T+RECT
[T]::GetClientRect($term, [ref]$rect) | Out-Null
# The control reserves a strip on the right for its scrollbar, so the grid is
# narrower than the client rect. Keep the scrollbar width in one place; the
# control uses integer division, so floor here as well.
$scrollbarW = 10
$cols = [int][Math]::Floor(($rect.Right - $scrollbarW) / $cellW)
$rows = [int][Math]::Floor($rect.Bottom / $cellH)
Write-Host ("terminal grid: " + $cols + "x" + $rows + ", cell " + $cellW + "x" + $cellH)

TypeLine $term 'echo alpha.beta-gamma42'
Start-Sleep -Seconds 3

# The output line is the one whose first column carries the word "alpha".
$targetRow = -1
$clips = @()
for ($row = 0; $row -lt $rows -and $targetRow -lt 0; $row++) {
  [T]::DoubleClickAt($term, 2, ($row * $cellH) + 4)
  Start-Sleep -Milliseconds 60
  $value = [T]::Clip()
  $clips += $value
  if ($value -eq 'alpha') { $targetRow = $row }
}
if ($targetRow -lt 0) {
  Write-Host ("clips per row: " + (($clips | ForEach-Object { if ($_ -eq '') { '<empty>' } else { $_ } }) -join ' | '))
}
Check 'double click hits the word' ($targetRow -ge 0) ("row " + $targetRow)

if ($targetRow -ge 0) {
  $y = ($targetRow * $cellH) + 4
  $observed = @()
  for ($x = 1; $x -lt ($cols * $cellW); $x += [Math]::Max(1, [int]($cellW / 2))) {
    [T]::DoubleClickAt($term, $x, $y)
    Start-Sleep -Milliseconds 40
    $value = [T]::Clip()
    if ($observed.Count -eq 0 -or $observed[-1] -ne $value) { $observed += $value }
  }
  Write-Host ("clipboard across the line: " + (($observed | ForEach-Object { "'" + $_ + "'" }) -join ' '))
  $expected = @('alpha', '.', 'beta', '-', 'gamma42')
  $match = ($observed.Count -eq $expected.Count)
  if ($match) { for ($i = 0; $i -lt $expected.Count; $i++) { if ($observed[$i] -ne $expected[$i]) { $match = $false } } }
  Check 'word runs are separated like PuTTY' $match ("observed " + $observed.Count + " runs")

  # Clicking past the end of the text must not put blanks on the clipboard; the
  # previous selection stays untouched.
  [T]::DoubleClickAt($term, (($cols - 2) * $cellW), $y)
  Start-Sleep -Milliseconds 150
  Check 'blank area keeps the clipboard' ([T]::Clip() -eq 'gamma42') ("clipboard '" + [T]::Clip() + "'")
}

# Leave the exact PTY size on screen: a grid that disagrees with the PTY makes
# the shell wrap in one place and the console in another.
TypeLine $term 'clear'
Start-Sleep -Milliseconds 700
TypeLine $term 'stty size'
Start-Sleep -Seconds 1

$bridgeA = Start-Bridge
$null = Send-Tool $bridgeA $listRequest
Check 'read and write access granted in run A' (Set-TabAccess $a.Main 'Lesen und Schreiben') ''
$listed = Send-Tool $bridgeA $listRequest
$sessionA = Session-Id $listed.Output
Check 'AI sees the session' ($sessionA -ge 0) ("session_id " + $sessionA)
if ($sessionA -ge 0) {
  # The shell needs a moment to answer `stty size`; poll the screen instead of
  # trusting a single fixed delay.
  $ptyOk = $false; $ptySeen = 'none'; $readBack = $null
  for ($try = 0; $try -lt 6 -and -not $ptyOk; $try++) {
    $readRequest = '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"console.read","arguments":{"session_id":' + $sessionA + ',"max_lines":' + ($rows + 10) + '}}}'
    $readBack = Send-Tool $bridgeA $readRequest
    $screenText = ''
    try { $screenText = ($readBack.Output | ConvertFrom-Json).result.content[0].text | ConvertFrom-Json | ForEach-Object { $_.text } } catch { $screenText = $readBack.Output }
    $sizeLine = ($screenText -split "`n" | Where-Object { $_ -match '^\s*\d+\s+\d+\s*$' } | Select-Object -Last 1)
    if ($sizeLine) {
      $fields = $sizeLine.Trim() -split '\s+'
      $ptySeen = $fields[0] + ' ' + $fields[1]
      $ptyOk = ([int]$fields[0] -eq $rows) -and ([int]$fields[1] -eq $cols)
    }
    if (-not $ptyOk) { Start-Sleep -Milliseconds 400 }
  }
  Check 'PTY size matches the grid' $ptyOk ("stty size " + $ptySeen + ", grid " + $rows + "x" + $cols)
  if (-not $ptyOk) { Write-Host ("console.read raw: " + $readBack.Output) }

  # A line of exactly `cols` characters must show every column: the last glyph
  # stays left of the scrollbar and the following character starts the next
  # row, which is what a correct wrap looks like on screen.
  TypeLine $term 'clear'
  Start-Sleep -Milliseconds 700
  TypeLine $term 'c=$(stty size | cut -d" " -f2); printf "X%.0s" $(seq 1 $c); printf "Y\n"'
  Start-Sleep -Seconds 2
  $barX = $rect.Right - $scrollbarW
  $parts = ([T]::FullLine($term, $cellW, $cellH, $barX)) -split ','
  $fullOk = ($parts.Count -eq 4) -and ([int]$parts[0] -eq $cols) -and ([int]$parts[1] -eq ($cols - 1)) -and ([int]$parts[2] -eq 0) -and ([int]$parts[3] -eq 1)
  Check 'full line stays left of the scrollbar' $fullOk ("cells " + $parts[0] + ", last col " + $parts[1] + ", bar pixels " + $parts[2] + ", next row starts " + $parts[3] + ", grid " + $cols)
}
$offMs = @()
if ($sessionA -ge 0) {
  $writeA = Write-Request 2 $sessionA 'echo typed-by-the-ai'
  for ($i = 0; $i -lt 3; $i++) { $offMs += (Send-Tool $bridgeA $writeA).Ms }
  $offMin = ($offMs | Measure-Object -Minimum).Minimum
  Write-Host ("console.write (typing mode off): " + ($offMs -join ', ') + " ms")
  Check 'write without typing mode is fast' ($offMin -lt 200) ($offMin.ToString() + " ms")
}
$bridgeA.Kill()
Start-Sleep -Milliseconds 500
Stop-Process -Id $a.Proc.Id -Force -ErrorAction SilentlyContinue

# --- run B: the same write with the typing mode on ---------------------------
$b = Start-App (Join-Path $AppData 'on') 'on'
if (-not (New-Profile $b.Main)) { Stop-Process -Id $b.Proc.Id -Force; exit 1 }
$typingIndex = Enable-Typing $b.Main
Check 'typing mode is stored' ($typingIndex -eq 1) ("combo index " + $typingIndex)
$allowOn = Enable-AllowAll $b.Main
Check 'run B reaches allow-all' $allowOn (ChromeText $b.Main)
$termB = Connect-Peer $b.Main $b.Proc
if ($termB -eq [IntPtr]::Zero) { Stop-Process -Id $b.Proc.Id -Force; exit 1 }
Start-Sleep -Seconds 2
TypeLine $termB "export PS1='tester@demo-box:~$ '"
Start-Sleep -Milliseconds 900
TypeLine $termB 'clear'
Start-Sleep -Milliseconds 900

$bridgeB = Start-Bridge
$null = Send-Tool $bridgeB $listRequest
Check 'read and write access granted in run B' (Set-TabAccess $b.Main 'Lesen und Schreiben') ''
$listedB = Send-Tool $bridgeB $listRequest
$sessionB = Session-Id $listedB.Output
Check 'AI sees the session in run B' ($sessionB -ge 0) ("session_id " + $sessionB)

if ($sessionB -ge 0) {
  # First pass: watch the line grow. The screenshots take time, so they are not
  # used to measure the duration.
  $watchText = 'echo one-two-three-four-five'
  [T]::RedrawWindow($termB, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
  Start-Sleep -Milliseconds 200
  $base = [T]::Capture($termB, $null)
  $bridgeB.StandardInput.WriteLine((Write-Request 2 $sessionB $watchText))
  $bridgeB.StandardInput.Flush()
  $watched = $bridgeB.StandardOutput.ReadLineAsync()
  $samples = @()
  $watch = [Diagnostics.Stopwatch]::StartNew()
  foreach ($target in @(250, 650)) {
    while ($watch.ElapsedMilliseconds -lt $target) { Start-Sleep -Milliseconds 10 }
    [T]::RedrawWindow($termB, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
    Start-Sleep -Milliseconds 30
    $samples += [T]::Capture($termB, $null)
  }
  $watchAnswer = ''
  while (-not $watched.Wait(40)) {
    $dlg = FormByTitle 'KI-Aktion'
    if ($dlg -ne [IntPtr]::Zero) { $allow = Kid $dlg 'Erlauben'; if ($allow -ne [IntPtr]::Zero) { [T]::Press($allow) } }
    if ($watch.ElapsedMilliseconds -gt 30000) { break }
  }
  if ($watched.IsCompleted) { $watchAnswer = $watched.Result }
  [T]::RedrawWindow($termB, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
  Start-Sleep -Milliseconds 600
  $after = [T]::Capture($termB, $null)
  Write-Host ("watch pass: baseline " + $base + ", samples " + ($samples -join '/') + ", after " + $after)
  Write-Host ("watch answer: " + $watchAnswer)

  # Second pass: same call without captures, so the duration is the write time.
  $measureText = 'echo six-seven-eight-nine'
  $clock = [Diagnostics.Stopwatch]::StartNew()
  $bridgeB.StandardInput.WriteLine((Write-Request 3 $sessionB $measureText))
  $bridgeB.StandardInput.Flush()
  $read = $bridgeB.StandardOutput.ReadLineAsync()
  while (-not $read.Wait(40)) {
    $dlg = FormByTitle 'KI-Aktion'
    if ($dlg -ne [IntPtr]::Zero) { $allow = Kid $dlg 'Erlauben'; if ($allow -ne [IntPtr]::Zero) { [T]::Press($allow) } }
    if ($clock.ElapsedMilliseconds -gt 30000) { break }
  }
  $clock.Stop()
  $onMs = $clock.ElapsedMilliseconds
  $answer = ''
  if ($read.IsCompleted) { $answer = $read.Result }
  Write-Host ("console.write (typing mode on): " + $answer + " in " + $onMs + " ms")

  $chars = $measureText.Length + 1
  Check 'typing mode is stored in RAM' ($onMs -ge ($chars * 25)) ($onMs.ToString() + " ms for " + $chars + " chars")
  Check 'typing mode writes in steps' (([int]$base -lt [int]$samples[0]) -and ([int]$samples[0] -lt [int]$samples[1]) -and ([int]$samples[1] -lt [int]$after)) ("baseline " + $base + " < " + ($samples -join ' < ') + " < after " + $after)
  Check 'typing mode is slower than a burst' ($onMs -gt ($offMin * 3)) ($onMs.ToString() + " vs " + $offMin + " ms")
  Check 'typing mode still delivers the text' ($answer -match ('\\"sent_bytes\\":' + $chars)) $answer.Trim()
  Check 'watch pass delivered its text' ($watchAnswer -match ('\\"sent_bytes\\":' + ($watchText.Length + 1))) $watchAnswer.Trim()
}
$bridgeB.Kill()
Start-Sleep -Milliseconds 500
if ($Discover) { DumpWindows 'final' $b.Main }
Stop-Process -Id $b.Proc.Id -Force -ErrorAction SilentlyContinue

if ($script:failures -gt 0) { Write-Host ("FAILED: " + $script:failures + " check(s)"); exit 1 }
Write-Host 'all checks passed'
exit 0
