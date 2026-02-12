-- Part I: Q10 - Create male_students table
USE grades;
CREATE TABLE male_students AS 
SELECT * FROM students WHERE gender = 'male';
