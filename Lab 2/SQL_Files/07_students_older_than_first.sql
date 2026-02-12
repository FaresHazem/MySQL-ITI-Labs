-- Q7: Display students older than the first student
USE cms_alex;

SELECT 
    concat(first_name,' ', last_name) as Full_Name
FROM 
    students
WHERE 
    birth_date < (SELECT birth_date FROM students WHERE student_id = 1);
