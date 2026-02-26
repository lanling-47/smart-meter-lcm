@echo off
echo ==========================================
echo Database Initialization - LCM System
echo ==========================================
echo.

cd /d d:\graduate-work\software

echo Initializing database...
echo.

C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -ExecutionPolicy Bypass -Command "& { $env:PGPASSWORD='postgres'; psql -h localhost -p 5432 -U postgres -d postgres -c 'DROP DATABASE IF EXISTS smart_meter_lcm;'; psql -h localhost -p 5432 -U postgres -d postgres -c 'CREATE DATABASE smart_meter_lcm;'; psql -h localhost -p 5432 -U postgres -d smart_meter_lcm -f database/migrations/001_init_schema.sql; psql -h localhost -p 5432 -U postgres -d smart_meter_lcm -f database/migrations/002_lcm_schema.sql; psql -h localhost -p 5432 -U postgres -d smart_meter_lcm -f database/seeds/001_seed_data.sql; psql -h localhost -p 5432 -U postgres -d smart_meter_lcm -f database/seeds/002_lcm_seed_data.sql; Write-Host 'Database initialized successfully!' -ForegroundColor Green }"

echo.
pause
