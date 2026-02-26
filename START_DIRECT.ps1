# 智能电表LCM系统 - 使用完整路径启动（不依赖PATH）

Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Smart Meter LCM System - Direct Start" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# 查找Go
Write-Host "Locating Go..." -ForegroundColor Yellow
$goExe = $null
$goPaths = @(
    "C:\Go\bin\go.exe",
    "C:\Program Files\Go\bin\go.exe",
    "$env:USERPROFILE\go\bin\go.exe",
    "$env:LOCALAPPDATA\Programs\Go\bin\go.exe"
)

foreach ($path in $goPaths) {
    if (Test-Path $path) {
        $goExe = $path
        Write-Host "Found Go at: $goExe" -ForegroundColor Green
        break
    }
}

if (-not $goExe) {
    Write-Host "[ERROR] Go not found!" -ForegroundColor Red
    Write-Host "Please install Go from: https://go.dev/dl/" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Or run: .\CHECK_ENVIRONMENT.ps1" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit
}

# 查找npm
Write-Host "Locating npm..." -ForegroundColor Yellow
$npmExe = $null
$npmPaths = @(
    "C:\Program Files\nodejs\npm.cmd",
    "C:\Program Files (x86)\nodejs\npm.cmd",
    "$env:LOCALAPPDATA\Programs\nodejs\npm.cmd",
    "$env:APPDATA\npm\npm.cmd"
)

foreach ($path in $npmPaths) {
    if (Test-Path $path) {
        $npmExe = $path
        Write-Host "Found npm at: $npmExe" -ForegroundColor Green
        break
    }
}

if (-not $npmExe) {
    Write-Host "[ERROR] npm not found!" -ForegroundColor Red
    Write-Host "Please install Node.js from: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Or run: .\CHECK_ENVIRONMENT.ps1" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit
}

Write-Host ""
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Starting Services..." -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# 启动后端
Write-Host "[1/2] Starting Backend..." -ForegroundColor Yellow
$backendScript = @"
Set-Location 'd:\graduate-work\software\backend'
Write-Host 'Backend starting on http://localhost:8080' -ForegroundColor Green
Write-Host ''
& '$goExe' run cmd/main.go
"@

Start-Process powershell -ArgumentList "-NoExit", "-Command", $backendScript
Start-Sleep -Seconds 3

# 启动前端
Write-Host "[2/2] Starting Frontend..." -ForegroundColor Yellow
$frontendScript = @"
Set-Location 'd:\graduate-work\software\frontend'
Write-Host 'Frontend starting on http://localhost:5173' -ForegroundColor Green
Write-Host ''
& '$npmExe' run dev
"@

Start-Process powershell -ArgumentList "-NoExit", "-Command", $frontendScript
Start-Sleep -Seconds 3

Write-Host ""
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Services Started!" -ForegroundColor Cyan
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
Write-Host "Press any key to exit (services will keep running)..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

