@echo off
chcp 65001 >nul
echo ==========================================
echo Smart Meter LCM - Database Initialization
echo (No psql required)
echo ==========================================
echo.

cd /d d:\graduate-work\software

echo Initializing database using .NET driver...
echo.

powershell -ExecutionPolicy Bypass -File ".\scripts\init-db-no-psql.ps1"

echo.
pause


