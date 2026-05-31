# 最简单的HTTP服务器
$ErrorActionPreference = "Stop"
$port = 8000

Write-Host "========================================"
Write-Host "   橙zi祝福网站 - 服务器启动"
Write-Host "========================================"
Write-Host ""
Write-Host "访问地址: http://localhost:$port/"
Write-Host "按Ctrl+C停止服务器"
Write-Host ""
Write-Host "正在启动..."
Write-Host ""

$workDir = "C:\Users\Administrator\Documents\trae_projects\WEIHU\Cheng"
Set-Location $workDir

try {
    # 使用.NET创建HTTP监听器
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add("http://+:$port/")
    $listener.Start()
    
    Write-Host "✅ 服务器启动成功！"
    Write-Host "========================================"
    Write-Host ""
    
    while ($listener.IsListening) {
        try {
            $context = $listener.GetContext()
            $request = $context.Request
            $response = $context.Response
            
            # 获取文件路径
            $urlPath = $request.Url.LocalPath
            if ($urlPath -eq "/" -or $urlPath -eq "") {
                $urlPath = "/index.html"
            }
            
            $filePath = Join-Path $workDir $urlPath.TrimStart('/')
            
            Write-Host "[$(Get-Date -Format 'HH:mm:ss')] 访问: $urlPath"
            
            if (Test-Path $filePath -PathType Leaf) {
                # 读取文件内容
                $fileBytes = [System.IO.File]::ReadAllBytes($filePath)
                $response.ContentLength64 = $fileBytes.Length
                
                # 设置Content-Type
                $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
                switch ($ext) {
                    ".html" { $response.ContentType = "text/html; charset=utf-8" }
                    ".css"  { $response.ContentType = "text/css; charset=utf-8" }
                    ".js"   { $response.ContentType = "application/javascript; charset=utf-8" }
                    default { $response.ContentType = "text/plain" }
                }
                
                # 发送内容
                $response.OutputStream.Write($fileBytes, 0, $fileBytes.Length)
                $response.StatusCode = 200
            } else {
                # 文件不存在，返回404
                $notFound = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found - 文件不存在")
                $response.ContentLength64 = $notFound.Length
                $response.StatusCode = 404
                $response.OutputStream.Write($notFound, 0, $notFound.Length)
            }
            
            $response.Close()
        } catch {
            Write-Host "⚠️  请求出错: $($_.Exception.Message)" -ForegroundColor Yellow
            if ($response) {
                try {
                    $response.StatusCode = 500
                    $response.Close()
                } catch {}
            }
        }
    }
} catch [System.OperationCanceledException] {
    Write-Host ""
    Write-Host "👋 服务器正在停止..."
} catch {
    Write-Host "❌ 错误: $($_.Exception.Message)" -ForegroundColor Red
} finally {
    if ($listener -and $listener.IsListening) {
        $listener.Stop()
    }
    if ($listener) {
        $listener.Close()
    }
    Write-Host "👋 服务器已停止"
}
