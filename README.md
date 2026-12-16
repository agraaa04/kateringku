# KateringKu

Website katering: React (Vite) untuk frontend, Express untuk backend, MySQL untuk database.
Gambar menu disimpan di Cloudinary, dan link-nya sudah ada di file SQL. Jadi setelah database diimport, foto makanan langsung muncul.

## Yang perlu disiapkan

- Node.js 18 atau lebih baru
- MySQL. Bisa pakai XAMPP (MariaDB) atau MySQL 8.

## Cara menjalankan

1. **Nyalakan MySQL**, misalnya lewat XAMPP: Start MySQL Database.

2. **Import database.** File SQL ini otomatis membuat database `catering_uts_awp`.
   - Lewat phpMyAdmin: buka tab Import, lalu pilih `backend/database_schema.sql`.
   - Lewat terminal: `mysql -u root < backend/database_schema.sql`

3. **Buat file `.env`:**
   ```bash
   cp backend/env.example backend/.env
   cp frontend/env.example frontend/.env
   ```
   Isi `backend/.env` dengan:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=
   DB_NAME=catering_uts_awp
   JWT_SECRET=string_acak_yang_panjang
   PORT=5000
   CLOUDINARY_CLOUD_NAME=
   CLOUDINARY_API_KEY=
   CLOUDINARY_API_SECRET=
   ```
   Kunci Cloudinary hanya dipakai untuk upload gambar menu baru. Gambar yang sudah ada tetap tampil walaupun kuncinya kosong.

4. **Install dan jalankan.** Perintah ini dijalankan dari folder utama:
   ```bash
   npm run install-all
   npm run dev
   ```
   Setelah itu buka http://localhost:5173.

## Akun admin

- Email: `admin@admin.com`
- Password: `admin123`

Untuk akun pelanggan, daftar sendiri lewat halaman Register.

## Catatan untuk macOS

Port 5000 dipakai AirPlay Receiver. Kalau backend langsung berhenti setelah dijalankan, ganti ke port lain di kedua file ini:

- `backend/.env`: `PORT=5001`
- `frontend/.env`: `VITE_API_URL=http://localhost:5001`
