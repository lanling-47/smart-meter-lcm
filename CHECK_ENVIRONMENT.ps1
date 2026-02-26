# 智能电表LCM系统 - 环境检查和配置脚本

Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Environment Check and Setup" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# 检查Go
Write-Host "Checking Go installation..." -ForegroundColor Yellow
$goPath = $null
$goPaths = @(
    "C:\Go\bin\go.exe",
    "C:\Program Files\Go\bin\go.exe",
    "$env:USERPROFILE\go\bin\go.exe",
    "$env:LOCALAPPDATA\Programs\Go\bin\go.exe"
)

foreach ($path in $goPaths) {
    if (Test-Path $path) {
        $goPath = Split-Path (Split-Path $path)
        Write-Host "[FOUND] Go at: $goPath" -ForegroundColor Green
        break
    }
}

if (-not $goPath) {
    Write-Host "[NOT FOUND] Go is not installed" -ForegroundColor Red
    Write-Host "Please download and install Go from: https://go.dev/dl/" -ForegroundColor Yellow
    Write-Host "Recommended: go1.21.windows-amd64.msi" -ForegroundColor Yellow
    $goInstalled = $false
} else {
    $goInstalled = $true
}

Write-Host ""

# 检查Node.js
Write-Host "Checking Node.js installation..." -ForegroundColor Yellow
$nodePath = $null
$nodePaths = @(
    "C:\Program Files\nodejs\node.exe",
    "C:\Program Files (x86)\nodejs\node.exe",
    "$env:LOCALAPPDATA\Programs\nodejs\node.exe",
    "$env:APPDATA\npm\node.exe"
)

foreach ($path in $nodePaths) {
    if (Test-Path $path) {
        $nodePath = Split-Path $path
        Write-Host "[FOUND] Node.js at: $nodePath" -ForegroundColor Green
        break
    }
}

if (-not $nodePath) {
    Write-Host "[NOT FOUND] Node.js is not installed" -ForegroundColor Red
    Write-Host "Please download and install Node.js from: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "Recommended: node-v18.x.x-x64.msi (LTS version)" -ForegroundColor Yellow
    $nodeInstalled = $false
} else {
    $nodeInstalled = $true
}

Write-Host ""

# 检查PostgreSQL
Write-Host "Checking PostgreSQL installation..." -ForegroundColor Yellow
$psqlPath = "C:\Program Files\PostgreSQL\16\bin\psql.exe"
if (Test-Path $psqlPath) {
    Write-Host "[FOUND] PostgreSQL at: C:\Program Files\PostgreSQL\16" -ForegroundColor Green
    $pgInstalled = $true
} else {
    Write-Host "[NOT FOUND] PostgreSQL is not installed" -ForegroundColor Red
    Write-Host "Please download and install PostgreSQL from: https://www.postgresql.org/download/windows/" -ForegroundColor Yellow
    $pgInstalled = $false
}

Write-Host ""
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "Summary" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

if ($goInstalled -and $nodeInstalled -and $pgInstalled) {
    Write-Host "✓ All required software is installed!" -ForegroundColor Green
    Write-Host ""
    
    # 提供添加到PATH的选项
    Write-Host "Do you want to add Go and Node.js to your PATH? (Recommended)" -ForegroundColor Yellow
    Write-Host "This will allow you to run 'go' and 'npm' commands from any terminal." -ForegroundColor Gray
    Write-Host ""
    $addToPath = Read-Host "Add to PATH? (y/n)"
    
    if ($addToPath -eq "y" -or $addToPath -eq "Y") {
        Write-Host ""
        Write-Host "Adding to PATH..." -ForegroundColor Yellow
        
        # 获取当前用户PATH
        $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
        
        # 添加Go
        if ($goPath -and $currentPath -notlike "*$goPath\bin*") {
            $newPath = $currentPath + ";" + "$goPath\bin"
            [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
            Write-Host "✓ Added Go to PATH" -ForegroundColor Green
        }
        
        # 添加Node.js
        if ($nodePath -and $currentPath -notlike "*$nodePath*") {
            $newPath = [Environment]::GetEnvironmentVariable("Path", "User") + ";" + $nodePath
            [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
            Write-Host "✓ Added Node.js to PATH" -ForegroundColor Green
        }
        
        Write-Host ""
        Write-Host "===========================================" -ForegroundColor Cyan
        Write-Host "PATH Updated Successfully!" -ForegroundColor Green
        Write-Host "===========================================" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "IMPORTANT: Please close this terminal and open a NEW terminal" -ForegroundColor Yellow
        Write-Host "for the PATH changes to take effect." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Then run the system again:" -ForegroundColor Cyan
        Write-Host "  cd d:\graduate-work\software" -ForegroundColor White
        Write-Host "  .\START_ALL.ps1" -ForegroundColor White
    }
} else {
    Write-Host "✗ Missing required software:" -ForegroundColor Red
    Write-Host ""
    
    if (-not $goInstalled) {
        Write-Host "  [ ] Go - Download from: https://go.dev/dl/" -ForegroundColor Yellow
    } else {
        Write-Host "  [✓] Go" -ForegroundColor Green
    }
    
    if (-not $nodeInstalled) {
        Write-Host "  [ ] Node.js - Download from: https://nodejs.org/" -ForegroundColor Yellow
    } else {
        Write-Host "  [✓] Node.js" -ForegroundColor Green
    }
    
    if (-not $pgInstalled) {
        Write-Host "  [ ] PostgreSQL - Download from: https://www.postgresql.org/download/windows/" -ForegroundColor Yellow
    } else {
        Write-Host "  [✓] PostgreSQL" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "Please install the missing software and run this script again." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

