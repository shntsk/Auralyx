[Setup]
AppId=com.auralyx.music.desktop
AppName=Auralyx
AppVersion={#NoriVersion}
AppPublisher=Auralyx
AppPublisherURL=https://github.com/shntsk/Auralyx
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DefaultDirName={localappdata}\Programs\Auralyx
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\nori-desktop.exe
SetupIconFile=..\..\docs\brand\nori.ico
WizardStyle=modern

[Files]
Source: "{#Stage}\*"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\Auralyx"; Filename: "{app}\nori-desktop.exe"; WorkingDir: "{app}"

[Registry]
; Pairing codes and jam invitations (nori://…) open in nori, as a second launch that hands the link over.
Root: HKCU; Subkey: "Software\Classes\nori"; ValueType: string; ValueName: ""; ValueData: "URL:nori"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\nori"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\nori\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\nori-desktop.exe,0"
Root: HKCU; Subkey: "Software\Classes\nori\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\nori-desktop.exe"" ""%1"""

; New Auralyx links; the nori scheme above remains registered for older invites.
Root: HKCU; Subkey: "Software\Classes\auralyx"; ValueType: string; ValueName: ""; ValueData: "URL:auralyx"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\auralyx"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\auralyx\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\nori-desktop.exe,0"
Root: HKCU; Subkey: "Software\Classes\auralyx\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\nori-desktop.exe"" ""%1"""
