@echo off
title LCM System Start
cls

echo Starting Smart Meter LCM System...
echo.

echo [1/2] Starting Backend (Port 8080)...
start "Backend-8080" cmd /k "cd /d d:\graduate-work\software\backend && go run cmd/main.go"

timeout /t 5 /nobreak >nul

echo [2/2] Starting Frontend (Port 5173)...
start "Frontend-5173" cmd /k "cd /d d:\graduate-work\software\frontend && npm run dev"

timeout /t 5 /nobreak >nul

cls
echo.
echo ============================================================
echo   System Started!
echo ============================================================
echo.
echo   Backend:  http://localhost:8080
echo   Frontend: http://localhost:5173
echo.
echo   Login:
echo     Username: admin
echo     Password: admin123
echo.
echo   2 windows opened (DO NOT CLOSE):
echo   - Backend window
echo   - Frontend window
echo.
echo ============================================================
echo.

pause

start http://localhost:5173

echo.
echo Browser opened!
echo You can close this window now.
echo.
pause

