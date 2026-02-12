-- Q3: Create grade scale and join with students
USE cms_alex;

CREATE TABLE grade_scale (
  id INT NOT NULL AUTO_INCREMENT,
  grade_letter VARCHAR(20) NOT NULL,
  min_grade INT NOT NULL,
  max_grade INT NOT NULL,
  PRIMARY KEY (id)
);

INSERT INTO grade_scale (grade_letter, min_grade, max_grade) VALUES 
('Excellent', 86, 100),   
('Very Good', 75, 85),   
('Good', 65, 74),         
('Pass', 55, 64),         
('Failed', 0, 54);        

SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS full_name,
    sc.grade,
    gs.grade_letter AS grade_status
FROM 
    students s 
JOIN 
    students_courses sc ON s.student_id = sc.student_id
JOIN 
    grade_scale gs ON sc.grade BETWEEN gs.min_grade AND gs.max_grade;
