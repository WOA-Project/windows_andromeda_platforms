@echo off
set EFIESP=%1
set MainOS=%2
set VIRT_EFIESP=%3
set BSP=%4

ren %EFIESP%\efi\Microsoft\Boot\SecureBootPolicy.p7b SecureBootPolicy.p7b.bak
rem copy SiPolicy.p7b %EFIESP%\efi\Microsoft\Boot\

bcdedit /store %EFIESP%\efi\Microsoft\Boot\BCD /set {default} testsigning on
bcdedit /store %EFIESP%\efi\Microsoft\Boot\BCD /set {default} nointegritychecks on

bcdedit /store %VIRT_EFIESP%\efi\Microsoft\Boot\BCD /set {default} testsigning on
bcdedit /store %VIRT_EFIESP%\efi\Microsoft\Boot\BCD /set {default} nointegritychecks on

reg load %MainOS%\Windows\System32\config\SOFTWARE HKLM\RTS
reg add "HKLM\RTS\Microsoft\Windows\Heat\Devices\VID_045E&PID_0C01" /v SoftwareProcessor /t REG_SZ /d TouchPenProcessor0C01.dll /f
reg unload HKLM\RTS

copy %BSP%\Windows\System32\TouchPenProcessor0C01.dll %MainOS%\Windows\System32\

reg load %BSP%\Windows\System32\config\SOFTWARE HKLM\RTS
reg delete "HKLM\RTS\Microsoft\Windows\Heat\Devices\VID_045E&PID_0C01" /f
reg unload HKLM\RTS

copy ..\..\components\Devices\Epsilon\Setup\RS3Compat\ACPITABL.dat %MainOS%\Windows\System32\

REM I seriously do not have the courage at the moment to fix this god damned
REM issue in the firmware so this will do til pigs will have wings

takeown /F %MainOS%\Windows\System32\EnableWcosUefiSbTest.exe
icacls %MainOS%\Windows\System32\EnableWcosUefiSbTest.exe /grant Users:F
ren %MainOS%\Windows\System32\EnableWcosUefiSbTest.exe EnableWcosUefiSbTest.exe.bak