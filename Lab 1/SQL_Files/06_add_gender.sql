-- Part I: Q6 - Add gender
USE grades;
ALTER TABLE students ADD gender ENUM('male', 'female');
