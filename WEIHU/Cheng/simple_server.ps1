# 橙zi祝福网站 - 简单HTTP服务器
$ErrorActionPreference = "Stop"
$port = 8000

Write-Host "========================================"
Write-Host "   橙zi祝福网站 - 服务器启动中"
Write-Host "========================================"
Write-Host ""
Write-Host "访问地址: http://localhost:$port/"
Write-Host ""

# 设置工作目录
$workDir = "C:\Users\Administrator\Documents\trae_projects\WEIHU\Cheng"
Set-Location $workDir

# 创建一个简单的HTTP监听器
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Prefixes.Add("http://127.0.0.1:$port/")

try {
    $listener.Start()
    Write-Host "服务器已启动！按Ctrl+C停止"
    Write-Host "========================================"
    Write-Host ""
    
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        # 获取请求的文件路径
        $urlPath = $request.Url.LocalPath
        if ($urlPath -eq "/") {
            $urlPath = "/index.html"
        }
        $filePath = Join-Path $workDir $urlPath.TrimStart('/')
        
        Write-Host "请求: $urlPath"
        
        if (Test-Path $filePath -PathType Leaf) {
            $content = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $content.Length
            
            # 设置正确的Content-Type
            $extension = [System.IO.Path]::GetExtension($filePath).ToLower()
            switch ($extension) {
                ".html" { $response.ContentType = "text/html; charset=utf-8" }
                ".css"  { $response.ContentType = "text/css; charset=utf-8" }
                ".js"   { $response.ContentType = "application/javascript; charset=utf-8" }
                ".json" { $response.ContentType = "application/json; charset=utf-8" }
                ".png"  { $response.ContentType = "image/png" }
                ".jpg"  { $response.ContentType = "image/jpeg" }
                ".gif"  { $response.ContentType = "image/gif" }
                ".svg"  { $response.ContentType = "image/svg+xml" }
                default { $response.ContentType = "application/octet-stream" }
            }
            
            $response.OutputStream.Write($content, 0, $content.Length)
        } else {
            $response.StatusCode = 404
            $response.StatusDescription = "Not Found"
            $message = [System.Text.Encoding]::UTF8.GetBytes("404 - File Not Found")
            $response.ContentLength64 = $message.Length
            $response.OutputStream.Write($message, 0, $message.Length)
        }
        
        $response.Close()
    }
} catch [System.OperationCanceledException] {
    # 用户按Ctrl+C
    Write-Host ""
    Write-Host "服务器正在停止..."
} finally {
    $listener.Stop()
    $listener.Close()
    Write-Host "服务器已停止"
}