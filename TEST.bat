@echo off
echo ==========================================
echo System Test - CMD Version
echo ==========================================
echo.

echo Test 1: Go Installation
go version
if %errorlevel% equ 0 (
    echo [PASS] Go is available
) else (
    echo [FAIL] Go not found
)
echo.

echo Test 2: npm Installation
npm --version
if %errorlevel% equ 0 (
    echo [PASS] npm is available
) else (
    echo [FAIL] npm not found
)
echo.

echo Test 3: PostgreSQL Database
set PGPASSWORD=postgres
"C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -c "SELECT COUNT(*) FROM meter_digital_twin;"
if %errorlevel% equ 0 (
    echo [PASS] Database connected
) else (
    echo [FAIL] Database connection failed
)
echo.

echo Test 4: Backend Port 8080
netstat -ano | find ":8080" >nul
if %errorlevel% equ 0 (
    echo [PASS] Backend is running
) else (
    echo [FAIL] Backend is not running
)
echo.

echo Test 5: Frontend Port 5173
netstat -ano | find ":5173" >nul
if %errorlevel% equ 0 (
    echo [PASS] Frontend is running
) else (
    echo [FAIL] Frontend is not running
)
echo.

echo ==========================================
echo Test Complete
echo ==========================================
echo.
pause

