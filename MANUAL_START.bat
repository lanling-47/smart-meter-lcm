@echo off
echo ==========================================
echo Smart Meter LCM System - Manual Start
echo ==========================================
echo.

echo Step 1: Initialize Database
echo ----------------------------
echo.
set /p init_db="Do you want to initialize database? (y/n): "
if /i "%init_db%"=="y" (
    echo Initializing database...
    "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "DROP DATABASE IF EXISTS smart_meter_lcm"
    "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "CREATE DATABASE smart_meter_lcm"
    "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\migrations\001_init_schema.sql"
    "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\migrations\002_lcm_schema.sql"
    "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\seeds\002_lcm_seed_data.sql"
    echo Database initialized!
    echo.
)

echo Step 2: Start Backend
echo ----------------------------
echo.
echo Please open a NEW terminal window and run:
echo   cd d:\graduate-work\software\backend
echo   go run cmd/main.go
echo.
echo Backend will run on: http://localhost:8080
echo.
pause

echo Step 3: Start Frontend
echo ----------------------------
echo.
echo Please open ANOTHER NEW terminal window and run:
echo   cd d:\graduate-work\software\frontend
echo   npm run dev
echo.
echo Frontend will run on: http://localhost:5173
echo.
pause

echo ==========================================
echo System Ready!
echo ==========================================
echo.
echo Access the system at: http://localhost:5173
echo.
echo Login credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press any key to exit...
pause >nul

