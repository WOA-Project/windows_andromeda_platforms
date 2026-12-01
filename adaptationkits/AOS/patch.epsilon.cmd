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

REM copy ..\..\components\Devices\Epsilon\Setup\RS3Compat\ACPITABL.dat %MainOS%\Windows\System32\

REM New! DuctTape is now bundled in as a special limited time end of the year promo!
copy .\DuctTape\OEMEP\ACPITABL.dat %MainOS%\Windows\System32\

takeown /F %BSP%\Windows\System32\CatRoot\{F750E6C3-38EE-11D1-85E5-00C04FC295EE}\SDPDriver.cat
takeown /F %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.cat
takeown /F %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.inf
takeown /F %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.sys
takeown /F %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriverTi.sys

icacls %BSP%\Windows\System32\CatRoot\{F750E6C3-38EE-11D1-85E5-00C04FC295EE}\SDPDriver.cat /grant Users:F
icacls %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.cat /grant Users:F
icacls %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.inf /grant Users:F
icacls %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.sys /grant Users:F
icacls %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriverTi.sys /grant Users:F

copy /Y .\DuctTape\OEMEP\SDPDriver.cat %BSP%\Windows\System32\CatRoot\{F750E6C3-38EE-11D1-85E5-00C04FC295EE}\SDPDriver.cat
copy /Y .\DuctTape\OEMEP\SDPDriver.cat %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.cat
copy /Y .\DuctTape\OEMEP\SDPDriver.inf %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.inf
copy /Y .\DuctTape\OEMEP\SDPDriver.sys %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriver.sys
copy /Y .\DuctTape\OEMEP\SDPDriverTi.sys %BSP%\Windows\System32\DriverStore\FileRepository\sdpdriver.inf_arm64_b29d9f79624feb58\SDPDriverTi.sys


REM I seriously do not have the courage at the moment to fix this god damned
REM issue in the firmware so this will do til pigs will have wings

takeown /F %MainOS%\Windows\System32\EnableWcosUefiSbTest.exe
icacls %MainOS%\Windows\System32\EnableWcosUefiSbTest.exe /grant Users:F
ren %MainOS%\Windows\System32\EnableWcosUefiSbTest.exe EnableWcosUefiSbTest.exe.bak