@echo off
title Clean and Restart System
cls

echo.
echo ============================================================
echo   Cleaning ports and restarting system...
echo ============================================================
echo.

echo [Step 1/4] Killing processes on port 5173...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":5173"') do (
    taskkill /F /PID %%a >nul 2>&1
)
echo Done.
echo.

echo [Step 2/4] Killing processes on port 8080...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8080"') do (
    taskkill /F /PID %%a >nul 2>&1
)
echo Done.
echo.

timeout /t 2 /nobreak >nul

echo [Step 3/4] Starting Backend (Port 8080)...
start "Backend-8080" cmd /k "cd /d d:\graduate-work\software\backend && go run cmd/main.go"

timeout /t 8 /nobreak >nul

echo [Step 4/4] Starting Frontend (Port 5173)...
start "Frontend-5173" cmd /k "cd /d d:\graduate-work\software\frontend && npm run dev"

timeout /t 5 /nobreak >nul

cls
echo.
echo ============================================================
echo   System Restarted Successfully!
echo ============================================================
echo.
echo   Backend:  http://localhost:8080
echo   Frontend: http://localhost:5173
echo.
echo   Login: admin / admin123
echo.
echo   2 windows opened - DO NOT CLOSE them
echo.
echo ============================================================
echo.

pause

start http://localhost:5173

echo.
echo Browser opened!
echo.
pause

