; HentaiPark Windows User-Mode Installer (Inno Setup 6)
; All paths and version metadata are injected via ISCC /D defines; no machine-local paths.

#ifndef AppVersion
  #define AppVersion "0.1.0"
#endif
#ifndef AppArch
  #define AppArch "x64"
#endif
#ifndef SourceDir
  #error "SourceDir must be provided via /DSourceDir=..."
#endif
#ifndef OutputDir
  #error "OutputDir must be provided via /DOutputDir=..."
#endif
#ifndef OutputBaseFilename
  #error "OutputBaseFilename must be provided via /DOutputBaseFilename=..."
#endif

[Setup]
AppId={{B0FDB225-4679-4738-9A9C-3A5F59A35027}
AppName=HentaiPark R3
AppVersion={#AppVersion}
AppVerName=HentaiPark R3.6.0 (local build) v{#AppVersion}
AppPublisher=HentaiPark Contributors
AppPublisherURL=https://github.com/twobirdsfly/Hentai-Park
AppSupportURL=https://github.com/twobirdsfly/Hentai-Park/issues
DefaultDirName={localappdata}\Programs\HentaiPark-R3
DefaultGroupName=HentaiPark R3
PrivilegesRequired=lowest
MinVersion=10.0.19041
OutputDir={#OutputDir}
OutputBaseFilename={#OutputBaseFilename}
LicenseFile={#SourceDir}\assets\LICENSE
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
SetupIconFile={#SourceDir}\Branding\app.ico
UninstallDisplayIcon={app}\HentaiPark.exe
#if AppArch == "arm64"
ArchitecturesAllowed=arm64
ArchitecturesInstallIn64BitMode=arm64
#else
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
#endif

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\HentaiPark R3"; Filename: "{app}\HentaiPark.exe"
Name: "{autodesktop}\HentaiPark R3"; Filename: "{app}\HentaiPark.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\HentaiPark.exe"; Description: "{cm:LaunchProgram,HentaiPark}"; Flags: nowait postinstall skipifsilent
