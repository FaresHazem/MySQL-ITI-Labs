-- Part I: Q4 - Force unique email
USE grades;
ALTER TABLE students ADD CONSTRAINT UNIQUE (email);
