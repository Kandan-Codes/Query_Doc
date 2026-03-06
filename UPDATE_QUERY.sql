CREATE DATABASE school;

SHOW DATABASES;

USE school;

CREATE TABLE student (
   student_id INT AUTO_INCREMENT PRIMARY KEY,
   register_no INT UNIQUE NOT NULL,
   student_name VARCHAR(20) NOT NULL,
   department VARCHAR(20) NOT NULL,
   gender ENUM('MALE', 'FEMALE') NOT NULL,
   date_of_birth DATE NOT NULL,
   admission_date DATE NOT NULL,
   tamil TINYINT,
   english TINYINT,
   maths TINYINT,
   science TINYINT,
   social TINYINT,
   total SMALLINT,
   average DECIMAL(5, 2),
   result ENUM('PASS', 'FAIL'),
   class ENUM('FIRST CLASS', 'SECOND CLASS', 'THIRD CLASS'),
   created_at DATETIME DEFAULT CURRENT_TIMESTAMP
   );
   
   DROP TABLE student;
   
   INSERT INTO student(register_no, student_name, department, gender, date_of_birth, admission_date, tamil, english, maths, science, social) VALUES (1, 'Manikandan', 'CS', 'MALE', '2004-01-10', '2021-03-10', 95, 60, 60, 87, 99);
   
   SELECT * FROM student;
   
   INSERT INTO student
(register_no, student_name, department, gender, date_of_birth, admission_date, tamil, english, maths, science, social)
VALUES
(2, 'Arjun',     'MCA',  'MALE',   '2001-05-14', '2007-06-10', 92, 88, 95, 90, 91),
(3, 'Divya',     'BCA',  'FEMALE', '2001-09-21', '2007-06-12', 85, 91, 88, 84, 89),
(4, 'Ravi',      'BSc',  'MALE',   '2001-01-30', '2007-06-08', 78, 82, 75, 80, 77),
(5, 'Priya',     'BCom', 'FEMALE', '2000-12-05', '2006-06-15', 88, 90, 72, 70, 85),
(6, 'Vijay',     'MCA',  'MALE',   '2001-03-18', '2007-06-09', 95, 93, 98, 96, 94),
(7, 'Anitha',    'BCA',  'FEMALE', '2001-07-11', '2007-06-11', 81, 86, 84, 79, 82),
(8, 'Prakash',   'BSc',  'MALE',   '2000-10-25', '2006-06-14', 69, 72, 70, 68, 71),
(9, 'Kavya',     'BCom', 'FEMALE', '2001-02-09', '2007-06-07', 90, 87, 85, 88, 86),
(10,'Naveen',    'MCA',  'MALE',   '2001-08-19', '2007-06-13', 97, 95, 99, 98, 96),
(11,'Meena',     'BCA',  'FEMALE', '2000-11-02', '2006-06-16', 74, 78, 80, 76, 79);

INSERT INTO student(register_no, student_name, department, gender, date_of_birth, admission_date, tamil, english, maths, science, social) VALUES
(12, 'Karthik',  'BSc',  'MALE',   '2001-02-11', '2007-06-10', 32, 45, 50, 28, 60),
(13, 'Meena',    'BCA',  'FEMALE', '2000-11-23', '2006-06-12', 55, 34, 62, 40, 35),
(14, 'Suresh',   'BCom', 'MALE',   '2001-07-19', '2007-06-09', 20, 30, 25, 41, 39),
(15,'Anitha',   'MCA',  'FEMALE', '2001-04-02', '2007-06-11', 75, 82, 33, 29, 90),
(16,'Ramesh',   'BSc',  'MALE',   '2000-09-15', '2006-06-08', 40, 41, 34, 42, 38);
   
 -- Update Queries
 SET SQL_SAFE_UPDATES = 0;
 
 -- select
 SELECT * FROM student;
 
 
 -- Query 1 --- Update total and average for all students ---
 UPDATE student SET total = tamil + english + maths + science + social;
 UPDATE student SET average = (tamil + english + maths + science + social) / 5;

 
-- Query 2 --- Mark students as Fail if any subject mark < 35 ---
UPDATE student SET result = CASE
WHEN 
tamil < 35 OR english < 35 OR maths < 35 OR science < 35 OR social < 35
THEN 'FAIL'
ELSE 'PASS'
END;


-- Query 3 ---  Increase Maths marks by 5 grace marks for students who scored between 30–34 ---
UPDATE student SET maths = maths + 5 WHERE maths >= 30 AND maths <= 34;


-- Query 4 --- Update result to Pass for students whose average ≥ 40 ---
UPDATE student SET result = 'PASS' WHERE average >= 40;


-- Query 5 --- Update department to "Science" for students who have Maths + Science > 150 ---
UPDATE student SET department = 'Science' WHERE maths + science > 150;


-- Query 6 --- Set English marks to NULL for students admitted before 2020 ---
UPDATE student SET english = NULL WHERE YEAR(admission_date) < 2020;


-- Query 7 --- Add 2% bonus marks to total for female students ---
UPDATE student SET total = total + (total * 0.02) WHERE gender = 'FEMALE';


-- Query 8 --- Update average using rounded value to 2 decimals ---
UPDATE student SET average = ROUND(average, 3);

SELECT * FROM student;

ALTER TABLE student MODIFY COLUMN average DECIMAL(5, 2);


-- Query 9 --- Swap Tamil and English marks for a specific student ---
UPDATE student SET 
tamil = (@var :=tamil),
tamil = english,
english = @var
WHERE register_no IN (5);

UPDATE student SET tamil = 70 WHERE register_no IN (5, 8, 12);
UPDATE student SET english = 60;


-- Query 10 --- Update result using a CASE expression in a single query ---
UPDATE student SET result = CASE
WHEN tamil > 35 AND english > 35 AND maths > 35 AND science > 35 AND science > 35
THEN 'PASS'
ELSE 'FAIL'
END;     
