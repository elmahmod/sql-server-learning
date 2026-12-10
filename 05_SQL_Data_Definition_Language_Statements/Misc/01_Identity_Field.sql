USE SchoolDB;
GO


-- Create the Courses table with an identity column
CREATE TABLE Courses
(
    CourseId INT IDENTITY(1, 1) NOT NULL,
    CourseName NVARCHAR(20) NOT NULL,
    CreditHours TINYINT NULL,

    PRIMARY KEY (CourseId)
);
GO


-- Insert a course with an automatically generated ID
INSERT INTO Courses
VALUES (N'FIZIK', 5);


-- Delete all courses
DELETE FROM Courses;


-- Display all courses
SELECT * FROM Courses;