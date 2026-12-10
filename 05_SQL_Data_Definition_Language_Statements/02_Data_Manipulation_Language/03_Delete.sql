USE SchoolDB;
GO


-- Display all students
SELECT * FROM Students;

-- Delete students with an unknown age
DELETE FROM Students
WHERE Age IS NULL;
GO


-- Display all instructors
SELECT * FROM Instructors;

-- Delete instructors with a salary below 200
DELETE FROM Instructors
WHERE Salary < 200;
GO