-- Q3: Create stored procedure to calculate average grades for a course
USE cms_alex;

DELIMITER $$

CREATE PROCEDURE get_course_average_grade(IN course_id INT)
BEGIN
    SELECT 
        c.course_name,
        AVG(sc.grade) AS average_grade,
        COUNT(sc.student_id) AS total_students
    FROM courses c
    JOIN students_courses sc ON c.course_id = sc.course_id
    WHERE c.course_id = course_id AND sc.grade IS NOT NULL
    GROUP BY c.course_id;
END$$

DELIMITER ;

-- Test the procedure
CALL get_course_average_grade(1);
