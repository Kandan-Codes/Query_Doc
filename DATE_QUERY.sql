use school;
 -- Query 1 --- Find students whose age is above 18 years ---
 SELECT student_name, date_of_birth, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS person_age FROM student
 WHERE TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) >= 18;
 
 DESC student;
 
 
 -- Query 2 --- Display age of students in years and months ---
 SELECT student_name, date_of_birth, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS Years, TIMESTAMPDIFF(MONTH, date_of_birth, CURDATE()) % 12 AS Month FROM student; 
 
 
 -- Query 3 --- List students admitted in the current year ---
 SELECT student_name, department FROM student WHERE YEAR(curdate()) = YEAR(admission_date);
 
 
 -- Query 4 --- Find students admitted before 90 days ---
 SELECT student_name, admission_date FROM student WHERE admission_date >= CURDATE() - INTERVAL 90 DAY;
 
 
 -- Query 5 --- Display students whose birthday is this month ---
 SELECT student_name, date_of_birth FROM student WHERE MONTH(date_of_birth) = MONTH(curdate());
 
 
 -- Query 6 --- Calculate number of days since admission ---
 SELECT student_name, admission_date, DATEDIFF(CURDATE(), admission_date) AS Total_Days FROM student;
 
 
 
 -- Query 7 --- Group students by admission year and count ---
 SELECT YEAR(admission_date) AS admission_year, COUNT(*) AS total_students FROM student GROUP BY YEAR(admission_date) ORDER BY admission_year;
 
 
 
 -- Query 8 --- Find students admitted on weekends ---
 SELECT student_name, admission_date, DAYOFWEEK(admission_date) FROM student WHERE DAYOFWEEK(admission_date) = 1 OR DAYOFWEEK(CURDATE()) = 7;
 
 
 
 -- Query 9 --- Display students whose age is between 18 and 21 ---
 SELECT student_name, date_of_birth, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS Age FROM student WHERE TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 18 AND 21;


-- Query 10 --- Identify students whose admission date is last working day of month ---
SELECT student_name, admission_date FROM student WHERE admission_date = CASE
WHEN weekday(LAST_DAY(admission_date)) = 5
THEN LAST_DAY(admission_date) - INTERVAL 1 DAY
WHEN weekday(LAST_DAY(admission_date)) = 6
THEN LAST_DAY(admission_date) - INTERVAL 2 DAY
ELSE last_day(admission_date)
END ;
