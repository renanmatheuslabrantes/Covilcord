; O Covil - Covilcord
; Instalador Windows gerado pelo GitHub Actions (.github/workflows/build-exe.yml).
; A versao pode ser passada na compilacao: ISCC /DAppVersion=1.0.0 covilcord-setup.iss

#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

#define AppName "O Covil - Covilcord"
#define AppPublisher "Guilda O Covil"
#define AppExeName "Iniciar Covilcord.bat"

[Setup]
AppId={{8F3A6C2E-4B1D-4E7A-9C5F-2D6B8A1E0F47}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
VersionInfoVersion={#AppVersion}
VersionInfoProductName={#AppName}
VersionInfoDescription=Instalador do servidor Covilcord da guilda O Covil
DefaultDirName={localappdata}\Covilcord
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=dist
OutputBaseFilename=Covilcord-Setup
SetupIconFile=public\favicon.ico
UninstallDisplayIcon={app}\public\favicon.ico
UninstallDisplayName={#AppName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na Area de Trabalho"; GroupDescription: "Atalhos:"

[Files]
; Launcher e arquivos principais do aplicativo.
Source: "Iniciar Covilcord.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "server.js"; DestDir: "{app}"; Flags: ignoreversion
Source: "package.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "package-lock.json"; DestDir: "{app}"; Flags: ignoreversion
Source: ".env.example"; DestDir: "{app}"; Flags: ignoreversion
Source: "LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "GUIDE.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "CHANGELOG.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "donor-order.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "donors.json"; DestDir: "{app}"; Flags: ignoreversion

; Codigo e assets do servidor. Uploads de usuarios nao entram no instalador:
; os dados ficam em %APPDATA%\Covilcord, fora da pasta do aplicativo.
Source: "src\*"; DestDir: "{app}\src"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "public\*"; DestDir: "{app}\public"; Excludes: "uploads\*"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "plugins\*"; DestDir: "{app}\plugins"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "themes\*"; DestDir: "{app}\themes"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "scripts\*"; DestDir: "{app}\scripts"; Flags: ignoreversion recursesubdirs createallsubdirs

; Dependencias de producao (npm ci --omit=dev no workflow) e Node embutido.
Source: "node_modules\*"; DestDir: "{app}\node_modules"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "runtime\node.exe"; DestDir: "{app}\runtime"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}\Iniciar Covilcord"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\public\favicon.ico"
Name: "{autoprograms}\{#AppName}\Desinstalar Covilcord"; Filename: "{uninstallexe}"; IconFilename: "{app}\public\favicon.ico"
Name: "{autodesktop}\Covilcord"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\public\favicon.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Iniciar o Covilcord agora"; WorkingDir: "{app}"; Flags: postinstall nowait skipifsilent unchecked
