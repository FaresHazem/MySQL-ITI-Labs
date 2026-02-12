-- Q8: Display courses with same credit hours as MySQL
USE cms_alex;

SELECT 
    *
FROM 
    courses
WHERE 
    credit_hour = (SELECT credit_hour FROM courses WHERE course_name = 'MySQL') and not course_name = 'MySQL';
