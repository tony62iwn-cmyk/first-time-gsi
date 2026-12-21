@echo off
title Flash system Only - by Martheus (@czmtheus)
color 0a

echo ==============================================
echo     Flash system Script by Martheus
echo     YouTube: @czmtheus
echo ==============================================
echo.

echo [INFO] Make sure your device is in fastbootd mode!
echo [INFO] Flashing system with system.img...
echo.

fastboot flash system system.img

echo.
echo [DONE] Flashing completed.
pause