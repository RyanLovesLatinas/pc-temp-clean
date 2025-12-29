@echo off
title Windows Temp File Cleaner
echo ===============================
echo   Windows Temp File Cleaner
echo        Made by Ryan
echo ===============================
echo.
color 80
:: Made by Ryan
:: Safely cleans temporary Windows files

:: User Temp
echo Cleaning User Temp...
del /s /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1

:: Windows Temp
echo Cleaning Windows Temp...
del /s /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%D in ("C:\Windows\Temp\*") do rd /s /q "%%D" >nul 2>&1

:: Prefetch (safe, regenerates automatically)
echo Cleaning Prefetch...
del /s /q "C:\Windows\Prefetch\*" >nul 2>&1

:: Internet cache
echo Cleaning Internet cache...
RunDll32.exe InetCpl.cpl,ClearMyTracksByProcess 255

:: Windows Update cache
echo Cleaning Windows Update cache...
net stop wuauserv >nul 2>&1
del /s /q "C:\Windows\SoftwareDistribution\Download\*" >nul 2>&1
net start wuauserv >nul 2>&1

echo.
echo Cleanup complete!
echo Made by Ryan
pause
