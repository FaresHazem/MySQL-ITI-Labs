-- Q1: Update registration dates
USE cms_alex;

UPDATE students_courses
SET reg_date = CURDATE();

SELECT * FROM students_courses;
