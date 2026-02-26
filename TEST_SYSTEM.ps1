# 智能电表LCM系统 - 测试脚本

Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Smart Meter LCM System - Test Script" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# 测试1: 检查PostgreSQL
Write-Host "Test 1: PostgreSQL Connection" -ForegroundColor Yellow
$env:PGPASSWORD='postgres'
$result = & "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -c "SELECT COUNT(*) FROM meter_digital_twin;" 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "[PASS] Database connected successfully" -ForegroundColor Green
    Write-Host "       Found meters in database" -ForegroundColor Gray
} else {
    Write-Host "[FAIL] Database connection failed" -ForegroundColor Red
    Write-Host "       Please run MANUAL_START.bat to initialize database" -ForegroundColor Yellow
}
Write-Host ""

# 测试2: 检查后端端口
Write-Host "Test 2: Backend Service (Port 8080)" -ForegroundColor Yellow
$backend = Test-NetConnection -ComputerName localhost -Port 8080 -WarningAction SilentlyContinue
if ($backend.TcpTestSucceeded) {
    Write-Host "[PASS] Backend is running on port 8080" -ForegroundColor Green
    
    # 测试API
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:8080/health" -UseBasicParsing -TimeoutSec 5
        Write-Host "       API Health Check: OK" -ForegroundColor Gray
    } catch {
        Write-Host "       API Health Check: Failed" -ForegroundColor Yellow
    }
} else {
    Write-Host "[FAIL] Backend is not running" -ForegroundColor Red
    Write-Host "       Please start backend: cd backend && go run cmd/main.go" -ForegroundColor Yellow
}
Write-Host ""

# 测试3: 检查前端端口
Write-Host "Test 3: Frontend Service (Port 5173)" -ForegroundColor Yellow
$frontend = Test-NetConnection -ComputerName localhost -Port 5173 -WarningAction SilentlyContinue
if ($frontend.TcpTestSucceeded) {
    Write-Host "[PASS] Frontend is running on port 5173" -ForegroundColor Green
    Write-Host "       Access URL: http://localhost:5173" -ForegroundColor Gray
} else {
    Write-Host "[FAIL] Frontend is not running" -ForegroundColor Red
    Write-Host "       Please start frontend: cd frontend && npm run dev" -ForegroundColor Yellow
}
Write-Host ""

# 测试4: 测试API端点
if ($backend.TcpTestSucceeded) {
    Write-Host "Test 4: API Endpoints" -ForegroundColor Yellow
    
    # 测试仪表盘API
    try {
        $dashboard = Invoke-RestMethod -Uri "http://localhost:8080/api/v1/dashboard/overview" -Method Get -TimeoutSec 5
        Write-Host "[PASS] Dashboard API: OK" -ForegroundColor Green
        Write-Host "       Total Meters: $($dashboard.totalMeters)" -ForegroundColor Gray
        Write-Host "       Critical Meters: $($dashboard.criticalMeters)" -ForegroundColor Gray
    } catch {
        Write-Host "[FAIL] Dashboard API: Failed" -ForegroundColor Red
    }
    
    # 测试电表列表API
    try {
        $meters = Invoke-RestMethod -Uri "http://localhost:8080/api/v1/meters?pageSize=5" -Method Get -TimeoutSec 5
        Write-Host "[PASS] Meters API: OK" -ForegroundColor Green
        Write-Host "       Total Meters: $($meters.total)" -ForegroundColor Gray
    } catch {
        Write-Host "[FAIL] Meters API: Failed" -ForegroundColor Red
    }
    Write-Host ""
}

# 总结
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Test Summary" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan

if ($backend.TcpTestSucceeded -and $frontend.TcpTestSucceeded) {
    Write-Host ""
    Write-Host "✓ All services are running!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Access the system at: http://localhost:5173" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Login credentials:" -ForegroundColor Yellow
    Write-Host "  Username: admin" -ForegroundColor White
    Write-Host "  Password: admin123" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "✗ Some services are not running" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please follow these steps:" -ForegroundColor Yellow
    Write-Host "1. Initialize database (if not done): Run MANUAL_START.bat" -ForegroundColor White
    Write-Host "2. Start backend: cd backend && go run cmd/main.go" -ForegroundColor White
    Write-Host "3. Start frontend: cd frontend && npm run dev" -ForegroundColor White
    Write-Host ""
}

Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

