CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    name VARCHAR(50),
    age INT,
    department VARCHAR(30),
    marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);

SELECT * FROM Students;
SELECT DISTINCT department FROM students;
SELECT * FROM students ORDER BY age ASC;
SELECT name,marks FROM students ORDER BY marks ASC; 
SELECT name FROM students WHERE age > 18;
SELECT department,count(*) AS totalstudent FROM students GROUP BY department;
SELECT department,count(*) AS totalstudent FROM students GROUP BY department HAVING count(*) > 1;
SELECT COUNT(*) FROM students;
SELECT SUM(marks) AS total_marks FROM students;
SELECT AVG(marks) AS Avg_marks FROM students;
SELECT MAX(marks) AS Max_marks FROM students;
SELECT MIN(marks) AS Min_marks FROM students;
SELECT MAX(marks) AS highestmark,MIN(marks) AS lowestmark FROM students;
CREATE TABLE Departments (DeptID INT PRIMARY KEY,DeptName VARCHAR(30));
INSERT INTO Departments
VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');
SELECT * FROM Departments;
CREATE TABLE StudentDetails (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
INSERT INTO StudentDetails
VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Kavin', 3);
SELECT * FROM StudentDetails;








