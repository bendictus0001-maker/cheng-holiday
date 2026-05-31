@echo off
chcp 65001 >nul
title 橙zi祝福网站服务器
cd /d "%~dp0"
echo ========================================
echo    橙zi祝福网站 - 服务器启动中
echo ========================================
echo.
echo 正在启动HTTP服务器...
echo 访问地址: http://localhost:8000/
echo.
echo 按 Ctrl+C 停止服务器
echo ========================================
echo.
python -m http.server 8000
if errorlevel 1 (
    echo.
    echo Python未找到，尝试使用Node.js...
    echo.
    node server.js
)
pause