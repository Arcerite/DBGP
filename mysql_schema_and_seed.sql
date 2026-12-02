-- ============================================================================
-- CIS 353 Term Project: MySQL 8.0+ Schema & Realistic Seed Data
-- Translated from SQLite (code_2.sql & schema_and_seed_2.sql)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS lms_db;
USE lms_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Grade_Audit;
DROP TABLE IF EXISTS Submissions;
DROP TABLE IF EXISTS Assignments;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Course_Materials;
DROP TABLE IF EXISTS Modules;
DROP TABLE IF EXISTS Announcements;
DROP TABLE IF EXISTS Course_Section;
DROP TABLE IF EXISTS Semester;
DROP TABLE IF EXISTS Course_Prerequisite;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Department;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Department
CREATE TABLE Department (
    Department_ID INT AUTO_INCREMENT PRIMARY KEY,
    Department_Code VARCHAR(10) NOT NULL UNIQUE,
    Department_Name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

INSERT INTO Department (Department_Code, Department_Name) VALUES
    ('CS', 'Computer Science'),
    ('MATH', 'Mathematics'),
    ('STAT', 'Statistics'),
    ('IS', 'Information Systems');

-- 2. Users (5 instructors, 35 students)
CREATE TABLE Users (
    User_ID INT AUTO_INCREMENT PRIMARY KEY,
    Department_ID INT NULL,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    Role VARCHAR(20) NOT NULL CHECK (Role IN ('Student', 'Instructor', 'Admin')),
    Created_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_dept
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO Users (Department_ID, First_Name, Last_Name, Email, Role, Created_At) VALUES
    -- Instructors (User_IDs 1..5)
    (1, 'Elena', 'Rostova', 'erostova@university.edu', 'Instructor', '2024-08-15 09:00:00'),
    (1, 'Marcus', 'Vance', 'mvance@university.edu', 'Instructor', '2024-08-15 09:05:00'),
    (2, 'David', 'Kowalski', 'dkowalski@university.edu', 'Instructor', '2024-08-16 10:15:00'),
    (3, 'Priya', 'Patel', 'ppatel@university.edu', 'Instructor', '2024-08-17 11:30:00'),
    (4, 'James', 'Thornton', 'jthornton@university.edu', 'Instructor', '2024-08-18 14:00:00'),
    -- Students (User_IDs 6..40)
    (1, 'Ava', 'Chen', 'achen@student.edu', 'Student', '2025-08-20 10:00:00'),
    (1, 'Liam', 'OConnor', 'loconnor@student.edu', 'Student', '2025-08-20 10:05:00'),
    (1, 'Noah', 'Williams', 'nwilliams@student.edu', 'Student', '2025-08-20 10:10:00'),
    (1, 'Emma', 'Garcia', 'egarcia@student.edu', 'Student', '2025-08-20 10:15:00'),
    (1, 'Lucas', 'Martinez', 'lmartinez@student.edu', 'Student', '2025-08-20 10:20:00'),
    (1, 'Sophia', 'Rodriguez', 'srodriguez@student.edu', 'Student', '2025-08-20 10:25:00'),
    (1, 'Mason', 'Lee', 'mlee@student.edu', 'Student', '2025-08-20 10:30:00'),
    (1, 'Isabella', 'Walker', 'iwalker@student.edu', 'Student', '2025-08-20 10:35:00'),
    (1, 'Ethan', 'Hall', 'ehall@student.edu', 'Student', '2025-08-20 10:40:00'),
    (1, 'Mia', 'Allen', 'mallen@student.edu', 'Student', '2025-08-20 10:45:00'),
    (2, 'Alexander', 'Young', 'ayoung@student.edu', 'Student', '2025-08-21 09:00:00'),
    (2, 'Charlotte', 'Hernandez', 'chernandez@student.edu', 'Student', '2025-08-21 09:05:00'),
    (2, 'Benjamin', 'King', 'bking@student.edu', 'Student', '2025-08-21 09:10:00'),
    (2, 'Amelia', 'Wright', 'awright@student.edu', 'Student', '2025-08-21 09:15:00'),
    (2, 'Elijah', 'Lopez', 'elopez@student.edu', 'Student', '2025-08-21 09:20:00'),
    (2, 'Harper', 'Hill', 'hhill@student.edu', 'Student', '2025-08-21 09:25:00'),
    (3, 'James', 'Scott', 'jscott@student.edu', 'Student', '2025-08-22 11:00:00'),
    (3, 'Evelyn', 'Green', 'egreen@student.edu', 'Student', '2025-08-22 11:05:00'),
    (3, 'Logan', 'Adams', 'ladams@student.edu', 'Student', '2025-08-22 11:10:00'),
    (3, 'Abigail', 'Baker', 'abaker@student.edu', 'Student', '2025-08-22 11:15:00'),
    (3, 'Jacob', 'Gonzalez', 'jgonzalez@student.edu', 'Student', '2025-08-22 11:20:00'),
    (4, 'Emily', 'Nelson', 'enelson@student.edu', 'Student', '2025-08-23 13:00:00'),
    (4, 'Michael', 'Carter', 'mcarter@student.edu', 'Student', '2025-08-23 13:05:00'),
    (4, 'Elizabeth', 'Mitchell', 'emitchell@student.edu', 'Student', '2025-08-23 13:10:00'),
    (4, 'Daniel', 'Perez', 'dperez@student.edu', 'Student', '2025-08-23 13:15:00'),
    (4, 'Sofia', 'Roberts', 'sroberts@student.edu', 'Student', '2025-08-23 13:20:00'),
    (1, 'Henry', 'Turner', 'hturner@student.edu', 'Student', '2026-01-10 08:30:00'),
    (1, 'Avery', 'Phillips', 'aphillips@student.edu', 'Student', '2026-01-10 08:35:00'),
    (1, 'Sebastian', 'Campbell', 'scampbell@student.edu', 'Student', '2026-01-10 08:40:00'),
    (2, 'Ella', 'Parker', 'eparker@student.edu', 'Student', '2026-01-10 08:45:00'),
    (2, 'Jack', 'Evans', 'jevans@student.edu', 'Student', '2026-01-10 08:50:00'),
    (3, 'Scarlett', 'Edwards', 'sedwards@student.edu', 'Student', '2026-01-10 08:55:00'),
    (4, 'Owen', 'Collins', 'ocollins@student.edu', 'Student', '2026-01-10 09:00:00'),
    (1, 'Grace', 'Stewart', 'gstewart@student.edu', 'Student', '2026-08-25 12:00:00'),
    (1, 'Leo', 'Sanchez', 'lsanchez@student.edu', 'Student', '2026-08-25 12:05:00');

-- 3. Courses
CREATE TABLE Courses (
    Course_ID INT AUTO_INCREMENT PRIMARY KEY,
    Department_ID INT NOT NULL,
    Credits INT NOT NULL CHECK (Credits > 0),
    Course_Number INT NOT NULL,
    Title VARCHAR(150) NOT NULL,
    UNIQUE KEY uq_dept_course_num (Department_ID, Course_Number),
    CONSTRAINT fk_courses_dept
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Courses (Department_ID, Credits, Course_Number, Title) VALUES
    (1, 4, 162, 'Computer Science I'),
    (1, 4, 163, 'Computer Science II'),
    (1, 3, 263, 'Data Structures and Algorithms'),
    (1, 3, 353, 'Database Management'),
    (1, 3, 452, 'Operating Systems Concepts'),
    (2, 4, 201, 'Calculus I'),
    (2, 3, 225, 'Discrete Structures: CS'),
    (3, 3, 215, 'Introductory Applied Statistics'),
    (4, 3, 330, 'Systems Analysis and Design'),
    (1, 3, 460, 'Machine Learning');

-- 4. Course Prerequisites (Junction Table)
CREATE TABLE Course_Prerequisite (
    Course_ID INT NOT NULL,
    Prereq_ID INT NOT NULL,
    PRIMARY KEY (Course_ID, Prereq_ID),
    CONSTRAINT fk_prereq_course
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE,
    CONSTRAINT fk_prereq_req
        FOREIGN KEY (Prereq_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Course_Prerequisite (Course_ID, Prereq_ID) VALUES
    (2, 1),
    (3, 2),
    (3, 7),
    (4, 3),
    (5, 3),
    (10, 3),
    (10, 8);

-- 5. Semester
CREATE TABLE Semester (
    Semester_ID INT AUTO_INCREMENT PRIMARY KEY,
    Academic_Year INT NOT NULL,
    Term_Name VARCHAR(20) NOT NULL,
    UNIQUE KEY uq_year_term (Academic_Year, Term_Name)
) ENGINE=InnoDB;

INSERT INTO Semester (Academic_Year, Term_Name) VALUES
    (2026, 'Winter'),
    (2026, 'Summer'),
    (2026, 'Fall');

-- 6. Course Section
CREATE TABLE Course_Section (
    Section_ID INT AUTO_INCREMENT PRIMARY KEY,
    Semester_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Instructor_ID INT NOT NULL,
    Section_Number INT NOT NULL,
    Capacity INT NOT NULL CHECK (Capacity > 0),
    UNIQUE KEY uq_sem_course_sec (Semester_ID, Course_ID, Section_Number),
    CONSTRAINT fk_section_sem
        FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID) ON DELETE CASCADE,
    CONSTRAINT fk_section_course
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE,
    CONSTRAINT fk_section_instructor
        FOREIGN KEY (Instructor_ID) REFERENCES Users(User_ID) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO Course_Section (Semester_ID, Course_ID, Instructor_ID, Section_Number, Capacity) VALUES
    (1, 3, 2, 1, 30),
    (1, 6, 3, 1, 35),
    (3, 4, 1, 1, 30),
    (3, 4, 1, 2, 30),
    (3, 5, 2, 1, 25),
    (3, 7, 3, 1, 35),
    (3, 8, 4, 1, 40),
    (3, 9, 5, 1, 25);

-- 7. Announcements
CREATE TABLE Announcements (
    Announcement_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Content TEXT NOT NULL,
    Posted_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Author_ID INT NOT NULL,
    Section_ID INT NOT NULL,
    CONSTRAINT fk_announce_author
        FOREIGN KEY (Author_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    CONSTRAINT fk_announce_section
        FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Announcements (Title, Content, Posted_Date, Author_ID, Section_ID) VALUES
    ('Welcome to CS 353!', 'Please review the syllabus and form project groups by Friday.', '2026-08-31 08:00:00', 1, 3),
    ('Welcome to CS 353 Sec 02', 'Syllabus and Milestone 1 guidelines are now posted.', '2026-08-31 08:15:00', 1, 4),
    ('Midterm 2 Logistics', 'Midterm 2 covers Normalization, Indexing, and Transactions.', '2026-11-02 10:00:00', 1, 3),
    ('Project Milestone 2 Reminder', 'Ensure your dataset has realistic volume and EXPLAIN outputs.', '2026-11-28 09:30:00', 1, 3),
    ('OS Lab 3 Deadline Extended', 'Lab 3 is now due Sunday at 11:59 PM.', '2026-11-15 16:45:00', 2, 5),
    ('Discrete Math Quiz 4', 'Quiz 4 will focus on graph theory and induction.', '2026-10-20 11:00:00', 3, 6),
    ('Stats Review Session', 'Extra office hours Thursday before the regression exam.', '2026-11-10 14:20:00', 4, 7);

-- 8. Modules
CREATE TABLE Modules (
    Module_ID INT AUTO_INCREMENT PRIMARY KEY,
    Section_ID INT NOT NULL,
    Module_Title VARCHAR(150) NOT NULL,
    Sequence_Order INT NOT NULL,
    CONSTRAINT fk_modules_section
        FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Modules (Section_ID, Module_Title, Sequence_Order) VALUES
    (3, 'Week 1-4: ER Modeling & Relational Algebra', 1),
    (3, 'Week 5-6: SQL DDL & DML', 2),
    (3, 'Week 7-9: Functional Dependencies & Normalization', 3),
    (3, 'Week 10-12: Indexing, Transactions & Security', 4),
    (4, 'Week 1-4: ER Modeling & Relational Algebra', 1),
    (4, 'Week 7-9: Functional Dependencies & Normalization', 2),
    (5, 'Module 1: Processes & Threads', 1),
    (5, 'Module 2: Concurrency & Deadlocks', 2),
    (6, 'Module 1: Logic & Proofs', 1),
    (7, 'Module 1: Probability Distributions', 1);

-- 9. Course Materials
CREATE TABLE Course_Materials (
    Material_ID INT AUTO_INCREMENT PRIMARY KEY,
    Module_ID INT NOT NULL,
    File_Title VARCHAR(150) NOT NULL,
    Is_Hidden TINYINT(1) NOT NULL DEFAULT 0 CHECK (Is_Hidden IN (0, 1)),
    File_Path VARCHAR(255) NOT NULL,
    CONSTRAINT fk_materials_module
        FOREIGN KEY (Module_ID) REFERENCES Modules(Module_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Course_Materials (Module_ID, File_Title, Is_Hidden, File_Path) VALUES
    (1, 'ER_Diagrams_Slides.pdf', 0, '/files/cs353/mod1/er_slides.pdf'),
    (2, 'SQL_Joins_and_Aggregation.pdf', 0, '/files/cs353/mod2/sql_joins.pdf'),
    (3, 'Functional_Dependencies.pdf', 0, '/files/cs353/mod3/fds.pdf'),
    (3, 'Normalization_3NF_BCNF.pdf', 0, '/files/cs353/mod3/norm.pdf'),
    (4, 'Database_Indexing.pdf', 0, '/files/cs353/mod4/indexing.pdf'),
    (4, 'Transactions_2PL.pdf', 0, '/files/cs353/mod4/transactions.pdf'),
    (4, 'Final_Exam_Draft_Solutions.pdf', 1, '/files/cs353/mod4/final_key.pdf'),
    (7, 'Thread_Scheduling.pdf', 0, '/files/cs452/mod1/threads.pdf'),
    (8, 'Mutexes_and_Semaphores.pdf', 0, '/files/cs452/mod2/sync.pdf'),
    (10, 'Normal_Distribution_Notes.pdf', 0, '/files/stat215/mod1/normal.pdf');

-- 10. Enrollments (61 enrollments across sections 1..7)
CREATE TABLE Enrollments (
    Enrollment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Section_ID INT NOT NULL,
    Student_ID INT NOT NULL,
    Enrollment_Status TINYINT(1) NOT NULL DEFAULT 1 CHECK (Enrollment_Status IN (0, 1)),
    Final_Grade DECIMAL(5,2) NULL,
    UNIQUE KEY uq_section_student (Section_ID, Student_ID),
    CONSTRAINT fk_enroll_section
        FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE,
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (Student_ID) REFERENCES Users(User_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Enrollments (Section_ID, Student_ID, Enrollment_Status, Final_Grade) VALUES
    (1, 6, 1, 94.50), (1, 7, 1, 88.00), (1, 8, 1, 76.50), (1, 9, 1, 91.00), (1, 10, 1, 82.00),
    (1, 11, 1, 96.00), (1, 12, 0, NULL), (1, 13, 1, 85.50), (1, 14, 1, 79.00), (1, 15, 1, 90.00),
    (2, 16, 1, 89.00), (2, 17, 1, 92.50), (2, 18, 1, 74.00), (2, 19, 1, 84.50), (2, 20, 1, 95.00),
    (3, 6, 1, NULL), (3, 7, 1, NULL), (3, 8, 1, NULL), (3, 9, 1, NULL), (3, 10, 1, NULL),
    (3, 11, 1, NULL), (3, 12, 1, NULL), (3, 13, 1, NULL), (3, 14, 1, NULL), (3, 15, 1, NULL),
    (3, 27, 1, NULL), (3, 28, 1, NULL), (3, 29, 0, NULL), (3, 39, 1, NULL),
    (4, 16, 1, NULL), (4, 17, 1, NULL), (4, 22, 1, NULL), (4, 23, 1, NULL), (4, 24, 1, NULL),
    (4, 25, 1, NULL), (4, 26, 1, NULL), (4, 33, 1, NULL),
    (5, 6, 1, NULL), (5, 7, 1, NULL), (5, 9, 1, NULL), (5, 11, 1, NULL), (5, 13, 1, NULL),
    (5, 15, 1, NULL), (5, 27, 1, NULL), (5, 28, 1, NULL),
    (6, 16, 1, NULL), (6, 18, 1, NULL), (6, 19, 1, NULL), (6, 20, 1, NULL), (6, 21, 1, NULL),
    (6, 30, 1, NULL), (6, 31, 1, NULL),
    (7, 8, 1, NULL), (7, 10, 1, NULL), (7, 12, 1, NULL), (7, 14, 1, NULL), (7, 22, 1, NULL),
    (7, 23, 1, NULL), (7, 24, 1, NULL), (7, 25, 1, NULL), (7, 32, 1, NULL);

-- 11. Assignments
CREATE TABLE Assignments (
    Assignment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Section_ID INT NOT NULL,
    Max_Points DECIMAL(6,2) NOT NULL CHECK (Max_Points > 0),
    Title VARCHAR(150) NOT NULL,
    Due_Date DATETIME NOT NULL,
    CONSTRAINT fk_assign_section
        FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Assignments (Section_ID, Max_Points, Title, Due_Date) VALUES
    (3, 100.00, 'HW1: ER Diagramming', '2026-09-20 23:59:00'),
    (3, 100.00, 'HW2: Complex SQL Queries', '2026-10-12 23:59:00'),
    (3, 100.00, 'HW3: Normalization & FDs', '2026-11-01 23:59:00'),
    (3, 150.00, 'Project Milestone 2: Implementation', '2026-12-08 23:59:00'),
    (4, 100.00, 'HW1: ER Diagramming', '2026-09-21 23:59:00'),
    (4, 100.00, 'HW2: Complex SQL Queries', '2026-10-13 23:59:00'),
    (4, 100.00, 'HW3: Normalization & FDs', '2026-11-02 23:59:00'),
    (5, 50.00, 'Lab 1: Process Forking', '2026-09-28 23:59:00'),
    (5, 100.00, 'Lab 2: Producer-Consumer Locks', '2026-10-25 23:59:00'),
    (6, 50.00, 'Problem Set 1: Propositional Logic', '2026-09-25 23:59:00'),
    (7, 100.00, 'Lab 1: Descriptive Statistics', '2026-09-30 23:59:00'),
    (7, 100.00, 'Lab 2: Hypothesis Testing', '2026-11-05 23:59:00');

-- 12. Submissions (82 rows across assignments)
CREATE TABLE Submissions (
    Submission_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Assignment_ID INT NOT NULL,
    Score DECIMAL(6,2) NULL CHECK (Score >= 0),
    Submitted_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    Submission_File_Path VARCHAR(255) NULL,
    CONSTRAINT fk_sub_student
        FOREIGN KEY (Student_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    CONSTRAINT fk_sub_assign
        FOREIGN KEY (Assignment_ID) REFERENCES Assignments(Assignment_ID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Submissions (Student_ID, Assignment_ID, Score, Submitted_At, Submission_File_Path) VALUES
    (6, 1, 98.00, '2026-09-19 18:20:00', '/subs/a1/u6.pdf'),
    (7, 1, 88.50, '2026-09-20 21:10:00', '/subs/a1/u7.pdf'),
    (8, 1, 72.00, '2026-09-20 23:50:00', '/subs/a1/u8.pdf'),
    (9, 1, 95.00, '2026-09-18 14:05:00', '/subs/a1/u9.pdf'),
    (10, 1, 81.00, '2026-09-20 20:00:00', '/subs/a1/u10.pdf'),
    (11, 1, 100.00, '2026-09-17 11:30:00', '/subs/a1/u11.pdf'),
    (12, 1, 64.00, '2026-09-21 01:15:00', '/subs/a1/u12.pdf'),
    (13, 1, 89.00, '2026-09-20 15:45:00', '/subs/a1/u13.pdf'),
    (14, 1, 77.50, '2026-09-20 22:10:00', '/subs/a1/u14.pdf'),
    (15, 1, 92.00, '2026-09-19 19:00:00', '/subs/a1/u15.pdf'),
    (27, 1, 85.00, '2026-09-20 17:30:00', '/subs/a1/u27.pdf'),
    (28, 1, 91.00, '2026-09-20 12:15:00', '/subs/a1/u28.pdf'),
    (39, 1, 84.00, '2026-09-20 23:00:00', '/subs/a1/u39.pdf'),
    (6, 2, 96.00, '2026-10-11 16:00:00', '/subs/a2/u6.sql'),
    (7, 2, 84.00, '2026-10-12 22:00:00', '/subs/a2/u7.sql'),
    (8, 2, 68.00, '2026-10-12 23:55:00', '/subs/a2/u8.sql'),
    (9, 2, 93.00, '2026-10-10 13:20:00', '/subs/a2/u9.sql'),
    (10, 2, 79.00, '2026-10-12 19:40:00', '/subs/a2/u10.sql'),
    (11, 2, 99.00, '2026-10-09 10:10:00', '/subs/a2/u11.sql'),
    (12, 2, 58.00, '2026-10-13 02:30:00', '/subs/a2/u12.sql'),
    (13, 2, 87.00, '2026-10-12 14:50:00', '/subs/a2/u13.sql'),
    (14, 2, 74.00, '2026-10-12 21:15:00', '/subs/a2/u14.sql'),
    (15, 2, 90.50, '2026-10-11 20:05:00', '/subs/a2/u15.sql'),
    (27, 2, 82.00, '2026-10-12 18:00:00', '/subs/a2/u27.sql'),
    (28, 2, 88.00, '2026-10-12 11:45:00', '/subs/a2/u28.sql'),
    (39, 2, 86.00, '2026-10-12 23:10:00', '/subs/a2/u39.sql'),
    (6, 3, 97.00, '2026-10-31 15:00:00', '/subs/a3/u6.pdf'),
    (7, 3, 86.00, '2026-11-01 20:30:00', '/subs/a3/u7.pdf'),
    (8, 3, 70.00, '2026-11-01 23:40:00', '/subs/a3/u8.pdf'),
    (9, 3, 94.00, '2026-10-30 17:10:00', '/subs/a3/u9.pdf'),
    (10, 3, 83.00, '2026-11-01 18:20:00', '/subs/a3/u10.pdf'),
    (11, 3, 98.50, '2026-10-29 09:00:00', '/subs/a3/u11.pdf'),
    (13, 3, 91.00, '2026-11-01 16:00:00', '/subs/a3/u13.pdf'),
    (14, 3, 76.00, '2026-11-01 22:45:00', '/subs/a3/u14.pdf'),
    (15, 3, 89.00, '2026-10-31 21:00:00', '/subs/a3/u15.pdf'),
    (27, 3, 80.00, '2026-11-01 19:15:00', '/subs/a3/u27.pdf'),
    (28, 3, 92.00, '2026-11-01 14:30:00', '/subs/a3/u28.pdf'),
    (39, 3, 85.00, '2026-11-01 23:20:00', '/subs/a3/u39.pdf'),
    (6, 4, NULL, '2026-12-01 18:00:00', '/subs/a4/team1.zip'),
    (11, 4, NULL, '2026-12-01 18:00:00', '/subs/a4/team1.zip'),
    (9, 4, NULL, '2026-12-02 10:15:00', '/subs/a4/team2.zip'),
    (16, 5, 91.00, '2026-09-21 15:00:00', '/subs/a5/u16.pdf'),
    (17, 5, 94.00, '2026-09-20 19:00:00', '/subs/a5/u17.pdf'),
    (22, 5, 85.00, '2026-09-21 21:00:00', '/subs/a5/u22.pdf'),
    (23, 5, 78.00, '2026-09-21 23:00:00', '/subs/a5/u23.pdf'),
    (24, 5, 88.00, '2026-09-21 18:30:00', '/subs/a5/u24.pdf'),
    (25, 5, 82.00, '2026-09-21 20:45:00', '/subs/a5/u25.pdf'),
    (26, 5, 90.00, '2026-09-21 14:10:00', '/subs/a5/u26.pdf'),
    (33, 5, 75.00, '2026-09-21 23:50:00', '/subs/a5/u33.pdf'),
    (16, 6, 89.00, '2026-10-13 17:00:00', '/subs/a6/u16.sql'),
    (17, 6, 95.00, '2026-10-12 20:00:00', '/subs/a6/u17.sql'),
    (22, 6, 83.00, '2026-10-13 22:10:00', '/subs/a6/u22.sql'),
    (23, 6, 74.00, '2026-10-13 23:30:00', '/subs/a6/u23.sql'),
    (24, 6, 91.00, '2026-10-13 16:40:00', '/subs/a6/u24.sql'),
    (25, 6, 80.00, '2026-10-13 21:05:00', '/subs/a6/u25.sql'),
    (26, 6, 87.50, '2026-10-13 15:20:00', '/subs/a6/u26.sql'),
    (33, 6, 71.00, '2026-10-13 23:58:00', '/subs/a6/u33.sql'),
    (6, 8, 49.00, '2026-09-27 22:00:00', '/subs/a8/u6.c'),
    (7, 8, 44.00, '2026-09-28 23:10:00', '/subs/a8/u7.c'),
    (9, 8, 48.00, '2026-09-28 18:00:00', '/subs/a8/u9.c'),
    (11, 8, 50.00, '2026-09-26 14:00:00', '/subs/a8/u11.c'),
    (13, 8, 42.50, '2026-09-28 21:30:00', '/subs/a8/u13.c'),
    (15, 8, 46.00, '2026-09-28 19:45:00', '/subs/a8/u15.c'),
    (27, 8, 40.00, '2026-09-28 23:45:00', '/subs/a8/u27.c'),
    (28, 8, 45.00, '2026-09-28 16:20:00', '/subs/a8/u28.c'),
    (6, 9, 95.00, '2026-10-24 20:00:00', '/subs/a9/u6.c'),
    (7, 9, 86.00, '2026-10-25 22:45:00', '/subs/a9/u7.c'),
    (9, 9, 92.00, '2026-10-25 17:30:00', '/subs/a9/u9.c'),
    (11, 9, 98.00, '2026-10-23 12:00:00', '/subs/a9/u11.c'),
    (8, 11, 82.00, '2026-09-30 19:00:00', '/subs/a11/u8.R'),
    (10, 11, 88.00, '2026-09-30 16:30:00', '/subs/a11/u10.R'),
    (12, 11, 71.00, '2026-09-30 23:40:00', '/subs/a11/u12.R'),
    (14, 11, 85.00, '2026-09-30 21:00:00', '/subs/a11/u14.R'),
    (22, 11, 94.00, '2026-09-29 14:20:00', '/subs/a11/u22.R'),
    (23, 11, 90.00, '2026-09-30 18:10:00', '/subs/a11/u23.R'),
    (24, 11, 96.00, '2026-09-29 11:00:00', '/subs/a11/u24.R'),
    (25, 11, 89.00, '2026-09-30 20:05:00', '/subs/a11/u25.R'),
    (32, 11, 92.00, '2026-09-30 15:50:00', '/subs/a11/u32.R'),
    (8, 12, 79.00, '2026-11-05 22:30:00', '/subs/a12/u8.R'),
    (10, 12, 86.00, '2026-11-05 19:15:00', '/subs/a12/u10.R'),
    (22, 12, 95.00, '2026-11-04 16:00:00', '/subs/a12/u22.R'),
    (24, 12, 93.00, '2026-11-04 13:45:00', '/subs/a12/u24.R');
