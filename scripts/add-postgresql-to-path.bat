@echo off
echo ==========================================
echo Add PostgreSQL to System PATH
echo ==========================================
echo.

set PGPATH=C:\Program Files\PostgreSQL\16\bin

echo PostgreSQL Location: %PGPATH%
echo.

echo Adding to system PATH...
echo This requires administrator privileges.
echo.
echo A UAC prompt will appear, please click "Yes"
echo.

REM Use PowerShell to add to PATH with admin privileges
powershell -Command "Start-Process cmd -ArgumentList '/c setx PATH \"%PATH%;%PGPATH%\" /M' -Verb RunAs -Wait"

echo.
echo ==========================================
echo Done!
echo ==========================================
echo.
echo IMPORTANT: Close this window and open a new terminal
echo Then run: psql --version
echo.
pause
