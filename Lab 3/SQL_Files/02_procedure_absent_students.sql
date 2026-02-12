-- Q2: Create stored procedure to display absent students in a course
USE cms_alex;

DELIMITER $$

CREATE PROCEDURE get_absent_students(course_id INT)
BEGIN
    SELECT 
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        s.student_id
    FROM students s
    JOIN students_courses sc ON s.student_id = sc.student_id
    WHERE sc.course_id = course_id AND sc.grade IS NULL;
END$$

DELIMITER ;

-- Test the procedure
CALL get_absent_students(1);
