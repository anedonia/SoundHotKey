[Setup]
AppName=Sound Hotkey
AppVersion=1.0
DefaultDirName={localappdata}\SoundHotkey
DefaultGroupName=Sound Hotkey
OutputBaseFilename=SoundHotkeyInstaller
Compression=lzma
SolidCompression=yes
DisableProgramGroupPage=yes
UninstallDisplayName=Sound Hotkey
SetupIconFile=speaker_icon.ico

[Files]
Source: "SoundHotkey.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "config.ini"; DestDir: "{app}"; Flags: ignoreversion
Source: "sounds\*"; DestDir: "{app}\sounds"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{userstartup}\Sound Hotkey"; Filename: "{app}\SoundHotkey.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\Sound Hotkey"; Filename: "{app}\SoundHotkey.exe"; WorkingDir: "{app}"
Name: "{group}\Sound Hotkey"; Filename: "{app}\SoundHotkey.exe"; WorkingDir: "{app}"
Name: "{group}\Open Sound Folder"; Filename: "{app}"
Name: "{group}\Uninstall Sound Hotkey"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\SoundHotkey.exe"; Description: "Start Sound Hotkey now"; Flags: nowait postinstall skipifsilent