-- schema.sql : INT322 Group Assignment 2 (Student Health & Medical Services Portal)
CREATE DATABASE IF NOT EXISTS health_portal_db
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE health_portal_db;

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS users;

-- Portal accounts (patients = students, staff = medical staff)
CREATE TABLE users (
    user_id        INT AUTO_INCREMENT PRIMARY KEY,
    username       VARCHAR(30)  NOT NULL UNIQUE,
    password_hash  VARCHAR(100) NOT NULL,          -- salted SHA-256, never plain text
    full_name      VARCHAR(100) NOT NULL,
    role           ENUM('PATIENT','STAFF') NOT NULL DEFAULT 'PATIENT',
    created_at     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Medical appointments booked by patients
CREATE TABLE appointments (
    appointment_id    INT AUTO_INCREMENT PRIMARY KEY,
    patient_username  VARCHAR(30)  NOT NULL,
    department        ENUM('GENERAL_MEDICINE','DENTAL','DERMATOLOGY',
                           'OPHTHALMOLOGY','PHYSIOTHERAPY') NOT NULL,
    appointment_date  DATETIME     NOT NULL,
    symptoms          VARCHAR(500) NOT NULL,
    status            ENUM('PENDING','CONFIRMED','COMPLETED') NOT NULL DEFAULT 'PENDING',
    created_at        TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_username) REFERENCES users(username)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_patient (patient_username),
    INDEX idx_status_date (status, appointment_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Least-privilege account used by the web application (local test credential).
-- The portal can only SELECT, INSERT and UPDATE - it cannot DROP or DELETE.
CREATE USER IF NOT EXISTS 'health_app'@'localhost' IDENTIFIED BY 'Hp_2kOB0ElCLXcN';
ALTER USER 'health_app'@'localhost' IDENTIFIED BY 'Hp_2kOB0ElCLXcN';   -- resets the password if the account already existed
GRANT SELECT, INSERT, UPDATE ON health_portal_db.* TO 'health_app'@'localhost';
FLUSH PRIVILEGES;
