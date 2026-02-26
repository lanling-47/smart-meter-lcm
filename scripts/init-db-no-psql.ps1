# Smart Meter LCM System - Database Initialization (No psql required)
# This script uses .NET PostgreSQL driver instead of psql

$ErrorActionPreference = "Stop"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Smart Meter LCM - Database Initialization" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration
$DB_HOST = if ($env:DB_HOST) { $env:DB_HOST } else { "localhost" }
$DB_PORT = if ($env:DB_PORT) { $env:DB_PORT } else { "5432" }
$DB_USER = if ($env:DB_USER) { $env:DB_USER } else { "postgres" }
$DB_PASSWORD = if ($env:DB_PASSWORD) { $env:DB_PASSWORD } else { "postgres" }
$DB_NAME = if ($env:DB_NAME) { $env:DB_NAME } else { "smart_meter_lcm" }

Write-Host "Database Configuration:" -ForegroundColor Yellow
Write-Host "  Host: $DB_HOST" -ForegroundColor White
Write-Host "  Port: $DB_PORT" -ForegroundColor White
Write-Host "  User: $DB_USER" -ForegroundColor White
Write-Host "  Database: $DB_NAME" -ForegroundColor White
Write-Host ""

# Check if Npgsql is available
Write-Host "Checking PostgreSQL .NET driver..." -ForegroundColor Yellow
try {
    Add-Type -Path "$PSScriptRoot\..\tools\Npgsql.dll" -ErrorAction Stop
    Write-Host "[OK] Npgsql driver loaded" -ForegroundColor Green
} catch {
    Write-Host "[INFO] Npgsql not found, will download..." -ForegroundColor Yellow
    
    # Download Npgsql
    $toolsDir = "$PSScriptRoot\..\tools"
    if (!(Test-Path $toolsDir)) {
        New-Item -ItemType Directory -Path $toolsDir | Out-Null
    }
    
    Write-Host "Downloading Npgsql..." -ForegroundColor Yellow
    $npgsqlUrl = "https://www.nuget.org/api/v2/package/Npgsql/7.0.6"
    $npgsqlZip = "$toolsDir\npgsql.zip"
    
    try {
        Invoke-WebRequest -Uri $npgsqlUrl -OutFile $npgsqlZip
        Expand-Archive -Path $npgsqlZip -DestinationPath "$toolsDir\npgsql" -Force
        Copy-Item "$toolsDir\npgsql\lib\net6.0\Npgsql.dll" "$toolsDir\Npgsql.dll" -Force
        Remove-Item $npgsqlZip -Force
        Remove-Item "$toolsDir\npgsql" -Recurse -Force
        
        Add-Type -Path "$toolsDir\Npgsql.dll"
        Write-Host "[OK] Npgsql driver downloaded and loaded" -ForegroundColor Green
    } catch {
        Write-Host "[ERROR] Failed to download Npgsql" -ForegroundColor Red
        Write-Host "Please install PostgreSQL client manually or use pgAdmin" -ForegroundColor Yellow
        exit 1
    }
}
Write-Host ""

# Function to execute SQL
function Execute-Sql {
    param(
        [string]$ConnectionString,
        [string]$Sql
    )
    
    $conn = New-Object Npgsql.NpgsqlConnection($ConnectionString)
    try {
        $conn.Open()
        $cmd = $conn.CreateCommand()
        $cmd.CommandText = $Sql
        $cmd.ExecuteNonQuery() | Out-Null
        $conn.Close()
        return $true
    } catch {
        Write-Host "Error: $_" -ForegroundColor Red
        if ($conn.State -eq 'Open') {
            $conn.Close()
        }
        return $false
    }
}

# Function to execute SQL file
function Execute-SqlFile {
    param(
        [string]$ConnectionString,
        [string]$FilePath
    )
    
    if (!(Test-Path $FilePath)) {
        Write-Host "[ERROR] File not found: $FilePath" -ForegroundColor Red
        return $false
    }
    
    $sql = Get-Content $FilePath -Raw -Encoding UTF8
    
    $conn = New-Object Npgsql.NpgsqlConnection($ConnectionString)
    try {
        $conn.Open()
        $cmd = $conn.CreateCommand()
        $cmd.CommandText = $sql
        $cmd.ExecuteNonQuery() | Out-Null
        $conn.Close()
        return $true
    } catch {
        Write-Host "Error executing $FilePath : $_" -ForegroundColor Red
        if ($conn.State -eq 'Open') {
            $conn.Close()
        }
        return $false
    }
}

# Test connection
Write-Host "Testing PostgreSQL connection..." -ForegroundColor Yellow
$masterConnStr = "Host=$DB_HOST;Port=$DB_PORT;Username=$DB_USER;Password=$DB_PASSWORD;Database=postgres"
try {
    $conn = New-Object Npgsql.NpgsqlConnection($masterConnStr)
    $conn.Open()
    $conn.Close()
    Write-Host "[OK] PostgreSQL connection successful" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Cannot connect to PostgreSQL" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Please check:" -ForegroundColor Yellow
    Write-Host "  1. PostgreSQL service is running" -ForegroundColor White
    Write-Host "  2. Connection parameters are correct" -ForegroundColor White
    Write-Host "  3. Password is correct (default: postgres)" -ForegroundColor White
    exit 1
}
Write-Host ""

# Create database
Write-Host "Creating database $DB_NAME..." -ForegroundColor Yellow
$checkDbSql = "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'"
$conn = New-Object Npgsql.NpgsqlConnection($masterConnStr)
$conn.Open()
$cmd = $conn.CreateCommand()
$cmd.CommandText = $checkDbSql
$result = $cmd.ExecuteScalar()
$conn.Close()

if ($null -eq $result) {
    $createDbSql = "CREATE DATABASE $DB_NAME"
    if (Execute-Sql -ConnectionString $masterConnStr -Sql $createDbSql) {
        Write-Host "[OK] Database created" -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Failed to create database" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "[OK] Database already exists" -ForegroundColor Green
}
Write-Host ""

# Connect to target database
$dbConnStr = "Host=$DB_HOST;Port=$DB_PORT;Username=$DB_USER;Password=$DB_PASSWORD;Database=$DB_NAME"

# Enable TimescaleDB extension (optional)
Write-Host "Enabling TimescaleDB extension..." -ForegroundColor Yellow
$timescaleSql = "CREATE EXTENSION IF NOT EXISTS timescaledb CASCADE"
if (Execute-Sql -ConnectionString $dbConnStr -Sql $timescaleSql) {
    Write-Host "[OK] TimescaleDB extension enabled" -ForegroundColor Green
} else {
    Write-Host "[NOTE] TimescaleDB not available, using standard PostgreSQL" -ForegroundColor Yellow
}
Write-Host ""

# Execute migration
Write-Host "Executing database migration..." -ForegroundColor Yellow
$migrationFile = ".\database\migrations\001_init_schema.sql"
if (Execute-SqlFile -ConnectionString $dbConnStr -FilePath $migrationFile) {
    Write-Host "[OK] Database migration completed" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Database migration failed" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Insert seed data
Write-Host "Inserting seed data..." -ForegroundColor Yellow
$seedFile = ".\database\seeds\001_seed_data.sql"
if (Execute-SqlFile -ConnectionString $dbConnStr -FilePath $seedFile) {
    Write-Host "[OK] Seed data inserted" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Failed to insert seed data" -ForegroundColor Red
    exit 1
}
Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Database initialization completed!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Database Information:" -ForegroundColor Cyan
Write-Host "  Host: $DB_HOST" -ForegroundColor White
Write-Host "  Port: $DB_PORT" -ForegroundColor White
Write-Host "  Database: $DB_NAME" -ForegroundColor White
Write-Host "  User: $DB_USER" -ForegroundColor White
Write-Host ""
Write-Host "Test Accounts:" -ForegroundColor Cyan
Write-Host "  Admin: admin / admin123" -ForegroundColor White
Write-Host "  Operator: operator / admin123" -ForegroundColor White
Write-Host "  Viewer: viewer / admin123" -ForegroundColor White
Write-Host ""


