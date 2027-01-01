; Inno Setup 6 script for the MiniSecureSSHClient Windows setup.
;
; Build it through tools\build-installer.ps1: the script passes the version,
; the publish directory and the output directory, so this file never carries a
; stale version of its own. The GUI (msssh.exe) hosts the loopback MCP endpoint;
; the updater in the application expects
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
; A doubled opening brace is a literal brace in [Setup] values.
#define AppGuarded "{{" + AppGuid + "}"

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
Source: "{#SourceDir}\msssh.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\minigui_desktop.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\msssh_keys.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\KeyFormats-NOTICES.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\minigui_extra.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\VERSION"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\lang\*.json"; DestDir: "{app}\lang"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; DestName: "LICENSE.txt"; Flags: ignoreversion
Source: "..\installer\msssh.ico"; DestDir: "{app}"; Flags: ignoreversion

[InstallDelete]
Type: files; Name: "{app}\msssh-mcp.exe"

[Icons]
Name: "{group}\MiniSecureSSHClient"; Filename: "{app}\msssh.exe"; WorkingDir: "{app}"; IconFilename: "{app}\msssh.ico"
Name: "{autodesktop}\MiniSecureSSHClient"; Filename: "{app}\msssh.exe"; WorkingDir: "{app}"; IconFilename: "{app}\msssh.ico"; Tasks: desktopicon

[Run]
Filename: "{group}\MiniSecureSSHClient.lnk"; WorkingDir: "{app}"; Verb: "open"; Description: "{cm:LaunchProgram,MiniSecureSSHClient}"; Flags: shellexec nowait postinstall skipifsilent skipifdoesntexist runasoriginaluser

[Code]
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
