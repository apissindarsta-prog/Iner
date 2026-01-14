-- Create Database
CREATE DATABASE IF NOT EXISTS loker_db;
USE loker_db;

-- Table: users (Pencari Kerja)
CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  full_name VARCHAR(100),
  phone VARCHAR(20),
  profile_pic VARCHAR(255),
  bio TEXT,
  birth_date DATE,
  address TEXT,
  city VARCHAR(50),
  province VARCHAR(50),
  user_type ENUM('pencari', 'hrd') DEFAULT 'pencari',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Table: companies (Perusahaan)
CREATE TABLE IF NOT EXISTS companies (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  company_name VARCHAR(100) UNIQUE NOT NULL,
  company_logo VARCHAR(255),
  company_description TEXT,
  company_website VARCHAR(255),
  company_email VARCHAR(100),
  company_phone VARCHAR(20),
  address TEXT,
  city VARCHAR(50),
  province VARCHAR(50),
  employee_count INT,
  industry VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Table: positions (Lowongan Kerja)
CREATE TABLE IF NOT EXISTS positions (
  id INT PRIMARY KEY AUTO_INCREMENT,
  company_id INT NOT NULL,
  position_name VARCHAR(100) NOT NULL,
  position_description TEXT,
  requirements TEXT,
  qualifications TEXT,
  salary_min INT,
  salary_max INT,
  job_type ENUM('full time', 'part time', 'magang', 'contract') DEFAULT 'full time',
  location VARCHAR(100),
  city VARCHAR(50),
  province VARCHAR(50),
  experience_level VARCHAR(50),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
  INDEX (company_id, is_active)
);

-- Table: applications (Lamaran)
CREATE TABLE IF NOT EXISTS applications (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  position_id INT NOT NULL,
  company_id INT NOT NULL,
  cv_file VARCHAR(255),
  cover_letter TEXT,
  status ENUM('pending', 'interview', 'accepted', 'rejected') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (position_id) REFERENCES positions(id) ON DELETE CASCADE,
  FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
  INDEX (user_id, status),
  INDEX (company_id, status),
  UNIQUE KEY unique_application (user_id, position_id)
);

-- Table: user_skills (Skill Pencari Kerja)
CREATE TABLE IF NOT EXISTS user_skills (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  skill_name VARCHAR(100),
  proficiency ENUM('beginner', 'intermediate', 'expert') DEFAULT 'beginner',
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Table: user_education (Pendidikan)
CREATE TABLE IF NOT EXISTS user_education (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  school_name VARCHAR(100),
  degree VARCHAR(50),
  field_of_study VARCHAR(100),
  start_year INT,
  end_year INT,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Table: messages (Chat HRD dan Pelamar)
CREATE TABLE IF NOT EXISTS messages (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sender_id INT NOT NULL,
  receiver_id INT NOT NULL,
  application_id INT,
  message TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (receiver_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (application_id) REFERENCES applications(id) ON DELETE SET NULL
);

-- Table: notifications (Notifikasi)
CREATE TABLE IF NOT EXISTS notifications (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  title VARCHAR(100),
  description TEXT,
  type ENUM('application', 'message', 'status', 'other') DEFAULT 'other',
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Table: bookmarks (Bookmark Lowongan)
CREATE TABLE IF NOT EXISTS bookmarks (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  position_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (position_id) REFERENCES positions(id) ON DELETE CASCADE,
  UNIQUE KEY unique_bookmark (user_id, position_id)
);
