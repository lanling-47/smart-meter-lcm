# 快速验证脚本
Write-Host "Checking database..." -ForegroundColor Yellow
$env:PGPASSWORD='postgres'
$count = & "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -t -c "SELECT COUNT(*) FROM meter_digital_twin;" 2>&1
Write-Host "Meters in database: $count" -ForegroundColor Green

Write-Host "`nChecking backend port 8080..." -ForegroundColor Yellow
$backend = Test-NetConnection -ComputerName localhost -Port 8080 -WarningAction SilentlyContinue -InformationLevel Quiet
if ($backend) {
    Write-Host "Backend is running" -ForegroundColor Green
} else {
    Write-Host "Backend is NOT running" -ForegroundColor Red
}

Write-Host "`nChecking frontend port 5173..." -ForegroundColor Yellow
$frontend = Test-NetConnection -ComputerName localhost -Port 5173 -WarningAction SilentlyContinue -InformationLevel Quiet
if ($frontend) {
    Write-Host "Frontend is running" -ForegroundColor Green
} else {
    Write-Host "Frontend is NOT running" -ForegroundColor Red
}

