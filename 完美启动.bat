@echo off
chcp 65001 >nul
title 智能电表LCM系统 - 完整启动
color 0A
cls

echo.
echo ============================================================
echo   智能电表全生命周期管理系统 (LCM)
echo   Smart Meter Lifecycle Management System
echo ============================================================
echo.
echo   版本: 1.0.0
echo   作者: Graduate Work Project
echo   日期: 2026-02-22
echo.
echo ============================================================
echo.

REM 检查当前目录
if not exist "backend" (
    echo [错误] 找不到backend文件夹！
    echo.
    echo 请确保在正确的目录运行此脚本：
    echo d:\graduate-work\software
    echo.
    echo 当前目录：%CD%
    echo.
    pause
    exit /b 1
)

echo [步骤 1/6] 检查系统环境
echo ============================================================
echo.

REM 检查Go
echo 检查 Go...
go version >nul 2>&1
if %errorlevel% neq 0 (
    echo [失败] Go 未安装或不在PATH中
    echo 请安装 Go 或使用完整路径运行
    echo.
    pause
    exit /b 1
) else (
    go version
    echo [成功] Go 可用
)
echo.

REM 检查npm
echo 检查 npm...
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [失败] npm 未安装或不在PATH中
    echo 请安装 Node.js 或使用完整路径运行
    echo.
    pause
    exit /b 1
) else (
    npm --version
    echo [成功] npm 可用
)
echo.

REM 检查PostgreSQL
echo 检查 PostgreSQL...
if exist "C:\Program Files\PostgreSQL\16\bin\psql.exe" (
    echo [成功] PostgreSQL 已安装
) else (
    echo [警告] PostgreSQL 未找到，可能影响数据库连接
)
echo.

echo [步骤 2/6] 检查数据库
echo ============================================================
echo.

set PGPASSWORD=postgres
"C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -c "SELECT COUNT(*) as meter_count FROM meter_digital_twin;" 2>nul
if %errorlevel% equ 0 (
    echo [成功] 数据库连接正常，数据已就绪
) else (
    echo [警告] 数据库连接失败或数据未初始化
    echo.
    set /p init_db="是否现在初始化数据库？(y/n): "
    if /i "!init_db!"=="y" (
        echo.
        echo 正在初始化数据库...
        "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "DROP DATABASE IF EXISTS smart_meter_lcm;" 2>nul
        "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "CREATE DATABASE smart_meter_lcm;"
        "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\migrations\001_init_schema.sql" >nul
        "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\migrations\002_lcm_schema.sql" >nul
        "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\seeds\002_lcm_seed_data.sql" >nul
        echo [成功] 数据库初始化完成
    )
)
echo.

echo [步骤 3/6] 检查端口占用
echo ============================================================
echo.

REM 检查8080端口
netstat -ano | findstr ":8080" >nul 2>&1
if %errorlevel% equ 0 (
    echo [警告] 端口 8080 已被占用
    echo.
    set /p kill_8080="是否结束占用进程？(y/n): "
    if /i "!kill_8080!"=="y" (
        for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8080"') do (
            taskkill /F /PID %%a >nul 2>&1
        )
        echo [成功] 已释放端口 8080
    )
) else (
    echo [成功] 端口 8080 可用
)
echo.

REM 检查5173端口
netstat -ano | findstr ":5173" >nul 2>&1
if %errorlevel% equ 0 (
    echo [警告] 端口 5173 已被占用
    echo.
    set /p kill_5173="是否结束占用进程？(y/n): "
    if /i "!kill_5173!"=="y" (
        for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":5173"') do (
            taskkill /F /PID %%a >nul 2>&1
        )
        echo [成功] 已释放端口 5173
    )
) else (
    echo [成功] 端口 5173 可用
)
echo.

echo [步骤 4/6] 启动后端服务
echo ============================================================
echo.

echo 正在启动后端服务...
start "智能电表LCM - 后端服务" cmd /k "title 后端服务 - Port 8080 && color 0B && cd /d %~dp0backend && echo. && echo ========================================== && echo   后端服务启动中... && echo ========================================== && echo. && echo 端口: 8080 && echo 数据库: smart_meter_lcm && echo. && go run cmd/main.go"

echo 等待后端启动...
timeout /t 8 /nobreak >nul

REM 验证后端是否启动成功
set backend_ready=0
for /L %%i in (1,1,10) do (
    netstat -ano | findstr ":8080" >nul 2>&1
    if !errorlevel! equ 0 (
        set backend_ready=1
        goto backend_ok
    )
    timeout /t 1 /nobreak >nul
)

:backend_ok
if %backend_ready% equ 1 (
    echo [成功] 后端服务已启动
) else (
    echo [警告] 后端服务可能未成功启动，请检查后端窗口
)
echo.

echo [步骤 5/6] 启动前端服务
echo ============================================================
echo.

echo 正在启动前端服务...
start "智能电表LCM - 前端服务" cmd /k "title 前端服务 - Port 5173 && color 0E && cd /d %~dp0frontend && echo. && echo ========================================== && echo   前端服务启动中... && echo ========================================== && echo. && echo 端口: 5173 && echo 后端: http://localhost:8080 && echo. && npm run dev"

echo 等待前端启动...
timeout /t 8 /nobreak >nul

REM 验证前端是否启动成功
set frontend_ready=0
for /L %%i in (1,1,10) do (
    netstat -ano | findstr ":5173" >nul 2>&1
    if !errorlevel! equ 0 (
        set frontend_ready=1
        goto frontend_ok
    )
    timeout /t 1 /nobreak >nul
)

:frontend_ok
if %frontend_ready% equ 1 (
    echo [成功] 前端服务已启动
) else (
    echo [警告] 前端服务可能未成功启动，请检查前端窗口
)
echo.

echo [步骤 6/6] 系统测试
echo ============================================================
echo.

REM 测试后端API
echo 测试后端 API...
timeout /t 3 /nobreak >nul

where curl >nul 2>&1
if %errorlevel% equ 0 (
    curl -s http://localhost:8080/health >nul 2>&1
    if !errorlevel! equ 0 (
        echo [成功] 后端 API 响应正常
        curl -s http://localhost:8080/health
    ) else (
        echo [警告] 后端 API 未响应
    )
) else (
    echo [跳过] curl 未安装，无法测试 API
)
echo.

cls
echo.
echo ============================================================
echo   系统启动完成！
echo ============================================================
echo.
echo   后端服务: http://localhost:8080
echo   前端服务: http://localhost:5173
echo.
echo   已打开的窗口:
echo   - 蓝色窗口: 后端服务 (请保持打开)
echo   - 黄色窗口: 前端服务 (请保持打开)
echo.
echo ============================================================
echo   访问系统
echo ============================================================
echo.
echo   1. 浏览器访问: http://localhost:5173
echo   2. 登录账号:
echo      用户名: admin
echo      密码: admin123
echo.
echo   3. 系统功能:
echo      - LCM仪表盘: 查看统计数据
echo      - 数字孪生体: 查看8个测试电表
echo      - RUL预警: 查看预警信息
echo      - 维护决策: 查看维护记录
echo.
echo ============================================================
echo   测试数据
echo ============================================================
echo.
echo   系统已预置 8 个不同状态的电表:
echo   - DT-2024-001: 健康度 98.5%%, RUL 3285天 (正常)
echo   - DT-2024-002: 健康度 97.2%%, RUL 3250天 (正常)
echo   - DT-2023-015: 健康度 75.3%%, RUL 520天  (关注)
echo   - DT-2022-088: 健康度 68.9%%, RUL 365天  (关注)
echo   - DT-2021-156: 健康度 52.1%%, RUL 120天  (严重)
echo   - DT-2020-234: 健康度 48.7%%, RUL 75天   (严重)
echo   - DT-2014-567: 健康度 82.5%%, RUL 1825天 (超期但健康)
echo   - DT-2025-003: 健康度 99.8%%, RUL 3650天 (最新)
echo.
echo ============================================================
echo   快捷测试
echo ============================================================
echo.
echo   后端健康检查: http://localhost:8080/health
echo   仪表盘API:    http://localhost:8080/api/v1/dashboard/overview
echo   电表列表API:  http://localhost:8080/api/v1/meters
echo.
echo ============================================================
echo.

set /p open_browser="按任意键打开浏览器..."

start http://localhost:5173

echo.
echo 浏览器已打开！
echo.
echo 提示:
echo - 如需停止服务，关闭蓝色和黄色窗口即可
echo - 本窗口可以关闭，不影响服务运行
echo - 如遇问题，查看后端和前端窗口的错误信息
echo.
echo ============================================================
echo   感谢使用智能电表LCM系统！
echo ============================================================
echo.

pause

