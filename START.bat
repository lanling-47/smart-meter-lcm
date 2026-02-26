@echo off
echo ==========================================
echo Smart Meter LCM System - Starting
echo ==========================================
echo.

echo [1/2] Starting Backend Service...
start "Backend - Port 8080" cmd /k "cd /d d:\graduate-work\software\backend && echo Backend starting on http://localhost:8080 && go run cmd/main.go"

timeout /t 3 /nobreak >nul

echo [2/2] Starting Frontend Service...
start "Frontend - Port 5173" cmd /k "cd /d d:\graduate-work\software\frontend && echo Frontend starting on http://localhost:5173 && npm run dev"

timeout /t 3 /nobreak >nul

echo.
echo ==========================================
echo Services Started!
echo ==========================================
echo.
echo Backend:  http://localhost:8080
echo Frontend: http://localhost:5173
echo.
echo Please wait 10-15 seconds for services to fully start
echo Then open browser and visit: http://localhost:5173
echo.
echo Login Credentials:
echo   Username: admin
echo   Password: admin123
echo.
pause
