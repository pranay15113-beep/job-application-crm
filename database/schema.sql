CREATE DATABASE IF NOT EXISTS job_crm;
USE job_crm;

-- 1. Users table (Supports login/JWT auth later)
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Applications table (Each row = 1 card on your Kanban board)
CREATE TABLE applications (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    role_title VARCHAR(100) NOT NULL,
    job_url VARCHAR(500),
    compensation VARCHAR(50),
    status ENUM('WISHLIST', 'APPLIED', 'OA', 'INTERVIEW', 'OFFER', 'REJECTED') DEFAULT 'WISHLIST',
    resume_version VARCHAR(100),
    applied_date DATE,
    next_deadline DATE,
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 3. Status History table (Tracks when an app moves from APPLIED -> OA -> INTERVIEW)
CREATE TABLE status_history (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT NOT NULL,
    old_status VARCHAR(30),
    new_status VARCHAR(30) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (application_id) REFERENCES applications(id) ON DELETE CASCADE
);

-- 4. Contacts table (Stores referrers or HR contacts for each company)
CREATE TABLE contacts (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    role_or_relation VARCHAR(100),
    linkedin_or_email VARCHAR(200),
    follow_up_date DATE,
    FOREIGN KEY (application_id) REFERENCES applications(id) ON DELETE CASCADE
);