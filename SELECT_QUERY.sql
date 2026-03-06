USE school;

SELECT * FROM student;

SELECT * FROM department;

DESC student;

DESC department;

-- select @var :=  avg(maths) from student where department = 'BSc';

-- select student_id , @var , maths from student where department = 'BSc';

-- Query 1 --- Find students who scored more than the department average in Maths ---
SELECT * FROM student std WHERE maths > (SELECT AVG(maths) FROM student WHERE department = std.department);


-- Query 2 --- List students whose total is in top 3 ranks department-wise ---
SELECT student_name, department, total FROM student a WHERE (
   SELECT COUNT(DISTINCT total) FROM student WHERE a.department = department AND a.total < total
) < 3 ORDER BY a.department, a.total DESC;


-- Query 3 --- Display students who passed all subjects, without checking result column ---
SELECT * FROM student WHERE tamil > 35 AND english > 35 AND maths > 35 AND science > 35 AND social > 35;


-- Query 4 --- Find students who scored same marks in Tamil and English ---
SELECT * FROM student WHERE tamil = english;


-- Query 5 --- Retrieve students whose name starts and ends with the same letter ---
SELECT * FROM student WHERE LEFT(student_name, 1) = RIGHT(student_name, 1);


-- Query 6 --- Display department-wise pass percentage ---
-- SELECT department, ROUND(SUM(CASE WHEN tamil >= 35 AND english >= 35 AND maths >= 35 AND science >= 35 AND social >= 35
-- THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS pass_percentage FROM student GROUP BY department;
SELECT department, ROUND(100 * AVG(
    CASE WHEN tamil >= 35 AND english >= 35 AND maths >= 35 AND science >= 35 AND social >= 35
    THEN 1
    ELSE 0
    END), 2) AS pass_percentage FROM student GROUP BY department;


-- Query 7 --- Find students whose average is higher than overall average ---
SELECT * FROM student WHERE average > (SELECT AVG(average) FROM student);


-- Query 8 --- List students who failed in exactly one subject ---
SELECT * FROM student WHERE (CASE WHEN tamil < 35 THEN 1 ELSE 0 END +
CASE WHEN english < 35 THEN 1 ELSE 0 END + CASE WHEN maths < 35 THEN 1 ELSE 0 END + CASE WHEN science < 35 THEN 1 ELSE 0 END +
CASE WHEN social < 35 THEN 1 ELSE 0 END) = 1;


-- Query 9 --- Show students admitted in the last 6 months, ordered by total descending ---
SELECT * FROM student WHERE admission_date >= CURDATE() - INTERVAL 6 MONTH;


-- Query 10 --- Fetch students whose marks improved trend (Maths > English > Tamil) ---
SELECT * FROM student WHERE maths > english AND english > tamil;
