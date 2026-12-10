USE UniversityDB;
GO

CREATE TABLE Departments
(
    DepartmentId INT IDENTITY(1, 1) NOT NULL,
    Name NVARCHAR(50) NOT NULL,
    Location NVARCHAR(50) NOT NULL,

    PRIMARY KEY (DepartmentId)
);
GO

CREATE TABLE Students
(
    StudentId INT IDENTITY(1, 1) NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Age TINYINT NOT NULL,
    BirthDate DATE NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(254) NULL,
    Gender CHAR(1) NOT NULL,
    IsActive BIT NOT NULL,
    ProfilePicture VARBINARY(MAX) NULL,
    EnrollmentDate DATETIME2(0) NULL,
    DepartmentId INT NOT NULL,

    PRIMARY KEY (StudentId),
    FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentId)
);
GO

CREATE TABLE Teachers
(
    TeacherId INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    Email VARCHAR(254) NULL,
    IsActive BIT NOT NULL,
    DepartmentId INT NOT NULL REFERENCES Departments(DepartmentId)
);
GO

CREATE TABLE Courses
(
    CourseId INT IDENTITY(1, 1) NOT NULL,
    CourseName NVARCHAR(50) NOT NULL,
    CreditHours TINYINT NOT NULL,
    DepartmentId INT NOT NULL,
    TeacherId INT NOT NULL,

    PRIMARY KEY (CourseId),
    FOREIGN KEY (TeacherId) REFERENCES Teachers(TeacherId)
);

ALTER TABLE Courses
ADD FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentId);
GO

CREATE TABLE Enrollments
(
	EnrollmentId INT IDENTITY(1, 1) NOT NULL,
    StudentId INT NOT NULL REFERENCES Students(StudentId),
    CourseId INT NOT NULL REFERENCES Courses(CourseId),
    EnrollmentDate DATETIME2(0) NOT NULL,
    Grade DECIMAL(5, 2) NULL,

    PRIMARY KEY (EnrollmentId)
);
GO