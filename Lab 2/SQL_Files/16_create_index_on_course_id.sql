-- Q16: Create index on course_id
USE cms_alex;

ALTER TABLE students_courses
ADD INDEX idx_course_id (course_id);
