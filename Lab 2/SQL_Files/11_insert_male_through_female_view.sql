-- Q11: Attempt to insert male student through female view
USE cms_alex;

INSERT INTO female_students_vu (first_name, last_name, gender, birth_date) 
VALUES ('John', 'Doe', 'male', '1995-01-01');

SELECT * FROM female_students_vu;
