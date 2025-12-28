-- Bai 2: Sinh vien va Mon hoc
CREATE DATABASE IF NOT EXISTS student_subject;
USE student_subject;

DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL
);

CREATE TABLE Subject (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);
