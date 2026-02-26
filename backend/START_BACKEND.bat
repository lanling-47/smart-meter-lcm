@echo off
echo ==========================================
echo Backend Manual Start and Test
echo ==========================================
echo.

cd /d d:\graduate-work\software\backend

echo Step 1: Installing dependencies...
go mod tidy
echo.

echo Step 2: Testing database connection...
set PGPASSWORD=postgres
"C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -c "SELECT 'Database OK' as status;"
if %errorlevel% neq 0 (
    echo [ERROR] Database connection failed!
    echo Please make sure PostgreSQL is running.
    pause
    exit /b 1
)
echo.

echo Step 3: Starting backend server...
echo.
echo ==========================================
echo Backend will start now
echo ==========================================
echo.
echo If you see "Database connected successfully"
echo and "Server starting on http://localhost:8080"
echo then the backend is working!
echo.
echo Press Ctrl+C to stop the server
echo.
pause

go run cmd/main.go

