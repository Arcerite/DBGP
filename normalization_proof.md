# CIS 353 Term Project — Milestone 2: Functional Dependencies & Normalization Proof
**Domain:** University Learning Management System (LMS)

## 1. Key Functional Dependencies (FDs) by Relation

Below are the primary candidate keys and non-trivial functional dependencies governing each of the 12 relations in our schema:

1. **Department** `(Department_ID, Department_Code, Department_Name)`
   * **Candidate Keys:** `{Department_ID}`, `{Department_Code}`
   * **FDs:**
     * `Department_ID -> Department_Code, Department_Name`
     * `Department_Code -> Department_ID, Department_Name`

2. **Users** `(User_ID, Department_ID, First_Name, Last_Name, Email, Role, Created_At)`
   * **Candidate Keys:** `{User_ID}`, `{Email}`
   * **FDs:**
     * `User_ID -> Department_ID, First_Name, Last_Name, Email, Role, Created_At`
     * `Email -> User_ID, Department_ID, First_Name, Last_Name, Role, Created_At`

3. **Courses** `(Course_ID, Department_ID, Credits, Course_Number, Title)`
   * **Candidate Keys:** `{Course_ID}`, `{Department_ID, Course_Number}`
   * **FDs:**
     * `Course_ID -> Department_ID, Credits, Course_Number, Title`
     * `(Department_ID, Course_Number) -> Course_ID, Credits, Title`

4. **Course_Prerequisite** `(Course_ID, Prereq_ID)`
   * **Candidate Key:** `{Course_ID, Prereq_ID}` (all-key junction table)
   * **FDs:** No non-trivial FDs (every attribute is part of the candidate key).

5. **Semester** `(Semester_ID, Academic_Year, Term_Name)`
   * **Candidate Keys:** `{Semester_ID}`, `{Academic_Year, Term_Name}`
   * **FDs:**
     * `Semester_ID -> Academic_Year, Term_Name`
     * `(Academic_Year, Term_Name) -> Semester_ID`

6. **Course_Section** `(Section_ID, Semester_ID, Course_ID, Instructor_ID, Section_Number, Capacity)`
   * **Candidate Keys:** `{Section_ID}`, `{Semester_ID, Course_ID, Section_Number}`
   * **FDs:**
     * `Section_ID -> Semester_ID, Course_ID, Instructor_ID, Section_Number, Capacity`
     * `(Semester_ID, Course_ID, Section_Number) -> Section_ID, Instructor_ID, Capacity`

7. **Announcements** `(Announcement_ID, Title, Content, Posted_Date, Author_ID, Section_ID)`
   * **Candidate Key:** `{Announcement_ID}`
   * **FDs:** `Announcement_ID -> Title, Content, Posted_Date, Author_ID, Section_ID`

8. **Modules** `(Module_ID, Section_ID, Module_Title, Sequence_Order)`
   * **Candidate Key:** `{Module_ID}`
   * **FDs:** `Module_ID -> Section_ID, Module_Title, Sequence_Order`

9. **Course_Materials** `(Material_ID, Module_ID, File_Title, Is_Hidden, File_Path)`
   * **Candidate Key:** `{Material_ID}`
   * **FDs:** `Material_ID -> Module_ID, File_Title, Is_Hidden, File_Path`

10. **Enrollments** `(Enrollment_ID, Section_ID, Student_ID, Enrollment_Status, Final_Grade)`
    * **Candidate Keys:** `{Enrollment_ID}`, `{Section_ID, Student_ID}`
    * **FDs:**
      * `Enrollment_ID -> Section_ID, Student_ID, Enrollment_Status, Final_Grade`
      * `(Section_ID, Student_ID) -> Enrollment_ID, Enrollment_Status, Final_Grade`

11. **Assignments** `(Assignment_ID, Section_ID, Max_Points, Title, Due_Date)`
    * **Candidate Key:** `{Assignment_ID}`
    * **FDs:** `Assignment_ID -> Section_ID, Max_Points, Title, Due_Date`

12. **Submissions** `(Submission_ID, Student_ID, Assignment_ID, Score, Submitted_At, Submission_File_Path)`
    * **Candidate Key:** `{Submission_ID}` *(Note: `{Student_ID, Assignment_ID}` is intentionally not unique if multiple resubmission attempts are permitted).*
    * **FDs:** `Submission_ID -> Student_ID, Assignment_ID, Score, Submitted_At, Submission_File_Path`

---

## 2. Normal Form Verification (1NF, 2NF, 3NF, and BCNF)

* **First Normal Form (1NF):** Every attribute across all 12 tables holds atomic, single-valued data. Multi-valued relationships (such as course prerequisites, student enrollments, and section modules) are decomposed into separate tables (`Course_Prerequisite`, `Enrollments`, `Modules`) rather than repeating columns or comma-separated lists.
* **Second Normal Form (2NF):** Every table has either a single-attribute primary key (automatically satisfying 2NF) or an all-key composite primary key (`Course_Prerequisite`), making partial dependencies structurally impossible.
* **Third Normal Form (3NF) & Boyce-Codd Normal Form (BCNF):**
  * Recall the BCNF rule: *for every non-trivial FD $X 	o Y$, $X$ must be a superkey.*
  * Across all 12 relations, every determinant on the left-hand side of every non-trivial functional dependency is either the surrogate Primary Key (`Department_ID`, `User_ID`, `Course_ID`, etc.) or an alternate superkey enforced with a `UNIQUE` constraint (`Department_Code`, `Email`, `(Department_ID, Course_Number)`, `(Academic_Year, Term_Name)`, `(Section_ID, Student_ID)`).
  * Transitive dependencies were eliminated during design—for example, `Department_Name` is stored in `Department` rather than `Users` or `Courses`, and `Course_Title` / `Credits` are stored in `Courses` rather than `Course_Section`.
  * Therefore, all 12 tables satisfy **3NF and BCNF**, preventing update, insertion, and deletion anomalies.

---

## 3. Design Note & Minor Schema Refinement
* **Alternate Key Enforcement:** To guarantee that alternate candidate keys like `(Semester_ID, Course_ID, Section_Number)` in `Course_Section` cannot create duplicate sections, we add `UNIQUE (Semester_ID, Course_ID, Section_Number)`.
* **Multiple Submissions Trade-off:** Allowing multiple submissions per `(Student_ID, Assignment_ID)` means `Submission_ID` is the sole determinant in `Submissions`. If business rules only allow one submission per student per assignment, adding `UNIQUE (Student_ID, Assignment_ID)` turns `{Student_ID, Assignment_ID}` into a second candidate key while keeping the table in BCNF.
