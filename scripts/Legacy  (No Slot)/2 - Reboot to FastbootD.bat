@echo off
color 0A
title Reboot to fastbootd - Created by Martheus @czmtheus

echo.
echo =======================================
echo       Rebooting to Fastbootd Mode
echo       Created by Martheus
echo       YouTube: @czmtheus
echo =======================================
echo.

:: Check for fastboot
fastboot --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] fastboot not found. Please ensure platform-tools are in this folder.
    pause
    exit /b
)

:: Reboot to fastbootd
echo [INFO] Rebooting into fastbootd...
fastboot reboot fastboot

echo.
echo [DONE] Device is rebooting to fastbootd.
pause