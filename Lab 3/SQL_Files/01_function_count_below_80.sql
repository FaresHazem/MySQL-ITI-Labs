-- Q1: Create function to calculate students with grade < 80 in a course
USE cms_alex;

DELIMITER $$

CREATE FUNCTION count_students_below_80(course_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE count_students INT;
    
    SELECT COUNT(*) INTO count_students
    FROM students_courses
    WHERE course_id = course_id AND grade < 80 AND grade IS NOT NULL;
    
    RETURN count_students;
END$$

DELIMITER ;

-- Test the function
SELECT count_students_below_80(1) AS students_below_80;
