@echo off
title Photo Optimizer Pro - Install Dependencies

echo.
echo ========================================
echo   Install Dependencies
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js not found!
    echo.
    echo Please install Node.js: https://nodejs.org/
    pause
    exit /b 1
)

echo [OK] Node.js installed
node -v
echo.

where npm >nul 2>nul
if errorlevel 1 (
    echo [ERROR] npm not found!
    pause
    exit /b 1
)

echo [OK] npm installed
npm -v
echo.

cd /d %~dp0

echo [*] Installing dependencies...
echo.

npm config set registry https://registry.npmmirror.com
npm install

if errorlevel 1 (
    echo.
    echo [ERROR] Installation failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Installation Complete!
echo.
echo   Next: Run build-android.bat
echo ========================================

pause
