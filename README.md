# Aplikasi Aset Pemda (e-BMD Enterprise v3.0)

**Platform Modern Pengelolaan Barang Milik Daerah untuk Pemerintah Provinsi, Kabupaten, dan Kota.**

Dirancang untuk membantu BPKAD, Pengurus Barang OPD, Inspektorat/APIP, dan Pimpinan Daerah dalam pengelolaan barang milik daerah yang baik dan sesuai aturan.

---

## Unduhan Resmi
- **Aplikasi Mandiri Windows 64-bit (.exe)**: [`releases/aplikasi-aset-pemda.exe`](releases/aplikasi-aset-pemda.exe)
- **Checksum SHA-256 Resmi**: [`releases/aplikasi-aset-pemda.exe.sha256`](releases/aplikasi-aset-pemda.exe.sha256)
- **Wizard Instalasi Otomatis (2 Menit)**: [`releases/setup-pemda.ps1`](releases/setup-pemda.ps1)
- **Skema Database PostgreSQL (DDL Lengkap)**: [`database/ebmd_schema_postgres.sql`](database/ebmd_schema_postgres.sql) (lihat [`database/README.md`](database/README.md))
- **Buku Panduan Lengkap A–Z (DOCX, 12 Bab + Tangkapan Layar)**: [`docs/Petunjuk_Penggunaan_Aplikasi_Aset_Pemda.docx`](docs/Petunjuk_Penggunaan_Aplikasi_Aset_Pemda.docx)

---

## 1 File `.exe` untuk Semua Edisi (Free vs Enterprise)
Edisi Free dan Edisi Enterprise menggunakan **1 file eksekutable yang sama** dan **basis data PostgreSQL yang sama**. Perbedaan edisi ditentukan oleh **Serial Number / Kunci Lisensi Ed25519** resmi yang dapat diaktifkan kapan saja di menu **Master → Langganan & Lisensi** tanpa mengganti file aplikasi dan tanpa migrasi ulang data.

| Fitur / Kapasitas | Edisi Free (Tanpa Serial Number) | Edisi Enterprise Pemda (Serial Number Aktif) |
|---|---|---|
| Basis Data | PostgreSQL | PostgreSQL (Skala Besar & Multi-Pemda) |
| Cakupan OPD / SKPD | Maksimal 1 OPD | Tanpa Batas OPD & Multi-Pemda |
| Pengguna & Aset | Maksimal 3 User & 200 Aset | Tanpa Batas (Sesuai Lisensi) |
| Ekspor & Impor | Terkunci | Excel Multi-Sheet (`.xlsx` 8 Sheet), CSV UUID, Impor CSV Queue |
| Sinkronisasi | Terkunci | Webhook SIPD, Sensus Offline PWA, Sync Backup Off-Site |
| Akuntansi & Pelaporan | Register KIB & KIR Dasar | CaLK LKPD, Scorecard OPD 0–100, Proyeksi 5 Thn, Ruang Audit ZIP |
| Keamanan & Anti-Ransomware | Keamanan Standar & Audit Log | Backup AES-256-GCM, Ransomware Canary, TTE BSrE, Cloudflare WAF |

---

## Fitur Utama
- **Siklus Penuh Permendagri 19/2016 jo. 7/2024**: RKBMD, Pengadaan SP2D + Belanja Penunjang, KIB A–F & ATB terpisah, KIR Ruangan, Surat Resmi multi-lampiran, Mutasi SKPD, Pindah Antar Pemda (P3D/Hibah), Sewa PAD, dan Peminjaman Aset Anti-Bentrok.
- **Akuntansi Pemerintahan KSAP (PP 71/2010)**: PSAP 05 Persediaan (FEFO), PSAP 07 Aset Tetap & Bultek 18, PSAP 10 Jurnal Koreksi Belanja Barang → Aset Tetap, dan Rekonsiliasi SIPD.
- **Indikator MCP KPK**: Register Sertifikasi Tanah BPN & sengketa, KDP (PHO/FHO → KIB C/D), PSU Pengembang, Asuransi & TGR (SKTJM), serta Rumah Dinas (SIP & deteksi pensiun).
- **Kodefikasi Nasional**: Kode Barang 7-Level (Permendagri 108/2016), Kode OPD (Permendagri 77/2020) unik per Pemda, dan Kode Anggaran SIPD 5-Level (Kepmendagri 900.1.15.5-1317/2023).
- **Keamanan SPBE/BSSN & Anti-Ransomware**: Backup harian AES-256-GCM + SHA-256 + Uji Restore + Sync Off-Site, Ransomware Canary, Edge WAF Shield, Cloudflare Origin Lock, Audit Log SHA-256, dan TTE BSrE BSSN.

---

## Instalasi Cepat (Windows Server / PC)
1. Unduh `aplikasi-aset-pemda.exe` dan `setup-pemda.ps1` ke satu folder (misal `C:\eBMD\`).
2. Pastikan PostgreSQL sudah terpasang, lalu jalankan PowerShell:
   ```powershell
   .\setup-pemda.ps1
   ```
3. Ikuti panduan interaktif (isi koneksi PostgreSQL & opsional Serial Number Enterprise). Browser otomatis terbuka ke `http://localhost:8000`.

---
© 2026 Aplikasi Aset Pemda (e-BMD Enterprise). Hak Cipta Dilindungi.
