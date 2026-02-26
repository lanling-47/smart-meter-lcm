@echo off
chcp 65001 >nul
echo ==================================================
echo Environment Check and Installation
echo ==================================================
echo.

echo Checking required software...
echo.

REM Check Go
echo [1/4] Checking Go...
go version >nul 2>&1
if %errorlevel%==0 (
    go version
    echo [OK] Go is installed
) else (
    echo [ERROR] Go is NOT installed
    echo.
    echo To install Go:
    echo   winget install GoLang.Go
    echo   Or visit: https://golang.org/dl/
)
echo.

REM Check Node.js
echo [2/4] Checking Node.js...
node --version >nul 2>&1
if %errorlevel%==0 (
    node --version
    echo [OK] Node.js is installed
) else (
    echo [ERROR] Node.js is NOT installed
    echo.
    echo To install Node.js:
    echo   winget install OpenJS.NodeJS
)
echo.

REM Check npm
echo [3/4] Checking npm...
npm --version >nul 2>&1
if %errorlevel%==0 (
    npm --version
    echo [OK] npm is installed
) else (
    echo [ERROR] npm is NOT installed
)
echo.

REM Check PostgreSQL
echo [4/4] Checking PostgreSQL...
psql --version >nul 2>&1
if %errorlevel%==0 (
    psql --version
    echo [OK] PostgreSQL is installed
) else (
    echo [ERROR] PostgreSQL is NOT installed or not in PATH
    echo.
    echo To install PostgreSQL:
    echo   winget install PostgreSQL.PostgreSQL.16
    echo   Then run: scripts\add-postgresql-to-path.bat
)
echo.

echo ==================================================
echo Summary
echo ==================================================
echo.

set MISSING=0

go version >nul 2>&1
if %errorlevel% neq 0 set /a MISSING+=1

node --version >nul 2>&1
if %errorlevel% neq 0 set /a MISSING+=1

npm --version >nul 2>&1
if %errorlevel% neq 0 set /a MISSING+=1

psql --version >nul 2>&1
if %errorlevel% neq 0 set /a MISSING+=1

if %MISSING%==0 (
    echo [OK] All required software is installed!
    echo.
    echo Next steps:
    echo   1. Run: scripts\init-db.bat
    echo   2. Run: START.bat
    echo   3. Select option 5 to start all services
) else (
    echo [WARNING] %MISSING% software package(s) missing
    echo.
    echo Please install missing software first.
    echo.
    echo Quick install command (run in PowerShell as Administrator^):
    echo   winget install GoLang.Go
    echo   winget install OpenJS.NodeJS
    echo   winget install PostgreSQL.PostgreSQL.16
)

echo.
echo ==================================================
echo.
pause


