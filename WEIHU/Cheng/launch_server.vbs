Set WshShell = CreateObject("WScript.Shell")
WshShell.CurrentDirectory = "C:\Users\Administrator\Documents\trae_projects\WEIHU\Cheng"

strCommand = "cmd /k cd /d C:\Users\Administrator\Documents\trae_projects\WEIHU\Cheng && python -m http.server 8000"

Set oExec = WshShell.Exec(strCommand)

WScript.Echo "橙zi祝福网站服务器已启动"
WScript.Echo "访问地址: http://localhost:8000/"
WScript.Echo "按任意键退出..."

WScript.Sleep 10000