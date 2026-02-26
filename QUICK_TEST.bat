@echo off
echo ==========================================
echo System Quick Test
echo ==========================================
echo.

echo Testing Go...
go version
if %errorlevel% neq 0 (
    echo [ERROR] Go not found!
) else (
    echo [OK] Go is available
)
echo.

echo Testing npm...
npm --version
if %errorlevel% neq 0 (
    echo [ERROR] npm not found!
) else (
    echo [OK] npm is available
)
echo.

echo Testing PostgreSQL...
if exist "C:\Program Files\PostgreSQL\16\bin\psql.exe" (
    echo [OK] PostgreSQL found
) else (
    echo [ERROR] PostgreSQL not found!
)
echo.

echo Checking backend port 8080...
netstat -ano | findstr ":8080"
if %errorlevel% equ 0 (
    echo [OK] Backend is running
) else (
    echo [FAIL] Backend is NOT running
)
echo.

echo Checking frontend port 5173...
netstat -ano | findstr ":5173"
if %errorlevel% equ 0 (
    echo [OK] Frontend is running
) else (
    echo [FAIL] Frontend is NOT running
)
echo.

echo ==========================================
echo Test Complete
echo ==========================================
echo.
echo Press any key to exit...
pause >nul

