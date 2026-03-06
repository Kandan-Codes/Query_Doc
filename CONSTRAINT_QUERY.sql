-- Database usage
create database school;
use school;

-- Table structure
desc student;

-- Select query
SELECT * FROM student;


-- Query 1 --- Add CHECK constraint to prevent negative marks ---
ALTER TABLE student ADD CONSTRAINT tamil_mark CHECK(tamil >= 0), ADD CONSTRAINT english_mark CHECK(english >= 0), ADD CONSTRAINT maths_mark CHECK(maths >= 0), ADD CONSTRAINT science_mark CHECK(science >= 0), ADD CONSTRAINT social CHECK(social >= 0);

-- Query 2 --- Add NOT NULL constraint to department ---
ALTER TABLE student MODIFY COLUMN department VARCHAR(100) NOT NULL;

-- Query 3 --- Create UNIQUE constraint for combination of name + dob ---
ALTER TABLE student ADD CONSTRAINT student_name_date_of_birth UNIQUE(student_name, date_of_birth);

-- Query 4 ---  Drop existing UNIQUE constraint from register_no ---
ALTER TABLE student DROP INDEX register_no;

-- Query 5 --- Add DEFAULT value 'Fail' for result ---
ALTER TABLE student MODIFY COLUMN result ENUM('PASS', 'FAIL') DEFAULT 'FAIL';


-- Query 6 --- Add FOREIGN KEY constraint linking department to a departments table ---
CREATE TABLE department (name VARCHAR(100) PRIMARY KEY);
INSERT INTO department(name) VALUES ('CS'), ('Science'), ('Bsc'), ('Bcom'), ('BCA'), ('MCA');
SELECT * FROM department;
ALTER TABLE student ADD CONSTRAINT foreign_key FOREIGN KEY (department) REFERENCES department(name);


-- Query 7 --- Disable foreign key checks and insert invalid data ---
SET FOREIGN_KEY_CHECKS = 0;

desc student;

SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = 'school' AND TABLE_NAME = 'student';

-- Query 8 --- Identify which constraint fails for invalid insert ---
INSERT INTO student(student_id, roll_no, student_name, department, date_of_birth, admission_date, tamil, english, maths, science, social) VALUES (17, 17, 'Surendhar', 'MCA', '2001-11-20', '2022-10-01', 89, -49, 78, 45, 78);
-- Error Code: 3819. Check constraint 'english_mark' is violated.

-- Query 9 --- Add constraint to ensure admission_date >= dob ---
ALTER TABLE student ADD CONSTRAINT check_dates CHECK(admission_date >= date_of_birth);

-- Query 10 --- Modify CHECK constraint to allow grace marks up to 105 ----
ALTER TABLE student DROP CHECK tamilMark;
ALTER TABLE student DROP CHECK englishMark;
ALTER TABLE student DROP CHECK mathsMark;
ALTER TABLE student DROP CHECK scienceMark;
ALTER TABLE student DROP CHECK socialMark;

ALTER TABLE student ADD CONSTRAINT grace_tamil_mark CHECK(tamil >= 0 AND tamil <= 105), ADD CONSTRAINT grace_english_mark CHECK(english >= 0 AND english <= 105), ADD CONSTRAINT grace_maths_mark CHECK(maths >= 0 AND maths <= 105), ADD CONSTRAINT grace_science_mark CHECK(science >= 0 AND science <= 105), ADD CONSTRAINT grace_social_mark CHECK(social >= 0 AND social <= 105);

