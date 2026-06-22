@echo off
chcp 65001 >nul
echo 正在启动服务器...

:: 启动上商易 SaaS 服务（端口 8081）
start /min "上商易SaaS" python -m http.server 8081 --directory "c:\Users\gd\OneDrive\桌面\作品集\上商易SaaS\dist"

:: 等待 1 秒
timeout /t 1 >nul

:: 启动作品集服务（端口 8080）
start /min "作品集" python -m http.server 8080 --directory "c:\Users\gd\OneDrive\桌面\作品集\index"

:: 等待 1 秒
timeout /t 1 >nul

:: 打开浏览器
start "" "http://localhost:8080"

echo 服务已启动，浏览器即将打开。
echo 关闭此窗口将停止所有服务。
pause
