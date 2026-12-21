@echo off
title Flash system_b - by Martheus (@czmtheus)
color 0a

echo =============================================
echo     Flash system_b Script by Martheus
echo     YouTube: @czmtheus
echo =============================================
echo.

echo [INFO] Make sure your device is in fastbootd mode!
echo [INFO] Checking for system.img in images folder...

if not exist images\system.img (
    echo [ERROR] system.img not found in "images" folder.
    echo Please place your system.img in: images\system.img
    pause
    exit /b
)

echo [INFO] Flashing system_b with images\system.img...
fastboot flash system_b images\system.img

echo.
echo [DONE] Flashing completed.
pause
