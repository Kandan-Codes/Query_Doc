
USE school;


-- Query 1 --- Add a column email with UNIQUE constraint ---
ALTER TABLE student 
ADD COLUMN email varchar(30) unique;

DESC student;


-- Query 2 --- Modify department column length to 100 ---
ALTER TABLE student MODIFY COLUMN department varchar(100);


-- Query 3 --- Add a CHECK constraint to ensure marks are between 0 and 100 ---
ALTER TABLE student ADD CONSTRAINT tamilMark CHECK (tamil >= 0 AND tamil <= 100), ADD CONSTRAINT englishMark CHECK (english >= 0 AND english <= 100), ADD CONSTRAINT mathsMark CHECK (maths >= 0 AND maths <= 100), ADD CONSTRAINT scienceMark CHECK (science >= 0 AND science <= 100), ADD CONSTRAINT socialMark CHECK (social >= 0 AND social <= 100);

SELECT * FROM student;


-- Query 4 ---  Rename column register_no to roll_no ---
ALTER TABLE student RENAME COLUMN register_no TO roll_no;


-- Query 5 --- Drop gender column safely ---
ALTER TABLE student DROP COLUMN gender; 


-- Query 6 --- Add last_updated column with auto update timestamp ---
ALTER TABLE student ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;


-- Query 7 --- Change average datatype to DECIMAL(6,2) ---
ALTER TABLE student MODIFY COLUMN average DECIMAL(6, 2);


-- Query 8 --- Add index on department and result ---
ALTER TABLE student ADD INDEX department_index (department);
ALTER TABLE student ADD INDEX result_index (result);


-- Query 9 --- Remove AUTO_INCREMENT from student_id ---
ALTER TABLE student MODIFY COLUMN student_id INT NOT NULL;


-- Query 10 --- Add a generated column status based on average ---
UPDATE student SET class = CASE 
WHEN average >= 80
THEN 'FIRST CLASS'
WHEN average >= 60 AND average < 80
THEN 'SECOND CLASS'
ELSE 'THIRD CLASS'
END;
