@echo off
title GSI Partition Cleaner (Legacy Device) - by Martheus (@czmtheus)
color 0a

echo ==============================================
echo     GSI Partition Cleaner (Legacy Device)
echo     Created by Martheus
echo     YouTube: @czmtheus
echo ==============================================
echo.

echo [INFO] Make sure your device is in fastbootd mode!
echo [INFO] Erasing system partition...
fastboot erase system

echo.
echo [DONE] system erased.
echo.
echo [TIP] You may now flash your GSI to 'system' and reboot to recovery.
pause