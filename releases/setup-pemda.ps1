<#
.SYNOPSIS
    Wizard Instalasi Cepat Aplikasi Aset Pemda (e-BMD Enterprise v3.0)
    Menyiapkan file .env, membuat APP_KEY 256-bit acak, membuat DB otomatis,
    menjalankan migrasi PostgreSQL, dan langsung membuka aplikasi di browser.
#>
$ErrorActionPreference = "Stop"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  WIZARD INSTALASI CEPAT - APLIKASI ASET PEMDA (e-BMD v3.0)     " -ForegroundColor Cyan
Write-Host "  1 File .exe | Basis Data PostgreSQL | Free & Enterprise Key   " -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

$exe = Join-Path $PSScriptRoot "aplikasi-aset-pemda.exe"
if (-not (Test-Path $exe)) {
    Write-Error "File aplikasi-aset-pemda.exe tidak ditemukan di folder yang sama dengan setup-pemda.ps1."
    exit 1
}

$dbHost = Read-Host "Host PostgreSQL [default: 127.0.0.1]"
if (-not $dbHost) { $dbHost = "127.0.0.1" }

$dbPort = Read-Host "Port PostgreSQL [default: 5432]"
if (-not $dbPort) { $dbPort = "5432" }

$dbName = Read-Host "Nama Database PostgreSQL [default: aplikasi_aset_pemda]"
if (-not $dbName) { $dbName = "aplikasi_aset_pemda" }

$dbUser = Read-Host "Username PostgreSQL [default: postgres]"
if (-not $dbUser) { $dbUser = "postgres" }

$secPass = Read-Host "Password PostgreSQL" -AsSecureString
$bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secPass)
$dbPass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)

$appPort = Read-Host "Port Web Aplikasi [default: 8000]"
if (-not $appPort) { $appPort = "8000" }

$serialKey = Read-Host "Serial Number Enterprise (kosongkan untuk Edisi Free 1 OPD - 1 TA)"

# Generate 32-byte random APP_KEY (base64)
$bytes = New-Object byte[] 32
[System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
$appKey = "base64:" + [Convert]::ToBase64String($bytes)

$encUser = [Uri]::EscapeDataString($dbUser)
$encPass = [Uri]::EscapeDataString($dbPass)
$dbUrl = "postgres://${encUser}:${encPass}@${dbHost}:${dbPort}/${dbName}?sslmode=disable"

$envContent = @"
APP_NAME="Aplikasi Aset Pemda (e-BMD)"
APP_ENV=production
APP_DEBUG=false
APP_KEY=$appKey
APP_URL=http://127.0.0.1:$appPort
SERVER_ADDR=:$appPort

DATABASE_URL=$dbUrl
SESSION_DRIVER=database
CACHE_STORE=database
QUEUE_CONNECTION=database
FILESYSTEM_DISK=local

APP_LICENSE_KEY=$serialKey
BMD_MEDIA_ROOT=storage/app/bmd-photos
BMD_BACKUP_ROOT=storage/backups
"@

$envPath = Join-Path $PSScriptRoot ".env"
[System.IO.File]::WriteAllText($envPath, $envContent, (New-Object System.Text.UTF8Encoding($false)))
Write-Host ""
Write-Host "[1/4] File .env berhasil dibuat di $envPath" -ForegroundColor Green

# Buat database otomatis jika psql.exe terpasang
$psql = Get-Command psql.exe -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source
if (-not $psql) {
    foreach ($ver in @("18", "17", "16", "15", "14", "13")) {
        $cand = "C:\Program Files\PostgreSQL\$ver\bin\psql.exe"
        if (Test-Path $cand) { $psql = $cand; break }
    }
}
if ($psql) {
    $env:PGPASSWORD = $dbPass
    $exists = & $psql -h $dbHost -p $dbPort -U $dbUser -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='$dbName'" 2>$null
    if ($exists -ne "1") {
        Write-Host "      Membuat database '$dbName' secara otomatis..." -ForegroundColor Yellow
        & $psql -h $dbHost -p $dbPort -U $dbUser -d postgres -c "CREATE DATABASE `"$dbName`"" | Out-Null
    }
}

Write-Host "[2/4] Menjalankan migrasi database PostgreSQL..." -ForegroundColor Cyan
& $exe migrate

Write-Host "[3/4] Mengisi data referensi master BMD (kodefikasi & grup role)..." -ForegroundColor Cyan
& $exe db:seed bmd

Write-Host ""
Write-Host "================================================================" -ForegroundColor Green
Write-Host "  Instalasi selesai! Buka http://127.0.0.1:$appPort" -ForegroundColor Green
Write-Host "  Silakan buat akun Admin pertama Anda di menu Daftar (/register)." -ForegroundColor Green
Write-Host "================================================================" -ForegroundColor Green
Write-Host "[4/4] Menjalankan server e-BMD di http://127.0.0.1:$appPort ..." -ForegroundColor Green
Start-Process "http://127.0.0.1:$appPort"
& $exe serve --host 127.0.0.1 --port $appPort
