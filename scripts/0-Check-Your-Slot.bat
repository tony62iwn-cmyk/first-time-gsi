@echo off
setlocal EnableDelayedExpansion
color 0A
title Slot Checker - Created by Martheus @czmtheus

echo.
echo ================================
echo     Slot Checker Tool
echo     Created by Martheus
echo     YouTube: @czmtheus
echo ================================
echo.

:: Check for fastboot
fastboot --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] fastboot not found. Please put this script in the same folder as platform-tools.
    pause
    exit /b
)

:: Detect slot (redirect stderr to stdout before piping)
set SLOT=
for /f "tokens=2 delims=:" %%i in ('fastboot getvar current-slot 2^>^&1 ^| findstr /i "current-slot"') do (
    set SLOT=%%i
)

:: Trim possible spaces
set SLOT=%SLOT: =%

if not defined SLOT (
    echo [INFO] Legacy device detected. No dynamic slots.
) else (
    if /i "%SLOT%"=="a" (
        echo [INFO] Device is using Slot A.
    ) else if /i "%SLOT%"=="b" (
        echo [INFO] Device is using Slot B.
    ) else (
        echo [INFO] Detected slot: %SLOT%
    )
)

echo.
pause
