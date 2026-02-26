@echo off
title Smart Meter LCM - Starting...
color 0A
cls

echo.
echo ========================================
echo   Smart Meter LCM System
echo   智能电表全生命周期管理系统
echo ========================================
echo.
echo Starting services...
echo.

REM 启动后端
echo [1/2] Opening Backend window...
start "Backend - Port 8080" cmd /k "title Backend Service && color 0B && cd /d d:\graduate-work\software\backend && echo. && echo ========================================== && echo   Backend Service Starting && echo ========================================== && echo. && echo Port: 8080 && echo. && go run cmd/main.go"

REM 等待3秒
ping 127.0.0.1 -n 4 >nul

REM 启动前端
echo [2/2] Opening Frontend window...
start "Frontend - Port 5173" cmd /k "title Frontend Service && color 0E && cd /d d:\graduate-work\software\frontend && echo. && echo ========================================== && echo   Frontend Service Starting && echo ========================================== && echo. && echo Port: 5173 && echo. && npm run dev"

REM 等待5秒
ping 127.0.0.1 -n 6 >nul

cls
echo.
echo ========================================
echo   Services Started!
echo ========================================
echo.
echo Two windows have been opened:
echo   1. Backend  (Blue)  - Port 8080
echo   2. Frontend (Yellow) - Port 5173
echo.
echo Please wait 10-15 seconds for services to start.
echo.
echo Then visit: http://localhost:5173
echo.
echo Login:
echo   Username: admin
echo   Password: admin123
echo.
echo ========================================
echo.
echo Press any key to open browser...
pause >nul

start http://localhost:5173

echo.
echo Browser opened!
echo.
echo You can close this window now.
echo The other 2 windows will keep running.
echo.
echo Press any key to exit...
pause >nul

