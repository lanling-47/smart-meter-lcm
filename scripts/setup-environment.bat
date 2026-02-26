@echo off
echo ==========================================
echo Environment Setup
echo ==========================================
echo.

echo Configuring Go proxy...
go env -w GOPROXY=https://goproxy.cn,direct
go env -w GO111MODULE=on

echo.
echo Configuring npm registry...
call npm config set registry https://registry.npmmirror.com

echo.
echo Installing backend dependencies...
cd /d d:\graduate-work\software\backend
go mod download
go mod tidy

echo.
echo Installing frontend dependencies...
cd ..\frontend
call npm install

echo.
echo ==========================================
echo Setup Complete!
echo ==========================================
echo.
echo Next steps:
echo   1. Run: scripts\init-db.bat (initialize database)
echo   2. Run: START.bat (start the system)
echo.
pause


