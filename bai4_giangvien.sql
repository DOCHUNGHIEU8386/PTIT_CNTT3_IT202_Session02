-- Bai 4: Thong tin giang day
USE student_subject;

DROP TABLE IF EXISTS Teacher;

CREATE TABLE Teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE
);

ALTER TABLE Subject
ADD COLUMN teacher_id INT NOT NULL;

ALTER TABLE Subject
ADD CONSTRAINT fk_subject_teacher
FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id);
