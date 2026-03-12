@echo off
title Photo Optimizer Pro - Android Build

echo.
echo ========================================
echo   Photo Optimizer Pro - Android Build
echo ========================================
echo.

set "NODE_PATH=C:\Program Files\nodejs"
set "PATH=%NODE_PATH%;%PATH%"

cd /d %~dp0

if not exist "node_modules" (
    echo [*] Installing dependencies...
    call "%NODE_PATH%\npm.cmd" install
)

if not exist "www" mkdir www
copy /Y index.html www\ >nul 2>nul
copy /Y manifest.json www\ >nul 2>nul
copy /Y sw.js www\ >nul 2>nul

echo [*] Step 1: Adding Android platform...
if exist "android" (
    echo [OK] Android platform exists
) else (
    call "%NODE_PATH%\node.exe" "./node_modules/@capacitor/cli/bin/capacitor" add android
    if errorlevel 1 (
        echo [ERROR] Failed to add Android platform!
        pause
        exit /b 1
    )
)

echo.
echo [*] Step 2: Syncing resources...
call "%NODE_PATH%\node.exe" "./node_modules/@capacitor/cli/bin/capacitor" sync android

if errorlevel 1 (
    echo [ERROR] Sync failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Sync Complete!
echo ========================================
echo.
echo   Next steps:
echo   1. Open Android Studio
echo   2. Open the 'android' folder
echo   3. Build - Build APK(s)
echo   4. APK: android\app\build\outputs\apk\debug\
echo.
echo ========================================

pause
