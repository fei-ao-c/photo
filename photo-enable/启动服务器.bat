@echo off
chcp 65001 >nul
title Photo Optimizer Pro - 本地服务器
echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║         Photo Optimizer Pro - 本地服务器                  ║
echo ╠══════════════════════════════════════════════════════════╣
echo ║  正在启动服务器...                                       ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
python server.py
pause
