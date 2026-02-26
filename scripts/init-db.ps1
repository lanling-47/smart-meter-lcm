# Smart Meter LCM System - Database Initialization Script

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

$env:PGPASSWORD = $DB_PASSWORD

# Check if psql is available
Write-Host "Checking PostgreSQL client..." -ForegroundColor Yellow
try {
    $null = Get-Command psql -ErrorAction Stop
    Write-Host "[OK] PostgreSQL client is installed" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] psql command not found" -ForegroundColor Red
    Write-Host "Please add PostgreSQL to PATH or run: scripts\add-postgresql-to-path.bat" -ForegroundColor Yellow
    exit 1
}
Write-Host ""

# Check PostgreSQL connection
Write-Host "Checking PostgreSQL connection..." -ForegroundColor Yellow
try {
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d postgres -c "SELECT 1" 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Connection failed"
    }
    Write-Host "[OK] PostgreSQL connection successful" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Cannot connect to PostgreSQL" -ForegroundColor Red
    Write-Host "Please ensure PostgreSQL service is running" -ForegroundColor Yellow
    Write-Host "Connection info: ${DB_HOST}:${DB_PORT}, User: $DB_USER" -ForegroundColor Yellow
    exit 1
}
Write-Host ""

# Create database
Write-Host "Creating database $DB_NAME..." -ForegroundColor Yellow
$dbExists = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'"
if ($dbExists -ne "1") {
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d postgres -c "CREATE DATABASE $DB_NAME"
    Write-Host "[OK] Database created" -ForegroundColor Green
} else {
    Write-Host "[OK] Database already exists" -ForegroundColor Green
}
Write-Host ""

# Enable TimescaleDB extension
Write-Host "Enabling TimescaleDB extension..." -ForegroundColor Yellow
try {
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "CREATE EXTENSION IF NOT EXISTS timescaledb CASCADE" 2>&1 | Out-Null
    Write-Host "[OK] TimescaleDB extension enabled" -ForegroundColor Green
} catch {
    Write-Host "[NOTE] TimescaleDB extension not installed, using standard PostgreSQL" -ForegroundColor Yellow
}
Write-Host ""

# Execute database migration
Write-Host "Executing database migration..." -ForegroundColor Yellow
$migrationFile = ".\database\migrations\001_init_schema.sql"
if (Test-Path $migrationFile) {
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f $migrationFile
    Write-Host "[OK] Database migration completed" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Migration file not found: $migrationFile" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Insert seed data
Write-Host "Inserting seed data..." -ForegroundColor Yellow
$seedFile = ".\database\seeds\001_seed_data.sql"
if (Test-Path $seedFile) {
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f $seedFile
    Write-Host "[OK] Seed data inserted" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Seed data file not found: $seedFile" -ForegroundColor Red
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


