[Setup]
AppName=Studentu pazymiai
AppVersion=3.0
AppPublisher=VU
DefaultDirName={autopf}\VU\Mantas-Jakimavicius
DefaultGroupName=VU\Mantas-Jakimavicius
UninstallDisplayName=Studentu pazymiai (Mantas-Jakimavicius)
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=.
OutputBaseFilename=setup
Compression=lzma
SolidCompression=yes

[Files]
Source: "programa.exe"; DestDir: "{app}"
Source: "kursiokai.txt"; DestDir: "{app}"
Source: "README.md"; DestDir: "{app}"

[Icons]
Name: "{group}\Studentu pazymiai"; Filename: "{app}\programa.exe"; WorkingDir: "{app}"
Name: "{group}\Pasalinti programa"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Studentu pazymiai"; Filename: "{app}\programa.exe"; WorkingDir: "{app}"


[Registry]
Root: HKLM; Subkey: "Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers"; ValueType: string; ValueName: "{app}\programa.exe"; ValueData: "~ RUNASADMIN"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\programa.exe"; Description: "Paleisti programa"; WorkingDir: "{app}"; Flags: postinstall nowait skipifsilent shellexec