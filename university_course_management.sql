-- 1 Students Table
-- Fields:
-- StudentID
-- FirstName
-- LastName
-- Email
-- BirthDate
-- EnrollmentDate

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students VALUES
(1,'John','Doe','john@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane@email.com','1999-05-25','2021-08-01'),
(3,'Ali','Khan','ali@email.com','2001-03-10','2023-01-15'),
(4,'Sara','Ahmed','sara@email.com','2002-07-18','2020-07-01'),
(5,'David','Lee','david@email.com','1998-09-12','2019-06-10'),
(6,'Emma','Brown','emma@email.com','2001-11-22','2022-09-05'),
(7,'Noah','Wilson','noah@email.com','2000-04-30','2021-01-12'),
(8,'Olivia','Taylor','olivia@email.com','1999-02-14','2023-03-20'),
(9,'Liam','Martin','liam@email.com','2002-08-09','2020-10-11'),
(10,'Sophia','Clark','sophia@email.com','2001-12-17','2018-05-25');

-- 2 Courses Table
-- Fields:
-- CourseID
-- CourseName
-- DepartmentID
-- Credits

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',1,4),
(103,'Calculus',2,4),
(104,'Linear Algebra',2,3),
(105,'Mechanics',3,4),
(106,'Organic Chemistry',4,3),
(107,'Genetics',5,4),
(108,'DBMS',1,4),
(109,'Statistics',2,3),
(110,'Algorithms',1,4);

-- 3 Instructors Table
-- Fields:
-- InstructorID
-- FirstName
-- LastName
-- Email
-- DepartmentID

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice@univ.com',1,70000),
(2,'Bob','Lee','bob@univ.com',2,65000),
(3,'Carol','Smith','carol@univ.com',1,72000),
(4,'David','Brown','david@univ.com',3,68000),
(5,'Eva','White','eva@univ.com',4,71000),
(6,'Frank','Miller','frank@univ.com',5,69000),
(7,'Grace','Hall','grace@univ.com',1,75000),
(8,'Henry','King','henry@univ.com',2,64000),
(9,'Ivy','Scott','ivy@univ.com',3,66000),
(10,'Jack','Adams','jack@univ.com',1,77000);

-- 4 Enrollments Table
-- Fields:
-- EnrolmentID
-- StudentID
-- CourseID
-- EnrollmentDate

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,3,101,'2023-01-15'),
(4,4,102,'2020-07-01'),
(5,5,101,'2019-06-10'),
(6,6,108,'2022-09-05'),
(7,7,110,'2021-01-12'),
(8,8,103,'2023-03-20'),
(9,9,104,'2020-10-11'),
(10,10,101,'2018-05-25'),
(11,2,101,'2021-08-01'),
(12,3,102,'2023-01-15');

-- 5 Departments Table
-- Fields:
-- DepartmentID
-- DepartmentName

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mathematics'),
(3,'Physics'),
(4,'Chemistry'),
(5,'Biology');

-- queries to perform 

-- 1. Perform CRUD Operations on all tables.

INSERT INTO Students VALUES (11,'Mia','Thomas','mia@email.com','2003-01-01','2024-01-01');


SELECT * FROM Students;


UPDATE Students
SET Email='john_new@email.com'
WHERE StudentID=1;


DELETE FROM Students
WHERE StudentID=11;

-- 2. Retrieve students who enrolled after 2022.
SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- 3. Retrieve courses offered by the Mathematics department with a limit of 5 courses.
SELECT * FROM Courses WHERE DepartmentID=2 LIMIT 5;

-- 4. Get the number of students enrolled in each course, filtering for courses with more than 5 students.
SELECT CourseID, COUNT(StudentID) AS TotalStudents FROM Enrollments GROUP BY CourseID HAVING COUNT(StudentID) > 5;

-- 5. Find students who are enrolled in both Introduction to SQL and Data Structures.
SELECT StudentID
FROM Enrollments
WHERE CourseID=101
INTERSECT
SELECT StudentID
FROM Enrollments
WHERE CourseID=102;

-- 6. Find students who are either enrolled in Introduction to SQL or Data Structures.
SELECT DISTINCT StudentID FROM Enrollments WHERE CourseID IN (101,102);

-- 7. Calculate the average number of credits for all courses.
SELECT AVG(Credits) AS AvgCredits FROM Courses;

-- 8. Find the maximum salary of instructors in the Computer Science department.
SELECT MAX(Salary) AS MaxSalary FROM Instructors WHERE DepartmentID=1;

-- 9. Count the number of students enrolled in each department.
SELECT c.DepartmentID, COUNT(e.StudentID) AS TotalStudents
FROM Enrollments e
JOIN Courses c ON e.CourseID=c.CourseID
GROUP BY c.DepartmentID;

-- 10. INNER JOIN: Retrieve students and their corresponding courses.
SELECT s.FirstName, s.LastName, c.CourseName FROM Students s
INNER JOIN Enrollments e ON s.StudentID=e.StudentID
INNER JOIN Courses c ON e.CourseID=c.CourseID;

-- 11. LEFT JOIN: Retrieve all students and their corresponding courses, if any.
SELECT s.FirstName, c.CourseName FROM Students s
LEFT JOIN Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN Courses c ON e.CourseID=c.CourseID;

-- 12. Subquery: Find students enrolled in courses that have more than 10 students.
SELECT * FROM Students WHERE StudentID IN (SELECT StudentID FROM Enrollments GROUP BY CourseID, StudentID HAVING COUNT(*) > 0);

-- 13. Extract the year from the EnrollmentDate of students.
SELECT StudentID, YEAR(EnrollmentDate) AS EnrollmentYear FROM Students;


-- 14. Concatenate the instructor's first and last name.
SELECT CONCAT(FirstName,' ',LastName) AS FullName FROM Instructors;

-- 15. Calculate the running total of students enrolled in courses.
SELECT EnrollmentID,COUNT(StudentID) OVER (ORDER BY EnrollmentID) AS RunningTotal FROM Enrollments;

-- 16. Label students as 'Senior' or 'Junior' based on their year of enrollment. (If the enrollment
-- date is more than 4 years from the currendate, put the label 'Senior' otherwise 'Junior' )
SELECT StudentID, 
CASE
WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
ELSE 'Junior'
END AS Status
FROM Students;





