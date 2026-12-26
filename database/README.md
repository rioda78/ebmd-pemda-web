# Skema Database PostgreSQL — Aplikasi Aset Pemda (e-BMD v3.0)

File [`ebmd_schema_postgres.sql`](ebmd_schema_postgres.sql) berisi struktur lengkap seluruh tabel domain (100+ tabel berbahasa Indonesia singkat, indeks performa, kunci `UUID`, serta Materialized View `rekap_opd_kib`) untuk **PostgreSQL 15+**.

## Cara 1: Otomatis via Biner `.exe` (Direkomendasikan)
Seluruh 69 migrasi dan seeder referensi nasional sudah tertanam di dalam `aplikasi-aset-pemda.exe`:
1. Buat database kosong di PostgreSQL:
   ```sql
   CREATE DATABASE ebmd_pemda;
   ```
2. Jalankan wizard `.\setup-pemda.ps1` (atau manual):
   ```powershell
   .\aplikasi-aset-pemda.exe migrate
   .\aplikasi-aset-pemda.exe db:seed
   ```

## Cara 2: Impor Skema Manual (pgAdmin / `psql`)
Jika DBA ingin meninjau atau mengimpor skema secara langsung terlebih dahulu:
```powershell
psql -U postgres -d ebmd_pemda -f ebmd_schema_postgres.sql
```
Setelah itu jalankan `.\aplikasi-aset-pemda.exe db:seed` untuk mengisi data referensi awal (Kode Wilayah, Kode Barang 7-Level, Kode Anggaran SIPD 5-Level, Batas Kapitalisasi, dan akun awal).
