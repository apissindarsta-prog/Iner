# 🔌 API ENDPOINTS DOCUMENTATION

## Base URL
```
http://localhost:3000
```

---

## 🔐 AUTHENTICATION ROUTES

### Register
```
POST /auth/register
Content-Type: application/x-www-form-urlencoded

Payload:
- username (required)
- email (required)
- password (required, min 6 chars)
- confirm_password (required)
- full_name (required)
- phone
- user_type (required) - 'pencari' atau 'hrd'
- birth_date (for pencari)
- city (for pencari)
- company_name (for hrd)
- company_website (for hrd)

Response: Redirect ke / dengan session/cookie

Example:
POST http://localhost:3000/auth/register
username=john&email=john@test.com&password=123456&...
```

### Login
```
POST /auth/login
Content-Type: application/x-www-form-urlencoded

Payload:
- email (required)
- password (required)

Response: Redirect ke / dengan session/cookie

Example:
POST http://localhost:3000/auth/login
email=john@test.com&password=123456
```

### Logout
```
GET /auth/logout

Response: Redirect ke /
```

---

## 📄 PUBLIC ROUTES

### Homepage
```
GET /

Response: Render index.ejs dengan list lowongan terbaru
```

### Login Page
```
GET /login

Response: Render login.ejs
```

### Register Page
```
GET /daftar

Response: Render register.ejs
```

### 404 Not Found
```
GET /any-invalid-route

Response: Render 404.ejs
```

---

## 👤 PENCARI KERJA ROUTES

*Semua route memerlukan authentication dan user_type = 'pencari'*

### Get Profile
```
GET /profil

Response: Render profile.ejs dengan:
- user (object)
- skills (array)
- education (array)
```

### Update Profile
```
POST /profil/update
Content-Type: multipart/form-data

Payload:
- full_name
- phone
- birth_date
- city
- province
- bio
- profile_pic (file)

Response: Redirect ke /profil
```

### Add Skill
```
POST /profil/skill/add
Content-Type: application/x-www-form-urlencoded

Payload:
- skill_name (required)
- proficiency - 'beginner', 'intermediate', 'expert'

Response: Redirect ke /profil
```

### Delete Skill
```
GET /profil/skill/delete/:skillId

Response: Redirect ke /profil
```

### Add Education
```
POST /profil/education/add
Content-Type: application/x-www-form-urlencoded

Payload:
- school_name (required)
- degree (required)
- field_of_study (required)
- start_year (required)
- end_year

Response: Redirect ke /profil
```

### Delete Education
```
GET /profil/education/delete/:eduId

Response: Redirect ke /profil
```

### Get Job Listings
```
GET /lowongan
Query Parameters:
- position (optional) - filter by position name
- location (optional) - filter by city
- job_type (optional) - 'full time', 'part time', 'magang', 'contract'
- keyword (optional) - search in position & description

Response: Render jobs.ejs dengan:
- jobs (array)
- filters (object)

Example:
GET /lowongan?position=Developer&location=Jakarta&job_type=full%20time
```

### Get Job Detail
```
GET /lowongan/:jobId

Response: Render job-detail.ejs dengan:
- job (object with company info)
- hasApplied (boolean)
```

### Apply Job
```
POST /lowongan/:jobId/apply
Content-Type: multipart/form-data

Payload:
- cv_file (required) - file (PDF/DOCX, max 5MB)
- cover_letter (optional) - text

Response: Redirect ke /lamaran-saya
Side Effects: Create notification untuk HRD
```

### Get My Applications
```
GET /lamaran-saya

Response: Render applications.ejs dengan:
- applications (array) dengan status
```

### Get Notifications
```
GET /notifikasi

Response: Render notifications.ejs dengan:
- notifications (array)
Side Effects: Mark all notifikasi sebagai read
```

### Bookmark Job
```
POST /lamaran-saya/bookmark/:jobId

Response: Redirect ke /lamaran-saya
```

---

## 🏢 HRD ROUTES

*Semua route memerlukan authentication dan user_type = 'hrd'*

### Get Dashboard
```
GET /dashboard

Response: Render dashboard.ejs dengan:
- company (object)
- stats (object) - jobs count, applications count, new applications count
- recentApplications (array) - 10 terakhir
```

### Get Company Profile
```
GET /profil-perusahaan

Response: Render company-profile.ejs dengan:
- company (object atau null)
```

### Update/Create Company Profile
```
POST /profil-perusahaan/update
Content-Type: application/x-www-form-urlencoded

Payload:
- company_name (required)
- company_email (required)
- company_phone
- company_website
- address
- city
- province
- employee_count
- industry
- company_description

Response: Redirect ke /profil-perusahaan
```

### Get Job Postings
```
GET /pasang-lowongan

Response: Render job-postings.ejs dengan:
- jobs (array)
```

### Get Post Job Form
```
GET /pasang-lowongan/form

Response: Render post-job.ejs dengan:
- company (object)
```

### Post New Job
```
POST /pasang-lowongan
Content-Type: application/x-www-form-urlencoded

Payload:
- position_name (required)
- job_type (required)
- experience_level
- location
- city (required)
- province
- salary_min (optional)
- salary_max (optional)
- position_description (required)
- requirements (required)
- qualifications

Response: Redirect ke /pasang-lowongan
```

### Get Edit Job Form
```
GET /pasang-lowongan/edit/:jobId

Response: Render edit-job.ejs dengan:
- job (object)
```

### Update Job
```
POST /pasang-lowongan/update/:jobId
Content-Type: application/x-www-form-urlencoded

Payload: (sama dengan POST /pasang-lowongan)

Response: Redirect ke /pasang-lowongan
Validation: HRD hanya bisa edit miliknya
```

### Delete Job
```
GET /pasang-lowongan/delete/:jobId

Response: Redirect ke /pasang-lowongan
Validation: Confirm dialog & HRD ownership
```

### Get Applicants List
```
GET /data-pelamar
Query Parameters:
- status (optional) - 'pending', 'interview', 'accepted', 'rejected'

Response: Render applicants.ejs dengan:
- applicants (array)
- filterStatus (string)

Example:
GET /data-pelamar?status=pending
```

### Get Applicant Detail
```
GET /data-pelamar/:appId

Response: Render applicant-detail.ejs dengan:
- application (object - lengkap dengan user data)
- skills (array)
- education (array)
```

### Update Application Status
```
POST /data-pelamar/:appId/status
Content-Type: application/x-www-form-urlencoded

Payload:
- status (required) - 'pending', 'interview', 'accepted', 'rejected'

Response: Redirect ke /data-pelamar
Side Effects: Create notification untuk pelamar
```

---

## 📊 STATUS CODES

```
200 OK - Request berhasil
201 Created - Resource berhasil dibuat
400 Bad Request - Input tidak valid
401 Unauthorized - User tidak ter-autentikasi
403 Forbidden - User tidak punya akses
404 Not Found - Resource tidak ditemukan
500 Internal Server Error - Error di server
```

---

## 🔒 AUTHENTICATION

Semua request ke protected routes memerlukan:
- JWT Token di cookie (nama: `token`)
- Header `Content-Type` yang sesuai

Token berisi:
```json
{
  "id": 1,
  "email": "user@test.com",
  "user_type": "pencari" atau "hrd",
  "iat": 1234567890,
  "exp": 1234654290
}
```

---

## 📤 FILE UPLOAD

### CV Upload
- Endpoint: `/lowongan/:jobId/apply` dan form profile
- Accepted: PDF, DOCX
- Max Size: 5MB
- Field Name: `cv_file`

### Profile Picture Upload
- Endpoint: `/profil/update`
- Accepted: JPG, PNG, GIF
- Max Size: 5MB
- Field Name: `profile_pic`

### Upload Response
```
Success: File disimpan ke /public/uploads/
Path: /uploads/fieldname-timestamp.ext

Validasi:
- File type check via MIME type
- File size check
- Filename sanitization
```

---

## 🗂️ RESPONSE FORMATS

### Successful Redirect
```
HTTP/1.1 302 Found
Location: /next-page
Set-Cookie: token=...
```

### HTML Response (Render)
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

(HTML dari EJS template)
```

### Error Response
```
HTTP/1.1 500 Internal Server Error
Content-Type: text/plain

Terjadi kesalahan
```

---

## 🧪 CURL EXAMPLES

### Register
```bash
curl -X POST http://localhost:3000/auth/register \
  -d "username=john&email=john@test.com&password=123456&full_name=John&phone=08123456&user_type=pencari"
```

### Login
```bash
curl -X POST http://localhost:3000/auth/login \
  -d "email=john@test.com&password=123456" \
  -c cookies.txt
```

### Get Profile
```bash
curl -X GET http://localhost:3000/profil \
  -b cookies.txt
```

### Post Job
```bash
curl -X POST http://localhost:3000/pasang-lowongan \
  -b cookies.txt \
  -d "position_name=Developer&job_type=full%20time&city=Jakarta&position_description=Hire%20a%20developer&requirements=Experience&qualifications=Good%20skills"
```

### Apply Job
```bash
curl -X POST http://localhost:3000/lowongan/1/apply \
  -b cookies.txt \
  -F "cv_file=@resume.pdf" \
  -F "cover_letter=I am interested in this position"
```

---

## 🔍 DATABASE QUERIES

Berikut SQL queries yang digunakan:

### Get Home Jobs
```sql
SELECT p.*, c.company_name 
FROM positions p
JOIN companies c ON p.company_id = c.id
WHERE p.is_active = TRUE
ORDER BY p.created_at DESC
LIMIT 6
```

### Get Applications by User
```sql
SELECT a.*, p.position_name, c.company_name 
FROM applications a 
JOIN positions p ON a.position_id = p.id 
JOIN companies c ON a.company_id = c.id 
WHERE a.user_id = ? 
ORDER BY a.created_at DESC
```

### Get Applicants by Company
```sql
SELECT a.*, u.full_name, u.email, p.position_name 
FROM applications a 
JOIN users u ON a.user_id = u.id 
JOIN positions p ON a.position_id = p.id 
WHERE a.company_id = ? AND a.status = ?
ORDER BY a.created_at DESC
```

---

## ⚙️ MIDDLEWARE

### Auth Middleware
- `verifyToken` - Verify & decode JWT token
- `isAuthenticated` - Redirect to login jika tidak authenticated
- `checkUserType(type)` - Check user type & reject jika tidak sesuai

### Upload Middleware
- `multer.single('fieldname')` - Handle single file upload
- File validation & sanitization

---

## 🚀 PERFORMANCE TIPS

1. **Database Indexing**
   - Sudah ada index pada foreign keys & frequently queried columns

2. **Connection Pooling**
   - MySQL pool dengan max 10 connections

3. **File Size Limit**
   - Max 5MB untuk prevent server overload

4. **Query Optimization**
   - Gunakan JOIN untuk menghindari N+1 queries

---

**API Documentation Complete!** ✨

Untuk informasi lebih lanjut, baca:
- SETUP_GUIDE.md
- FEATURES.md
- QUICK_START.md
