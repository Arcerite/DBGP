-- Enable foreign key enforcement in SQLite
PRAGMA foreign_keys = ON;

-- 1. Department
CREATE TABLE IF NOT EXISTS Department (
    Department_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Department_Code TEXT NOT NULL,
    Department_Name TEXT NOT NULL
);
--Example insertion into department
INSERT INTO Department (Department_Code, Department_Name)
    VALUES 
    ('CS', 'Computer Science'),
    ('MATH', 'Mathematics');

-- 2. Users
CREATE TABLE IF NOT EXISTS Users (
    User_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Department_ID INTEGER,
    First_Name TEXT NOT NULL,
    Last_Name TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE,
    Role TEXT NOT NULL,
    Created_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE SET NULL
);


-- 3. Courses
CREATE TABLE IF NOT EXISTS Courses (
    Course_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Department_ID INTEGER NOT NULL,
    Credits INTEGER NOT NULL,
    Course_Number INTEGER NOT NULL,
    Title TEXT NOT NULL,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE CASCADE
);

-- 4. Course Prerequisites (Junction Table)
CREATE TABLE IF NOT EXISTS Course_Prerequisite (
    Course_ID INTEGER NOT NULL,
    Prereq_ID INTEGER NOT NULL,
    PRIMARY KEY (Course_ID, Prereq_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE,
    FOREIGN KEY (Prereq_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE
);

-- 5. Semester
CREATE TABLE IF NOT EXISTS Semester (
    Semester_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Academic_Year INTEGER NOT NULL,
    Term_Name TEXT NOT NULL
);

-- 6. Course Section
CREATE TABLE IF NOT EXISTS Course_Section (
    Section_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Semester_ID INTEGER NOT NULL,
    Course_ID INTEGER NOT NULL,
    Instructor_ID INTEGER NOT NULL,
    Section_Number INTEGER NOT NULL,
    Capacity INTEGER NOT NULL,
    FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID) ON DELETE CASCADE,
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) ON DELETE CASCADE,
    FOREIGN KEY (Instructor_ID) REFERENCES Users(User_ID) ON DELETE RESTRICT
);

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

-- 8. Modules
CREATE TABLE IF NOT EXISTS Modules (
    Module_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Section_ID INTEGER NOT NULL,
    Module_Title TEXT NOT NULL,
    Sequence_Order INTEGER NOT NULL,
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
);

-- 9. Course Materials
CREATE TABLE IF NOT EXISTS Course_Materials (
    Material_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Module_ID INTEGER NOT NULL,
    File_Title TEXT NOT NULL,
    Is_Hidden INTEGER DEFAULT 0, -- SQLite uses 0/1 for boolean
    File_Path TEXT NOT NULL,
    FOREIGN KEY (Module_ID) REFERENCES Modules(Module_ID) ON DELETE CASCADE
);

-- 10. Enrollments
CREATE TABLE IF NOT EXISTS Enrollments (
    Enrollment_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Section_ID INTEGER NOT NULL,
    Student_ID INTEGER NOT NULL,
    Enrollment_Status INTEGER DEFAULT 1, -- SQLite uses 0/1 for boolean
    Final_Grade REAL,
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE,
    FOREIGN KEY (Student_ID) REFERENCES Users(User_ID) ON DELETE CASCADE
);

-- 11. Assignments
CREATE TABLE IF NOT EXISTS Assignments (
    Assignment_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Section_ID INTEGER NOT NULL,
    Max_Points REAL NOT NULL,
    Title TEXT NOT NULL,
    Due_Date DATETIME NOT NULL,
    FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID) ON DELETE CASCADE
);

-- 12. Submissions
CREATE TABLE IF NOT EXISTS Submissions (
    Submission_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Student_ID INTEGER NOT NULL,
    Assignment_ID INTEGER NOT NULL,
    Score REAL,
    Submitted_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    Submission_File_Path TEXT,
    FOREIGN KEY (Student_ID) REFERENCES Users(User_ID) ON DELETE CASCADE,
    FOREIGN KEY (Assignment_ID) REFERENCES Assignments(Assignment_ID) ON DELETE CASCADE
);