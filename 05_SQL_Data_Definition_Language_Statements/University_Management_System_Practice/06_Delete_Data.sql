USE UniversityDB;
GO


-- Delete enrollments with grades below 50
DELETE FROM Enrollments
WHERE Grade < 50;


-- Delete a student without enrollments
DELETE FROM Students
WHERE StudentId = 9;


-- Assign courses to another teacher
UPDATE Courses
SET TeacherId = 2
WHERE TeacherId = 1;


-- Delete the teacher after removing dependencies
DELETE FROM Teachers
WHERE TeacherId = 1;
GO


-- Display updated tables
SELECT * FROM Enrollments;
SELECT * FROM Students;
SELECT * FROM Teachers;
SELECT * FROM Courses;