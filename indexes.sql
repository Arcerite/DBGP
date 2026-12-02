-- ============================================================================
-- CIS 353 Term Project: Milestone 2 - Indexing & EXPLAIN QUERY PLAN Verification (v2)
-- ============================================================================

-- Index 1: Composite Index on Assignments(Section_ID, Due_Date)
-- Tied to: Query 4 (section grade calculation) & Query 6 (late submission audit)
-- Justification: Primary keys are indexed automatically, but foreign keys are NOT.
-- Putting equality-filtered Section_ID first and range/sort column Due_Date second
-- satisfies the leftmost-prefix rule, accelerating joins on Section_ID and
-- eliminating temporary B-tree sorting when ordering assignments by Due_Date.
CREATE INDEX IF NOT EXISTS idx_assignments_section_due
ON Assignments(Section_ID, Due_Date);

-- Index 2: Composite Index on Submissions(Assignment_ID, Student_ID)
-- Tied to: Query 4 (at-risk students in a section) & Query 6 (late submissions)
-- Justification: High-selectivity foreign key index that speeds up joining
-- Assignments -> Submissions on Assignment_ID and looking up a specific student's
-- submission for an assignment without scanning the entire Submissions table.
CREATE INDEX IF NOT EXISTS idx_submissions_assignment_student
ON Submissions(Assignment_ID, Student_ID);

-- Index 3: Composite Index on Enrollments(Section_ID, Enrollment_Status)
-- Tied to: Query 1 (section utilization), Query 2 (all sections + counts),
-- and Query 4 (active roster in Section 3)
-- Justification: Foreign key Section_ID is placed leftmost ahead of the low-cardinality
-- Enrollment_Status flag so the optimizer can jump straight to active students in
-- a target section instead of scanning all Enrollments.
CREATE INDEX IF NOT EXISTS idx_enrollments_section_status
ON Enrollments(Section_ID, Enrollment_Status);

-- Index 4: Foreign Key Index on Course_Section(Semester_ID, Course_ID)
-- Tied to: Query 1, Query 2, and Query 3 (filtering Fall 2026 course offerings)
-- Justification: Speeds up joins from Semester -> Course_Section -> Courses when
-- filtering dashboards by academic term.
CREATE INDEX IF NOT EXISTS idx_section_semester_course
ON Course_Section(Semester_ID, Course_ID);

-- ============================================================================
-- Deliberate Non-Indexing Trade-offs (For Rubric & Live Demo Discussion):
-- 1. Low-Selectivity Columns: We deliberately did NOT index Course_Materials(Is_Hidden)
--    or Enrollments(Enrollment_Status) on their own. A 0/1 flag has only 2 distinct
--    values, so an index scan offers poor selectivity and adds unnecessary write
--    overhead on every INSERT/UPDATE.
-- 2. Small Lookup Tables: Department (4 rows) and Semester (3 rows) fit in a single
--    disk page; a sequential scan is already faster than traversing a B+ tree.
-- ============================================================================
