@echo off
title Reboot to Recovery - by Martheus (@czmtheus)
color 0b

echo ==============================================
echo     Reboot to Recovery Script by Martheus
echo     YouTube: @czmtheus
echo ==============================================
echo.

echo [INFO] Rebooting device into recovery mode...
fastboot reboot recovery

echo.
echo [NOTICE] Please format your device manually in recovery for best accuracy.
echo          This ensures proper wipe and avoids future issues.

echo.
echo [DONE] Your device should now be in recovery mode.
pause