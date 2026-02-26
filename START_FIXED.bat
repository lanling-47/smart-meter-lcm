@echo off
echo ==========================================
echo Smart Meter LCM System - Starting
echo ==========================================
echo.

REM 检查后端是否已在运行
echo Checking if backend is already running...
netstat -ano | findstr ":8080" >nul
if %errorlevel% equ 0 (
    echo Backend is already running on port 8080
    echo Skipping backend startup...
) else (
    echo Starting Backend Service...
    start "Backend - Port 8080" cmd /k "cd /d d:\graduate-work\software\backend && echo ========================================== && echo Backend Service && echo ========================================== && echo. && echo Starting on http://localhost:8080 && echo. && go run cmd/main.go"
    
    echo Waiting for backend to start...
    timeout /t 5 /nobreak >nul
    
    REM 验证后端是否启动成功
    :check_backend
    netstat -ano | findstr ":8080" >nul
    if %errorlevel% neq 0 (
        echo Backend not ready yet, waiting...
        timeout /t 2 /nobreak >nul
        goto check_backend
    )
    echo Backend started successfully!
)
echo.

REM 检查前端是否已在运行
echo Checking if frontend is already running...
netstat -ano | findstr ":5173" >nul
if %errorlevel% equ 0 (
    echo Frontend is already running on port 5173
    echo Skipping frontend startup...
) else (
    echo Starting Frontend Service...
    start "Frontend - Port 5173" cmd /k "cd /d d:\graduate-work\software\frontend && echo ========================================== && echo Frontend Service && echo ========================================== && echo. && echo Starting on http://localhost:5173 && echo. && npm run dev"
    
    echo Waiting for frontend to start...
    timeout /t 5 /nobreak >nul
)
echo.

echo ==========================================
echo Services Started!
echo ==========================================
echo.
echo Backend:  http://localhost:8080
echo Frontend: http://localhost:5173
echo.
echo Testing backend connection...
timeout /t 3 /nobreak >nul
curl -s http://localhost:8080/health
echo.
echo.
echo ==========================================
echo Ready to Use!
echo ==========================================
echo.
echo Open your browser and visit: http://localhost:5173
echo.
echo Login Credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press any key to open browser...
pause >nul
start http://localhost:5173

