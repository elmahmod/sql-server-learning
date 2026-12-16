USE SchoolDB;
GO


-- Display original tables
SELECT * FROM Students;
SELECT * FROM Instructors;


-- Copy all columns and rows
SELECT *
INTO StudentsCopy
FROM Students;

SELECT *
INTO Teachers
FROM Instructors;
GO


-- Display copied tables
SELECT * FROM StudentsCopy;
SELECT * FROM Teachers;


-- Copy specific columns
SELECT StudentId, FullName
INTO StudentIdName
FROM Students;
GO

SELECT * FROM StudentIdName;


-- Copy table structure without data
SELECT *
INTO StudentsEmptyData
FROM Students
WHERE 0 = 1;
GO

SELECT * FROM StudentsEmptyData;