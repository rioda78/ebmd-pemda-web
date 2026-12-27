# Aplikasi Aset Pemda (e-BMD Enterprise v3.0)

**Platform Modern Pengelolaan Barang Milik Daerah & Inventory Kantor untuk Pemerintah Provinsi, Kabupaten, dan Kota.**

Dirancang untuk membantu BPKAD, Pengurus Barang OPD, Inspektorat/APIP, dan Pimpinan Daerah dalam pengelolaan barang milik daerah yang baik dan sesuai aturan (**Permendagri 19/2016 jo. 7/2024**, **Permendagri 108/2016**, **Permendagri 47/2021**, **Permendagri 77/2020**, dan **PP 71/2010 — SAP**).

---

## Unduhan Resmi (Windows 64-bit)
- **Peluncur Desktop 1-Klik (`eBMD-Desktop.exe`)**: [`releases/eBMD-Desktop.exe`](releases/eBMD-Desktop.exe) *(System Tray + Brankas SQLite Terenkripsi AES-256-GCM + Rotasi Backup Harian 7 Hari)*
- **Mesin Aplikasi Mandiri (`aplikasi-aset-pemda.exe`)**: [`releases/aplikasi-aset-pemda.exe`](releases/aplikasi-aset-pemda.exe) *(Mendukung SQLite Standalone tanpa instalasi server & PostgreSQL Server LAN/Data Center)*
- **Checksum SHA-256 Resmi**: [`aplikasi-aset-pemda.exe.sha256`](releases/aplikasi-aset-pemda.exe.sha256) | [`eBMD-Desktop.exe.sha256`](releases/eBMD-Desktop.exe.sha256)
- **Skrip Setup Opsional (tidak diperlukan untuk mode desktop)**: [`releases/setup-pemda.bat`](releases/setup-pemda.bat) & [`releases/setup-pemda.ps1`](releases/setup-pemda.ps1)
- **Skema Database PostgreSQL (DDL Lengkap)**: [`database/ebmd_schema_postgres.sql`](database/ebmd_schema_postgres.sql)
- **Buku Panduan Lengkap A–Z (DOCX)**: [`docs/Petunjuk_Penggunaan_Aplikasi_Aset_Pemda.docx`](docs/Petunjuk_Penggunaan_Aplikasi_Aset_Pemda.docx)

---

## 1 File `.exe` untuk Semua Edisi (Free vs Berlisensi)
Edisi Gratis dan Edisi Berlisensi menggunakan **file eksekutable yang sama**. Perbedaan edisi ditentukan oleh **Serial Number / Kunci Lisensi Ed25519** berbasis **Tahun Anggaran** (1 OPD atau 1 Pemda penuh) yang dapat diaktifkan kapan saja di menu **Pengaturan & Sistem → Lisensi & Serial Number** tanpa instalasi ulang. Arsip Tahun Anggaran sebelumnya tetap dapat dibuka lintas tahun.

| Fitur / Kapasitas | Edisi Free (Tahun Anggaran Pertama) | Edisi Berlisensi (1 OPD / 1 Pemda per TA) |
|---|---|---|
| Basis Data | SQLite Terenkripsi AES-256 (Standalone) / PostgreSQL | SQLite Terenkripsi / PostgreSQL Server Multi-OPD |
| Cakupan OPD / SKPD | 1 OPD (Penugasan OPD terkunci per Operator) | 1 OPD atau Seluruh OPD Pemda (Sesuai Lisensi) |
| Pengguna, Aset & Transaksi | **Tanpa Batas** pada Tahun Anggaran Pertama | **Tanpa Batas** sesuai Tahun Anggaran Lisensi |
| Pelaporan LKPD & Permendagri 47/2021 | Lengkap (Neraca 1.3/1.5, Mutasi, BI, Kondisi, BAR, LHI) | Lengkap + Konsolidasi Multi-OPD & Ekspor Massal |
| Inventory Kantor & ATK (PSAP 05) | Aktif Penuh (Kartu Stok, Low-Stock Alert, SPB) | Aktif Penuh Lintas OPD |
| REST API v1 (`/api/v1/docs`) | Aktif (Integrasi Mobile / Desktop / SPA) | Aktif + Webhook SIPD & Sync Off-Site |

---

## Fitur Utama
- **Antarmuka Modern & Responsif**: Sidebar collapsible, **Command Palette (`Ctrl+K`)** untuk pencarian cepat Menu/NIBAR/Nopol, Filter Tahun Anggaran Global di Topbar, Toast Notification otomatis, Dark/Light Mode, serta pengatur urutan & tampil/sembunyi menu. **Dashboard modular per Pemda**: widget KPI, Komposisi KIB, Top OPD, Perlu Perhatian, Informasi Akun, dan Lisensi & Keamanan dapat dipindah (drag/tombol panah), disembunyikan/ditambahkan kembali, diatur lebar setengah/penuh, serta memakai template cepat Default/Eksekutif/Operator/Auditor sebelum disimpan. Admin Pemda menyimpan tata letak yang berlaku untuk seluruh pengguna Pemda tersebut. **Kotak Masuk Persetujuan** menandai antrean berusia ≥3 hari sebagai lewat SLA.
- **Fondasi Native & Spatie**: binding `r.Bind`/`r.Validate`, HTTP `httpclient`, token `str`, waktu `date.Now(ctx)`, foto aset di disk `storage`, Quick Search native, transaksi `db.Transaction`; otorisasi inti memakai **Spatie laravel-permission-go** (role/permission di database) dan health check memakai **Spatie laravel-health-go** (`/health`, `/health/results`, `/health/page`, `/api/v1/health`). Ringkasan harian aset/antrean dikirim ke admin Pemda pukul 07:00 oleh `bmd:send-digest`. Konfigurasi opsional: `BMD_DIGEST_ENABLED=false (global) dan kolom `users.daily_digest_opt_out` (per pengguna)` untuk mematikan, dan `BMD_DIGEST_RECIPIENT_ROLES=super_admin,admin_aset` untuk memilih role penerima.
- **Siklus Penuh Permendagri 19/2016 jo. 7/2024**: RKBMD, Pengadaan & Multi-Termin SP2D, Register BMD (KIB A–F & ATB), Tanah Induk KIB A, Penggunaan, Penilaian, Mutasi SKPD, Sewa PAD, Pinjam Aset Internal Anti-Bentrok, Penghapusan, serta otomatis reklasifikasi Aset Lain-Lain (`1.5.4`) saat kondisi berubah menjadi Rusak Berat.
- **Pelaporan LKPD & Permendagri 47/2021**:
  - **Rekap Barang ke Neraca (Akun 1.3 & 1.5)** dengan filter Intrakomptabel + Kepemilikan Pemda (`11/12`),
  - **Laporan Mutasi Barang Cut-Off (`D1–D2`)**,
  - **Rekap Penyusutan Gabungan (Semester 1 & 2, AKP Awal/Akhir, Sisa Umur)**,
  - **Buku Inventaris (Intra/Ekstra/Gabungan)**, **Laporan Kondisi Barang (`B/RR/RB`)**, **Kartu Barang per NIBAR**, **Laporan Hasil Inventarisasi (LHI)**, dan **Berita Acara Rekonsiliasi (BAR)** dengan alur pengesahan 2-tahap + kode integritas SHA-256.
- **Inventory Kantor & ATK (PSAP 05)**: Kartu stok persediaan pakai habis, peringatan stok minimum, dan alur Surat Permintaan Barang (SPB).
- **Kotak Masuk Persetujuan Terpadu & Pre-Audit Kualitas Data**: Persetujuan 1 pintu (RKBMD, Pengadaan, Pinjam Aset, Jurnal Koreksi, BAR) + 11 pengecekan anomali pre-audit LKPD otomatis.
- **Keamanan & Backup Mandiri**: Brankas SQLite terenkripsi **AES-256-GCM** (`data\ebmd.vault`) dengan rotasi **backup harian otomatis 7 hari** & pemulihan 1-klik, Audit Log, serta Manajemen Tiket Bantuan.

---

## Instalasi Cepat (Windows — Tanpa Install Database)
1. Unduh `eBMD-Desktop.exe` dan `aplikasi-aset-pemda.exe` ke satu folder (misal `C:\eBMD\`).
2. Klik dua kali **`eBMD-Desktop.exe`**.
3. Tidak perlu menjalankan `setup-pemda.bat`: pada buka pertama peluncur otomatis membuat konfigurasi SQLite terenkripsi lokal, migrasi, dan seed referensi. Setelah itu pengaturan dipakai ulang dari `.env` (tidak ditanyakan ulang). Wizard hanya muncul bila Anda membuka Pengaturan Database secara manual.
4. Setelah aplikasi terbuka di `http://127.0.0.1:8000`, buat akun Administrator pertama melalui menu **Daftar (`/register`)**.

Untuk kerjasama implementasi Pemda, integrasi SIPD, atau permintaan lisensi resmi, silakan hubungi developer melalui repositori ini.

---
© 2026 Aplikasi Aset Pemda (e-BMD Enterprise). Hak Cipta Dilindungi.
