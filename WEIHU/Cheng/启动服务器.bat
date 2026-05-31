@echo off
chcp 65001 >nul
title 橙zi祝福网站服务器
cd /d "%~dp0"

echo ========================================
echo    橙zi祝福网站 - 服务器启动
echo ========================================
echo.
echo 正在启动PowerShell服务器...
echo.
echo 访问地址: http://localhost:8000/
echo.
echo 按Ctrl+C停止服务器
echo ========================================
echo.

powershell -ExecutionPolicy Bypass -File quick_server.ps1

if errorlevel 1 (
    echo.
    echo 尝试另一种方式启动...
    echo.
    powershell -ExecutionPolicy Bypass -NoExit -Command "Set-Location '%~dp0'; .\quick_server.ps1"
)

pause
