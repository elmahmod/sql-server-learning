USE UniversityDB;
GO


SELECT * 
INTO StudentsCopy
FROM Students;
GO

SELECT * FROM StudentsCopy;

SELECT *
INTO ActiveStudents
FROM Students
WHERE IsActive = 1;
GO

SELECT * FROM ActiveStudents;

SELECT FirstName, LastName, Salary
INTO TeacherSalaries
FROM Teachers;
GO

SELECT * FROM TeacherSalaries;

SELECT *
INTO StudentsArchive
FROM Students
WHERE 5 = 6;
GO

SELECT * FROM StudentsArchive;

INSERT INTO StudentsArchive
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
SELECT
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
FROM Students
WHERE IsActive = 0;

SELECT * FROM StudentsArchive;