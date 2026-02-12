-- Part I: Q8 - Replace student_name with first_name and last_name
USE grades;
ALTER TABLE students DROP COLUMN student_name;
ALTER TABLE students ADD first_name VARCHAR(45) NOT NULL AFTER student_id;
ALTER TABLE students ADD last_name VARCHAR(45) NOT NULL AFTER first_name;
