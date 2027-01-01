[Setup]
AppName=DevBox
AppVersion=1.0.0
AppPublisher=Morteza Sayadi
AppPublisherURL=https://github.com/Morteza-Sayadi/DevBox
AppSupportURL=https://github.com/Morteza-Sayadi/DevBox/issues
DefaultDirName={autopf}\DevBox
DefaultGroupName=DevBox
OutputDir=dist
OutputBaseFilename=DevBox-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
DisableProgramGroupPage=yes
SetupIconFile=assets\icon.ico
UninstallDisplayIcon={app}\DevBox.exe
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"

[Files]
Source: "dist\DevBox\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\DevBox"; Filename: "{app}\DevBox.exe"
Name: "{autodesktop}\DevBox"; Filename: "{app}\DevBox.exe"; Tasks: desktopicon
Name: "{group}\DevBox"; Filename: "{app}\DevBox.exe"
Name: "{group}\Uninstall DevBox"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\DevBox.exe"; Description: "Launch DevBox"; Flags: nowait postinstall skipifsilent
