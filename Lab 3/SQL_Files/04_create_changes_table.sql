-- Q4: Create changes table for tracking grade updates
USE cms_alex;

CREATE TABLE IF NOT EXISTS changes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user VARCHAR(30),
    action VARCHAR(40),
    old_grade INT,
    new_grade INT,
    change_date DATE
);
