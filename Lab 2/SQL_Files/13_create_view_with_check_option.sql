-- Q13: Create view with check option
USE cms_alex;

CREATE OR REPLACE VIEW female_students_vu AS
SELECT * FROM students WHERE gender = 'female'
WITH CHECK OPTION;

-- It will not work
INSERT INTO female_students_vu (first_name, last_name, gender, birth_date) 
VALUES ('John', 'Doe', 'male', '1995-01-01');

SELECT * FROM female_students_vu;
