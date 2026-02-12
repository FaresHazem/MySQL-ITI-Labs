-- Part II: Q3 - Display the number of female students
USE cms_alex;
SELECT COUNT(*) AS female_count FROM students WHERE gender = 'female';
