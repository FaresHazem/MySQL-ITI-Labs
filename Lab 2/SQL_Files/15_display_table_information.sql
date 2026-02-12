-- Q15: Display table information
USE cms_alex;

SELECT 
    CREATE_TIME, 
    TABLE_ROWS, 
    AUTO_INCREMENT, 
    TABLE_COMMENT 
FROM 
    INFORMATION_SCHEMA.TABLES 
WHERE 
    TABLE_NAME = 'students';
