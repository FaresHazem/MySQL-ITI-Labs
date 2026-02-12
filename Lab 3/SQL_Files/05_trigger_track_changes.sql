-- Q4: Create trigger to track changes in students_courses grades
USE cms_alex;

DELIMITER $$

CREATE TRIGGER track_grade_changes 
AFTER UPDATE ON students_courses
FOR EACH ROW
BEGIN
    -- Checks if the new grade value is different from the old grade value
    -- If the grades do not match, the condition is TRUE and the code block executes
    -- <> is the "not equal to" operator in SQL
    IF NEW.grade <> OLD.grade THEN
        INSERT INTO changes (user, action, old_grade, new_grade, change_date)
        VALUES (USER(), 'Grade Update', OLD.grade, NEW.grade, CURDATE());
    END IF;
END$$

DELIMITER ;
