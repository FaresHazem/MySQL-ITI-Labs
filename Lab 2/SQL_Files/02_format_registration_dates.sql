-- Q2: Format registration dates
USE cms_alex;

SELECT DATE_FORMAT(reg_date, '%W %d, %M, %Y') AS formatted_date
FROM students_courses;
