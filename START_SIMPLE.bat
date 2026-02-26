@echo off
chcp 65001 >nul
cls

echo ==========================================
echo Smart Meter LCM System - Simple Start
echo ==========================================
echo.

REM 检查当前目录
if not exist "backend" (
    echo [ERROR] Cannot find backend folder!
    echo.
    echo Please make sure this file is in: d:\graduate-work\software
    echo Current location: %CD%
    echo.
    pause
    exit /b 1
)

echo This script will open 2 windows:
echo   1. Backend window (port 8080)
echo   2. Frontend window (port 5173)
echo.
echo Please DO NOT close these windows!
echo.
pause

echo.
echo [1/2] Starting Backend...
start "Backend - Port 8080" cmd /k "cd /d %~dp0backend && echo ========================================== && echo Backend Service && echo ========================================== && echo. && echo Starting on http://localhost:8080 && echo Please wait... && echo. && go run cmd/main.go"

echo Waiting 5 seconds for backend to start...
timeout /t 5 /nobreak >nul

echo.
echo [2/2] Starting Frontend...
start "Frontend - Port 5173" cmd /k "cd /d %~dp0frontend && echo ========================================== && echo Frontend Service && echo ========================================== && echo. && echo Starting on http://localhost:5173 && echo Please wait... && echo. && npm run dev"

echo Waiting 5 seconds for frontend to start...
timeout /t 5 /nobreak >nul

echo.
echo ==========================================
echo Services Started!
echo ==========================================
echo.
echo Backend:  http://localhost:8080
echo Frontend: http://localhost:5173
echo.
echo Please wait 10-15 seconds for services to fully start.
echo Then open your browser and visit: http://localhost:5173
echo.
echo Login credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo.
echo Press any key to open browser...
pause >nul

start http://localhost:5173

echo.
echo Browser opened. You can close this window now.
echo The backend and frontend windows will keep running.
echo.
pause

