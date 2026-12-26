# Captures the German README gallery from the MiniGui desktop on Windows.
# Requires a disposable SSH peer at 127.0.0.1 (tester/testpass), for example
# tools\dev-peer.ps1 -Port 2222 or the local OpenSSH fixture on port 2223.

param(
  [string]$Exe = '',
  [string]$OutDir = '',
  [string]$AppData = '',
  [int]$Port = 2223,
  [int]$Settle = 650,
  [switch]$Discover
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ($Exe -eq '') { $Exe = Join-Path $root 'build\msssh.exe' }
if ($OutDir -eq '') { $OutDir = Join-Path $root 'docs\images' }
if ($AppData -eq '') { $AppData = Join-Path $env:TEMP ('msssh-shots-' + [guid]::NewGuid().ToString('N')) }
$Exe = (Resolve-Path -LiteralPath $Exe).Path
if (Test-Path -LiteralPath $AppData) { throw 'The demo APPDATA path must be unused.' }
New-Item -ItemType Directory -Path $AppData | Out-Null
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
$OutDir = (Resolve-Path -LiteralPath $OutDir).Path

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
  [DllImport("user32.dll")] public static extern bool PostMessageW(IntPtr h, uint msg, IntPtr w, IntPtr l);
  [DllImport("user32.dll")] public static extern IntPtr GetDlgItem(IntPtr h, int id);
  [DllImport("user32.dll")] static extern int GetWindowLongW(IntPtr h, int index);
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
  public static List<IntPtr> Top() { var l = new List<IntPtr>(); EnumWindows(delegate(IntPtr h, IntPtr i) { l.Add(h); return true; }, IntPtr.Zero); return l; }
  public static List<IntPtr> Kids(IntPtr h) { var l = new List<IntPtr>(); EnumChildWindows(h, delegate(IntPtr c, IntPtr i) { l.Add(c); return true; }, IntPtr.Zero); return l; }
  public static string Text(IntPtr h) { var sb = new StringBuilder(1024); GetWindowTextW(h, sb, 1024); return sb.ToString(); }
  public static string Cls(IntPtr h) { var sb = new StringBuilder(256); GetClassNameW(h, sb, 256); return sb.ToString(); }
  public static uint Pid(IntPtr h) { uint p; GetWindowThreadProcessId(h, out p); return p; }
  public static void SetText(IntPtr h, string s) { SendMessageW(h, 0x000C, IntPtr.Zero, s); }
  public static void Post(IntPtr h, uint message, IntPtr w, IntPtr l) {
    if (h == IntPtr.Zero || !PostMessageW(h, message, w, l))
      throw new InvalidOperationException("Could not post a message to the demo window.");
  }
  public static void Click(IntPtr h, int x, int y) {
    IntPtr point = (IntPtr)((y << 16) | (x & 0xFFFF));
    Post(h, 0x0201, (IntPtr)1, point);
    Post(h, 0x0202, IntPtr.Zero, point);
  }
  public static void TypeTerminal(IntPtr h, string line) {
    foreach (char value in line) Post(h, 0x0102, (IntPtr)value, (IntPtr)1);
    Post(h, 0x0100, (IntPtr)13, (IntPtr)1);
  }
  public static void SelectCombo(IntPtr h, int index) { SendMessage(h, 0x014E, (IntPtr)index, IntPtr.Zero); }
  public static bool Capture(IntPtr h, string path, uint flags) {
    RECT bounds;
    if (!GetWindowRect(h, out bounds))
      throw new InvalidOperationException("Could not determine screenshot dimensions.");
    using (Bitmap image = new Bitmap(bounds.Right - bounds.Left, bounds.Bottom - bounds.Top, PixelFormat.Format32bppArgb)) {
      using (Graphics graphics = Graphics.FromImage(image)) {
        IntPtr dc = graphics.GetHdc();
        bool captured;
        try { captured = PrintWindow(h, dc, flags); }
        finally { graphics.ReleaseHdc(dc); }
        if (!captured)
          throw new InvalidOperationException("Could not capture the demo window.");
      }
      // PrintWindow can capture a control before its caption finishes painting.
      // Check ink inside each button while excluding its border and focus ring.
      foreach (IntPtr child in Kids(h)) {
        if (!IsWindowVisible(child) || Cls(child) != "Button" || Text(child).Length == 0)
          continue;
        RECT button;
        if (!GetWindowRect(child, out button)) continue;
        bool themed = (GetWindowLongW(child, -16) & 15) == 11;
        int left = Math.Max(0, button.Left - bounds.Left + 9);
        int right = Math.Min(image.Width, button.Right - bounds.Left - 9);
        int center = (button.Top + button.Bottom) / 2 - bounds.Top;
        int ink = 0;
        for (int y = Math.Max(0, center - 7); y < Math.Min(image.Height, center + 8); y++) {
          for (int x = left; x < right; x++) {
            Color pixel = image.GetPixel(x, y);
            bool foreground = themed
              ? pixel.R > 145 && pixel.G > 75 && pixel.B > 75
              : pixel.R < 115 && pixel.G < 115 && pixel.B < 115;
            if (foreground) ink++;
          }
        }
        // A white rectangle has plenty of light pixels but no themed fill.
        if (themed && ink == (right - left) * 15) return false;
        if (ink < 10) return false;
      }
      image.Save(path, ImageFormat.Png);
      return true;
    }
  }
}
"@


function Wait-For($description, [scriptblock]$check) {
  $deadline = [DateTime]::UtcNow.AddSeconds(15)
  do {
    if ($proc.HasExited) { throw "The demo client exited while waiting for $description." }
    $result = & $check
    if (($result -is [IntPtr] -and $result -ne [IntPtr]::Zero) -or ($result -isnot [IntPtr] -and $result)) {
      return $result
    }
    Start-Sleep -Milliseconds 100
  } while ([DateTime]::UtcNow -lt $deadline)
  throw "Timed out waiting for $description."
}

function Window($title) {
  foreach ($handle in [S]::Top()) {
    if ([S]::Pid($handle) -eq $proc.Id -and [S]::IsWindowVisible($handle) -and [S]::Text($handle) -like $title) {
      return $handle
    }
  }
  return [IntPtr]::Zero
}

function Controls($parent, $class) {
  foreach ($handle in [S]::Kids($parent)) {
    if ([S]::IsWindowVisible($handle) -and [S]::Cls($handle) -eq $class) {
      $handle
    }
  }
}

function Button($parent, $text) {
  foreach ($handle in (Controls $parent 'Button')) {
    if ([S]::Text($handle) -eq $text) { return $handle }
  }
  return [IntPtr]::Zero
}

function Press($parent, $text) {
  $handle = Button $parent $text
  if ($handle -eq [IntPtr]::Zero) { throw "Button missing: $text." }
  [S]::Post($handle, 0x00F5, [IntPtr]::Zero, [IntPtr]::Zero) # BM_CLICK
}

function Wait-Closed($title) {
  Wait-For "closing $title" { (Window $title) -eq [IntPtr]::Zero } | Out-Null
}

function Shot($handle, $name) {
  if ($Discover) {
    foreach ($child in [S]::Kids($handle)) {
      if ([S]::IsWindowVisible($child) -and [S]::Cls($child) -ne 'Edit') {
        Write-Host ('  {0}: {1}' -f [S]::Cls($child), [S]::Text($child))
      }
    }
  }
  # The root surface repaints through its event queue. Allow one frame after
  # requesting a redraw, before asking PrintWindow to capture the native window.
  for ($attempt = 0; $attempt -lt 6; $attempt++) {
    [S]::RedrawWindow($handle, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
    Start-Sleep -Milliseconds $Settle
    if ([S]::Capture($handle, (Join-Path $OutDir $name), (2 * (1 - $attempt % 2)))) {
      Write-Host "Captured $name"
      return
    }
  }
  throw "The window did not finish painting $name."
}

function New-Profile($main, $name, $address, $portText, $user, $password, $auth, $key) {
  Press $main 'Neues Profil'
  $form = Wait-For 'profile editor' { Window 'Neues Profil' }
  $fields = @(Controls $form 'Edit')
  $values = @($name, $address, $portText, $user, $password)
  for ($i = 0; $i -lt $values.Count; $i++) { [S]::SetText($fields[$i], $values[$i]) }
  $combos = @(Controls $form 'ComboBox')
  [S]::SelectCombo($combos[0], $auth)
  [S]::SelectCombo($combos[1], $key)
  if ($name -eq 'Staging') { Shot $form 'profile.png' }
  Press $form 'Speichern'
  Wait-Closed 'Neues Profil'
}

$previousAppData = $env:APPDATA
$proc = $null
try {
  $env:APPDATA = $AppData
  $proc = Start-Process -FilePath $Exe -WorkingDirectory (Split-Path -Parent $Exe) -PassThru
  $unlockTitle = 'MiniSecureSSHClient entsperren'
  $unlock = Wait-For 'vault unlock' { Window $unlockTitle }
  Shot $unlock 'unlock.png'
  Press $unlock 'Entsperren'

  $createTitle = 'Neuen Tresor anlegen'
  $create = Wait-For 'vault creation' { Window $createTitle }
  foreach ($field in (Controls $create 'Edit')) { [S]::SetText($field, 'demo-vault-pass-152') }
  Press $create 'Anlegen'
  Wait-Closed $createTitle
  $main = Wait-For 'main window' { Window 'MiniSecureSSHClient [0-9]*' }

  Press $main 'SSH-Schlüssel'
  $keys = Wait-For 'key manager' { Window 'SSH-Schlüssel' }
  foreach ($label in @('deploy@staging', 'backup@nightly')) {
    Press $keys 'Neuer Schlüssel'
    $name = Wait-For 'key name' { Window 'Neuer Schlüssel' }
    [S]::SetText(@(Controls $name 'Edit')[0], $label)
    Press $name 'OK'
    Wait-Closed 'Neuer Schlüssel'
  }
  $list = @(Controls $keys 'ListBox')[0]
  Wait-For 'two demo keys' { [S]::SendMessage($list, 0x018B, [IntPtr]::Zero, [IntPtr]::Zero).ToInt32() -eq 2 } | Out-Null
  Shot $keys 'keys.png'
  Press $keys 'Schließen'
  Wait-Closed 'SSH-Schlüssel'

  New-Profile $main 'Lokal (WSL)' '127.0.0.1' "$Port" 'tester' 'testpass' 0 0
  New-Profile $main 'Staging' '192.0.2.10' '22' 'deploy' '' 1 2
  New-Profile $main 'Backup' '198.51.100.7' '22' 'backup' '' 0 0
  # The shared MiniGui surface draws the table. The second row is the loopback
  # profile between Backup and Staging in the alphabetically sorted list.
  [S]::Click($main, 120, 226)
  Shot $main 'profiles.png'

  Press $main 'Einstellungen'
  $settings = Wait-For 'settings' { Window 'Einstellungen' }
  Shot $settings 'settings.png'
  Press $settings 'Abbrechen'
  Wait-Closed 'Einstellungen'

  Press $main 'Verbinden'
  $hostKeyTitle = 'Hostschlüssel bestätigen'
  $hostKey = Wait-For 'loopback host-key confirmation' { Window $hostKeyTitle }
  Shot $hostKey 'hostkey.png'
  $yes = [S]::GetDlgItem($hostKey, 6) # IDYES
  [S]::Post($yes, 0x00F5, [IntPtr]::Zero, [IntPtr]::Zero)
  Wait-For 'connected session' { Button $main 'SFTP-Dateien' } | Out-Null
  Start-Sleep -Seconds 2

  # Hide the peer's hostname and login banner before capturing the terminal.
  [S]::TypeTerminal($main, 'unset PROMPT_COMMAND; export PS1=''tester@demo-box:~$ ''; clear')
  Start-Sleep -Milliseconds 900
  foreach ($line in @('uname -sr', 'ls -ld /etc /opt /srv /usr /var', 'printf "\033[32m%s\033[0m\n" "SSH demo session ready"')) {
    [S]::TypeTerminal($main, $line)
    Start-Sleep -Milliseconds 750
  }
  Shot $main 'terminal.png'
}
finally {
  $env:APPDATA = $previousAppData
  if ($proc -and -not $proc.HasExited) { Stop-Process -InputObject $proc -Force }
}
