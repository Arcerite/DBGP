USE lms_db;

DROP PROCEDURE IF EXISTS EnrollStudent;
DROP PROCEDURE IF EXISTS CalculateFinalGrade;

DELIMITER //

-- ============================================================================
-- Procedure 1: EnrollStudent (Multi-Step Workflow + ACID Transaction + Locking)
-- Business Purpose: Atomically enrolls a student into a course section after
-- checking user role, duplicate enrollment, and available seat capacity.
-- ============================================================================
CREATE PROCEDURE EnrollStudent(
    IN p_section_id INT,
    IN p_student_id INT
)
BEGIN
    DECLARE v_enrolled INT DEFAULT 0;
    DECLARE v_capacity INT DEFAULT 0;
    DECLARE v_role VARCHAR(20) DEFAULT NULL;
    DECLARE v_already_enrolled INT DEFAULT 0;

    -- Automatic ROLLBACK if any SQL error or SIGNAL occurs
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Step 1: Verify the user exists and has the 'Student' role
    SELECT Role INTO v_role
    FROM Users
    WHERE User_ID = p_student_id;

    IF v_role IS NULL OR v_role <> 'Student' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enrollment rejected: User is not a valid student.';
    END IF;

    -- Step 2: Lock the Course_Section row (Exclusive lock) to prevent race conditions
    SELECT Capacity INTO v_capacity
    FROM Course_Section
    WHERE Section_ID = p_section_id
    FOR UPDATE;

    IF v_capacity IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enrollment rejected: Section does not exist.';
    END IF;

    -- Step 3: Check if student is already actively enrolled
    SELECT COUNT(*) INTO v_already_enrolled
    FROM Enrollments
    WHERE Section_ID = p_section_id
      AND Student_ID = p_student_id
      AND Enrollment_Status = 1;

    IF v_already_enrolled > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enrollment rejected: Student is already enrolled in this section.';
    END IF;

    -- Step 4: Check seat capacity
    SELECT COUNT(*) INTO v_enrolled
    FROM Enrollments
    WHERE Section_ID = p_section_id
      AND Enrollment_Status = 1;

    IF v_enrolled >= v_capacity THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enrollment rejected: Section is at maximum capacity.';
    END IF;

    -- Step 5: Perform the enrollment
    INSERT INTO Enrollments (Section_ID, Student_ID, Enrollment_Status, Final_Grade)
    VALUES (p_section_id, p_student_id, 1, NULL);

    COMMIT;
END //

-- ============================================================================
-- Procedure 2: CalculateFinalGrade (Reusable Calculation & Update)
-- Business Purpose: Computes a student's overall percentage across all graded
-- assignments in a section and writes it to Enrollments.Final_Grade.
-- ============================================================================
CREATE PROCEDURE CalculateFinalGrade(
    IN p_section_id INT,
    IN p_student_id INT
)
BEGIN
    DECLARE v_earned DECIMAL(8,2) DEFAULT 0;
    DECLARE v_possible DECIMAL(8,2) DEFAULT 0;
    DECLARE v_final_pct DECIMAL(5,2) DEFAULT NULL;

    -- Sum points earned vs. max points for graded submissions in this section
    SELECT 
        COALESCE(SUM(s.Score), 0),
        COALESCE(SUM(a.Max_Points), 0)
    INTO v_earned, v_possible
    FROM Submissions s
    JOIN Assignments a ON s.Assignment_ID = a.Assignment_ID
    WHERE a.Section_ID = p_section_id
      AND s.Student_ID = p_student_id
      AND s.Score IS NOT NULL;

    IF v_possible > 0 THEN
        SET v_final_pct = ROUND((v_earned / v_possible) * 100.0, 2);
    END IF;

    UPDATE Enrollments
    SET Final_Grade = v_final_pct
    WHERE Section_ID = p_section_id
      AND Student_ID = p_student_id
      AND Enrollment_Status = 1;
END //

DELIMITER ;

-- ============================================================================
-- Live Demo Test Calls (Run these to verify & screenshot results!)
-- ============================================================================

-- 1. Enroll Student 34 (Sebastian Campbell) into Section 8 (IS 330)
CALL EnrollStudent(8, 34);
SELECT * FROM Enrollments WHERE Section_ID = 8;

-- 2. Calculate and post Ava Chen's (Student 6) Final Grade in CS 353 (Section 3)
CALL CalculateFinalGrade(3, 6);
SELECT Enrollment_ID, Section_ID, Student_ID, Final_Grade
FROM Enrollments
WHERE Section_ID = 3 AND Student_ID = 6;