@echo off
echo ==========================================
echo PostgreSQL Installation Checker
echo ==========================================
echo.
echo Checking PostgreSQL installation...
echo.

REM Check PostgreSQL 17
if exist "C:\Program Files\PostgreSQL\17\bin\psql.exe" (
    echo [OK] PostgreSQL 17 found!
    echo Location: C:\Program Files\PostgreSQL\17\bin
    goto :found
)

REM Check PostgreSQL 16
if exist "C:\Program Files\PostgreSQL\16\bin\psql.exe" (
    echo [OK] PostgreSQL 16 found!
    echo Location: C:\Program Files\PostgreSQL\16\bin
    goto :found
)

REM Check PostgreSQL 15
if exist "C:\Program Files\PostgreSQL\15\bin\psql.exe" (
    echo [OK] PostgreSQL 15 found!
    echo Location: C:\Program Files\PostgreSQL\15\bin
    goto :found
)

REM Check PostgreSQL 14
if exist "C:\Program Files\PostgreSQL\14\bin\psql.exe" (
    echo [OK] PostgreSQL 14 found!
    echo Location: C:\Program Files\PostgreSQL\14\bin
    goto :found
)

REM Not found
echo [ERROR] PostgreSQL not found!
echo.
echo PostgreSQL is not installed in the default location.
echo.
echo Please install PostgreSQL:
echo   Option 1: winget install PostgreSQL.PostgreSQL.16
echo   Option 2: Download from https://www.postgresql.org/download/windows/
echo.
echo Press any key to exit...
pause >nul
exit /b 1

:found
echo.
echo Checking if psql is in PATH...
psql --version >nul 2>&1
if %errorlevel%==0 (
    echo [OK] psql is already in PATH!
    echo.
    psql --version
    echo.
    echo PostgreSQL is ready to use!
    echo.
    echo Next step: Initialize database
    echo   Run: .\scripts\init-db.bat
    echo.
) else (
    echo [WARNING] psql is NOT in PATH
    echo.
    echo To add PostgreSQL to PATH:
    echo   1. Run: .\scripts\add-postgresql-to-path.bat
    echo   2. Or manually add to system PATH
    echo.
)

echo.
echo Press any key to exit...
pause >nul
