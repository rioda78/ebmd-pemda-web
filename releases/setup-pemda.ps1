<#
.SYNOPSIS
    Wizard Instalasi Cepat (2 Menit) Aplikasi Aset Pemda (e-BMD Enterprise v3.0)
    Menyiapkan file .env, membuat APP_KEY 256-bit acak, menjalankan migrasi PostgreSQL,
    dan langsung membuka aplikasi di browser.

.EXAMPLE
    .\setup-pemda.ps1
#>
$ErrorActionPreference = "Stop"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  WIZARD INSTALASI CEPAT — APLIKASI ASET PEMDA (e-BMD v3.0)     " -ForegroundColor Cyan
Write-Host "  1 File .exe • Basis Data PostgreSQL • Free & Enterprise Key   " -ForegroundColor Cyan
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

$dbName = Read-Host "Nama Database PostgreSQL [default: ebmd_pemda]"
if (-not $dbName) { $dbName = "ebmd_pemda" }

$dbUser = Read-Host "Username PostgreSQL [default: postgres]"
if (-not $dbUser) { $dbUser = "postgres" }

$secPass = Read-Host "Password PostgreSQL" -AsSecureString
$bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secPass)
$dbPass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)

$appPort = Read-Host "Port Web Aplikasi [default: 8000]"
if (-not $appPort) { $appPort = "8000" }

$serialKey = Read-Host "Serial Number Enterprise (kosongkan jika menggunakan Edisi Free 1 OPD)"

# Generate 32-byte random APP_KEY (base64)
$bytes = New-Object byte[] 32
[System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
$appKey = "base64:" + [Convert]::ToBase64String($bytes)

$dbUrl = "postgres://${dbUser}:${dbPass}@${dbHost}:${dbPort}/${dbName}?sslmode=disable"

$envContent = @"
APP_NAME="Aplikasi Aset Pemda (e-BMD)"
APP_ENV=production
APP_DEBUG=false
APP_KEY=$appKey
APP_URL=http://localhost:$appPort
SERVER_ADDR=:$appPort

DATABASE_URL=$dbUrl
DB_HOST=$dbHost
DB_PORT=$dbPort
DB_DATABASE=$dbName
DB_USERNAME=$dbUser
DB_PASSWORD=$dbPass

APP_LICENSE_KEY=$serialKey
BMD_MEDIA_ROOT=storage/app/bmd-photos
BMD_BACKUP_ROOT=storage/backups
"@

$envPath = Join-Path $PSScriptRoot ".env"
$envContent | Out-File -Encoding utf8 $envPath
Write-Host "`n[1/3] File .env berhasil dibuat di $envPath" -ForegroundColor Green

Write-Host "[2/4] Menjalankan migrasi database PostgreSQL..." -ForegroundColor Cyan
& $exe migrate

Write-Host "[3/4] Mengisi data referensi awal (Wilayah, Kode Barang, SIPD 2023)..." -ForegroundColor Cyan
& $exe db:seed

Write-Host "[4/4] Menjalankan server e-BMD di http://localhost:$appPort ..." -ForegroundColor Green
Start-Process "http://localhost:$appPort"
& $exe serve
