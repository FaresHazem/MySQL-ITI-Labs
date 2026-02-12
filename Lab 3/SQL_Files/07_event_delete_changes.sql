-- Q5: Create event to delete changes table every 5 minutes
USE cms_alex;

DELIMITER $$

CREATE EVENT delete_changes_event
ON SCHEDULE EVERY 5 MINUTE
STARTS CURRENT_TIMESTAMP
DO
BEGIN
    DELETE FROM changes WHERE change_date < DATE_SUB(CURDATE(), INTERVAL 5 MINUTE);
END$$

DELIMITER ;

-- Show the event
SHOW EVENTS FROM cms_alex;
