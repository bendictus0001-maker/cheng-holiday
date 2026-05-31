$port = 8000
$workDir = "C:\Users\Administrator\Documents\trae_projects\WEIHU\Cheng"
Set-Location $workDir
Write-Host "========================================"
Write-Host "   橙zi祝福网站 - 服务器启动"
Write-Host "========================================"
Write-Host ""
Write-Host "访问地址: http://localhost:$port/"
Write-Host "按Ctrl+C停止服务器"
Write-Host ""

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Prefixes.Add("http://127.0.0.1:$port/")

try {
    $listener.Start()
    Write-Host "✅ 服务器启动成功！"
    Write-Host "========================================"
    Write-Host ""
    
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        $urlPath = $request.Url.LocalPath
        if ($urlPath -eq "/" -or $urlPath -eq "") {
            $urlPath = "/index.html"
        }
        
        $filePath = Join-Path $workDir $urlPath.TrimStart('/')
        
        $timestamp = Get-Date -Format 'HH:mm:ss'
        Write-Host "[$timestamp] $urlPath"
        
        if (Test-Path $filePath -PathType Leaf) {
            $content = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $content.Length
            
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
            switch ($ext) {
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
            $response.StatusCode = 200
        } else {
            $response.StatusCode = 404
            $response.StatusDescription = "Not Found"
            $message = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found - 页面不存在")
            $response.ContentLength64 = $message.Length
            $response.OutputStream.Write($message, 0, $message.Length)
        }
        
        $response.Close()
    }
} catch [System.OperationCanceledException] {
    Write-Host ""
    Write-Host "👋 服务器正在停止..."
} finally {
    if ($listener -and $listener.IsListening) {
        $listener.Stop()
    }
    if ($listener) {
        $listener.Close()
    }
    Write-Host "👋 服务器已停止"
}
