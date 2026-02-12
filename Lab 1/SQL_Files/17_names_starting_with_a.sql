-- Part II: Q7 - Display students' names that begin with A
USE cms_alex;
SELECT first_name, last_name FROM students WHERE first_name LIKE 'A%';
