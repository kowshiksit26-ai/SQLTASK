create database task2;
CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT);
    INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
select *from students;
select name from students WHERE name LIKE "%av%";
select name,Department from students WHERE Department IN ("CSE","ECE");
SELECT name, marks from students WHERE marks BETWEEN 80 AND 90;
SELECT *FROM students;
select Name,Marks,case when marks >=90 THEN "A GRADE" WHEN Marks>=80 THEN "B GRADE" ELSE "C GRADE "END AS GR FROM STUDENTS;
SELECT name,age from students where age =18 and department="cse";
select name,department from students WHERE department="IT" OR department="ECE";
SELECT name ,marks from students where marks <>92;
select name from students WHERE name LIKE "%i";
select name from students WHERE marks between 75 AND 90;
select * from students WHERE Department in("CSE","ECE","IT");
SELECT *,
CASE 
WHEN marks >=40 THEN "PASS" ELSE "FAIL" 
END AS GRADE 
FROM students;