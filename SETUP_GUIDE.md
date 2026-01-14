# 📋 PETUNJUK SETUP WEBSITE PENCARI KERJA

## ✅ Struktur Project

Project sudah lengkap dengan semua fitur! Berikut struktur folder:

```
web Industri/
├── src/
│   ├── app.js                    # Konfigurasi Express
│   ├── config/
│   │   └── database.js           # Konfigurasi MySQL
│   ├── controllers/
│   │   ├── authController.js     # Login & Register
│   │   ├── indexController.js    # Homepage
│   │   ├── pencariController.js  # Fitur Pencari Kerja
│   │   └── hrdController.js      # Fitur HRD
│   ├── middleware/
│   │   ├── auth.js               # Authentication & Authorization
│   │   └── upload.js             # File upload (CV, Foto)
│   ├── routes/
│   │   ├── index.js              # Routes umum
│   │   ├── auth.js               # Routes auth
│   │   ├── pencari.js            # Routes pencari kerja
│   │   └── hrd.js                # Routes HRD
│   └── views/
│       ├── index.ejs             # Homepage
│       ├── login.ejs             # Login
│       ├── register.ejs          # Register
│       ├── 404.ejs               # Not Found
│       ├── pencari/              # Views Pencari Kerja
│       │   ├── profile.ejs
│       │   ├── jobs.ejs
│       │   ├── job-detail.ejs
│       │   ├── applications.ejs
│       │   └── notifications.ejs
│       ├── hrd/                  # Views HRD
│       │   ├── dashboard.ejs
│       │   ├── company-profile.ejs
│       │   ├── job-postings.ejs
│       │   ├── post-job.ejs
│       │   ├── edit-job.ejs
│       │   ├── applicants.ejs
│       │   └── applicant-detail.ejs
│       └── partials/
│           ├── navbar.ejs
│           └── footer.ejs
├── public/
│   ├── css/
│   │   └── style.css             # Tailwind CSS
│   ├── js/
│   └── uploads/                  # Upload folder
├── database.sql                  # Schema MySQL
├── server.js                     # Entry point
├── package.json                  # Dependencies
├── .env                          # Environment variables
├── tailwind.config.js            # Tailwind config
└── postcss.config.js             # PostCSS config
```

---

## 🔧 SETUP DATABASE

### 1. Install MySQL (jika belum)
- Download: https://dev.mysql.com/downloads/mysql/
- Atau gunakan: https://www.apachefriends.org/ (XAMPP)

### 2. Buat Database
Buka MySQL Command Line atau phpMyAdmin dan jalankan:

```sql
-- Copy semua isi dari file: database.sql
-- Dan jalankan di MySQL
```

Atau di terminal:
```bash
mysql -u root < database.sql
```

### 3. Update .env
Buka file `.env` dan sesuaikan:

```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=         # Masukkan password MySQL Anda (kosong jika tidak ada)
DB_NAME=loker_db
PORT=3000
JWT_SECRET=your_jwt_secret_key_here
NODE_ENV=development
```

---

## 🚀 CARA MENJALANKAN

### Terminal 1 - Jalankan Server
```bash
npm start
```

Server akan berjalan di: http://localhost:3000

### (Optional) Terminal 2 - Development Mode dengan Auto-reload
```bash
npm install -g nodemon
nodemon server.js
```

---

## 📝 FITUR YANG TERSEDIA

### 🔐 AUTHENTIKASI
- ✅ Register (Pencari Kerja & HRD)
- ✅ Login
- ✅ Logout
- ✅ JWT Token & Cookie-based Session
- ✅ Password Hashing (bcryptjs)

### 👤 FITUR PENCARI KERJA

#### Profile
- ✅ Lihat & Edit Profil
- ✅ Upload Foto Profil
- ✅ Tambah/Hapus Skill
- ✅ Tambah/Hapus Pendidikan

#### Cari Kerja
- ✅ List Lowongan Kerja
- ✅ Filter: Posisi, Lokasi, Jenis Kerja
- ✅ Lihat Detail Lowongan
- ✅ Info Perusahaan

#### Lamaran
- ✅ Lamar Pekerjaan (dengan CV & Cover Letter)
- ✅ Lihat Status Lamaran (pending/interview/accepted/rejected)
- ✅ Riwayat Lamaran

#### Notifikasi
- ✅ Terima notifikasi dari perusahaan
- ✅ Lihat riwayat notifikasi

### 🏢 FITUR HRD/PERUSAHAAN

#### Dashboard
- ✅ Statistik (Lowongan, Lamaran, Lamaran Baru)
- ✅ Lamaran Terbaru

#### Profile Perusahaan
- ✅ Buat/Edit Profile Perusahaan
- ✅ Info lengkap (Alamat, Industri, Jumlah Karyawan, dll)

#### Posting Lowongan
- ✅ Buat Lowongan Baru
- ✅ Edit Lowongan
- ✅ Hapus Lowongan
- ✅ Kelola Status Lowongan

#### Data Pelamar
- ✅ Lihat Daftar Pelamar
- ✅ Filter: Berdasarkan Status
- ✅ Lihat Detail Pelamar (Profil, Skill, Pendidikan)
- ✅ Download CV
- ✅ Update Status Lamaran (pending/interview/accepted/rejected)
- ✅ Notifikasi otomatis ke pelamar

---

## 💾 FITUR TAMBAHAN

### Upload Files
- ✅ Upload CV (PDF, DOCX) - max 5MB
- ✅ Upload Foto Profil (JPG, PNG, GIF)

### Database
- ✅ 11 Tabel lengkap (users, companies, positions, applications, skills, education, messages, notifications, bookmarks)
- ✅ Relasi Foreign Key
- ✅ Index untuk performa

### Security
- ✅ Password Hashing
- ✅ JWT Authentication
- ✅ User Type Authorization
- ✅ Input Validation

---

## 🧪 TESTING FITUR

### 1. REGISTER & LOGIN
- [ ] Buka: http://localhost:3000/daftar
- [ ] Register sebagai Pencari Kerja
- [ ] Login dengan akun tersebut
- [ ] Cek navbar berubah ke menu Pencari Kerja
- [ ] Logout dan register sebagai HRD
- [ ] Login HRD dan cek menu HRD muncul

### 2. PENCARI KERJA
- [ ] Edit Profil (/profil)
- [ ] Upload Foto Profil
- [ ] Tambah Skill
- [ ] Tambah Pendidikan
- [ ] Lihat Lowongan (/lowongan)
- [ ] Filter Lowongan
- [ ] Lihat Detail Lowongan
- [ ] Lamar Lowongan (dengan CV)
- [ ] Lihat Status Lamaran (/lamaran-saya)
- [ ] Lihat Notifikasi (/notifikasi)

### 3. HRD
- [ ] Lengkapi Profile Perusahaan (/profil-perusahaan)
- [ ] Posting Lowongan Baru (/pasang-lowongan/form)
- [ ] Lihat List Lowongan (/pasang-lowongan)
- [ ] Edit Lowongan
- [ ] Hapus Lowongan
- [ ] Lihat Dashboard (/dashboard)
- [ ] Lihat Data Pelamar (/data-pelamar)
- [ ] Filter Pelamar berdasarkan Status
- [ ] Lihat Detail Pelamar (/data-pelamar/:id)
- [ ] Update Status Lamaran
- [ ] Download CV Pelamar

---

## 🐛 TROUBLESHOOTING

### Database Connection Error
```
Error: Cannot connect to database
```
**Solusi:**
1. Pastikan MySQL sudah running
2. Cek password DB_PASSWORD di .env
3. Pastikan database sudah dibuat (jalankan database.sql)

### Port 3000 sudah digunakan
```
Error: listen EADDRINUSE: address already in use :::3000
```
**Solusi:**
- Ubah PORT di .env menjadi port lain (3001, 3002, dll)
- Atau kill process yang menggunakan port 3000

### File Upload Error
```
Error: CV harus format PDF atau DOCX
```
**Solusi:**
- Hanya support PDF dan DOCX untuk CV
- Max size 5MB
- Foto profil hanya support JPG, PNG, GIF

### Session/Cookie tidak bekerja
**Solusi:**
- Pastikan cookie-parser sudah install
- Clear browser cookies
- Restart server

---

## 📚 DEPENDENCIES

```json
{
  "express": "^4.18.0",          // Web Framework
  "ejs": "^3.1.0",                // Template Engine
  "mysql2": "^3.0.0",             // Database Driver
  "dotenv": "^16.0.0",            // Environment Variables
  "bcryptjs": "^2.4.3",           // Password Hashing
  "jsonwebtoken": "^9.0.0",       // JWT Token
  "multer": "^1.4.5",             // File Upload
  "tailwindcss": "^3.0.0",        // CSS Framework
  "postcss": "^8.4.0",            // CSS Processing
  "autoprefixer": "^10.4.0",      // CSS Vendor Prefix
  "cookie-parser": "^1.4.6"       // Cookie Parsing
}
```

---

## 📄 DEPLOYMENT (Optional)

### Deploy ke Heroku
```bash
# Install Heroku CLI
# Login
heroku login

# Create app
heroku create app-name

# Set environment variables
heroku config:set DB_HOST=xxx DB_USER=xxx DB_PASSWORD=xxx

# Deploy
git push heroku main
```

---

## 📞 SUPPORT

Jika ada error atau pertanyaan, cek:
1. Console terminal (lihat error messages)
2. Browser DevTools (F12) - Network & Console tab
3. Database (pastikan sudah create dengan database.sql)
4. .env file (pastikan semua variable sudah diisi)

---

✨ **Website sudah siap digunakan! Selamat mencoba!** ✨
