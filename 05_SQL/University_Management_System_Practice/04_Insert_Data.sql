USE UniversityDB;
GO


-- =============================================
-- 1. Insert Departments
-- =============================================

INSERT INTO Departments (Name, Location)
VALUES
    (N'IT', N'SX302'),
    (N'Business', N'XDAS'),
    (N'Marketing', N'OEQ'),
    (N'UX/UI', N'KCJD');
GO


-- =============================================
-- 2. Insert Students
-- =============================================

INSERT INTO Students
(
    FirstName,
    LastName,
    Age,
    BirthDate,
    Phone,
    Email,
    Gender,
    IsActive,
    ProfilePicture,
    EnrollmentDate,
    DepartmentId
)
VALUES
    (N'Muhammed', N'Elmahmud', 21, '2005-01-02', '05550000001', NULL, 'M', 1, 0x0101, '2026-09-15', 1),
    (N'Ahmed', N'Hassan', 22, '2004-03-12', '05550000002', 'ahmed@example.com', 'M', 1, NULL, '2026-09-15', 1),
    (N'Omar', N'Ali', 23, '2003-05-20', '05550000003', NULL, 'M', 0, NULL, '2025-09-15', 2),
    (N'Fatima', N'Ahmad', 20, '2006-07-10', '05550000004', 'fatima@example.com', 'F', 1, NULL, '2026-09-15', 3),
    (N'Sara', N'Khaled', 19, '2007-02-15', '05550000005', NULL, 'F', 1, 0x0102, '2026-09-15', 4),
    (N'Yusuf', N'Mustafa', 24, '2002-04-25', '05550000006', 'yusuf@example.com', 'M', 0, NULL, '2024-09-15', 2),
    (N'Ali', N'Ibrahim', 22, '2004-06-18', '05550000007', NULL, 'M', 1, NULL, '2025-09-15', 1),
    (N'Mariam', N'Salem', 21, '2005-08-22', '05550000008', 'mariam@example.com', 'F', 1, NULL, '2025-09-15', 3),
    (N'Khaled', N'Othman', 18, '2008-10-05', '05550000009', NULL, 'M', 0, 0x0103, '2026-09-15', 4),
    (N'Zainab', N'Mahmoud', 20, '2006-11-15', '05550000010', 'zainab@example.com', 'F', 1, NULL, '2026-09-15', 1);
GO


-- =============================================
-- 3. Insert Teachers
-- =============================================

INSERT INTO Teachers
(
    FirstName,
    LastName,
    Salary,
    Email,
    IsActive,
    DepartmentId
)
VALUES
    (N'Sparting', N'Khalid', 6500.99, NULL, 0, 1),
    (N'Ahmed', N'Hassan', 12500.00, 'ahmed@example.com', 1, 1),
    (N'Omar', N'Ibrahim', 9500.50, 'omar@example.com', 1, 2),
    (N'Sara', N'Mustafa', 15000.00, NULL, 1, 3),
    (N'Mariam', N'Ali', 8000.75, 'mariam@example.com', 0, 4);
GO


-- =============================================
-- 4. Insert Courses
-- =============================================

INSERT INTO Courses
(
    CourseName,
    CreditHours,
    DepartmentId,
    TeacherId
)
VALUES
    (N'Database Systems', 4, 1, 1),
    (N'C# Programming', 5, 1, 2),
    (N'Computer Networks', 3, 1, 2),
    (N'Business Management', 4, 2, 3),
    (N'Digital Marketing', 3, 3, 4),
    (N'User Interface Design', 4, 4, 5);
GO


-- =============================================
-- 5. Insert Enrollments
-- =============================================

INSERT INTO Enrollments
(
    StudentId,
    CourseId,
    EnrollmentDate,
    Grade
)
VALUES
    (1, 1, '2026-09-16', 95.50),
    (1, 2, '2026-09-16', 88.00),
    (1, 3, '2026-09-16', 76.50),

    (2, 1, '2026-09-16', 85.00),
    (2, 2, '2026-09-16', 45.00),

    (3, 4, '2026-09-16', 35.50),

    (4, 5, '2026-09-16', 92.00),

    (5, 6, '2026-09-16', NULL),

    (6, 4, '2026-09-16', 48.00),

    (7, 1, '2026-09-16', 78.50),
    (7, 2, '2026-09-16', NULL),
    (7, 3, '2026-09-16', 65.00),

    (8, 5, '2026-09-16', 89.50),

    (10, 1, '2026-09-16', 91.00),
    (10, 2, '2026-09-16', 97.00),
    (10, 3, '2026-09-16', NULL);
GO


-- =============================================
-- 6. Display All Tables
-- =============================================

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Teachers;
SELECT * FROM Courses;
SELECT * FROM Enrollments;