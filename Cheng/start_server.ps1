# 橙zi祝福网站 - 服务器启动脚本
$ErrorActionPreference = "Continue"
$workDir = "C:\Users\Administrator\Documents\trae_projects\WEIHU\Cheng"

Write-Host "========================================"
Write-Host "   橙zi祝福网站 - 服务器启动中"
Write-Host "========================================"
Write-Host ""
Write-Host "工作目录: $workDir"
Write-Host "访问地址: http://localhost:8000/"
Write-Host ""
Write-Host "按 Ctrl+C 停止服务器"
Write-Host "========================================"
Write-Host ""

Set-Location $workDir

# 尝试使用Python启动
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if ($pythonCmd) {
    Write-Host "使用Python启动服务器..."
    & python -m http.server 8000
} else {
    # 如果Python不可用，使用Node.js
    Write-Host "Python不可用，使用Node.js启动服务器..."
    $nodeCmd = Get-Command node -ErrorAction SilentlyContinue
    if ($nodeCmd) {
        & node server.js
    } else {
        Write-Host "错误: 未找到Python或Node.js"
        Write-Host "请安装Python或Node.js来启动服务器"
        Read-Host "按Enter键退出"
    }
}