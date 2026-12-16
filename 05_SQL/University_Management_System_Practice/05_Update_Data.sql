USE UniversityDB;
GO


-- Increase all teachers' salaries by 15%
UPDATE Teachers
SET Salary *= 1.15;


-- Update a specific student's email
UPDATE Students
SET Email = 'dx@gmail.com'
WHERE StudentId = 1;


-- Update multiple columns of a specific student
UPDATE Students
SET Age = 22, ProfilePicture = 0x0111
WHERE StudentId = 7;


-- Increase a specific teacher's salary
UPDATE Teachers
SET Salary += 2000
WHERE TeacherId = 3;


-- Deactivate teachers without an email
UPDATE Teachers
SET IsActive = 0
WHERE Email IS NULL;


-- Activate students with an email and age of at least 18
UPDATE Students
SET IsActive = 1
WHERE Email IS NOT NULL AND Age >= 18;


-- Deactivate students without an email
UPDATE Students
SET IsActive = 0
WHERE Email IS NULL;
GO


-- Display all tables
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Teachers;
SELECT * FROM Courses;
SELECT * FROM Enrollments;