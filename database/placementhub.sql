
CREATE DATABASE IF NOT EXISTS placementhub;
USE placementhub;

-- =========================================
-- 1. STUDENTS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    branch VARCHAR(50) NOT NULL,
    cgpa DECIMAL(3,2) NOT NULL,
    graduation_year YEAR NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- 2. COMPANIES TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS companies (
    company_id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(100),
    location VARCHAR(100),
    website VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- 3. JOBS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    company_id INT NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    job_description TEXT,
    eligibility_cgpa DECIMAL(3,2),
    salary_lpa DECIMAL(5,2),
    job_location VARCHAR(100),
    application_deadline DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (company_id)
        REFERENCES companies(company_id)
);

-- =========================================
-- 4. USERS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    branch VARCHAR(50) NOT NULL,
    cgpa DECIMAL(3,2) NOT NULL,
    graduation_year YEAR NOT NULL,
    role ENUM('student', 'admin') DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- 5. APPLICATIONS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS applications (
    application_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    job_id INT NOT NULL,
    application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    status ENUM(
        'Pending',
        'Shortlisted',
        'Rejected',
        'Selected'
    ) DEFAULT 'Pending',

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (job_id)
        REFERENCES jobs(job_id),

    UNIQUE KEY unique_application (user_id, job_id)
);

-- =========================================
-- SAMPLE COMPANIES
-- =========================================

INSERT INTO companies
(company_name, industry, location, website)
VALUES
('Infosys', 'IT Services', 'Bangalore', 'https://www.infosys.com'),
('Accenture', 'IT Consulting', 'Pune', 'https://www.accenture.com'),
('Microsoft', 'Technology', 'Hyderabad', 'https://www.microsoft.com');

-- =========================================
-- SAMPLE JOBS
-- =========================================

INSERT INTO jobs
(company_id, job_title, job_description,
 eligibility_cgpa, salary_lpa, job_location,
 application_deadline)
VALUES
(1, 'Python Developer',
 'Python development and software engineering role',
 6.50, 5.00, 'Bangalore', '2027-01-15'),

(2, 'Software Engineer',
 'Software development and application engineering role',
 7.00, 8.00, 'Pune', '2027-01-20'),

(3, 'AI ML Intern',
 'Machine learning and artificial intelligence internship',
 6.00, 4.00, 'Hyderabad', '2027-01-25');
