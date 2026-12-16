USE SchoolDB;
GO

-- Insert a course with an automatically generated ID
INSERT INTO Courses
VALUES (N'FIZIK', 5);


-- Delete all courses and reset the identity counter
TRUNCATE TABLE Courses;


-- Display all courses
SELECT * FROM Courses;