USE SchoolDB;
GO


-- Display all students
SELECT * FROM Students;


-- Update all students
UPDATE Students
SET IsActive = 1;


-- Update a specific student
UPDATE Students
SET IsActive = 0
WHERE StudentId = 1;


-- Update multiple columns
UPDATE Students
SET Gender = 'F', Age = 25
WHERE StudentId = 3;


-- Display updated students
SELECT * FROM Students;
GO


-- Display all instructors
SELECT * FROM Instructors;


-- Update all salaries
UPDATE Instructors
SET Salary = 100;


-- Increase a specific instructor's salary
UPDATE Instructors
SET Salary += 9999
WHERE TeacherId = 1;


-- Update active instructors
UPDATE Instructors
SET Email = NULL, IsActive = 0
WHERE IsActive = 1;


-- Increase salaries by 50% using multiple conditions
UPDATE Instructors
SET Salary *= 1.5
WHERE Salary >= 100 AND IsActive = 0;


-- Display updated instructors
SELECT * FROM Instructors;