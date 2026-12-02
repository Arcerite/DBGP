-- ============================================================================
-- CIS 353 Term Project: Milestone 2 - Meaningful SQL Queries (DML)
-- Domain: University Learning Management System (LMS)
-- ============================================================================

-- Query 1: Multi-Table INNER JOIN + Aggregation + HAVING
-- Business Question: Which Fall 2026 sections have at least 8 active students,
-- and what is their current seat utilization percentage?
SELECT 
    d.Department_Code || ' ' || c.Course_Number AS Course,
    c.Title AS Course_Title,
    cs.Section_Number,
    u.First_Name || ' ' || u.Last_Name AS Instructor,
    COUNT(e.Student_ID) AS Active_Enrolled,
    cs.Capacity,
    ROUND(COUNT(e.Student_ID) * 100.0 / cs.Capacity, 1) AS Pct_Full
FROM Course_Section cs
JOIN Courses c ON cs.Course_ID = c.Course_ID
JOIN Department d ON c.Department_ID = d.Department_ID
JOIN Users u ON cs.Instructor_ID = u.User_ID
JOIN Semester sem ON cs.Semester_ID = sem.Semester_ID
JOIN Enrollments e ON cs.Section_ID = e.Section_ID
WHERE sem.Academic_Year = 2026 
  AND sem.Term_Name = 'Fall'
  AND e.Enrollment_Status = 1
GROUP BY cs.Section_ID, d.Department_Code, c.Course_Number, c.Title, cs.Section_Number, u.First_Name, u.Last_Name, cs.Capacity
HAVING COUNT(e.Student_ID) >= 8
ORDER BY Pct_Full DESC;

-- Query 2: LEFT JOIN + Aggregation (Handling Zero-Match Rows)
-- Business Question: List ALL Fall 2026 sections and their active enrollment counts,
-- including sections that currently have 0 students enrolled (e.g., IS 330).
SELECT 
    cs.Section_ID,
    d.Department_Code || ' ' || c.Course_Number AS Course,
    c.Title,
    cs.Section_Number,
    COUNT(e.Enrollment_ID) AS Active_Students,
    cs.Capacity
FROM Course_Section cs
JOIN Courses c ON cs.Course_ID = c.Course_ID
JOIN Department d ON c.Department_ID = d.Department_ID
JOIN Semester sem ON cs.Semester_ID = sem.Semester_ID
LEFT JOIN Enrollments e 
    ON cs.Section_ID = e.Section_ID AND e.Enrollment_Status = 1
WHERE sem.Academic_Year = 2026 AND sem.Term_Name = 'Fall'
GROUP BY cs.Section_ID, d.Department_Code, c.Course_Number, c.Title, cs.Section_Number, cs.Capacity
ORDER BY Active_Students ASC;

-- Query 3: Anti-Join Pattern (LEFT JOIN + WHERE right.pk IS NULL)
-- Business Question: Which registered students are not actively enrolled in ANY
-- Fall 2026 section (e.g., for academic advising / retention outreach)?
SELECT 
    u.User_ID,
    u.First_Name || ' ' || u.Last_Name AS Student_Name,
    u.Email,
    d.Department_Name AS Major_Department
FROM Users u
LEFT JOIN Department d ON u.Department_ID = d.Department_ID
LEFT JOIN (
    SELECT e.Student_ID
    FROM Enrollments e
    JOIN Course_Section cs ON e.Section_ID = cs.Section_ID
    JOIN Semester sem ON cs.Semester_ID = sem.Semester_ID
    WHERE sem.Academic_Year = 2026 
      AND sem.Term_Name = 'Fall'
      AND e.Enrollment_Status = 1
) fall_enr ON u.User_ID = fall_enr.Student_ID
WHERE u.Role = 'Student'
  AND fall_enr.Student_ID IS NULL
ORDER BY u.Last_Name, u.First_Name;

-- Query 4: Correlated Subquery + Multi-Table Join + Percentage Calculation
-- Business Question: In CS 353 Section 01 (Fall 2026), which active students have
-- a graded assignment average BELOW the overall section average (at-risk students)?
SELECT 
    u.User_ID,
    u.First_Name || ' ' || u.Last_Name AS Student_Name,
    COUNT(s.Score) AS Graded_Assignments,
    ROUND(AVG(s.Score * 100.0 / a.Max_Points), 2) AS Student_Avg_Pct
FROM Users u
JOIN Enrollments e ON u.User_ID = e.Student_ID
JOIN Submissions s ON u.User_ID = s.Student_ID
JOIN Assignments a ON s.Assignment_ID = a.Assignment_ID
WHERE e.Section_ID = 3
  AND a.Section_ID = 3
  AND e.Enrollment_Status = 1
  AND s.Score IS NOT NULL
GROUP BY u.User_ID, u.First_Name, u.Last_Name
HAVING AVG(s.Score * 100.0 / a.Max_Points) < (
    SELECT AVG(s2.Score * 100.0 / a2.Max_Points)
    FROM Submissions s2
    JOIN Assignments a2 ON s2.Assignment_ID = a2.Assignment_ID
    WHERE a2.Section_ID = 3 AND s2.Score IS NOT NULL
)
ORDER BY Student_Avg_Pct ASC;

-- Query 5: Self-Join on Junction Table (Course_Prerequisite)
-- Business Question: Display the full course prerequisite map showing each course,
-- its credit count, and its required prerequisite course(s), including courses with none.
SELECT 
    d1.Department_Code || ' ' || c1.Course_Number AS Course,
    c1.Title AS Course_Title,
    COALESCE(d2.Department_Code || ' ' || c2.Course_Number || ' (' || c2.Title || ')', 'None') AS Prerequisite
FROM Courses c1
JOIN Department d1 ON c1.Department_ID = d1.Department_ID
LEFT JOIN Course_Prerequisite cp ON c1.Course_ID = cp.Course_ID
LEFT JOIN Courses c2 ON cp.Prereq_ID = c2.Course_ID
LEFT JOIN Department d2 ON c2.Department_ID = d2.Department_ID
ORDER BY d1.Department_Code, c1.Course_Number, Prerequisite;

-- Query 6: Late Submission & Missing Work Audit (JOIN + Subquery + Timestamp Comparison)
-- Business Question: Find all submissions turned in AFTER the assignment due date,
-- showing how many hours late they were submitted.
SELECT 
    d.Department_Code || ' ' || c.Course_Number AS Course,
    a.Title AS Assignment,
    u.First_Name || ' ' || u.Last_Name AS Student,
    a.Due_Date,
    s.Submitted_At,
    ROUND((JULIANDAY(s.Submitted_At) - JULIANDAY(a.Due_Date)) * 24, 1) AS Hours_Late,
    s.Score
FROM Submissions s
JOIN Assignments a ON s.Assignment_ID = a.Assignment_ID
JOIN Course_Section cs ON a.Section_ID = cs.Section_ID
JOIN Courses c ON cs.Course_ID = c.Course_ID
JOIN Department d ON c.Department_ID = d.Department_ID
JOIN Users u ON s.Student_ID = u.User_ID
WHERE s.Submitted_At > a.Due_Date
ORDER BY Hours_Late DESC;
