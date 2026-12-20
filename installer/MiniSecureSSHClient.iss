; Inno Setup 6 script for the MiniSecureSSHClient Windows setup.
;
; Build it through tools\build-installer.ps1: the script passes the version,
; the publish directory and the output directory, so this file never carries a
; stale version of its own. The setup installs the GUI (msssh.exe) together with
; the stdio MCP bridge (msssh-mcp.exe); the updater in the application expects
; the asset name built here (…-win-x64-setup.exe).

#ifndef AppVersion
#define AppVersion "1.0.0"
#endif

#ifndef AppVersionInfo
#define AppVersionInfo "1.0.0.0"
#endif

#ifndef SourceDir
#define SourceDir "..\artifacts\publish\win-x64"
#endif

#ifndef OutputDir
#define OutputDir "..\artifacts\installer"
#endif

#define AppGuid "B4C8F1D2-6A3E-4E9B-9C57-2F8D1A6E0C43"
; Inno Setup writes the uninstall key as <AppId>_is1. A doubled opening brace is
; the escape for a literal brace in [Setup] values, so AppId becomes {GUID} and
; the key is {GUID}_is1, exactly what AppUninstallKey names below.
#define AppGuarded "{{" + AppGuid + "}"
#define AppUninstallKey "Software\Microsoft\Windows\CurrentVersion\Uninstall\{" + AppGuid + "}_is1"

[Setup]
AppId={#AppGuarded}
AppName=MiniSecureSSHClient
AppVersion={#AppVersion}
AppVerName=MiniSecureSSHClient {#AppVersion}
AppPublisher=Nils Kopal
AppPublisherURL=https://github.com/MiniLangProject/MiniSecureSSHClient
AppSupportURL=https://github.com/MiniLangProject/MiniSecureSSHClient/issues
AppUpdatesURL=https://github.com/MiniLangProject/MiniSecureSSHClient/releases
DefaultDirName={autopf}\MiniSecureSSHClient
DefaultGroupName=MiniSecureSSHClient
DisableProgramGroupPage=yes
LicenseFile=..\LICENSE
OutputDir={#OutputDir}
OutputBaseFilename=MiniSecureSSHClient-{#AppVersion}-win-x64-setup
SetupIconFile=..\installer\msssh.ico
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UsedUserAreasWarning=no
CloseApplications=yes
RestartApplications=no
UninstallDisplayIcon={app}\msssh.ico
VersionInfoVersion={#AppVersionInfo}
VersionInfoCompany=Nils Kopal
VersionInfoDescription=MiniSecureSSHClient Setup
VersionInfoProductName=MiniSecureSSHClient
VersionInfoProductVersion={#AppVersion}

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "tmp\*"
Source: "..\LICENSE"; DestDir: "{app}"; DestName: "LICENSE.txt"; Flags: ignoreversion
Source: "..\installer\msssh.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\MiniSecureSSHClient"; Filename: "{app}\msssh.exe"; WorkingDir: "{app}"; IconFilename: "{app}\msssh.ico"
Name: "{autodesktop}\MiniSecureSSHClient"; Filename: "{app}\msssh.exe"; WorkingDir: "{app}"; IconFilename: "{app}\msssh.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\msssh.exe"; Description: "{cm:LaunchProgram,MiniSecureSSHClient}"; Flags: nowait postinstall skipifsilent

[Code]
var
  PreviousInstallDir: string;

function QueryPreviousInstallDir(RootKey: Integer; var InstallDir: string): Boolean;
begin
  Result := RegQueryStringValue(RootKey, '{#AppUninstallKey}', 'InstallLocation', InstallDir);
end;

function FindPreviousInstallDir(var InstallDir: string): Boolean;
begin
  Result := QueryPreviousInstallDir(HKLM, InstallDir);
  if not Result then
  begin
    Result := QueryPreviousInstallDir(HKCU, InstallDir);
  end;
end;

function InitializeSetup(): Boolean;
var
  InstallDir: string;
  MessageText: string;
begin
  Result := True;
  PreviousInstallDir := '';

  if FindPreviousInstallDir(InstallDir) and DirExists(InstallDir) then
  begin
    // A silent run cannot answer a question, so it replaces the old program
    // files without asking. The vault and the logs live outside the install
    // directory either way.
    if WizardSilent() then
    begin
      PreviousInstallDir := InstallDir;
    end
    else
    begin
      MessageText :=
        'A previous MiniSecureSSHClient installation was found:' + #13#10 + #13#10 +
        InstallDir + #13#10 + #13#10 +
        'Do you want Setup to remove the old application files before installing this version?' + #13#10 + #13#10 +
        'This update cleanup does not touch your encrypted vault or the session logs in %APPDATA%\MiniSecureSSHClient.';

      if MsgBox(MessageText, mbConfirmation, MB_YESNO) = IDYES then
      begin
        PreviousInstallDir := InstallDir;
      end;
    end;
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if (CurStep = ssInstall) and (PreviousInstallDir <> '') then
  begin
    // Setup recreates the directory when it copies the new files.
    DelTree(PreviousInstallDir, True, True, True);
  end;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  DataDir: string;
begin
  // The vault and the logs are user data, not program files: only the explicit
  // answer removes them, so an uninstall/reinstall keeps the profiles. A silent
  // run keeps them, which is the default answer of the question below.
  if (CurUninstallStep = usPostUninstall) and (not WizardSilent()) then
  begin
    DataDir := ExpandConstant('{userappdata}\MiniSecureSSHClient');
    if DirExists(DataDir) then
    begin
      if MsgBox(
        'Remove the encrypted vault and the session logs in' + #13#10 + #13#10 +
        DataDir + #13#10 + #13#10 +
        'The vault holds your server profiles and credentials. Choose No to keep it for a later reinstall.',
        mbConfirmation, MB_YESNO or MB_DEFBUTTON2) = IDYES then
      begin
        DelTree(DataDir, True, True, True);
      end;
    end;
  end;
end;
