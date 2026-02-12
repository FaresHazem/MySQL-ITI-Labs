-- Q6: Display course statistics
USE cms_alex;

SELECT 
    c.course_name,
    MIN(sc.grade) AS min_grade,
    MAX(sc.grade) AS max_grade,
    AVG(sc.grade) AS avg_grade,
    COUNT(sc.student_id) AS student_count
FROM 
    courses c
JOIN 
    students_courses sc ON c.course_id = sc.course_id
GROUP BY 
    c.course_id;
