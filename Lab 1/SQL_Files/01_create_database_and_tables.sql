-- Part I: Q1-2 - Create Database and Tables
CREATE DATABASE grades;
USE grades;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(50),
    tel VARCHAR(20)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credit_hour INT
);

CREATE TABLE students_courses (
    course_id INT,
    student_id INT,
    grade INT,
    reg_date DATE,
    PRIMARY KEY (course_id, student_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
