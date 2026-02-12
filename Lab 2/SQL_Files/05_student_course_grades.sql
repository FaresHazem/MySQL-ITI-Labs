-- Q5: Display student names with course names and grades
USE cms_alex;

SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    sc.grade
FROM 
    students s
JOIN 
    students_courses sc ON s.student_id = sc.student_id
JOIN 
    courses c ON sc.course_id = c.course_id;
