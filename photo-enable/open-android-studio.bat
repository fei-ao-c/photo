@echo off
title Photo Optimizer Pro - Open Android Studio

echo.
echo ========================================
echo   Open Android Studio
echo ========================================
echo.

cd /d %~dp0

if not exist "android" (
    echo [ERROR] Android project not found!
    echo Please run build-android.bat first
    pause
    exit /b 1
)

echo [*] Opening Android Studio...
echo.

if exist "D:\Android-studio\Android\bin\studio64.exe" (
    start "" "D:\Android-studio\Android\bin\studio64.exe" "%~dp0android"
) else if exist "C:\Program Files\Android\Android Studio\bin\studio64.exe" (
    start "" "C:\Program Files\Android\Android Studio\bin\studio64.exe" "%~dp0android"
) else (
    echo [WARNING] Android Studio not found!
    echo Please open Android Studio manually and select the 'android' folder
)

echo.
echo ========================================
echo   Build APK in Android Studio:
echo.
echo   1. Wait for Gradle sync
echo   2. Build - Build APK(s)
echo   3. APK: android\app\build\outputs\apk\debug\
echo ========================================

pause
