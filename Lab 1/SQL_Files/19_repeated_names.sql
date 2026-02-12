-- Part II: Q9 - Repeated first names and counts if higher than 2
USE cms_alex;
SELECT first_name, COUNT(*) AS name_count 
FROM students 
GROUP BY first_name 
HAVING COUNT(*) > 2;
