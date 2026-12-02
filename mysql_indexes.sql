-- ============================================================================
-- CIS 353 Term Project: MySQL 8.0+ Indexes & EXPLAIN Verification
-- Translated from SQLite (indexes_2.sql)
-- Note: MySQL automatically creates indexes on FOREIGN KEY columns unless an
-- index already exists with that column as the leftmost prefix. Adding these
-- composite indexes upgrades single-column FK indexes to covering/sorted
-- multi-column B+ tree indexes.
-- ============================================================================

USE lms_db;

-- Index 1: Composite Index on Assignments(Section_ID, Due_Date)
CREATE INDEX idx_assignments_section_due
ON Assignments(Section_ID, Due_Date);

-- Index 2: Composite Index on Submissions(Assignment_ID, Student_ID)
CREATE INDEX idx_submissions_assignment_student
ON Submissions(Assignment_ID, Student_ID);

-- Index 3: Composite Index on Enrollments(Section_ID, Enrollment_Status)
CREATE INDEX idx_enrollments_section_status
ON Enrollments(Section_ID, Enrollment_Status);

-- Index 4: Composite Index on Course_Section(Semester_ID, Course_ID)
CREATE INDEX idx_section_semester_course
ON Course_Section(Semester_ID, Course_ID);

-- Verify Index Usage with EXPLAIN (MySQL):
EXPLAIN SELECT Assignment_ID, Title, Due_Date
FROM Assignments
WHERE Section_ID = 3
ORDER BY Due_Date;
