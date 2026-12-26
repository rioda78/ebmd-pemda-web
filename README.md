# Aplikasi Aset Pemda (e-BMD Enterprise) — Situs Pemasaran & Distribusi Biner

Repositori terpisah khusus untuk **halaman pemasaran (GitHub Pages / Cloudflare Pages)**, **Buku Panduan A–Z (.docx)**, dan **distribusi biner tunggal `.exe`** tanpa menyertakan source code aplikasi.

## Isi Repositori
- `index.html` & `styles.css` — Landing page pemasaran produk siap tayang di GitHub Pages / Netlify / Cloudflare Pages.
- `releases/aplikasi-aset-pemda.exe` — Biner tunggal Windows 64-bit (seluruh frontend tertanam di memori, tanpa folder source code).
- `releases/aplikasi-aset-pemda.exe.sha256` — Checksum integritas SHA-256 resmi.
- `docs/Petunjuk_Penggunaan_Aplikasi_Aset_Pemda.docx` — Buku Panduan Lengkap A sampai Z (12 Bab + 12 tangkapan layar).
- `assets/screenshots/` — Galeri tangkapan layar antarmuka aplikasi.

## Cara Publikasi ke GitHub Pages
1. Buat repositori publik baru di GitHub (misal `ebmd-pemda-web`) — terpisah dari repositori private source code.
2. Buka folder `e:\proyek\ebmd-pemda-web` di GitHub Desktop atau jalankan:
   ```powershell
   git remote add origin https://github.com/<username>/ebmd-pemda-web.git
   git push -u origin main
   ```
3. Di GitHub → **Settings → Pages → Branch: `main` / `/ (root)`** → Save. Website pemasaran dan tautan unduhan `.exe` langsung aktif!
