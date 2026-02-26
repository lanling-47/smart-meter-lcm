@echo off
title 智能电表LCM系统启动
color 0A
cls

echo.
echo ============================================================
echo   智能电表LCM系统 - 快速启动
echo ============================================================
echo.

REM 直接启动，不做复杂检测
echo 正在启动服务...
echo.

REM 启动后端
echo [1/2] 启动后端服务 (端口 8080)...
start "后端服务" cmd /k "title 后端-8080 && color 0B && cd /d d:\graduate-work\software\backend && go run cmd/main.go"

REM 等待5秒
echo 等待后端启动...
ping 127.0.0.1 -n 6 >nul

REM 启动前端
echo [2/2] 启动前端服务 (端口 5173)...
start "前端服务" cmd /k "title 前端-5173 && color 0E && cd /d d:\graduate-work\software\frontend && npm run dev"

REM 等待5秒
echo 等待前端启动...
ping 127.0.0.1 -n 6 >nul

cls
echo.
echo ============================================================
echo   启动完成！
echo ============================================================
echo.
echo   后端: http://localhost:8080
echo   前端: http://localhost:5173
echo.
echo   登录账号:
echo     用户名: admin
echo     密码: admin123
echo.
echo   已打开2个窗口:
echo   - 蓝色窗口 = 后端服务 (不要关闭)
echo   - 黄色窗口 = 前端服务 (不要关闭)
echo.
echo ============================================================
echo.

set /p open="按回车打开浏览器..."

start http://localhost:5173

echo.
echo 浏览器已打开！
echo 本窗口可以关闭。
echo.
pause

