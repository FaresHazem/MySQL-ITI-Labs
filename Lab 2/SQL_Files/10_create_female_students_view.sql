-- Q10: Create view for female students
USE cms_alex;

CREATE VIEW female_students_vu AS
SELECT * FROM students WHERE gender = 'female';

SELECT * FROM female_students_vu;
