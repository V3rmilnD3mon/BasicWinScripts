echo off
REM Running DISM and SFC to fix file corruption

:prompt

Set /P _FileClean=Do you wish to initiate a Source File clean [Y/N]?
If /I "%_FileClean%" NEQ "Y" Goto bridge 
REM Running console script to clear corrupt files and verify
Dism /online /cleanup-image /restorehealth
Sfc /scannow

echo.

:bridge

Set /P _Prompt=Do you wish to restart now [Y/N]?  
If /I "%_Prompt%" NEQ "Y" Goto end

REM If Y received, then we move to restart laptop
shutdown -r -y -f -t 10

:end
endlocal