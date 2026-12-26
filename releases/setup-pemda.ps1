# ==============================================================================
# Setup Otomatis Aplikasi Aset Pemda (e-BMD Enterprise v3.0)
# Mode 1: SQLite Standalone (Zero-Install, Instan, Tanpa Server Database)
# Mode 2: PostgreSQL Server (LAN / Data Center Pemda)
# ==============================================================================

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "  SETUP OTOMATIS APLIKASI ASET PEMDA (e-BMD ENTERPRISE v3.0)" -ForegroundColor Cyan
Write-Host "  1 File .exe | SQLite Standalone & PostgreSQL Server" -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host ""

$exePath = Join-Path $PSScriptRoot "aplikasi-aset-pemda.exe"
if (-not (Test-Path $exePath)) {
    Write-Host "[ERROR] File aplikasi-aset-pemda.exe tidak ditemukan di folder ini!" -ForegroundColor Red
    Write-Host "Pastikan setup-pemda.ps1 berada di folder yang sama dengan aplikasi-aset-pemda.exe." -ForegroundColor Yellow
    Read-Host "Tekan Enter untuk keluar"
    exit 1
}

function New-RandomHex {
    param([int]$Length = 24)
    $bytes = New-Object byte[] $Length
    [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    return ([System.BitConverter]::ToString($bytes) -replace '-', '').ToLower()
}

$envPath = Join-Path $PSScriptRoot ".env"
$reuseExisting = $false
if (Test-Path $envPath) {
    $ans = Read-Host "Konfigurasi .env sudah ada. Langsung jalankan aplikasi? [Y/n]"
    if ([string]::IsNullOrWhiteSpace($ans) -or $ans -match "^[Yy]") {
        $reuseExisting = $true
    }
}

$appPort = "8000"
if (-not $reuseExisting) {
    Write-Host "Pilih Mode Database:" -ForegroundColor White
    Write-Host "  [1] SQLite Standalone (Disarankan - Instan, tanpa instalasi database)" -ForegroundColor Green
    Write-Host "  [2] PostgreSQL Server (Untuk jaringan LAN / Data Center Pemda)" -ForegroundColor Gray
    Write-Host ""
    $modeChoice = Read-Host "Pilihan Anda [1/2, default: 1]"
    if ([string]::IsNullOrWhiteSpace($modeChoice)) { $modeChoice = "1" }

    $appPortInput = Read-Host "Port Aplikasi Web Lokal [8000]"
    if (-not [string]::IsNullOrWhiteSpace($appPortInput)) { $appPort = $appPortInput.Trim() }

    $keyBytes = New-Object byte[] 32
    [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($keyBytes)
    $appKey = "base64:" + [Convert]::ToBase64String($keyBytes)

    if ($modeChoice -eq "1") {
        $dataDir = Join-Path $PSScriptRoot "data"
        if (-not (Test-Path $dataDir)) {
            New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
        }
        $vaultKey = New-RandomHex 24
        $dbUrl = "sqlite:data/ebmd.sqlite"
        $vaultFlag = "true"
        Write-Host ""
        Write-Host "[1/3] Database SQLite disiapkan di folder data\ebmd.sqlite (tanpa server eksternal)." -ForegroundColor Green
    } else {
        Write-Host ""
        Write-Host "Masukkan konfigurasi Server PostgreSQL:" -ForegroundColor Yellow
        $pgHost = Read-Host "Host PostgreSQL [127.0.0.1]"
        if ([string]::IsNullOrWhiteSpace($pgHost)) { $pgHost = "127.0.0.1" }
        $pgPort = Read-Host "Port PostgreSQL [5432]"
        if ([string]::IsNullOrWhiteSpace($pgPort)) { $pgPort = "5432" }
        $pgDb = Read-Host "Nama Database [aplikasi_aset_pemda]"
        if ([string]::IsNullOrWhiteSpace($pgDb)) { $pgDb = "aplikasi_aset_pemda" }
        $pgUser = Read-Host "Username PostgreSQL [postgres]"
        if ([string]::IsNullOrWhiteSpace($pgUser)) { $pgUser = "postgres" }
        $pgPassSec = Read-Host "Password PostgreSQL" -AsSecureString
        $pgPass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto([System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($pgPassSec))
        $pgUserEnc = [Uri]::EscapeDataString($pgUser)
        $pgPassEnc = [Uri]::EscapeDataString($pgPass)
        $dbUrl = "postgres://${pgUserEnc}:${pgPassEnc}@${pgHost}:${pgPort}/${pgDb}?sslmode=disable"
        $vaultFlag = "false"
        $vaultKey = ""
    }

    $envLines = @(
        'APP_NAME="Aplikasi Aset Pemda"'
        'APP_ENV=production'
        "APP_KEY=$appKey"
        'APP_DEBUG=false'
        "APP_URL=http://127.0.0.1:$appPort"
        ''
        "BMD_SQLITE_VAULT=$vaultFlag"
        "BMD_VAULT_KEY=$vaultKey"
        "DATABASE_URL=$dbUrl"
        'SESSION_DRIVER=database'
        'CACHE_STORE=database'
        'QUEUE_CONNECTION=database'
        'FILESYSTEM_DISK=local'
        'LOG_CHANNEL=stderr'
        'LOG_LEVEL=info'
    )
    [System.IO.File]::WriteAllLines($envPath, $envLines, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "[1/3] File .env berhasil dibuat." -ForegroundColor Green
} else {
    $envRaw = Get-Content $envPath -Raw
    if ($envRaw -match "APP_URL=https?://[^:\r\n]+:(\d+)") {
        $appPort = $Matches[1]
    }
}

Write-Host "[2/3] Menjalankan migrasi 67 tabel database..." -ForegroundColor Cyan
& $exePath migrate
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Migrasi database gagal. Periksa konfigurasi di file .env." -ForegroundColor Red
    Read-Host "Tekan Enter untuk keluar"
    exit 1
}

Write-Host "[3/3] Mengisi data referensi awal (Wilayah, Kode Barang, Permendagri 19/2016)..." -ForegroundColor Cyan
& $exePath db:seed bmd

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Green
Write-Host "  APLIKASI ASET PEMDA (e-BMD) SIAP DIGUNAKAN!" -ForegroundColor Green
Write-Host "  Alamat Lokal : http://127.0.0.1:$appPort" -ForegroundColor White
Write-Host "  Akun Pertama : Daftar lewat menu /register saat aplikasi terbuka" -ForegroundColor White
Write-Host "  Tips Keamanan: Untuk enkripsi vault AES-256 otomatis, gunakan eBMD-Desktop.exe" -ForegroundColor Yellow
Write-Host "==================================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Membuka browser... (Jangan tutup jendela ini selama aplikasi dipakai)" -ForegroundColor Cyan

Start-Process "http://127.0.0.1:$appPort"
& $exePath serve --host 127.0.0.1 --port $appPort
