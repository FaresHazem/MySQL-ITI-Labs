-- Q17: Create user and grant permissions
CREATE USER 'fares'@'localhost' IDENTIFIED BY '123';
GRANT SELECT ON cms_alex.courses TO 'fares'@'localhost';
