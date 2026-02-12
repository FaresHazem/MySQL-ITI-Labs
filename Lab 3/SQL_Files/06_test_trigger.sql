-- Q4: Test trigger by updating a grade
USE cms_alex;

UPDATE students_courses
SET grade = 85
WHERE student_id = 1 AND course_id = 4;

-- Verify the change was recorded
SELECT * FROM changes;
