@echo off
echo ==========================================
echo Environment Setup - One-Click Install
echo ==========================================
echo.
echo This script will install all required dependencies:
echo   - Go 1.21+
echo   - Node.js 18+
echo   - PostgreSQL 16+
echo.
echo Please run this script as Administrator!
echo.
pause

echo.
echo [1/3] Installing Go...
winget install GoLang.Go
if %errorlevel% neq 0 (
    echo Failed to install Go
    pause
    exit /b 1
)

echo.
echo [2/3] Installing Node.js...
winget install OpenJS.NodeJS
if %errorlevel% neq 0 (
    echo Failed to install Node.js
    pause
    exit /b 1
)

echo.
echo [3/3] Installing PostgreSQL...
winget install PostgreSQL.PostgreSQL.16
if %errorlevel% neq 0 (
    echo Failed to install PostgreSQL
    pause
    exit /b 1
)

echo.
echo ==========================================
echo Installation Complete!
echo ==========================================
echo.
echo Next steps:
echo   1. Close ALL terminal windows
echo   2. Open a new terminal
echo   3. Run: scripts\setup-environment.bat
echo.
pause


