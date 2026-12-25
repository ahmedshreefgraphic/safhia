; Safha installer — Inno Setup 6 script.
; Builds dist-installer\Safha-Setup.exe from dist\Safha.exe
; (the PyInstaller one-file portable build). Per-user install,
; no administrator rights needed.

#define MyAppName "Safha"
#define MyAppNameAr "صفحة"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Safha"
#define MyAppExeName "Safha.exe"

[Setup]
AppId={{0C8BC7A8-7EB8-5B5F-9A09-CEEB0F82D085}
AppName={#MyAppNameAr} ({#MyAppName})
AppVersion={#MyAppVersion}
AppVerName={#MyAppNameAr} ({#MyAppName}) {#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppNameAr} ({#MyAppName})
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=dist-installer
OutputBaseFilename=Safha-Setup
SetupIconFile=assets\safha.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppNameAr} ({#MyAppName})
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
ChangesAssociations=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
VersionInfoVersion={#MyAppVersion}.0
VersionInfoDescription={#MyAppName} Setup
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}.0

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "fileassoc"; Description: "ربط ملفات .safha و .saft و .idml ببرنامج صفحة (Open .safha, .saft and .idml files with Safha)"; GroupDescription: "File associations:"

[Files]
Source: "dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "assets\safha.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "assets\safha-doc.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "assets\safha-template.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "assets\safha-idml.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppNameAr} ({#MyAppName})"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\safha.ico"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppNameAr} ({#MyAppName})"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\safha.ico"; Tasks: desktopicon

[Registry]
; .safha document
Root: HKCU; Subkey: "Software\Classes\.safha"; ValueType: string; ValueName: ""; ValueData: "Safha.Document"; Flags: uninsdeletevalue; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.Document"; ValueType: string; ValueName: ""; ValueData: "مستند صفحة (Safha Document)"; Flags: uninsdeletekey; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.Document\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\safha-doc.ico"; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.Document\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Tasks: fileassoc
; .saft template
Root: HKCU; Subkey: "Software\Classes\.saft"; ValueType: string; ValueName: ""; ValueData: "Safha.Template"; Flags: uninsdeletevalue; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.Template"; ValueType: string; ValueName: ""; ValueData: "قالب صفحة (Safha Template)"; Flags: uninsdeletekey; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.Template\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\safha-template.ico"; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.Template\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Tasks: fileassoc
; .idml interchange (InDesign CS4 or later)
Root: HKCU; Subkey: "Software\Classes\.idml"; ValueType: string; ValueName: ""; ValueData: "Safha.IDML"; Flags: uninsdeletevalue; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.IDML"; ValueType: string; ValueName: ""; ValueData: "InDesign Markup Language (IDML)"; Flags: uninsdeletekey; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.IDML\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\safha-idml.ico"; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\Safha.IDML\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Tasks: fileassoc
; Open-with entries even if another program stays the default
Root: HKCU; Subkey: "Software\Classes\.safha\OpenWithProgids"; ValueType: string; ValueName: "Safha.Document"; ValueData: ""; Flags: uninsdeletevalue; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\.saft\OpenWithProgids"; ValueType: string; ValueName: "Safha.Template"; ValueData: ""; Flags: uninsdeletevalue; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\.idml\OpenWithProgids"; ValueType: string; ValueName: "Safha.IDML"; ValueData: ""; Flags: uninsdeletevalue; Tasks: fileassoc
; Capabilities so Safha shows in Windows Default Apps
Root: HKCU; Subkey: "Software\Safha\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "{#MyAppNameAr} ({#MyAppName})"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Safha\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "برنامج تنسيق صفحات وكتب يعمل محليًا"
Root: HKCU; Subkey: "Software\Safha\Capabilities\FileAssociations"; ValueType: string; ValueName: ".safha"; ValueData: "Safha.Document"
Root: HKCU; Subkey: "Software\Safha\Capabilities\FileAssociations"; ValueType: string; ValueName: ".saft"; ValueData: "Safha.Template"
Root: HKCU; Subkey: "Software\Safha\Capabilities\FileAssociations"; ValueType: string; ValueName: ".idml"; ValueData: "Safha.IDML"
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "{#MyAppName}"; ValueData: "Software\Safha\Capabilities"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppNameAr} ({#MyAppName})}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\safha.ico"
Type: files; Name: "{app}\safha-doc.ico"
Type: files; Name: "{app}\safha-template.ico"
Type: files; Name: "{app}\safha-idml.ico"
