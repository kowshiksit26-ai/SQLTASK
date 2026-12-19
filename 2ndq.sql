USE task2;
create table patients (patentID INT PRIMARY KEY ,patientName VARCHAR(20),age INT,disease VARCHAR(20),Billamount INT,status VARCHAR(25),disharge DATE);
SELECT *FROM patients;
 INSERT INTO Patients VALUES
(201, 'Arun', 25, 'Fever', 5000, 'Paid', '2026-12-10'),
(202, 'Priya', 45, 'Diabetes', 25000, 'Pending', NULL),
(203, 'Karthik', 60, 'Heart Disease', 85000, 'Pending', NULL),
(204, 'Divya', 32, 'Fever', 4500, 'Paid', '2026-12-12'),
(205, 'Ravi', 55, 'Diabetes', 35000, 'Paid', '2026-12-14'),
(206, 'Meena', 28, 'Asthma', 12000, 'Pending', NULL),
(207, 'Suresh', 65, 'Heart Disease', 95000, 'Paid', '2026-12-15'),
(208, 'Kavya', 19, 'Fever', 3000, 'Pending', NULL),
(209, 'Rajesh', 48, 'Asthma', 18000, 'Paid', '2026-12-16'),
(210, 'Anitha', 38, 'Diabetes', 28000, 'Pending', NULL);
select * from patients;
select * from patients WHERE age between 25 and 60
AND Disease in("Diabetes","Asthma")
AND status = "pending"
AND disharge  is NULL;
SELECT PatientName AS Patient,
BillAmount AS Outstanding_Amount
FROM patients
WHERE Status = 'Pending'
ORDER BY BillAmount DESC
LIMIT 3;
SELECT sum(billamount) as total ,
 avg(billamount) as avgamount ,
 max(billamount) as maxamount ,
 min(billamount),
 count(*) as patientcount  from patients 
WHERE status="pending"
AND disharge is NULL; 
 

 SELECT *
FROM patients
WHERE PatientName LIKE '_a%'
AND Disease NOT IN ('Fever', 'Asthma')
ORDER BY Age DESC;

update patients set Billamount=Billamount-(Billamount*15/100) 
WHERE age >=60 
AND status="pending"
AND Disharge is NULL;

INSERT INTO patients values (211,"Nandhini",42,"Diabetes",32000,"pending",NULL);
SELECT * FROM patients WHERE status="pending" ORDER BY Billamount

