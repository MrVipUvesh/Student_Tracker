# Student Tracker

## Project Overview

Student Tracker is a Database Management System (DBMS) project developed using MySQL. It is designed to manage and organize student information, faculty details, departments, courses, enrollments, attendance records, and academic performance.

The project provides a structured approach to storing, updating, retrieving, and analyzing academic information using SQL queries.

It demonstrates practical implementation of relational database concepts and different SQL operations, including DDL, DML, DQL, aggregate functions, joins, subqueries, date functions, string functions, and window functions.

## Project Objectives

- To maintain student personal and academic information.
- To manage faculty details and department assignments.
- To organize academic departments and courses.
- To maintain student course enrollment records.
- To track daily student attendance.
- To store and analyze student examination results.
- To identify top-performing students.
- To calculate department-wise student counts.
- To analyze course-wise academic performance.
- To understand relationships between multiple database tables.
- To implement SQL queries for practical database management.

## Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management System |
| SQL | Database operations and queries |
| MySQL Workbench | Database development and execution |
| Relational Database | Structured data storage |

## Database Information

The Student Tracker project consists of seven main tables:

1. Students
2. Faculty
3. Departments
4. Courses
5. Enrollments
6. Attendance
7. Grades

Each table stores specific information and maintains relationships with other tables using primary keys and foreign keys.

## Database Schema

### 1. Students Table

Stores personal and academic information of students.

**Columns:**

- student_id: Unique student identification number (Primary Key).
- name: Full name of the student.
- dob: Date of birth.
- gender: Gender of the student.
- email: Unique email address.
- phone_number: Contact number.
- address: Residential address.
- admission_date: Date of admission.
- department_id: Department reference (Foreign Key).

**Purpose:**

To maintain student records and associate each student with their respective academic department.

### 2. Faculty Table

Stores information about teaching staff.

**Columns:**

- faculty_id: Unique faculty identification number (Primary Key).
- name: Faculty member's name.
- email: Faculty email address.
- phone_number: Contact number.
- department_id: Department reference (Foreign Key).

**Purpose:**

To maintain faculty information and organize faculty members according to their departments.

### 3. Departments Table

Stores information about academic departments.

**Columns:**

- department_id: Unique department identification number (Primary Key).
- department_name: Name of the department.

**Purpose:**

To maintain department records and establish relationships with students and faculty members.

### 4. Courses Table

Stores information about courses offered by the institution.

**Columns:**

- course_id: Unique course identification number (Primary Key).
- course_name: Name of the course.
- faculty_id: Assigned faculty reference (Foreign Key).

**Purpose:**

To manage course information and associate courses with responsible faculty members.

### 5. Enrollments Table

Stores student course registration information.

**Columns:**

- enrollment_id: Unique enrollment identification number (Primary Key).
- student_id: Student reference (Foreign Key).
- course_id: Course reference (Foreign Key).
- enrollment_date: Date of enrollment.

**Purpose:**

To maintain enrollment records and track which students are registered for particular courses.

### 6. Attendance Table

Stores daily attendance information.

**Columns:**

- attendance_id: Unique attendance identification number (Primary Key).
- student_id: Student reference (Foreign Key).
- course_id: Course reference (Foreign Key).
- attendance_date: Date of attendance.
- status: Attendance status (Present, Absent, Late).

**Purpose:**

To monitor student attendance and analyze attendance patterns.

### 7. Grades Table

Stores academic performance and examination results.

**Columns:**

- grade_id: Unique grade identification number (Primary Key).
- student_id: Student reference (Foreign Key).
- course_id: Course reference (Foreign Key).
- marks_obtained: Marks obtained by the student.
- grade: Academic grade.

**Purpose:**

To maintain examination records and evaluate student academic performance.

## Database Relationships

The database uses primary keys and foreign keys to establish relationships between different tables.

| Tables | Relationship |
|---|---|
| Departments - Students | One-to-Many |
| Departments - Faculty | One-to-Many |
| Faculty - Courses | One-to-Many |
| Students - Enrollments | One-to-Many |
| Courses - Enrollments | One-to-Many |
| Students - Attendance | One-to-Many |
| Courses - Attendance | One-to-Many |
| Students - Grades | One-to-Many |
| Courses - Grades | One-to-Many |

## SQL Concepts Implemented

### 1. DDL (Data Definition Language)

DDL commands are used to create and modify database structures.

**Commands Used:**

- CREATE TABLE
- ALTER TABLE

**Purpose:**

To create database tables and modify their structures according to project requirements.

### 2. DML (Data Manipulation Language)

DML commands are used to insert, update, and delete records.

**Commands Used:**

- INSERT INTO
- UPDATE
- DELETE

**Purpose:**

To manage student, faculty, department, course, enrollment, attendance, and grade records.

### 3. DQL (Data Query Language)

DQL commands are used to retrieve information from database tables.

**Commands Used:**

- SELECT
- WHERE
- ORDER BY
- DISTINCT
- LIMIT

**Purpose:**

To retrieve specific records based on different conditions and requirements.

### 4. Aggregate Functions

Aggregate functions perform calculations on multiple records.

**Functions Used:**

- COUNT()
- AVG()
- MAX()
- MIN()

**Purpose:**

To calculate total students, average marks, highest marks, and lowest marks.

### 5. GROUP BY and HAVING

GROUP BY groups records based on common values.

HAVING filters grouped records based on specified conditions.

**Purpose:**

To calculate department-wise student counts and identify students with frequent absences.

### 6. Joins

Joins are used to retrieve related information from multiple tables.

**Join Used:**

- INNER JOIN

**Purpose:**

To combine student details with department information and retrieve related academic records.

### 7. Subqueries

Subqueries are queries written inside another SQL query.

**Purpose:**

- To find students scoring above average marks.
- To identify faculty members not assigned to any course.
- To perform conditional data retrieval.

### 8. Date Functions

Date functions are used to manipulate and analyze date values.

**Functions Used:**

- YEAR()
- MONTH()
- CURDATE()
- TIMESTAMPDIFF()
- DATE_FORMAT()

**Purpose:**

To calculate admission duration, extract attendance months, and format dates.

### 9. String Functions

String functions are used to manipulate textual information.

**Functions Used:**

- UPPER()
- TRIM()
- COALESCE()

**Purpose:**

To convert faculty names into uppercase, remove unnecessary spaces, and replace NULL email values.

### 10. Window Functions

Window functions perform calculations across related rows without combining them into a single result.

**Functions Used:**

- RANK()
- OVER()

**Purpose:**

To rank students according to their obtained marks.

### 11. CASE Statements

CASE statements are used to apply conditional logic in SQL queries.

**Purpose:**

To assign student performance levels based on marks obtained.

Performance categories include:

- Excellent
- Good
- Need Improvement

## Project Features

### Student Management

- Store student personal information.
- Maintain contact details.
- Organize students by department.
- Retrieve student records.
- Update student contact information.
- Delete student records when required.

### Faculty Management

- Maintain faculty information.
- Store faculty contact details.
- Assign faculty members to departments.
- Identify faculty members without assigned courses.
- Analyze faculty experience.

### Department Management

- Maintain department information.
- Associate students with departments.
- Associate faculty members with departments.
- Calculate department-wise student counts.

### Course Management

- Store course information.
- Assign courses to faculty members.
- Retrieve course details.
- Analyze course-wise academic performance.

### Enrollment Management

- Maintain student enrollment records.
- Store course registration dates.
- Track student course registrations.

### Attendance Management

- Maintain daily attendance records.
- Track Present, Absent, and Late statuses.
- Identify students with frequent absences.
- Analyze monthly attendance trends.

### Grade Management

- Store student examination marks.
- Maintain academic grades.
- Calculate average marks.
- Identify highest and lowest marks.
- Rank students based on academic performance.
- Categorize student performance.

## Important SQL Queries Implemented

The project includes practical SQL queries for the following operations:

1. Retrieve all students from the Computer Science department.
2. Find the top 10 highest-scoring students.
3. Identify faculty members not assigned to any course.
4. Display students alphabetically by name.
5. Count students in each department.
6. Calculate average marks per course.
7. Find the highest and lowest marks per course.
8. Retrieve student details with department information using INNER JOIN.
9. Find students scoring above the average marks.
10. Retrieve courses taught by experienced faculty members.
11. Identify students who have missed more than 10 classes.
12. Extract months from attendance dates.
13. Calculate the number of years since enrollment.
14. Format attendance dates into DD-MM-YYYY.
15. Convert faculty names into uppercase.
16. Remove unnecessary spaces from student names.
17. Replace NULL email values with a default message.
18. Rank students based on their marks.
19. Assign performance levels using CASE statements.

## Data Insertion

The project contains sample records across all seven database tables.

| Table | Sample Records |
|---|---:|
| Departments | 10 |
| Students | 40 |
| Faculty | 30 |
| Courses | 35 |
| Enrollments | 40 |
| Grades | 40 |
| Attendance | 400 |

These records help demonstrate different database operations and SQL query results.

## Learning Outcomes

Through this project, the following concepts were practiced and understood:

- Relational database design.
- Table creation and modification.
- Primary key and foreign key constraints.
- Data insertion, updating, and deletion.
- Filtering and sorting records.
- Aggregate functions.
- Grouping and filtering grouped data.
- Joining multiple database tables.
- Nested queries and subqueries.
- Date and string manipulation.
- Window functions.
- Conditional logic using CASE statements.
- Academic data analysis.

## Future Enhancements

The Student Tracker project can be further improved by implementing:

- Automatic student ID generation.
- Automatic attendance percentage calculation.
- Student login and authentication.
- Faculty login and course management.
- Automated grade calculation.
- Semester-wise academic reports.
- Attendance shortage notifications.
- Dashboard for student performance.
- Database views for frequently used reports.
- Stored procedures for repetitive operations.
- Triggers for automated database actions.
- Improved data validation and constraints.

## Conclusion

The Student Tracker project demonstrates the practical implementation of SQL and relational database management concepts.

It provides a structured database for managing student information, faculty details, departments, courses, enrollments, attendance, and academic results.

By implementing different SQL operations and queries, this project helps develop a better understanding of database design, data management, relationships, and academic data analysis.

Overall, Student Tracker is a practical DBMS project that demonstrates how MySQL can be used to organize and manage educational information efficiently.

##Author
Uvesh Ansari
