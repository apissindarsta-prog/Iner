# 💼 LOKER - Platform Pencari Kerja Digital

Website platform pencari kerja yang menghubungkan pencari kerja dengan perusahaan/HRD secara digital, lengkap dengan sistem profil, posting lowongan, dan manajemen lamaran kerja.

![Status](https://img.shields.io/badge/Status-Complete-brightgreen)
![Version](https://img.shields.io/badge/Version-1.0.0-blue)
![License](https://img.shields.io/badge/License-MIT-green)

---

## 🎯 Deskripsi Project

**LOKER** adalah platform digital yang memudahkan:
- **Pencari Kerja** untuk mencari, melamar, dan memantau status lamaran kerja mereka
- **HRD/Perusahaan** untuk posting lowongan, mengelola pelamar, dan melakukan proses rekrutmen secara efisien

Teknologi yang digunakan:
- **Backend**: Node.js + Express.js
- **Database**: MySQL
- **Frontend**: EJS Template Engine + Tailwind CSS
- **Security**: JWT Token + bcryptjs Password Hashing

---

## ✨ FITUR UTAMA

### 👤 Untuk Pencari Kerja

- ✅ **Registrasi & Login** - Buat akun dengan data pribadi
- ✅ **Profil Digital** - Upload foto, CV, skill, dan pendidikan
- ✅ **Cari Lowongan** - Filter by posisi, lokasi, jenis kerja
- ✅ **Lamar Kerja** - Upload CV & cover letter
- ✅ **Pantau Status** - Lihat status lamaran (pending, interview, accepted, rejected)
- ✅ **Notifikasi** - Terima notifikasi dari perusahaan
- ✅ **Bookmark** - Simpan lowongan favorit

### 🏢 Untuk HRD/Perusahaan

- ✅ **Registrasi & Login** - Buat akun perusahaan
- ✅ **Profil Perusahaan** - Lengkapi data perusahaan (industri, lokasi, dll)
- ✅ **Posting Lowongan** - Buat lowongan baru dengan detail lengkap
- ✅ **Kelola Lowongan** - Edit dan hapus lowongan
- ✅ **Dashboard** - Lihat statistik lamaran
- ✅ **Data Pelamar** - Lihat daftar pelamar dengan filter status
- ✅ **Detail Pelamar** - Lihat profil, skill, pendidikan, download CV
- ✅ **Update Status** - Update status lamaran dan kirim notifikasi

---

## 🚀 QUICK START

### Prerequisites
- Node.js (v14+)
- MySQL Server
- npm atau yarn

### Installation

1. **Clone Repository**
```bash
cd "c:\Users\MyBook Hype AMD\Desktop\web Industri"
```

2. **Setup Database**
```bash
mysql -u root < database.sql
# atau import database.sql via phpMyAdmin
```

3. **Update Environment Variables**
```bash
# Edit file .env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=        # Kosong jika tidak ada
DB_NAME=loker_db
PORT=3000
JWT_SECRET=your_secret_key_here
NODE_ENV=development
```

4. **Install Dependencies**
```bash
npm install
```

5. **Run Server**
```bash
npm start
# Server berjalan di http://localhost:3000
```

---

## 📁 FOLDER STRUCTURE

```
.
├── src/
│   ├── app.js                      # Konfigurasi Express
│   ├── config/
│   │   └── database.js             # Konfigurasi MySQL
│   ├── controllers/
│   │   ├── authController.js       # Login & Register
│   │   ├── indexController.js      # Homepage
│   │   ├── pencariController.js    # Fitur Pencari
│   │   └── hrdController.js        # Fitur HRD
│   ├── middleware/
│   │   ├── auth.js                 # Authentication
│   │   └── upload.js               # File Upload
│   ├── routes/
│   │   ├── index.js                # Routes umum
│   │   ├── auth.js                 # Auth routes
│   │   ├── pencari.js              # Pencari routes
│   │   └── hrd.js                  # HRD routes
│   └── views/
│       ├── index.ejs               # Homepage
│       ├── login.ejs               # Login
│       ├── register.ejs            # Register
│       ├── 404.ejs                 # Not Found
│       ├── pencari/                # Pencari views
│       │   ├── profile.ejs
│       │   ├── jobs.ejs
│       │   ├── job-detail.ejs
│       │   ├── applications.ejs
│       │   └── notifications.ejs
│       ├── hrd/                    # HRD views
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
│   │   └── style.css               # Tailwind CSS
│   ├── js/
│   └── uploads/                    # User uploads
├── server.js                       # Entry point
├── package.json                    # Dependencies
├── .env                            # Environment config
├── database.sql                    # Database schema
├── tailwind.config.js              # Tailwind config
├── postcss.config.js               # PostCSS config
├── SETUP_GUIDE.md                  # Detailed setup guide
├── FEATURES.md                     # Complete features list
├── QUICK_START.md                  # Quick start guide
└── README.md                       # This file
```

---

## 🗄️ DATABASE SCHEMA

11 Tabel dengan relasi lengkap:

- **users** - User account (Pencari + HRD)
- **companies** - Company profile
- **positions** - Job postings
- **applications** - Job applications
- **user_skills** - Skill pencari kerja
- **user_education** - Education history
- **messages** - Chat messages (ready for enhancement)
- **notifications** - Notifications
- **bookmarks** - Saved jobs
- Plus constraints & indexes

---

## 🔐 SECURITY FEATURES

- ✅ Password Hashing (bcryptjs)
- ✅ JWT Token Authentication
- ✅ Role-based Authorization
- ✅ Input Validation
- ✅ File Type Validation
- ✅ File Size Limit (5MB)
- ✅ SQL Injection Prevention
- ✅ CORS Security
- ✅ Environment Variables

---

## 📱 RESPONSIVE DESIGN

- ✅ Mobile-first approach
- ✅ Tailwind CSS Grid System
- ✅ Touch-friendly UI
- ✅ Fast Loading
- ✅ Cross-browser Compatible

---

## 🧪 TESTING GUIDE

### Test Pencari Kerja
```
1. Register sebagai Pencari Kerja
2. Edit profil & upload foto
3. Tambah skill & pendidikan
4. Cari lowongan
5. Lamar lowongan
6. Check status & notifikasi
```

### Test HRD
```
1. Register sebagai HRD
2. Lengkapi profil perusahaan
3. Post lowongan baru
4. View dashboard & stats
5. View & manage applicants
6. Update status lamaran
```

---

## 📚 DEPENDENCIES

```json
{
  "express": "^4.18.0",
  "ejs": "^3.1.0",
  "mysql2": "^3.0.0",
  "dotenv": "^16.0.0",
  "bcryptjs": "^2.4.3",
  "jsonwebtoken": "^9.0.0",
  "multer": "^1.4.5",
  "tailwindcss": "^3.0.0",
  "postcss": "^8.4.0",
  "autoprefixer": "^10.4.0",
  "cookie-parser": "^1.4.6"
}
```

---

## 🛠️ AVAILABLE SCRIPTS

```bash
# Start production server
npm start

# Start development server with nodemon
npm run dev

# Run tests (optional)
npm test
```

---

## 🐛 TROUBLESHOOTING

### Database Connection Error
- Pastikan MySQL running
- Cek credentials di .env
- Verify database loker_db sudah dibuat

### Port Already in Use
- Ubah PORT di .env
- Atau kill process: `lsof -ti:3000 | xargs kill -9`

### File Upload Error
- Hanya support PDF/DOCX untuk CV
- Max size 5MB
- Check permissions folder public/uploads

### Module Not Found
- Run: `npm install`
- Restart server

---

## 📖 DOCUMENTATION

- [SETUP_GUIDE.md](SETUP_GUIDE.md) - Detailed setup instructions
- [FEATURES.md](FEATURES.md) - Complete feature list
- [QUICK_START.md](QUICK_START.md) - Quick start guide

---

## 🚀 DEPLOYMENT

### Deploy ke Heroku
```bash
heroku login
heroku create app-name
heroku config:set DB_HOST=xxx DB_USER=xxx DB_PASSWORD=xxx
git push heroku main
```

### Deploy ke VPS
```bash
# SSH ke VPS
# Install Node.js, MySQL
# Clone repository
# Setup .env
# npm install
# npm start (dengan PM2 atau supervisor)
```

---

## 🎓 LEARNING RESOURCES

- [Node.js Documentation](https://nodejs.org/docs/)
- [Express.js Guide](https://expressjs.com/)
- [EJS Documentation](https://ejs.co/)
- [Tailwind CSS Docs](https://tailwindcss.com/)
- [MySQL Documentation](https://dev.mysql.com/doc/)

---

## 📋 TODO/FUTURE ENHANCEMENTS

- [ ] Real-time chat using Socket.IO
- [ ] Email notifications
- [ ] Video interview integration
- [ ] Advanced analytics & reporting
- [ ] Admin panel
- [ ] Payment integration
- [ ] Mobile app (React Native/Flutter)
- [ ] Skills recommendation engine
- [ ] Company verification badge
- [ ] Interview scheduling

---

## 👥 CONTRIBUTORS

Created with ❤️ for job seekers and HR professionals.

---

## 📄 LICENSE

MIT License - feel free to use this project for personal or commercial purposes.

---

## 📞 SUPPORT

Jika ada pertanyaan atau bug report, silakan buat issue atau hubungi tim development.

---

## ✨ ACKNOWLEDGMENTS

- Inspired by job portal platforms like LinkedIn Jobs, Indeed, Glints
- Built with modern web technologies
- Designed for Indonesian job market

---

## 🎉 STATUS

**PROJECT COMPLETED** ✅

Website sudah 100% siap digunakan dengan semua fitur lengkap sesuai requirement!

**Terima kasih telah menggunakan LOKER!** 🚀

---

**Last Updated**: January 14, 2026
**Version**: 1.0.0
**Status**: Production Ready

Happy Coding! 💻✨
