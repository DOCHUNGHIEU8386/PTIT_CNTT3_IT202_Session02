-- Bai 6: Hoan thien he thong quan ly dao tao
-- Chi su dung DDL, khong INSERT / SELECT

CREATE DATABASE IF NOT EXISTS management_system;
USE management_system;

-- Xoa bang theo thu tu phu thuoc
DROP TABLE IF EXISTS Score;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Teacher;
DROP TABLE IF EXISTS Class;

-- Bang lop hoc
CREATE TABLE Class (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL,
    school_year INT NOT NULL
);

-- Bang sinh vien
CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    class_id INT NOT NULL,
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

-- Bang giang vien
CREATE TABLE Teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE
);

-- Bang mon hoc
CREATE TABLE Subject (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    teacher_id INT NOT NULL,
    CONSTRAINT fk_subject_teacher
        FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

-- Bang dang ky mon hoc (N - N)
CREATE TABLE Enrollment (
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    register_date DATE NOT NULL,
    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enroll_subject
        FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

-- Bang ket qua hoc tap
CREATE TABLE Score (
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    process_score DECIMAL(4,2) NOT NULL CHECK (process_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) NOT NULL CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_score_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_score_subject
        FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);
