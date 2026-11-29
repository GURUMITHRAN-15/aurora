; Inno Setup script (free: jrsoftware.org/isinfo.php). Build the program with build_exe.bat first,
; then open this file in Inno Setup and press Compile. Result: installer\AURORA-Setup-1.0.0.exe
[Setup]
AppName=AURORA
AppVersion=1.0.0
AppPublisher=AURORA (personal learning project)
DefaultDirName={autopf}\AURORA
DefaultGroupName=AURORA
OutputDir=installer
OutputBaseFilename=AURORA-Setup-1.0.0
SetupIconFile=aurora\assets\icon.ico
UninstallDisplayIcon={app}\AURORA.exe
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=lowest

[Files]
Source: "dist\AURORA\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\AURORA"; Filename: "{app}\AURORA.exe"; IconFilename: "{app}\AURORA.exe"
Name: "{userdesktop}\AURORA"; Filename: "{app}\AURORA.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"

[Run]
Filename: "{app}\AURORA.exe"; Description: "Start AURORA"; Flags: nowait postinstall skipifsilent
