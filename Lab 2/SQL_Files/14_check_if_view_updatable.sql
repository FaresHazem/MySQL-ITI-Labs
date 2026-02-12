-- Q14: Check if view is updatable
USE cms_alex;

SELECT 
    TABLE_NAME, 
    TABLE_SCHEMA, 
    IS_UPDATABLE 
FROM 
    INFORMATION_SCHEMA.VIEWS 
WHERE 
    TABLE_NAME = 'female_students_vu';
