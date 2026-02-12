# Q18: Test restricted permissions (INSERT denied)

mysql -u fares -p
USE cms_alex;
INSERT INTO courses (course_name, credit_hour) VALUES ('n_course', 3);