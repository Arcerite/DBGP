-- Enable foreign key enforcement in SQLite
PRAGMA foreign_keys = ON;

-- 1. Department
CREATE TABLE IF NOT EXISTS Department (
    Department_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Department_Code TEXT NOT NULL UNIQUE,
    Department_Name TEXT NOT NULL
);

INSERT INTO Department (Department_Code, Department_Name) VALUES
    ('CS', 'Computer Science'),
    ('MATH', 'Mathematics'),
    ('STAT', 'Statistics'),
    ('IS', 'Information Systems');

-- 2. Users (5 instructors, 35 students)
CREATE TABLE IF NOT EXISTS Users (
    User_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Department_ID INTEGER,
    First_Name TEXT NOT NULL,
    Last_Name TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE,
    Role TEXT NOT NULL CHECK (Role IN ('Student', 'Instructor', 'Admin')),
    Created_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE SET NULL
);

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
    -- Student 40 intentionally has NO enrollments (great for LEFT JOIN / anti-join queries)
    (1, 'Leo', 'Sanchez', 'lsanchez@student.edu', 'Student', '2026-08-25 12:05:00');

-- 3. Courses
CREATE TABLE IF NOT EXISTS Courses (
    Course_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Department_ID INTEGER NOT NULL,
    Credits INTEGER NOT NULL CHECK (Credits > 0),
    Course_Number INTEGER NOT NULL,
    Title TEXT NOT NULL,
    UNIQUE (Department_ID, Course_Number),
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE CASCADE
);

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
    -- Course 10 intentionally has NO sections yet (tests LEFT JOIN)
    (1, 3, 460, 'Machine Learning');

-- 4. Course Prerequisites (Junction Table)
CREATE TABLE IF NOT EXISTS Course_Prerequisite (
    Course_ID INTEGER NOT NULL,
    Prereq_ID INTEGER NOT NULL,
    PRIMARY KEY (Course_ID, Prereq_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE,
    FOREIGN KEY (Prereq_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE
);

INSERT INTO Course_Prerequisite (Course_ID, Prereq_ID) VALUES
    (2, 1), -- CS 163 requires CS 162
    (3, 2), -- CS 263 requires CS 163
    (3, 7), -- CS 263 requires MATH 225
    (4, 3), -- CS 353 requires CS 263
    (5, 3), -- CS 452 requires CS 263
    (10, 3), -- CS 460 requires CS 263
    (10, 8); -- CS 460 requires STAT 215

-- 5. Semester
CREATE TABLE IF NOT EXISTS Semester (
    Semester_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Academic_Year INTEGER NOT NULL,
    Term_Name TEXT NOT NULL,
    UNIQUE (Academic_Year, Term_Name)
);

INSERT INTO Semester (Academic_Year, Term_Name) VALUES
    (2026, 'Winter'),
    (2026, 'Summer'),
    (2026, 'Fall');

-- 6. Course Section
CREATE TABLE IF NOT EXISTS Course_Section (
    Section_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Semester_ID INTEGER NOT NULL,
    Course_ID INTEGER NOT NULL,
    Instructor_ID INTEGER NOT NULL,
    Section_Number INTEGER NOT NULL,
    Capacity INTEGER NOT NULL CHECK (Capacity > 0),
    FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID) ON DELETE CASCADE,
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE,
    FOREIGN KEY (Instructor_ID) REFERENCES Users(User_ID) ON DELETE RESTRICT
);

INSERT INTO Course_Section (Semester_ID, Course_ID, Instructor_ID, Section_Number, Capacity) VALUES
    (1, 3, 2, 1, 30), -- Sec 1: Winter 2026 CS 263 (Vance)
    (1, 6, 3, 1, 35), -- Sec 2: Winter 2026 MATH 201 (Kowalski)
    (3, 4, 1, 1, 30), -- Sec 3: Fall 2026 CS 353 Sec 01 (Rostova)
    (3, 4, 1, 2, 30), -- Sec 4: Fall 2026 CS 353 Sec 02 (Rostova)
    (3, 5, 2, 1, 25), -- Sec 5: Fall 2026 CS 452 Sec 01 (Vance)
    (3, 7, 3, 1, 35), -- Sec 6: Fall 2026 MATH 225 Sec 01 (Kowalski)
    (3, 8, 4, 1, 40), -- Sec 7: Fall 2026 STAT 215 Sec 01 (Patel)
    -- Sec 8 intentionally has 0 enrollments (tests LEFT JOIN / capacity checks)
    (3, 9, 5, 1, 25); -- Sec 8: Fall 2026 IS 330 Sec 01 (Thornton)

-- 7. Announcements
CREATE TABLE IF NOT EXISTS Announcements (
    Announcement_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Title TEXT NOT NULL,
    Content TEXT NOT NULL,
    Posted_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Author_ID INTEGER NOT NULL,
    Section_ID INTEGER NOT NULL,
    FOREIGN KEY (Author_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
);

INSERT INTO Announcements (Title, Content, Posted_Date, Author_ID, Section_ID) VALUES
    ('Welcome to CS 353!', 'Please review the syllabus and form project groups by Friday.', '2026-08-31 08:00:00', 1, 3),
    ('Welcome to CS 353 Sec 02', 'Syllabus and Milestone 1 guidelines are now posted.', '2026-08-31 08:15:00', 1, 4),
    ('Midterm 2 Logistics', 'Midterm 2 covers Normalization, Indexing, and Transactions.', '2026-11-02 10:00:00', 1, 3),
    ('Project Milestone 2 Reminder', 'Ensure your dataset has realistic volume and EXPLAIN outputs.', '2026-11-28 09:30:00', 1, 3),
    ('OS Lab 3 Deadline Extended', 'Lab 3 is now due Sunday at 11:59 PM.', '2026-11-15 16:45:00', 2, 5),
    ('Discrete Math Quiz 4', 'Quiz 4 will focus on graph theory and induction.', '2026-10-20 11:00:00', 3, 6),
    ('Stats Review Session', 'Extra office hours Thursday before the regression exam.', '2026-11-10 14:20:00', 4, 7);

-- 8. Modules
CREATE TABLE IF NOT EXISTS Modules (
    Module_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Section_ID INTEGER NOT NULL,
    Module_Title TEXT NOT NULL,
    Sequence_Order INTEGER NOT NULL,
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
);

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
CREATE TABLE IF NOT EXISTS Course_Materials (
    Material_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Module_ID INTEGER NOT NULL,
    File_Title TEXT NOT NULL,
    Is_Hidden INTEGER DEFAULT 0 CHECK (Is_Hidden IN (0, 1)),
    File_Path TEXT NOT NULL,
    FOREIGN KEY (Module_ID) REFERENCES Modules(Module_ID) ON DELETE CASCADE
);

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

-- 10. Enrollments (65 enrollments across sections 1..7)
CREATE TABLE IF NOT EXISTS Enrollments (
    Enrollment_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Section_ID INTEGER NOT NULL,
    Student_ID INTEGER NOT NULL,
    Enrollment_Status INTEGER DEFAULT 1 CHECK (Enrollment_Status IN (0, 1)), -- 1 = Active, 0 = Dropped
    Final_Grade REAL,
    UNIQUE (Section_ID, Student_ID),
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE,
    FOREIGN KEY (Student_ID) REFERENCES Users(User_ID) ON DELETE CASCADE
);

INSERT INTO Enrollments (Section_ID, Student_ID, Enrollment_Status, Final_Grade) VALUES
    -- Section 1 (Winter 2026 CS 263 - completed, has Final_Grades)
    (1, 6, 1, 94.5), (1, 7, 1, 88.0), (1, 8, 1, 76.5), (1, 9, 1, 91.0), (1, 10, 1, 82.0),
    (1, 11, 1, 96.0), (1, 12, 0, NULL), (1, 13, 1, 85.5), (1, 14, 1, 79.0), (1, 15, 1, 90.0),
    -- Section 2 (Winter 2026 MATH 201 - completed)
    (2, 16, 1, 89.0), (2, 17, 1, 92.5), (2, 18, 1, 74.0), (2, 19, 1, 84.5), (2, 20, 1, 95.0),
    -- Section 3 (Fall 2026 CS 353 Sec 01 - in progress, Final_Grade NULL)
    (3, 6, 1, NULL), (3, 7, 1, NULL), (3, 8, 1, NULL), (3, 9, 1, NULL), (3, 10, 1, NULL),
    (3, 11, 1, NULL), (3, 12, 1, NULL), (3, 13, 1, NULL), (3, 14, 1, NULL), (3, 15, 1, NULL),
    (3, 27, 1, NULL), (3, 28, 1, NULL), (3, 29, 0, NULL), (3, 39, 1, NULL),
    -- Section 4 (Fall 2026 CS 353 Sec 02 - in progress)
    (4, 16, 1, NULL), (4, 17, 1, NULL), (4, 22, 1, NULL), (4, 23, 1, NULL), (4, 24, 1, NULL),
    (4, 25, 1, NULL), (4, 26, 1, NULL), (4, 33, 1, NULL),
    -- Section 5 (Fall 2026 CS 452 - in progress)
    (5, 6, 1, NULL), (5, 7, 1, NULL), (5, 9, 1, NULL), (5, 11, 1, NULL), (5, 13, 1, NULL),
    (5, 15, 1, NULL), (5, 27, 1, NULL), (5, 28, 1, NULL),
    -- Section 6 (Fall 2026 MATH 225 - in progress)
    (6, 16, 1, NULL), (6, 18, 1, NULL), (6, 19, 1, NULL), (6, 20, 1, NULL), (6, 21, 1, NULL),
    (6, 30, 1, NULL), (6, 31, 1, NULL),
    -- Section 7 (Fall 2026 STAT 215 - in progress)
    (7, 8, 1, NULL), (7, 10, 1, NULL), (7, 12, 1, NULL), (7, 14, 1, NULL), (7, 22, 1, NULL),
    (7, 23, 1, NULL), (7, 24, 1, NULL), (7, 25, 1, NULL), (7, 32, 1, NULL);

-- 11. Assignments
CREATE TABLE IF NOT EXISTS Assignments (
    Assignment_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Section_ID INTEGER NOT NULL,
    Max_Points REAL NOT NULL CHECK (Max_Points > 0),
    Title TEXT NOT NULL,
    Due_Date DATETIME NOT NULL,
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
);

INSERT INTO Assignments (Section_ID, Max_Points, Title, Due_Date) VALUES
    -- Section 3 (CS 353 Sec 01) Assignments 1..4
    (3, 100, 'HW1: ER Diagramming', '2026-09-20 23:59:00'),
    (3, 100, 'HW2: Complex SQL Queries', '2026-10-12 23:59:00'),
    (3, 100, 'HW3: Normalization & FDs', '2026-11-01 23:59:00'),
    (3, 150, 'Project Milestone 2: Implementation', '2026-12-08 23:59:00'),
    -- Section 4 (CS 353 Sec 02) Assignments 5..7
    (4, 100, 'HW1: ER Diagramming', '2026-09-21 23:59:00'),
    (4, 100, 'HW2: Complex SQL Queries', '2026-10-13 23:59:00'),
    (4, 100, 'HW3: Normalization & FDs', '2026-11-02 23:59:00'),
    -- Section 5 (CS 452) Assignments 8..9
    (5, 50, 'Lab 1: Process Forking', '2026-09-28 23:59:00'),
    (5, 100, 'Lab 2: Producer-Consumer Locks', '2026-10-25 23:59:00'),
    -- Section 6 (MATH 225) Assignment 10
    (6, 50, 'Problem Set 1: Propositional Logic', '2026-09-25 23:59:00'),
    -- Section 7 (STAT 215) Assignments 11..12
    (7, 100, 'Lab 1: Descriptive Statistics', '2026-09-30 23:59:00'),
    (7, 100, 'Lab 2: Hypothesis Testing', '2026-11-05 23:59:00');

-- 12. Submissions (80+ rows across assignments)
CREATE TABLE IF NOT EXISTS Submissions (
    Submission_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Student_ID INTEGER NOT NULL,
    Assignment_ID INTEGER NOT NULL,
    Score REAL CHECK (Score >= 0),
    Submitted_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    Submission_File_Path TEXT,
    FOREIGN KEY (Student_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    FOREIGN KEY (Assignment_ID) REFERENCES Assignments(Assignment_ID) ON DELETE CASCADE
);

INSERT INTO Submissions (Student_ID, Assignment_ID, Score, Submitted_At, Submission_File_Path) VALUES
    -- Section 3 HW1 (Assignment 1) - 13 active students
    (6, 1, 98.0, '2026-09-19 18:20:00', '/subs/a1/u6.pdf'),
    (7, 1, 88.5, '2026-09-20 21:10:00', '/subs/a1/u7.pdf'),
    (8, 1, 72.0, '2026-09-20 23:50:00', '/subs/a1/u8.pdf'),
    (9, 1, 95.0, '2026-09-18 14:05:00', '/subs/a1/u9.pdf'),
    (10, 1, 81.0, '2026-09-20 20:00:00', '/subs/a1/u10.pdf'),
    (11, 1, 100.0, '2026-09-17 11:30:00', '/subs/a1/u11.pdf'),
    (12, 1, 64.0, '2026-09-21 01:15:00', '/subs/a1/u12.pdf'),
    (13, 1, 89.0, '2026-09-20 15:45:00', '/subs/a1/u13.pdf'),
    (14, 1, 77.5, '2026-09-20 22:10:00', '/subs/a1/u14.pdf'),
    (15, 1, 92.0, '2026-09-19 19:00:00', '/subs/a1/u15.pdf'),
    (27, 1, 85.0, '2026-09-20 17:30:00', '/subs/a1/u27.pdf'),
    (28, 1, 91.0, '2026-09-20 12:15:00', '/subs/a1/u28.pdf'),
    (39, 1, 84.0, '2026-09-20 23:00:00', '/subs/a1/u39.pdf'),

    -- Section 3 HW2 (Assignment 2) - 13 active students
    (6, 2, 96.0, '2026-10-11 16:00:00', '/subs/a2/u6.sql'),
    (7, 2, 84.0, '2026-10-12 22:00:00', '/subs/a2/u7.sql'),
    (8, 2, 68.0, '2026-10-12 23:55:00', '/subs/a2/u8.sql'),
    (9, 2, 93.0, '2026-10-10 13:20:00', '/subs/a2/u9.sql'),
    (10, 2, 79.0, '2026-10-12 19:40:00', '/subs/a2/u10.sql'),
    (11, 2, 99.0, '2026-10-09 10:10:00', '/subs/a2/u11.sql'),
    (12, 2, 58.0, '2026-10-13 02:30:00', '/subs/a2/u12.sql'),
    (13, 2, 87.0, '2026-10-12 14:50:00', '/subs/a2/u13.sql'),
    (14, 2, 74.0, '2026-10-12 21:15:00', '/subs/a2/u14.sql'),
    (15, 2, 90.5, '2026-10-11 20:05:00', '/subs/a2/u15.sql'),
    (27, 2, 82.0, '2026-10-12 18:00:00', '/subs/a2/u27.sql'),
    (28, 2, 88.0, '2026-10-12 11:45:00', '/subs/a2/u28.sql'),
    (39, 2, 86.0, '2026-10-12 23:10:00', '/subs/a2/u39.sql'),

    -- Section 3 HW3 (Assignment 3) - 12 submitted, Student 12 missed it
    (6, 3, 97.0, '2026-10-31 15:00:00', '/subs/a3/u6.pdf'),
    (7, 3, 86.0, '2026-11-01 20:30:00', '/subs/a3/u7.pdf'),
    (8, 3, 70.0, '2026-11-01 23:40:00', '/subs/a3/u8.pdf'),
    (9, 3, 94.0, '2026-10-30 17:10:00', '/subs/a3/u9.pdf'),
    (10, 3, 83.0, '2026-11-01 18:20:00', '/subs/a3/u10.pdf'),
    (11, 3, 98.5, '2026-10-29 09:00:00', '/subs/a3/u11.pdf'),
    (13, 3, 91.0, '2026-11-01 16:00:00', '/subs/a3/u13.pdf'),
    (14, 3, 76.0, '2026-11-01 22:45:00', '/subs/a3/u14.pdf'),
    (15, 3, 89.0, '2026-10-31 21:00:00', '/subs/a3/u15.pdf'),
    (27, 3, 80.0, '2026-11-01 19:15:00', '/subs/a3/u27.pdf'),
    (28, 3, 92.0, '2026-11-01 14:30:00', '/subs/a3/u28.pdf'),
    (39, 3, 85.0, '2026-11-01 23:20:00', '/subs/a3/u39.pdf'),

    -- Section 3 Milestone 2 (Assignment 4) - early submissions, Score NULL (ungraded)
    (6, 4, NULL, '2026-12-01 18:00:00', '/subs/a4/team1.zip'),
    (11, 4, NULL, '2026-12-01 18:00:00', '/subs/a4/team1.zip'),
    (9, 4, NULL, '2026-12-02 10:15:00', '/subs/a4/team2.zip'),

    -- Section 4 HW1 & HW2 (Assignments 5 & 6)
    (16, 5, 91.0, '2026-09-21 15:00:00', '/subs/a5/u16.pdf'),
    (17, 5, 94.0, '2026-09-20 19:00:00', '/subs/a5/u17.pdf'),
    (22, 5, 85.0, '2026-09-21 21:00:00', '/subs/a5/u22.pdf'),
    (23, 5, 78.0, '2026-09-21 23:00:00', '/subs/a5/u23.pdf'),
    (24, 5, 88.0, '2026-09-21 18:30:00', '/subs/a5/u24.pdf'),
    (25, 5, 82.0, '2026-09-21 20:45:00', '/subs/a5/u25.pdf'),
    (26, 5, 90.0, '2026-09-21 14:10:00', '/subs/a5/u26.pdf'),
    (33, 5, 75.0, '2026-09-21 23:50:00', '/subs/a5/u33.pdf'),
    (16, 6, 89.0, '2026-10-13 17:00:00', '/subs/a6/u16.sql'),
    (17, 6, 95.0, '2026-10-12 20:00:00', '/subs/a6/u17.sql'),
    (22, 6, 83.0, '2026-10-13 22:10:00', '/subs/a6/u22.sql'),
    (23, 6, 74.0, '2026-10-13 23:30:00', '/subs/a6/u23.sql'),
    (24, 6, 91.0, '2026-10-13 16:40:00', '/subs/a6/u24.sql'),
    (25, 6, 80.0, '2026-10-13 21:05:00', '/subs/a6/u25.sql'),
    (26, 6, 87.5, '2026-10-13 15:20:00', '/subs/a6/u26.sql'),
    (33, 6, 71.0, '2026-10-13 23:58:00', '/subs/a6/u33.sql'),

    -- Section 5 (CS 452) Lab 1 & Lab 2 (Assignments 8 & 9)
    (6, 8, 49.0, '2026-09-27 22:00:00', '/subs/a8/u6.c'),
    (7, 8, 44.0, '2026-09-28 23:10:00', '/subs/a8/u7.c'),
    (9, 8, 48.0, '2026-09-28 18:00:00', '/subs/a8/u9.c'),
    (11, 8, 50.0, '2026-09-26 14:00:00', '/subs/a8/u11.c'),
    (13, 8, 42.5, '2026-09-28 21:30:00', '/subs/a8/u13.c'),
    (15, 8, 46.0, '2026-09-28 19:45:00', '/subs/a8/u15.c'),
    (27, 8, 40.0, '2026-09-28 23:45:00', '/subs/a8/u27.c'),
    (28, 8, 45.0, '2026-09-28 16:20:00', '/subs/a8/u28.c'),
    (6, 9, 95.0, '2026-10-24 20:00:00', '/subs/a9/u6.c'),
    (7, 9, 86.0, '2026-10-25 22:45:00', '/subs/a9/u7.c'),
    (9, 9, 92.0, '2026-10-25 17:30:00', '/subs/a9/u9.c'),
    (11, 9, 98.0, '2026-10-23 12:00:00', '/subs/a9/u11.c'),

    -- Section 7 (STAT 215) Lab 1 & Lab 2 (Assignments 11 & 12)
    (8, 11, 82.0, '2026-09-30 19:00:00', '/subs/a11/u8.R'),
    (10, 11, 88.0, '2026-09-30 16:30:00', '/subs/a11/u10.R'),
    (12, 11, 71.0, '2026-09-30 23:40:00', '/subs/a11/u12.R'),
    (14, 11, 85.0, '2026-09-30 21:00:00', '/subs/a11/u14.R'),
    (22, 11, 94.0, '2026-09-29 14:20:00', '/subs/a11/u22.R'),
    (23, 11, 90.0, '2026-09-30 18:10:00', '/subs/a11/u23.R'),
    (24, 11, 96.0, '2026-09-29 11:00:00', '/subs/a11/u24.R'),
    (25, 11, 89.0, '2026-09-30 20:05:00', '/subs/a11/u25.R'),
    (32, 11, 92.0, '2026-09-30 15:50:00', '/subs/a11/u32.R'),
    (8, 12, 79.0, '2026-11-05 22:30:00', '/subs/a12/u8.R'),
    (10, 12, 86.0, '2026-11-05 19:15:00', '/subs/a12/u10.R'),
    (22, 12, 95.0, '2026-11-04 16:00:00', '/subs/a12/u22.R'),
    (24, 12, 93.0, '2026-11-04 13:45:00', '/subs/a12/u24.R');
