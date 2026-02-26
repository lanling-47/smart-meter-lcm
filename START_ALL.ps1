# 一键启动所有服务
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Starting Smart Meter LCM System" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# 启动后端
Write-Host "[1/2] Starting Backend Service..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd d:\graduate-work\software\backend; Write-Host 'Starting Backend on http://localhost:8080' -ForegroundColor Green; go run cmd/main.go"
Start-Sleep -Seconds 3

# 启动前端
Write-Host "[2/2] Starting Frontend Service..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd d:\graduate-work\software\frontend; Write-Host 'Starting Frontend on http://localhost:5173' -ForegroundColor Green; npm run dev"
Start-Sleep -Seconds 3

Write-Host ""
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Services Starting..." -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Backend:  http://localhost:8080" -ForegroundColor Green
Write-Host "Frontend: http://localhost:5173" -ForegroundColor Green
Write-Host ""
Write-Host "Please wait 10-15 seconds for services to fully start" -ForegroundColor Yellow
Write-Host "Then open browser and visit: http://localhost:5173" -ForegroundColor Cyan
Write-Host ""
Write-Host "Login Credentials:" -ForegroundColor Yellow
Write-Host "  Username: admin" -ForegroundColor White
Write-Host "  Password: admin123" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to exit this window (services will keep running)..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

