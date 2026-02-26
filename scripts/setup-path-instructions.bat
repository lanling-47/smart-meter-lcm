@echo off
echo ==========================================
echo Quick Setup - Add PostgreSQL to PATH
echo ==========================================
echo.

REM Method 1: Using setx (requires admin)
echo Method 1: Using setx command
echo.
echo Please run this command in a NEW PowerShell window (as Administrator):
echo.
echo [Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\Program Files\PostgreSQL\16\bin", "Machine")
echo.
echo.

REM Method 2: Manual instructions
echo Method 2: Manual setup (if Method 1 doesn't work)
echo.
echo 1. Press Win + R
echo 2. Type: sysdm.cpl
echo 3. Click "Advanced" tab
echo 4. Click "Environment Variables"
echo 5. In "System variables", find "Path" and double-click
echo 6. Click "New"
echo 7. Enter: C:\Program Files\PostgreSQL\16\bin
echo 8. Click OK to save
echo 9. Close all terminals and open a new one
echo.
echo.

REM Method 3: Quick test
echo Method 3: Test if already working
echo.
"C:\Program Files\PostgreSQL\16\bin\psql.exe" --version
if %errorlevel%==0 (
    echo.
    echo PostgreSQL is working! Now adding to PATH...
    echo.
    
    REM Try to add using reg command
    echo Adding to PATH using registry...
    for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path') do set CURRENT_PATH=%%b
    
    echo Current PATH retrieved
    echo.
    echo To add PostgreSQL, run this in PowerShell as Administrator:
    echo.
    echo $path = [Environment]::GetEnvironmentVariable("Path", "Machine")
    echo [Environment]::SetEnvironmentVariable("Path", "$path;C:\Program Files\PostgreSQL\16\bin", "Machine")
    echo.
)

echo.
echo ==========================================
echo.
pause


