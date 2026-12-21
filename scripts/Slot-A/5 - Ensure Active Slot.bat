@echo off
title Slot Setter - Set to Slot A (by Martheus @czmtheus)
color 0a

echo ==============================================
echo       Force Set Active Slot to A
echo       Created by Martheus
echo       YouTube: @czmtheus
echo ==============================================
echo.

echo [INFO] Make sure your device is in FASTBOOT mode (bootloader, not fastbootd)!
echo [INFO] Checking current active slot...
for /f "tokens=2 delims=:" %%A in ('fastboot getvar current-slot 2^>nul ^| findstr "current-slot"') do set slot=%%A
set slot=%slot:~1%

echo Current active slot: %slot%
if /i "%slot%"=="a" (
    echo.
    echo [OK] Slot A is already active.
) else (
    echo.
    echo [ACTION] Setting active slot to A...
    fastboot --set-active=a

    echo.
    echo [VERIFY] Re-checking current slot...
    fastboot getvar current-slot 2>nul
)

echo.
echo [DONE] Slot A should now be active.
pause