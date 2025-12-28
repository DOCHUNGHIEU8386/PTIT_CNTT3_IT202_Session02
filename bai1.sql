-- =========================
-- Bai 1: Sinh vien va lop hoc
-- =========================

CREATE DATABASE IF NOT EXISTS bai1_ss2;
USE bai1_ss2;

DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS class;

CREATE TABLE class (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    school_year INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(30) NOT NULL,
    date_of_birth DATE,
    class_id INT NOT NULL,
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id)
        REFERENCES class(class_id)
) ENGINE=InnoDB;
