# 🚀 QUICK START GUIDE

## ⚡ 5 MENIT SETUP

### 1️⃣ Setup Database (2 menit)

**Opsi A: phpMyAdmin (Recommended)**
```
1. Buka XAMPP > Start Apache & MySQL
2. Akses http://localhost/phpmyadmin
3. Klik "New" atau menu "+" di sidebar
4. Buat database: loker_db
5. Pilih database loker_db
6. Klik tab "Import"
7. Pilih file: database.sql
8. Klik "Go"
```

**Opsi B: Command Line**
```bash
mysql -u root -p < database.sql
# Masukkan password MySQL Anda (Enter jika kosong)
```

### 2️⃣ Update Environment Variables (1 menit)

Buka file `.env` dan sesuaikan:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=                    # Kosong jika tidak ada password
DB_NAME=loker_db
PORT=3000
JWT_SECRET=your_super_secret_key_here
NODE_ENV=development
```

### 3️⃣ Jalankan Server (1 menit)

```bash
npm start
```

Buka browser: **http://localhost:3000**

### 4️⃣ Mulai Testing! (1 menit)

✅ Klik "Daftar"
✅ Pilih "Pencari Kerja"
✅ Isi form & daftar
✅ Login & explore

---

## 📋 TEST SCENARIOS

### Scenario 1: Pencari Kerja

```
1. REGISTER
   - Klik "Daftar"
   - Pilih "Pencari Kerja"
   - Isi: Username, Email, Password, Nama, No HP
   - Klik "Daftar"

2. LOGIN
   - Klik "Masuk"
   - Isi Email & Password
   - Klik "Masuk"

3. EDIT PROFIL
   - Klik "Profil Saya" di navbar
   - Klik "Edit Profil"
   - Upload foto, isi data
   - Klik "Simpan"

4. TAMBAH SKILL
   - Di halaman profil
   - Input skill name & level
   - Klik "Tambah Skill"

5. TAMBAH PENDIDIKAN
   - Di halaman profil
   - Isi sekolah, degree, bidang, tahun
   - Klik "Tambah Pendidikan"

6. CARI LOWONGAN
   - Klik "Cari Lowongan" di navbar
   - Filter by posisi/lokasi/jenis kerja
   - Lihat detail lowongan
   - Klik "Lamar Sekarang"
   - Upload CV & cover letter
   - Submit

7. LIHAT STATUS LAMARAN
   - Klik "Lamaran Saya" di navbar
   - Lihat list lamaran & statusnya

8. NOTIFIKASI
   - Klik "Notifikasi" di navbar
   - Lihat notifikasi dari perusahaan
```

### Scenario 2: HRD/Perusahaan

```
1. REGISTER
   - Klik "Daftar"
   - Pilih "HRD / Perusahaan"
   - Isi: Username, Email, Password, Nama, No HP, Nama Perusahaan
   - Klik "Daftar"

2. LOGIN
   - Email & password yang terdaftar
   - Klik "Masuk"

3. LENGKAPI PROFIL PERUSAHAAN
   - Klik "Profil Perusahaan" di navbar
   - Isi semua data perusahaan
   - Klik "Buat Profil" atau "Simpan Perubahan"

4. POSTING LOWONGAN
   - Klik "Pasang Lowongan" di navbar
   - Klik "Lowongan Baru"
   - Isi form (Posisi, Deskripsi, Persyaratan, dll)
   - Klik "Posting Lowongan"

5. LIHAT DASHBOARD
   - Klik "Dashboard" di navbar
   - Lihat statistik (total lowongan, lamaran, dll)
   - Lihat lamaran terbaru

6. KELOLA LOWONGAN
   - Klik "Pasang Lowongan"
   - Lihat list lowongan
   - Klik "Edit" atau "Hapus"

7. LIHAT DATA PELAMAR
   - Klik "Data Pelamar" di navbar
   - Filter by status (pending, interview, accepted, rejected)
   - Klik pelamar untuk lihat detail

8. LIHAT DETAIL PELAMAR
   - Lihat profil, skill, pendidikan
   - Download CV
   - Update status lamaran
   - Notifikasi otomatis dikirim ke pelamar
```

---

## 🎯 URLS PENTING

### Public Routes
```
http://localhost:3000/              → Homepage
http://localhost:3000/login          → Login page
http://localhost:3000/daftar         → Register page
```

### Pencari Kerja Routes
```
http://localhost:3000/profil                    → Profile
http://localhost:3000/lowongan                  → List jobs
http://localhost:3000/lowongan/1                → Job detail (id=1)
http://localhost:3000/lamaran-saya              → My applications
http://localhost:3000/notifikasi                → Notifications
```

### HRD Routes
```
http://localhost:3000/dashboard                 → Dashboard
http://localhost:3000/profil-perusahaan         → Company profile
http://localhost:3000/pasang-lowongan           → Job postings
http://localhost:3000/pasang-lowongan/form      → New job form
http://localhost:3000/data-pelamar              → Applicants list
http://localhost:3000/data-pelamar/1            → Applicant detail (id=1)
```

### Auth Routes
```
POST http://localhost:3000/auth/login           → Login action
POST http://localhost:3000/auth/register        → Register action
GET  http://localhost:3000/auth/logout          → Logout
```

---

## 🔥 COMMON ISSUES & FIXES

### ❌ "Cannot connect to database"
```
✅ Pastikan MySQL sudah running
✅ Cek DB_USER & DB_PASSWORD di .env
✅ Pastikan database loker_db sudah dibuat
```

### ❌ "Port 3000 already in use"
```
✅ Ubah PORT di .env menjadi 3001 atau 3002
✅ Atau kill process: lsof -ti:3000 | xargs kill -9 (Mac/Linux)
```

### ❌ "File upload error"
```
✅ Hanya support PDF & DOCX untuk CV
✅ Max size 5MB
✅ Folder public/uploads harus writable
```

### ❌ "Login gagal"
```
✅ Pastikan email terdaftar benar
✅ Pastikan password benar (case sensitive)
✅ Clear browser cookies
```

### ❌ "Cannot find module"
```
✅ Jalankan: npm install
✅ Restart server
```

---

## 📊 FILE STRUCTURE

```
.
├── src/
│   ├── app.js                  ← Main app
│   ├── config/database.js      ← DB config
│   ├── controllers/            ← Business logic
│   ├── middleware/             ← Auth, upload
│   ├── routes/                 ← API routes
│   └── views/                  ← HTML templates
├── public/
│   ├── css/style.css           ← Styles
│   └── uploads/                ← User files
├── server.js                   ← Entry point
├── .env                        ← Config
└── database.sql                ← DB schema
```

---

## 🎓 LEARNING PATHS

### Untuk Beginner
1. Explore homepage
2. Register & login
3. Edit profil
4. Cari & lamar lowongan
5. Check status

### Untuk HRD
1. Register sebagai HRD
2. Lengkapi profil perusahaan
3. Post lowongan kerja
4. Check lamaran yang masuk
5. Update status lamaran

### Untuk Developer
1. Read SETUP_GUIDE.md
2. Explore folder structure
3. Check database.sql
4. Read controllers logic
5. Modify & test

---

## 💡 TIPS

1. **Testing Email:**
   - Gunakan real email untuk register (kalau integrasi email)
   - Atau gunakan email test seperti test@test.com

2. **Testing File Upload:**
   - Buat test PDF atau DOCX
   - Max 5MB
   - Cek folder public/uploads untuk verify

3. **Testing Notifications:**
   - Login as Pencari
   - Lamar lowongan
   - Login as HRD (buka tab baru)
   - Lihat notifikasi masuk
   - Update status lamaran
   - Balik ke Pencari tab, refresh
   - Lihat notifikasi update

4. **Testing Database:**
   - buka phpMyAdmin
   - Select loker_db
   - Lihat data di tables

---

## ✅ CHECKLIST SEBELUM PRODUCTION

- [ ] Database sudah setup (loker_db dengan semua tabel)
- [ ] .env sudah dikonfigurasi dengan benar
- [ ] npm install sudah selesai
- [ ] Server bisa start tanpa error
- [ ] Bisa register & login
- [ ] Bisa upload file
- [ ] Bisa posting lowongan (HRD)
- [ ] Bisa lamar kerja (Pencari)
- [ ] Notifikasi berjalan
- [ ] Responsive design OK
- [ ] All links working
- [ ] No console errors

---

## 🚀 NEXT STEPS

1. **Kustomisasi**
   - Ubah logo/branding
   - Sesuaikan warna (Tailwind)
   - Tambah company info

2. **Testing Ekstensif**
   - Test semua fitur
   - Test error scenarios
   - Test di mobile

3. **Deployment** (Optional)
   - Deploy ke Heroku
   - Setup database di hosting
   - Configure domain

4. **Enhancement** (Future)
   - Email notifications
   - Chat feature
   - Advanced analytics
   - Mobile app

---

**Selamat! Website sudah siap! 🎉**

Jika ada pertanyaan, check SETUP_GUIDE.md atau FEATURES.md

Happy Coding! ✨
