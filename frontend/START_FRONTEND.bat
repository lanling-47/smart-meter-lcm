@echo off
echo ==========================================
echo Frontend Manual Start
echo ==========================================
echo.

cd /d d:\graduate-work\software\frontend

echo Step 1: Checking backend...
curl -s http://localhost:8080/health >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] Backend is not running!
    echo Please start backend first by running:
    echo   d:\graduate-work\software\backend\START_BACKEND.bat
    echo.
    echo Do you want to continue anyway? (y/n)
    set /p continue=
    if /i not "%continue%"=="y" exit /b
)
echo.

echo Step 2: Installing dependencies (if needed)...
if not exist "node_modules" (
    echo Installing npm packages...
    npm install
) else (
    echo Dependencies already installed
)
echo.

echo Step 3: Starting frontend server...
echo.
echo ==========================================
echo Frontend will start now
echo ==========================================
echo.
echo The browser should open automatically
echo If not, visit: http://localhost:5173
echo.
echo Login credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo.
pause

npm run dev

