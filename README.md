# KateringKu

**Demo:** https://kateringku-seven.vercel.app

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

## Deploy online (Vercel + Aiven)

Website online: **https://kateringku-seven.vercel.app**

Di Vercel, project ini dijalankan sebagai dua *services* (lihat `vercel.json`): `frontend/` (Vite, file statis) dan `backend/` (Express, serverless). Request `/api/*` diarahkan ke backend, sisanya ke frontend.

1. **Database (Aiven):** buat service MySQL dengan Free plan, lalu import `backend/database_schema.sql` ke database itu.
2. **Vercel:** pilih Add New, lalu Project, lalu import repo ini. Isi environment variable berikut:
   - `DATABASE_URL`: Service URI dari Aiven. Ganti `/defaultdb` dengan `/catering_uts_awp`.
   - `JWT_SECRET`: string acak yang panjang.
   - `CLOUDINARY_*`: opsional, hanya dipakai untuk upload gambar menu baru.
3. Klik Deploy. Website bisa dibuka di `https://<nama-project>.vercel.app`.

`render.yaml` tetap disediakan kalau ingin deploy ke Render.

Untuk mencoba mode production di laptop (satu server Express yang juga menyajikan hasil build React):

```bash
npm run build
npm start   # buka http://localhost:5000 (atau PORT di backend/.env)
```
