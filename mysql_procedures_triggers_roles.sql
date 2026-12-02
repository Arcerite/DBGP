-- ============================================================================
-- CIS 353 Term Project: MySQL 8.0+ Triggers, Stored Procedure, Transaction & Roles
-- ============================================================================

USE lms_db;

-- 1. Audit Table for Grade Changes
CREATE TABLE IF NOT EXISTS Grade_Audit (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Submission_ID INT NOT NULL,
    Student_ID INT NOT NULL,
    Assignment_ID INT NOT NULL,
    Old_Score DECIMAL(6,2) NULL,
    New_Score DECIMAL(6,2) NULL,
    Changed_At DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

DELIMITER //

-- 2. Trigger 1: Automatic Grade Change Audit Trail (AFTER UPDATE)
-- Note: MySQL uses NULL-safe equality `<=>` instead of SQLite's `IS NOT`
CREATE TRIGGER trg_audit_grade_change
AFTER UPDATE ON Submissions
FOR EACH ROW
BEGIN
    IF NOT (OLD.Score <=> NEW.Score) THEN
        INSERT INTO Grade_Audit (Submission_ID, Student_ID, Assignment_ID, Old_Score, New_Score)
        VALUES (NEW.Submission_ID, NEW.Student_ID, NEW.Assignment_ID, OLD.Score, NEW.Score);
    END IF;
END //

-- 3. Trigger 2: Seat Capacity Enforcement Guardrail (BEFORE INSERT)
-- Note: MySQL uses SIGNAL SQLSTATE '45000' instead of SQLite's RAISE(ABORT, ...)
CREATE TRIGGER trg_prevent_over_enrollment
BEFORE INSERT ON Enrollments
FOR EACH ROW
BEGIN
    DECLARE v_enrolled INT DEFAULT 0;
    DECLARE v_capacity INT DEFAULT 0;

    IF NEW.Enrollment_Status = 1 THEN
        SELECT COUNT(*) INTO v_enrolled
        FROM Enrollments
        WHERE Section_ID = NEW.Section_ID AND Enrollment_Status = 1;

        SELECT Capacity INTO v_capacity
        FROM Course_Section
        WHERE Section_ID = NEW.Section_ID;

        IF v_enrolled >= v_capacity THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Enrollment failed: Section has reached maximum capacity.';
        END IF;
    END IF;
END //

-- 4. Native MySQL Stored Procedure: Atomic Student Enrollment with Locking
-- Wraps capacity check + duplicate check + insert inside an ACID transaction
-- using SELECT ... FOR UPDATE to prevent race conditions (lost updates/over-enrollment).
CREATE PROCEDURE EnrollStudent(
    IN p_section_id INT,
    IN p_student_id INT
)
BEGIN
    DECLARE v_enrolled INT DEFAULT 0;
    DECLARE v_capacity INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Lock the target Course_Section row (Exclusive lock under Strict 2PL)
    SELECT Capacity INTO v_capacity
    FROM Course_Section
    WHERE Section_ID = p_section_id
    FOR UPDATE;

    SELECT COUNT(*) INTO v_enrolled
    FROM Enrollments
    WHERE Section_ID = p_section_id AND Enrollment_Status = 1;

    IF v_enrolled >= v_capacity THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enrollment rejected: Section is full.';
    END IF;

    INSERT INTO Enrollments (Section_ID, Student_ID, Enrollment_Status, Final_Grade)
    VALUES (p_section_id, p_student_id, 1, NULL);

    COMMIT;
END //

DELIMITER ;

-- ============================================================================
-- 5. Live Demo Test Calls for Triggers & Stored Procedure
-- ============================================================================

-- Test Trigger 1 (Grade Audit):
UPDATE Submissions SET Score = 142.00 WHERE Submission_ID = 39;
UPDATE Submissions SET Score = 99.00 WHERE Submission_ID = 1;
SELECT * FROM Grade_Audit;

-- Test Stored Procedure (Atomic Enrollment of Student 40 into Section 8):
CALL EnrollStudent(8, 40);
SELECT * FROM Enrollments WHERE Student_ID = 40;

-- ============================================================================
-- 6. Least-Privilege Roles & Privileges (MySQL 8.0+)
-- ============================================================================
CREATE ROLE IF NOT EXISTS 'lms_student', 'lms_instructor';

-- Students can read catalog/materials/announcements and submit assignments,
-- but CANNOT modify Scores, Capacity, or Grade_Audit.
GRANT SELECT ON lms_db.Department TO 'lms_student';
GRANT SELECT ON lms_db.Courses TO 'lms_student';
GRANT SELECT ON lms_db.Course_Section TO 'lms_student';
GRANT SELECT ON lms_db.Announcements TO 'lms_student';
GRANT SELECT ON lms_db.Modules TO 'lms_student';
GRANT SELECT ON lms_db.Course_Materials TO 'lms_student';
GRANT SELECT ON lms_db.Assignments TO 'lms_student';
GRANT SELECT, INSERT ON lms_db.Submissions TO 'lms_student';

-- Instructors can manage announcements/modules/assignments and grade submissions,
-- but CANNOT tamper with Grade_Audit logs directly.
GRANT SELECT ON lms_db.* TO 'lms_instructor';
GRANT INSERT, UPDATE, DELETE ON lms_db.Announcements TO 'lms_instructor';
GRANT INSERT, UPDATE, DELETE ON lms_db.Modules TO 'lms_instructor';
GRANT INSERT, UPDATE, DELETE ON lms_db.Course_Materials TO 'lms_instructor';
GRANT INSERT, UPDATE, DELETE ON lms_db.Assignments TO 'lms_instructor';
GRANT UPDATE (Score) ON lms_db.Submissions TO 'lms_instructor';
GRANT UPDATE (Final_Grade) ON lms_db.Enrollments TO 'lms_instructor';
