# University Course Management System

## Project Overview

This project is a **University Course Management System** developed using SQL.
It demonstrates database creation, table relationships, data insertion, CRUD operations, joins, aggregate functions, subqueries, and SQL advanced functions.

The system manages:

* Students
* Courses
* Instructors
* Enrollments
* Departments

---

## Database Name

`UniversityDB`

---

## Tables Included

### 1. Students

Stores student personal and academic details.

Fields:

* StudentID
* FirstName
* LastName
* Email
* BirthDate
* EnrollmentDate

---

### 2. Courses

Stores available university courses.

Fields:

* CourseID
* CourseName
* DepartmentID
* Credits

---

### 3. Instructors

Stores instructor details.

Fields:

* InstructorID
* FirstName
* LastName
* Email
* DepartmentID
* Salary

---

### 4. Enrollments

Stores which students are enrolled in which courses.

Fields:

* EnrollmentID
* StudentID
* CourseID
* EnrollmentDate

---

### 5. Departments

Stores department information.

Fields:

* DepartmentID
* DepartmentName

---

## Features Implemented

### CRUD Operations

* Insert new records
* Read records
* Update records
* Delete records

### SQL Concepts Used

* PRIMARY KEY
* FOREIGN KEY
* INNER JOIN
* LEFT JOIN
* GROUP BY
* HAVING
* ORDER BY
* LIMIT
* Aggregate Functions
* Subqueries
* CASE Expression
* Window Functions
* CONCAT
* Date Functions

---

## Queries Performed

1. CRUD operations on all tables
2. Students enrolled after 2022
3. Courses offered by Mathematics department
4. Number of students in each course
5. Students enrolled in both SQL and Data Structures
6. Students enrolled in either SQL or Data Structures
7. Average credits of courses
8. Maximum instructor salary in Computer Science
9. Number of students in each department
10. INNER JOIN students with courses
11. LEFT JOIN students with courses
12. Subquery for enrolled students
13. Extract enrollment year
14. Instructor full names
15. Running total of enrollments
16. Senior / Junior classification

---

## Additional Data

More than 10 records were inserted into major tables so that aggregate queries and filtering conditions work correctly.

---

## Tools Used

* MySQL workbench
* XAMPP

---

## Purpose of Project

This project was created to practice complete SQL database development and advanced query writing for academic submission.

---

## Author
Project prepared for academic submission.
