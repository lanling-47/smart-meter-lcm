@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ==========================================
echo Smart Meter LCM - Diagnostic Check
echo ==========================================
echo.

REM 检查是否在正确的目录
if not exist "backend" (
    echo [ERROR] Cannot find backend folder!
    echo Please make sure you are running this from: d:\graduate-work\software
    echo.
    echo Current directory: %CD%
    echo.
    pause
    exit /b 1
)

echo [1] Checking Backend Port 8080...
netstat -ano | findstr ":8080" >nul 2>&1
if !errorlevel! equ 0 (
    echo [OK] Backend is running on port 8080
) else (
    echo [FAIL] Backend is NOT running on port 8080
    echo.
    echo Trying to start backend...
    start "Backend - Port 8080" cmd /k "cd /d %~dp0backend && echo Starting backend... && go run cmd/main.go"
    echo Backend window opened. Please check it for any errors.
    timeout /t 5 /nobreak >nul
)
echo.

echo [2] Checking Frontend Port 5173...
netstat -ano | findstr ":5173" >nul 2>&1
if !errorlevel! equ 0 (
    echo [OK] Frontend is running on port 5173
) else (
    echo [FAIL] Frontend is NOT running on port 5173
    echo.
    echo Trying to start frontend...
    start "Frontend - Port 5173" cmd /k "cd /d %~dp0frontend && echo Starting frontend... && npm run dev"
    echo Frontend window opened. Please check it for any errors.
    timeout /t 5 /nobreak >nul
)
echo.

echo [3] Testing Backend API...
echo Waiting for backend to be ready...
timeout /t 5 /nobreak >nul

where curl >nul 2>&1
if !errorlevel! equ 0 (
    curl -s http://localhost:8080/health 2>nul
    if !errorlevel! equ 0 (
        echo.
        echo [OK] Backend API is responding
    ) else (
        echo.
        echo [FAIL] Backend API is not responding
        echo Please check the backend window for errors
    )
) else (
    echo [SKIP] curl not found, skipping API test
)
echo.

echo [4] Testing Database Connection...
if exist "C:\Program Files\PostgreSQL\16\bin\psql.exe" (
    set PGPASSWORD=postgres
    "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -c "SELECT COUNT(*) as meter_count FROM meter_digital_twin;" 2>nul
    if !errorlevel! equ 0 (
        echo [OK] Database is connected
    ) else (
        echo [FAIL] Database connection failed
        echo Please make sure PostgreSQL service is running
    )
) else (
    echo [SKIP] PostgreSQL not found at default location
)
echo.

echo ==========================================
echo Diagnostic Complete
echo ==========================================
echo.
echo Next steps:
echo 1. Check the backend window for "Server starting on :8080"
echo 2. Check the frontend window for "Local: http://localhost:5173"
echo 3. Open browser and visit: http://localhost:5173
echo 4. Login with: admin / admin123
echo.
echo Press any key to exit...
pause >nul
