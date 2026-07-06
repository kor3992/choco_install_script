@echo off

:: Check for administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)


::Code made by sttandart(kor3992)
cls
echo Disclaimer
echo.
echo This project is an independent installer script and is not affiliated with, endorsed by, or sponsored by Chocolatey Software, Inc.
echo.
echo Chocolatey® is a trademark of Chocolatey Software, Inc. This script simply automates the official Chocolatey installation process using the publicly available installation method. All rights to Chocolatey belong to their respective owners.
echo.
echo For more information, please visit the official Chocolatey website:
echo https://community.chocolatey.org/
echo.

choice /C YN /M "Install Chocolatey on this system?"

if errorlevel 2 goto false
if errorlevel 1 goto true

:true
@"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -InputFormat None -ExecutionPolicy Bypass -Command "[System.Net.ServicePointManager]::SecurityProtocol = 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))" && SET "PATH=%PATH%;%ALLUSERSPROFILE%\chocolatey\bin"

cls
color 2
cls
echo Installation completed successfully!
echo.
echo You can now install packages using:
echo choco install [package_name]
goto end

:false
color 4
cls
echo Operation canceled by the user.
goto end

:end
pause
