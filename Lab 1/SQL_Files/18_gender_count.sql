-- Part II: Q8 - Display the gender, number of males and females
USE cms_alex;
SELECT gender, COUNT(*) AS count FROM students GROUP BY gender;
