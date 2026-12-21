@echo off
setlocal EnableDelayedExpansion
color 0A
title Disable vbmeta - Slot B - Created by Martheus @czmtheus

echo.
echo =======================================
echo     Disable vbmeta on Slot B
echo     Created by Martheus
echo     YouTube: @czmtheus
echo =======================================
echo.

:: Check if vbmeta.img exists
if not exist images\vbmeta.img (
    echo [ERROR] vbmeta.img not found in "images" folder.
    echo Make sure the blank vbmeta is placed at: images\vbmeta.img
    pause
    exit /b
)

:: Check for fastboot
fastboot --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] fastboot not found. Please ensure platform-tools are in this folder.
    pause
    exit /b
)

:: Flash vbmeta_b with verification disabled
echo [INFO] Flashing vbmeta_b with verity disabled...
fastboot --disable-verity --disable-verification flash vbmeta_b images\vbmeta.img

echo.
echo [DONE] vbmeta_b flashed successfully with verification disabled.
pause
