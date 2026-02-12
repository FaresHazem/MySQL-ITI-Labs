-- Part II: Q5 - Male students born before 1991-10-01
USE cms_alex;
SELECT * FROM students WHERE gender = 'male' AND birth_date < '1991-10-01';
