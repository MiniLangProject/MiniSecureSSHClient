# Graphical check of the SSH key import, naming and export flows (M12).
#
# Drives the packaged executable through a throwaway vault in a throwaway
# APPDATA: it imports a plain and an encrypted key file through the native file
# dialog, gives the imported key a name, renames it, exports the stored key as
# unencrypted OpenSSH and as encrypted PPK v2, re-imports the exported PPK
# (which forces the duplicate-name prompt), creates a new key through the same
# name dialog and finally verifies the exported files with Python.
#
#   tools\verify-key-ui.ps1                              # packaged build
#   tools\verify-key-ui.ps1 -Exe build\msssh-debug.exe   # debug build
#
# The fixtures come from `python tests\test_keyfile.py`; run it first when
# build\keyfile-fixtures is missing. All data stays in %TEMP%; every password
# in this script is a throwaway. The script prints one PASS/FAIL line per check
# and exits non-zero on failure.

param(
    [string]$Exe = '',
    [string]$OutDir = "$env:TEMP\opencode\key-ui",
    [string]$AppData = "$env:TEMP\opencode\appdata_key_ui",
    [string]$Password = 'key-ui-check-1234',
    [string]$ExportPassphrase = 'export-check-1234',
    [string]$FixturePassphrase = 'fixture-passphrase-42',
    [string]$FixtureDir = '',
    [int]$Settle = 400
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ($Exe -eq '') { $Exe = Join-Path $root 'artifacts\publish\win-x64\msssh.exe' }
if (-not (Test-Path -LiteralPath $Exe)) { throw "executable not found: $Exe" }
if ($FixtureDir -eq '') { $FixtureDir = Join-Path $root 'build\keyfile-fixtures' }
if (-not (Test-Path -LiteralPath (Join-Path $FixtureDir 'rsa_pkcs8_enc.pem'))) {
    throw "fixtures not found in $FixtureDir; run 'python tests\test_keyfile.py' first"
}

Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Drawing;
using System.Drawing.Imaging;
public class KeyUi {
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageW(IntPtr h, uint msg, IntPtr w, string l);
  [DllImport("user32.dll", CharSet=CharSet.Unicode, EntryPoint="SendMessageW")] public static extern IntPtr SendMessageText(IntPtr h, uint msg, IntPtr w, StringBuilder l);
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
  [DllImport("user32.dll")] public static extern IntPtr GetParent(IntPtr h);
  [DllImport("user32.dll", EntryPoint="GetWindowLongW")] public static extern int GetWindowLong(IntPtr h, int index);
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
  public static int ComboCount(IntPtr h) { return SendMessage(h, 0x0146, IntPtr.Zero, IntPtr.Zero).ToInt32(); }
  public static void SelectList(IntPtr h, int index) { SendMessage(h, 0x0186, (IntPtr)index, IntPtr.Zero); }
  public static int ListCount(IntPtr h) { return SendMessage(h, 0x018B, IntPtr.Zero, IntPtr.Zero).ToInt32(); }
  public static string ListText(IntPtr h, int index) {
    var sb = new StringBuilder(1024);
    SendMessageText(h, 0x0189, (IntPtr)index, sb);
    return sb.ToString();
  }
  public static void PressOk(IntPtr h) { SendMessage(h, 0x0111, (IntPtr)1, IntPtr.Zero); }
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
    foreach ($h in [KeyUi]::Kids($parent)) {
        if ([KeyUi]::IsWindowVisible($h) -and [KeyUi]::Cls($h) -ieq $cls) { $list += $h }
    }
    return $list
}

function Kid($parent, $pattern) {
    foreach ($h in [KeyUi]::Kids($parent)) {
        if ([KeyUi]::IsWindowVisible($h) -and [KeyUi]::Text($h) -like $pattern) { return $h }
    }
    return [IntPtr]::Zero
}

function Form($title, $timeoutMs = 12000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [KeyUi]::Top()) {
            if ([KeyUi]::IsWindowVisible($h) -and [KeyUi]::Cls($h) -eq 'MiniSecureForm' -and [KeyUi]::Text($h) -eq $title) { return $h }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function FormWithCombo($title, $timeoutMs = 8000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        $form = Form $title 200
        if ($form -ne [IntPtr]::Zero -and (Kids $form 'ComboBox').Count -gt 0) { return $form }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function TopClass($className, $processId, $timeoutMs = 20000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [KeyUi]::Top()) {
            if ([KeyUi]::IsWindowVisible($h) -and [KeyUi]::Cls($h) -eq $className) {
                if ($processId -eq 0 -or [KeyUi]::Pid($h) -eq $processId) { return $h }
            }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function FileDialog($title, $timeoutMs = 10000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [KeyUi]::Top()) {
            if ([KeyUi]::IsWindowVisible($h) -and [KeyUi]::Cls($h) -eq '#32770' -and [KeyUi]::Text($h) -eq $title) { return $h }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function IsPasswordEdit($edit) {
    return (([KeyUi]::GetWindowLong($edit, -16)) -band 0x20) -ne 0
}

# Waits for the dark prompt window and distinguishes the passphrase prompt (a
# password edit) from the plain name prompt.
function WaitPrompt($password, $timeoutMs = 8000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        $handle = TopClass 'MiniSecurePrompt' 0 200
        if ($handle -ne [IntPtr]::Zero) {
            $edits = Kids $handle 'Edit'
            if ($edits.Count -gt 0 -and ((IsPasswordEdit $edits[0]) -eq $password)) { return $handle }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function HasComboAncestor($handle) {    $parent = [KeyUi]::GetParent($handle)
    for ($i = 0; $i -lt 4 -and $parent -ne [IntPtr]::Zero; $i++) {
        if ([KeyUi]::Cls($parent) -ieq 'ComboBoxEx32') { return $true }
        $parent = [KeyUi]::GetParent($parent)
    }
    return $false
}

function SetFileName($dialog, $path) {
    $edits = Kids $dialog 'Edit'
    foreach ($edit in $edits) {
        if (HasComboAncestor $edit) { [KeyUi]::SetText($edit, $path); return $true }
    }
    if ($edits.Count -gt 0) { [KeyUi]::SetText($edits[0], $path); return $true }
    return $false
}

function WaitListCount($form, $expected, $timeoutMs = 8000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        $list = (Kids $form 'ListBox')
        if ($list.Count -gt 0 -and [KeyUi]::ListCount($list[0]) -ge $expected) { return $list[0] }
        Start-Sleep -Milliseconds 200
    }
    $list = (Kids $form 'ListBox')
    if ($list.Count -gt 0) { return $list[0] }
    return [IntPtr]::Zero
}

function MainWindow($processId, $timeoutMs = 20000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        foreach ($h in [KeyUi]::Top()) {
            if ([KeyUi]::IsWindowVisible($h) -and [KeyUi]::Pid($h) -eq $processId -and [KeyUi]::Text($h) -like 'MiniSecureSSHClient*') { return $h }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function Shot($hwnd, $name) {
    if ($hwnd -eq [IntPtr]::Zero) { return }
    [KeyUi]::RedrawWindow($hwnd, [IntPtr]::Zero, [IntPtr]::Zero, 0x0185) | Out-Null
    Start-Sleep -Milliseconds $Settle
    $path = Join-Path $OutDir $name
    [KeyUi]::Capture($hwnd, $path)
    Write-Host ("      shot " + $path)
}

function WaitListText($form, $text, $timeoutMs = 8000) {
    $deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)
    while ([DateTime]::UtcNow -lt $deadline) {
        $list = (Kids $form 'ListBox')
        if ($list.Count -gt 0) {
            for ($i = 0; $i -lt [KeyUi]::ListCount($list[0]); $i++) {
                if ([KeyUi]::ListText($list[0], $i) -like ($text + '*')) { return $list[0] }
            }
        }
        Start-Sleep -Milliseconds 200
    }
    return [IntPtr]::Zero
}

function NameDialog($timeoutMs = 8000) {
    return (Form 'Name vergeben' $timeoutMs)
}

# Confirms the name dialog, optionally replacing the suggested label. Returns
# the dialog handle or zero when it did not appear.
function ConfirmName($label) {
    $form = NameDialog 8000
    if ($form -eq [IntPtr]::Zero) { return [IntPtr]::Zero }
    if ($label -ne '') {
        $edits = Kids $form 'Edit'
        if ($edits.Count -gt 0) { [KeyUi]::SetText($edits[0], $label) }
    }
    [KeyUi]::Press((Kid $form 'OK'))
    return $form
}

function ImportFile($keys, $path, $passphrase, $previousCount, $label = '') {
    [KeyUi]::Press((Kid $keys 'Importieren*'))
    $dialog = FileDialog 'SSH-Schlüssel importieren'
    if ($dialog -eq [IntPtr]::Zero) { return [IntPtr]::Zero }
    if (-not (SetFileName $dialog $path)) { [KeyUi]::PressOk($dialog); return [IntPtr]::Zero }
    [KeyUi]::PressOk($dialog)
    if ($passphrase -ne '') {
        $prompt = WaitPrompt $true 8000
        if ($prompt -ne [IntPtr]::Zero) {
            $edits = Kids $prompt 'Edit'
            if ($edits.Count -gt 0) { [KeyUi]::SetText($edits[0], $passphrase) }
            [KeyUi]::Press((Kid $prompt 'OK'))
        }
    }
    if ((ConfirmName $label) -eq [IntPtr]::Zero) { return [IntPtr]::Zero }
    return (WaitListCount $keys ($previousCount + 1))
}

if (Test-Path -LiteralPath $AppData) { Remove-Item -LiteralPath $AppData -Recurse -Force }
if (Test-Path -LiteralPath $OutDir) { Remove-Item -LiteralPath $OutDir -Recurse -Force }
New-Item -ItemType Directory -Path $AppData -Force | Out-Null
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
$oldAppData = $env:APPDATA
$env:APPDATA = $AppData

$proc = Start-Process -FilePath $Exe -PassThru
try {
    # --- throwaway vault -----------------------------------------------------
    $unlock = TopClass 'MiniSecureUnlock' $proc.Id
    Check "unlock dialog opens" ($unlock -ne [IntPtr]::Zero)
    if ($unlock -eq [IntPtr]::Zero) { throw "no unlock dialog" }
    $edits = Kids $unlock 'Edit'
    [KeyUi]::SetText($edits[0], '')
    [KeyUi]::Press((Kid $unlock 'Entsperren'))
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
    [KeyUi]::SetText($edits[0], $Password)
    [KeyUi]::SetText($edits[1], $Password)
    [KeyUi]::Press($create)

    $main = MainWindow $proc.Id
    Check "main window opens" ($main -ne [IntPtr]::Zero)
    if ($main -eq [IntPtr]::Zero) { throw "no main window" }

    # --- key manager ---------------------------------------------------------
    [KeyUi]::Press((Kid $main 'SSH-Schlüssel'))
    $keys = Form 'SSH-Schlüssel'
    Check "key manager opens" ($keys -ne [IntPtr]::Zero)
    if ($keys -eq [IntPtr]::Zero) { throw "no key manager" }
    Shot $keys 'key-manager-empty.png'
    Check "import and export buttons exist" (((Kid $keys 'Importieren*') -ne [IntPtr]::Zero) -and ((Kid $keys 'Exportieren*') -ne [IntPtr]::Zero))
    $list = WaitListCount $keys 0 1000
    Check "key list starts empty" ($list -ne [IntPtr]::Zero -and [KeyUi]::ListCount($list) -eq 0)

    # --- import a plain PEM and name it -------------------------------------
    [KeyUi]::Press((Kid $keys 'Importieren*'))
    $dialog = FileDialog 'SSH-Schlüssel importieren'
    Check "import file dialog opens" ($dialog -ne [IntPtr]::Zero)
    if ($dialog -eq [IntPtr]::Zero) { throw "no import dialog" }
    if (-not (SetFileName $dialog (Join-Path $FixtureDir 'rsa_pkcs1.pem'))) { throw "no file name edit" }
    [KeyUi]::PressOk($dialog)
    $name = NameDialog 8000
    Check "import asks for a name" ($name -ne [IntPtr]::Zero)
    if ($name -eq [IntPtr]::Zero) { throw "no name dialog" }
    Shot $name 'import-name.png'
    [KeyUi]::Press((Kid $name 'OK'))
    $list = WaitListCount $keys 1
    Check "plain PEM import reaches the list" ($list -ne [IntPtr]::Zero -and [KeyUi]::ListCount($list) -eq 1)
    Check "import suggests the file name" ($list -ne [IntPtr]::Zero -and [KeyUi]::ListText($list, 0).StartsWith('rsa_pkcs1'))

    # --- rename the stored key ----------------------------------------------
    [KeyUi]::SelectList($list, 0)
    Start-Sleep -Milliseconds 200
    [KeyUi]::Press((Kid $keys 'Umbenennen*'))
    $rename = Form 'Schlüssel umbenennen'
    Check "rename asks for the new name" ($rename -ne [IntPtr]::Zero)
    if ($rename -eq [IntPtr]::Zero) { throw "no rename dialog" }
    $renameEdits = Kids $rename 'Edit'
    [KeyUi]::SetText($renameEdits[0], '')
    [KeyUi]::Press((Kid $rename 'OK'))
    Start-Sleep -Milliseconds 400
    Check "empty name keeps the rename dialog open" ((Form 'Schlüssel umbenennen' 1000) -ne [IntPtr]::Zero)
    [KeyUi]::SetText($renameEdits[0], 'renamed-key')
    Shot $rename 'key-rename.png'
    [KeyUi]::Press((Kid $rename 'OK'))
    $list = WaitListText $keys 'renamed-key'
    Check "list shows the new name" ($list -ne [IntPtr]::Zero)

    # --- import an encrypted PEM --------------------------------------------
    $list = ImportFile $keys (Join-Path $FixtureDir 'rsa_pkcs8_enc.pem') $FixturePassphrase 1
    Check "encrypted PEM import asks for the passphrase and reaches the list" ($list -ne [IntPtr]::Zero -and [KeyUi]::ListCount($list) -eq 2)
    if ($list -ne [IntPtr]::Zero) {
        Write-Host ("      list: " + [KeyUi]::ListText($list, 0) + " | " + [KeyUi]::ListText($list, 1))
        Shot $keys 'key-manager-imported.png'
    }

    # --- export as unencrypted OpenSSH --------------------------------------
    [KeyUi]::SelectList($list, 0)
    Start-Sleep -Milliseconds 200
    [KeyUi]::Press((Kid $keys 'Exportieren*'))
    $confirm = Form 'Schlüssel exportieren'
    Check "export warning appears" ($confirm -ne [IntPtr]::Zero)
    if ($confirm -eq [IntPtr]::Zero) { throw "no export warning" }
    Shot $confirm 'export-warning.png'
    [KeyUi]::Press((Kid $confirm 'Exportieren'))
    $format = FormWithCombo 'Schlüssel exportieren'
    Check "format dialog offers six formats for an RSA key" ($format -ne [IntPtr]::Zero -and (Kids $format 'ComboBox').Count -eq 1 -and [KeyUi]::ComboCount((Kids $format 'ComboBox')[0]) -eq 6)
    if ($format -eq [IntPtr]::Zero) { throw "no format dialog" }
    [KeyUi]::SelectCombo((Kids $format 'ComboBox')[0], 0)
    Start-Sleep -Milliseconds 200
    Shot $format 'export-formats.png'
    [KeyUi]::Press((Kid $format 'Exportieren'))
    $save = FileDialog 'Zieldatei für den Schlüssel'
    Check "save dialog opens" ($save -ne [IntPtr]::Zero)
    if ($save -eq [IntPtr]::Zero) { throw "no save dialog" }
    $openSshPath = Join-Path $OutDir 'exported.key'
    SetFileName $save $openSshPath | Out-Null
    [KeyUi]::PressOk($save)
    Start-Sleep -Milliseconds 1200
    $openSshText = ''
    if (Test-Path -LiteralPath $openSshPath) { $openSshText = Get-Content -LiteralPath $openSshPath -Raw }
    Check "OpenSSH export writes a private key file" ($openSshText.StartsWith('-----BEGIN OPENSSH PRIVATE KEY-----'))

    # --- export as encrypted PPK v2 -----------------------------------------
    [KeyUi]::SelectList($list, 0)
    Start-Sleep -Milliseconds 200
    [KeyUi]::Press((Kid $keys 'Exportieren*'))
    $confirm = Form 'Schlüssel exportieren'
    if ($confirm -ne [IntPtr]::Zero) { [KeyUi]::Press((Kid $confirm 'Exportieren')) }
    $format = FormWithCombo 'Schlüssel exportieren'
    Check "format dialog opens for the second export" ($format -ne [IntPtr]::Zero)
    if ($format -eq [IntPtr]::Zero) { throw "no format dialog" }
    [KeyUi]::SelectCombo((Kids $format 'ComboBox')[0], 2)
    Start-Sleep -Milliseconds 200
    [KeyUi]::Press((Kid $format 'Exportieren'))
    $passForm = Form 'Passphrase für die Exportdatei'
    Check "passphrase dialog asks twice" ($passForm -ne [IntPtr]::Zero -and (Kids $passForm 'Edit').Count -eq 2)
    if ($passForm -eq [IntPtr]::Zero) { throw "no passphrase dialog" }
    $passEdits = Kids $passForm 'Edit'
    [KeyUi]::SetText($passEdits[0], 'short')
    [KeyUi]::SetText($passEdits[1], 'short')
    [KeyUi]::Press((Kid $passForm 'Exportieren'))
    Start-Sleep -Milliseconds 400
    Check "short passphrase keeps the dialog open" ((Form 'Passphrase für die Exportdatei' 1000) -ne [IntPtr]::Zero)
    [KeyUi]::SetText($passEdits[0], $ExportPassphrase)
    [KeyUi]::SetText($passEdits[1], $ExportPassphrase)
    Shot $passForm 'export-passphrase.png'
    [KeyUi]::Press((Kid $passForm 'Exportieren'))
    $save = FileDialog 'Zieldatei für den Schlüssel'
    Check "save dialog opens for the PPK" ($save -ne [IntPtr]::Zero)
    if ($save -eq [IntPtr]::Zero) { throw "no save dialog" }
    $ppkPath = Join-Path $OutDir 'exported.ppk'
    SetFileName $save $ppkPath | Out-Null
    [KeyUi]::PressOk($save)
    Start-Sleep -Milliseconds 1200
    $ppkText = ''
    if (Test-Path -LiteralPath $ppkPath) { $ppkText = Get-Content -LiteralPath $ppkPath -Raw }
    Check "PPK export writes the PuTTY header" ($ppkText.Contains('PuTTY-User-Key-File-2: ssh-rsa'))
    Check "PPK export is AES-256 encrypted" ($ppkText.Contains('Encryption: aes256-cbc'))
    Check "PPK export carries a MAC" ($ppkText.Contains('Private-MAC: '))

    # --- export as PKCS#1 PEM (offered for RSA keys only) -------------------
    [KeyUi]::SelectList($list, 0)
    Start-Sleep -Milliseconds 200
    [KeyUi]::Press((Kid $keys 'Exportieren*'))
    $confirm = Form 'Schlüssel exportieren'
    if ($confirm -ne [IntPtr]::Zero) { [KeyUi]::Press((Kid $confirm 'Exportieren')) }
    $format = FormWithCombo 'Schlüssel exportieren'
    if ($format -eq [IntPtr]::Zero) { throw "no format dialog" }
    [KeyUi]::SelectCombo((Kids $format 'ComboBox')[0], 5)
    Start-Sleep -Milliseconds 200
    [KeyUi]::Press((Kid $format 'Exportieren'))
    $save = FileDialog 'Zieldatei für den Schlüssel'
    if ($save -eq [IntPtr]::Zero) { throw "no save dialog" }
    $pkcs1Path = Join-Path $OutDir 'exported-pkcs1.pem'
    SetFileName $save $pkcs1Path | Out-Null
    [KeyUi]::PressOk($save)
    Start-Sleep -Milliseconds 1200
    $pkcs1Text = ''
    if (Test-Path -LiteralPath $pkcs1Path) { $pkcs1Text = Get-Content -LiteralPath $pkcs1Path -Raw }
    Check "PKCS#1 export writes an RSA PRIVATE KEY file" ($pkcs1Text.StartsWith('-----BEGIN RSA PRIVATE KEY-----'))

    # --- re-import the exported PPK: passphrase and duplicate name ----------
    [KeyUi]::Press((Kid $keys 'Importieren*'))
    $dialog = FileDialog 'SSH-Schlüssel importieren'
    if ($dialog -ne [IntPtr]::Zero) {
        SetFileName $dialog $ppkPath | Out-Null
        [KeyUi]::PressOk($dialog)
    }
    $prompt = WaitPrompt $true 8000
    Check "exported PPK asks for its passphrase" ($prompt -ne [IntPtr]::Zero)
    if ($prompt -ne [IntPtr]::Zero) {
        $edits = Kids $prompt 'Edit'
        [KeyUi]::SetText($edits[0], $ExportPassphrase)
        [KeyUi]::Press((Kid $prompt 'OK'))
    }
    $first = NameDialog 8000
    Check "re-imported PPK asks for a name" ($first -ne [IntPtr]::Zero)
    if ($first -ne [IntPtr]::Zero) { [KeyUi]::Press((Kid $first 'OK')) }
    Start-Sleep -Milliseconds 400
    $duplicate = NameDialog 8000
    Check "taken name opens the name dialog again" ($duplicate -ne [IntPtr]::Zero)
    if ($duplicate -ne [IntPtr]::Zero) {
        [KeyUi]::Press((Kid $duplicate 'OK'))
        Start-Sleep -Milliseconds 400
        Check "taken name keeps the name dialog open" ((NameDialog 1000) -ne [IntPtr]::Zero)
        $current = NameDialog 8000
        if ($current -ne [IntPtr]::Zero) {
            $edits = Kids $current 'Edit'
            if ($edits.Count -gt 0) { [KeyUi]::SetText($edits[0], 'exported-copy') }
            Shot $current 'import-rename.png'
            [KeyUi]::Press((Kid $current 'OK'))
        }
    }
    $list = WaitListText $keys 'exported-copy'
    Check "re-imported PPK reaches the list" ($list -ne [IntPtr]::Zero -and [KeyUi]::ListCount($list) -eq 3)

    # --- new key through the same name dialog -------------------------------
    [KeyUi]::Press((Kid $keys 'Neuer Schlüssel'))
    $generated = Form 'Neuer Schlüssel'
    Check "new key asks for a name" ($generated -ne [IntPtr]::Zero)
    if ($generated -ne [IntPtr]::Zero) {
        $edits = Kids $generated 'Edit'
        Check "new key dialog has one name field" ($edits.Count -eq 1)
        if ($edits.Count -gt 0) { [KeyUi]::SetText($edits[0], 'generated-key') }
        [KeyUi]::Press((Kid $generated 'OK'))
    }
    $list = WaitListText $keys 'generated-key'
    Check "generated key appears under its name" ($list -ne [IntPtr]::Zero -and [KeyUi]::ListCount($list) -eq 4)
    Shot $keys 'key-manager-final.png'
}
finally {
    Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
    $env:APPDATA = $oldAppData
    Start-Sleep -Milliseconds 500
}

# --- verify the exported files with Python ----------------------------------
if ((Test-Path -LiteralPath $openSshPath) -and (Test-Path -LiteralPath $ppkPath)) {
    $verifyScript = Join-Path $OutDir 'verify_exports.py'
    @'
import io
import struct
import sys

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.serialization import load_ssh_private_key

key_path, ppk_path, passphrase, fixture = sys.argv[1:5]


def ssh_public(blob):
    pos = 0

    def text():
        nonlocal pos
        length = struct.unpack(">I", blob[pos:pos + 4])[0]
        pos += 4
        value = blob[pos:pos + length]
        pos += length
        return value

    text()
    exponent = text()
    modulus = text()
    return (int.from_bytes(modulus, "big"), int.from_bytes(exponent, "big"))


fixture_key = serialization.load_pem_private_key(io.open(fixture, "rb").read(), None)
fixture_numbers = fixture_key.private_numbers()

openssh = load_ssh_private_key(io.open(key_path, "rb").read(), None)
openssh_numbers = openssh.private_numbers()
if openssh_numbers.public_numbers.n != fixture_numbers.public_numbers.n:
    raise SystemExit("OpenSSH export does not match the imported key")
print("verify OpenSSH export: module matches the fixture key")

lines = [line.strip() for line in io.open(ppk_path, "r").read().splitlines()]
encryption = ""
comment = ""
public_lines = 0
private_lines = 0
for index, line in enumerate(lines):
    if line.startswith("Encryption: "):
        encryption = line[len("Encryption: "):]
    elif line.startswith("Comment: "):
        comment = line[len("Comment: "):]
    elif line.startswith("Public-Lines: "):
        public_lines = int(line[len("Public-Lines: "):])
        public_start = index + 1
    elif line.startswith("Private-Lines: "):
        private_lines = int(line[len("Private-Lines: "):])
        private_start = index + 1
import base64
public_blob = base64.b64decode("".join(lines[public_start:public_start + public_lines]))
modulus, exponent = ssh_public(public_blob)
if modulus != fixture_numbers.public_numbers.n:
    raise SystemExit("PPK export does not match the imported key")
if encryption != "aes256-cbc":
    raise SystemExit("PPK export is not encrypted")
print("verify PPK export: public blob matches the fixture key")
'@ | Set-Content -LiteralPath $verifyScript -Encoding ASCII
    & python $verifyScript $openSshPath $ppkPath $ExportPassphrase (Join-Path $FixtureDir 'rsa_pkcs1.pem')
    Check "Python verification of both exports passes" ($LASTEXITCODE -eq 0)
}

if ($failures -gt 0) {
    Write-Host ("key UI verification failed: " + $failures + " check(s)")
    exit 1
}
Write-Host "key UI verification passed"
exit 0
