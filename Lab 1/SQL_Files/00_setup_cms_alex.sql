-- Setup script for CMS_Alex database
CREATE DATABASE IF NOT EXISTS cms_alex;
USE cms_alex;

CREATE TABLE IF NOT EXISTS `students` (
  `student_id` INT(11) NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(45) NOT NULL,
  `last_name` VARCHAR(45) NOT NULL,
  `tel` VARCHAR(11) NULL,
  `email` VARCHAR(255) NULL,
  PRIMARY KEY (`student_id`))
ENGINE = INNODB;

ALTER TABLE students ADD gender ENUM ('male', 'female');
ALTER TABLE students ADD birth_date DATE;

CREATE TABLE IF NOT EXISTS `courses` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_name` VARCHAR(25) NOT NULL,
  `credit_hour` INT(11) NULL,
  PRIMARY KEY (`course_id`))
ENGINE = INNODB;

CREATE TABLE IF NOT EXISTS `students_courses` (
  `student_id` INT(11) NOT NULL,
  `course_id` INT NOT NULL,
  `grade` INT(11) NULL,
  `reg_date` DATE NULL,
  PRIMARY KEY (`student_id`, `course_id`),
  FOREIGN KEY (`student_id`) REFERENCES `students`(`student_id`),
  FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`))
ENGINE = INNODB;

-- courses table data
INSERT INTO `courses` (`course_id`, `course_name`, `credit_hour`) VALUES('1','Database','2');
INSERT INTO `courses` (`course_id`, `course_name`, `credit_hour`) VALUES('2','C','3');
INSERT INTO `courses` (`course_id`, `course_name`, `credit_hour`) VALUES('3','Network','1');
INSERT INTO `courses` (`course_id`, `course_name`, `credit_hour`) VALUES('4','OS','1');
INSERT INTO `courses` (`course_id`, `course_name`, `credit_hour`) VALUES('5','MySQL','2');
INSERT INTO `courses` (`course_id`, `course_name`, `credit_hour`) VALUES('6','Java','4');

-- students table data
INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `tel`, `email`, `gender`, `birth_date`) VALUES
('1','Ahmed','Aly',NULL,NULL,'male', '1991-10-01');
INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `tel`, `email`, `gender`, `birth_date`) VALUES ('2','Ahmed','Ibrahim',NULL,NULL,'male', '1991-09-01');
INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `tel`, `email`, `gender`, `birth_date`) VALUES ('3','Ahmed ','Ossama',NULL,NULL,'male', '1992-10-01');
INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `tel`, `email`, `gender`, `birth_date`) VALUES ('4','Hoda','Khaled',NULL,NULL,'female', '1991-09-01');
INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `tel`, `email`, `gender`, `birth_date`) VALUES ('5','Mona','Khalil',NULL,NULL,'female', '1992-10-01');

-- students_courses table data
INSERT INTO `students_courses` (`student_id`, `course_id`, `grade`, `reg_date`) VALUES('1','1','80',NULL);
INSERT INTO `students_courses` (`student_id`, `course_id`, `grade`, `reg_date`) VALUES('1','2','90',NULL);
INSERT INTO `students_courses` (`student_id`, `course_id`, `grade`, `reg_date`) VALUES('1','3','100',NULL);
INSERT INTO `students_courses` (`student_id`, `course_id`, `grade`, `reg_date`) VALUES('2','2','99',NULL);
INSERT INTO `students_courses` (`student_id`, `course_id`, `grade`, `reg_date`) VALUES('2','3','80',NULL);
INSERT INTO `students_courses` (`student_id`, `course_id`, `grade`, `reg_date`) VALUES('3','4','70',NULL);
