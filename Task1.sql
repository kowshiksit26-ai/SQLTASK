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
select * from students;
select DISTINCT department from students;
SELECT *FROM Students ORDER BY Age ASC;
SELECT Name,Department FROM students ORDER BY Marks desc;
SELECT *FROM students LIMIT 3;
SELECT Name FROM students WHERE Age > 18;
select count(*) ,Department FROM students group by department;
SELECT Department,COUNT(*) FROM students group by department having count(*) > 1;


SELECT COUNT(*) as total FROM students;
SELECT SUM(marks) FROM Students;
SELECT AVG(Marks) FROM Students;
SELECT MAX(Marks) as totalmarks FROM students
SELECT max(marks)as maximum,min(marks)as minimum FROM Students;
 
 
 CREATE TABLE Departments (DeptID INT PRIMARY KEY,DeptName VARCHAR(50));
  
 CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

 INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');
SELECT * FROM Departments;

INSERT INTO StudentDetails VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Kavin', 3);
 SELECT * FROM StudentDetails;
 INSERT INTO StudentDetails VALUES
(101, 'Ravi', 2);
INSERT INTO StudentDetails VALUES
(104, 'Divya', 5);

use task1;
 select *from students;
 select count(DISTINCT AGE) from students ;
 SELECT Name,department,marks FROM students ORDER BY marks DESC LIMIT 2;
 select name,department,count(*) from students group by Department,Age;
select Department,count(*),sum(marks) from students group by Department having count(*)>=2 and sum(marks)>170 
SELECT Department,sum(marks) FROM students WHERE marks>=85 GROUP BY Department SELECT Department,avg(marks) from students GROUP BY Department order by AVG(marks) DESC LIMIT 1; 

-- --------------------KEY CONSTRAIN--------------------------------

create table course (CourseID INT PRIMARY KEY,CourseName VARCHAR(30));
INSERT INTO course VALUES (1,"ECE"),(2,"IT"),(3,"CSE");
SELECT * FROM course;
create table StudentCourses (EntryID INT PRIMARY KEY ,RollNO INT,CourseID INT, FOREIGN KEY(RollNo) REFERENCES students(RollNO),FOREIGN KEY(CourseID) REFERENCES course(CourseID))
CREATE TABLE StudentCourses (
    EntryID INT PRIMARY KEY,
    CourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);
INSERT INTO StudentCourses
VALUES (1, 101, 1);