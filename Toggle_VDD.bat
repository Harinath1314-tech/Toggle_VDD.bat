@echo off
setlocal enabledelayedexpansion
title VDD Device Toggle

:MENU
cls
echo.
echo ====================================
echo   VDD Device Toggle Utility
echo ====================================
echo.

:: Display current VDD status
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PnpDevice | Where-Object {$_.FriendlyName -like '*Virtual Display*'} | ForEach-Object {if ($_.Status -eq 'OK') {Write-Host 'Current Status: ENABLED ✓' -ForegroundColor Green} else {Write-Host 'Current Status: DISABLED ✗' -ForegroundColor Red}}"

echo.
echo ====================================
echo.
echo 1. Enable VDD
echo 2. Disable VDD
echo 3. Check Status Only
echo 4. Exit
echo.
set /p choice="Enter your choice (1/2/3/4): "

if "%choice%"=="1" (
    cls
    echo.
    echo [*] Enabling VDD...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PnpDevice | Where-Object {$_.FriendlyName -like '*Virtual Display*'} | Enable-PnpDevice -Confirm:$false -WarningAction SilentlyContinue"
    echo [+] VDD Enabled!
    echo.
    pause
    goto MENU
) else if "%choice%"=="2" (
    cls
    echo.
    echo [*] Disabling VDD...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PnpDevice | Where-Object {$_.FriendlyName -like '*Virtual Display*'} | Disable-PnpDevice -Confirm:$false -WarningAction SilentlyContinue"
    echo [+] VDD Disabled!
    echo.
    pause
    goto MENU
) else if "%choice%"=="3" (
    cls
    echo.
    echo [*] Checking VDD Status...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PnpDevice | Where-Object {$_.FriendlyName -like '*Virtual Display*'} | ForEach-Object {Write-Host 'Device: '$_.FriendlyName; Write-Host 'Status: '$_.Status; Write-Host 'Instance ID: '$_.InstanceId}"
    echo.
    pause
    goto MENU
) else if "%choice%"=="4" (
    exit /b
) else (
    cls
    echo Invalid choice! Please try again.
    timeout /t 2 /nobreak
    goto MENU
)
