@echo off
title GSI Partition Cleaner (Slot B Only) - by Martheus (@czmtheus)
color 0a

echo ==============================================
echo     GSI Partition Cleaner (Slot B Only)
echo     Created by Martheus
echo     YouTube: @czmtheus
echo ==============================================
echo.

echo [INFO] Make sure your device is in fastbootd mode!
echo [INFO] Erasing system partition...
fastboot erase system_b

echo.
echo [INFO] Deleting selected non-critical partitions...
echo.

set PARTS=product_b system_ext_b tr_product tr_vendor tr_system

for %%P in (%PARTS%) do (
    echo [ERASE] Deleting %%P...
    fastboot delete-logical-partition %%P
)

echo.
echo [DONE] system_b erased and selected partitions deleted.
echo.
echo [TIP] You may now flash your GSI to system_b and reboot to recovery.
pause
