@echo off

REM Close Google Chrome processes
taskkill /F /IM chrome.exe

REM Define the Chrome cache/cookies directory
set CacheDir=C:\Users\%USERNAME%\AppData\Local\Google\Chrome\User Data\Default\CacheDir
set CookiesDir=C:\Users\%USERNAME%\AppData\Local\Google\Chrome\User Data\Default\Cookies

REM Delete cache/cookies files, force delete
del /q /s /f "%CacheDir%\*.*"
del /q /s /f "%CookiesDir%"

for /D %%i in ("%CacheDir%\*") do rd /s /q "%%i"

echo Chrome cache and cookies cleared.
pause 100