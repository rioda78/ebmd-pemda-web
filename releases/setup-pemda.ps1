<#
.SYNOPSIS
    Wizard Instalasi Cepat Aplikasi Aset Pemda (e-BMD Enterprise v3.0)
    Mendukung Mode 1 (Embedded PostgreSQL Terkunci Otomatis - cukup tekan ENTER)
    dan Mode 2 (Server PostgreSQL Eksternal untuk LAN / Data Center).
#>
$ErrorActionPreference = "Stop"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  WIZARD INSTALASI CEPAT - APLIKASI ASET PEMDA (e-BMD v3.0)     " -ForegroundColor Cyan
Write-Host "  Embedded PostgreSQL Terkunci | 1 File .exe | Free/Enterprise  " -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

$exe = Join-Path $PSScriptRoot "aplikasi-aset-pemda.exe"
if (-not (Test-Path $exe)) {
    Write-Error "File aplikasi-aset-pemda.exe tidak ditemukan di folder yang sama."
    exit 1
}

Write-Host "Pilih Mode Database:" -ForegroundColor Yellow
Write-Host "  [1] Embedded PostgreSQL Terkunci Otomatis (Rekomendasi - cukup tekan ENTER)"
Write-Host "  [2] Server PostgreSQL Eksternal (LAN / Data Center Pemda)"
$modeChoice = Read-Host "Pilihan [default: 1]"
if (-not $modeChoice) { $modeChoice = "1" }

$appPort = Read-Host "Port Web Aplikasi [default: 8000]"
if (-not $appPort) { $appPort = "8000" }

$serialKey = Read-Host "Serial Number Enterprise (kosongkan untuk Edisi Free 1 OPD - 1 TA)"

# Generate 32-byte random APP_KEY (base64)
$bytes = New-Object byte[] 32
[System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
$appKey = "base64:" + [Convert]::ToBase64String($bytes)

# Cari folder binary PostgreSQL (portable pgsql\bin atau Program Files)
function Find-PgBinDir {
    $cands = @(
        (Join-Path $PSScriptRoot "pgsql\bin"),
        (Join-Path $PSScriptRoot "runtime\pgsql\bin")
    )
    foreach ($ver in @("18", "17", "16", "15", "14", "13")) {
        $cands += "C:\Program Files\PostgreSQL\$ver\bin"
    }
    foreach ($d in $cands) {
        if ((Test-Path (Join-Path $d "initdb.exe")) -and (Test-Path (Join-Path $d "pg_ctl.exe"))) {
            return $d
        }
    }
    return ""
}

$embeddedFlag = "false"
$dbUrl = ""

if ($modeChoice -eq "1") {
    $pgBin = Find-PgBinDir
    if (-not $pgBin) {
        Write-Error "Mesin PostgreSQL (initdb.exe/pg_ctl.exe) belum ditemukan di folder pgsql\bin maupun Program Files."
        exit 1
    }

    $embeddedFlag = "true"
    $pgPort = "54399"
    $pgUser = "ebmd_vault"
    $pgDb = "aplikasi_aset_pemda"
    $pgData = Join-Path $PSScriptRoot "data\pgdata"
    $logDir = Join-Path $PSScriptRoot "storage\logs"
    New-Item -ItemType Directory -Force -Path $logDir | Out-Null
    New-Item -ItemType Directory -Force -Path (Split-Path $pgData -Parent) | Out-Null

    # Password acak 36 karakter untuk mengunci cluster privat
    $pwBytes = New-Object byte[] 18
    [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($pwBytes)
    $masterPass = "eBMD#" + ([BitConverter]::ToString($pwBytes) -replace "-", "").ToLower()

    if (-not (Test-Path (Join-Path $pgData "PG_VERSION"))) {
        Write-Host "[1/4] Membuat cluster Embedded PostgreSQL Terkunci (scram-sha-256)..." -ForegroundColor Cyan
        $pwFile = Join-Path $PSScriptRoot "data\.initpw.tmp"
        [System.IO.File]::WriteAllText($pwFile, "$masterPass`n", (New-Object System.Text.UTF8Encoding($false)))
        try {
            & (Join-Path $pgBin "initdb.exe") -D $pgData -U $pgUser -A scram-sha-256 "--pwfile=$pwFile" -E UTF8 --no-locale | Out-Null
        } finally {
            Remove-Item -Force -ErrorAction SilentlyContinue $pwFile
        }

        $hba = "host all $pgUser 127.0.0.1/32 scram-sha-256`nhost all $pgUser ::1/128 scram-sha-256`n"
        [System.IO.File]::WriteAllText((Join-Path $pgData "pg_hba.conf"), $hba, (New-Object System.Text.UTF8Encoding($false)))
        $extraConf = "`nlisten_addresses = '127.0.0.1'`nport = $pgPort`npassword_encryption = scram-sha-256`nmax_connections = 50`nshared_buffers = 64MB`n"
        Add-Content -Path (Join-Path $pgData "postgresql.conf") -Value $extraConf
    } else {
        # Jika cluster sudah ada, gunakan password dari .env lama bila tersedia
        $oldEnv = Join-Path $PSScriptRoot ".env"
        if (Test-Path $oldEnv) {
            $m = Select-String -Path $oldEnv -Pattern "DATABASE_URL=postgres://[^:]+:([^@]+)@"
            if ($m) { $masterPass = [Uri]::UnescapeDataString($m.Matches[0].Groups[1].Value) }
        }
    }

    Write-Host "[1/4] Menyalakan Embedded PostgreSQL Terkunci di 127.0.0.1:$pgPort ..." -ForegroundColor Cyan
    $pgLog = Join-Path $logDir "embedded-postgres.log"
    & (Join-Path $pgBin "pg_ctl.exe") -D $pgData -l $pgLog -w -t 25 start 2>$null | Out-Null

    $env:PGPASSWORD = $masterPass
    $exists = & (Join-Path $pgBin "psql.exe") -h 127.0.0.1 -p $pgPort -U $pgUser -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='$pgDb'" 2>$null
    if ($exists -ne "1") {
        & (Join-Path $pgBin "psql.exe") -h 127.0.0.1 -p $pgPort -U $pgUser -d postgres -c "CREATE DATABASE `"$pgDb`"" | Out-Null
    }

    $encPass = [Uri]::EscapeDataString($masterPass)
    $dbUrl = "postgres://${pgUser}:${encPass}@127.0.0.1:${pgPort}/${pgDb}?sslmode=disable"
} else {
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

    $encUser = [Uri]::EscapeDataString($dbUser)
    $encPass = [Uri]::EscapeDataString($dbPass)
    $dbUrl = "postgres://${encUser}:${encPass}@${dbHost}:${dbPort}/${dbName}?sslmode=disable"
}

$envContent = @"
APP_NAME="Aplikasi Aset Pemda (e-BMD)"
APP_ENV=production
APP_DEBUG=false
APP_KEY=$appKey
APP_URL=http://127.0.0.1:$appPort
SERVER_ADDR=:$appPort

BMD_EMBEDDED_PG=$embeddedFlag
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
Write-Host "[2/4] File .env tersimpan & menjalankan migrasi database..." -ForegroundColor Cyan
& $exe migrate

Write-Host "[3/4] Mengisi data referensi master BMD (kodefikasi & grup role)..." -ForegroundColor Cyan
& $exe db:seed bmd

Write-Host ""
Write-Host "================================================================" -ForegroundColor Green
Write-Host "  Instalasi selesai! Buka http://127.0.0.1:$appPort" -ForegroundColor Green
Write-Host "  Buat akun Admin pertama Anda di menu Daftar (/register)." -ForegroundColor Green
Write-Host "================================================================" -ForegroundColor Green
Write-Host "[4/4] Menjalankan server e-BMD di http://127.0.0.1:$appPort ..." -ForegroundColor Green
Start-Process "http://127.0.0.1:$appPort"
& $exe serve --host 127.0.0.1 --port $appPort
