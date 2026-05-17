[Setup]
AppName=Sound Hotkey
AppVersion=1.0
DefaultDirName={localappdata}\SoundHotkey
DefaultGroupName=Sound Hotkey
OutputDir=Output
OutputBaseFilename=SoundHotKeyInstaller
Compression=lzma
SolidCompression=yes
DisableProgramGroupPage=yes
UninstallDisplayName=Sound Hotkey
SetupIconFile=speaker_icon.ico

[Files]
Source: "src\SoundHotKey.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "src\config.ini"; DestDir: "{app}"; Flags: ignoreversion
Source: "src\sounds\*"; DestDir: "{app}\sounds"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{userstartup}\Sound Hotkey"; Filename: "{app}\SoundHotKey.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\Sound Hotkey"; Filename: "{app}\SoundHotKey.exe"; WorkingDir: "{app}"
Name: "{group}\Sound Hotkey"; Filename: "{app}\SoundHotKey.exe"; WorkingDir: "{app}"
Name: "{group}\Open Sound Folder"; Filename: "{app}"
Name: "{group}\Uninstall Sound Hotkey"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\SoundHotKey.exe"; Description: "Start Sound Hotkey now"; Flags: nowait postinstall skipifsilent