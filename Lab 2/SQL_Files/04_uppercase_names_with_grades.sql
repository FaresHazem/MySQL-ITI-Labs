-- Q4: Display last names in uppercase with grades
USE cms_alex;

SELECT 
    UPPER(s.last_name) AS last_name_cap,
    IFNULL(sc.grade, 'absent') AS grade
FROM 
    students s
LEFT JOIN 
    students_courses sc ON s.student_id = sc.student_id;
