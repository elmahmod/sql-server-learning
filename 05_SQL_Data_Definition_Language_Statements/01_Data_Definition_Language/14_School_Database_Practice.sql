-- Create the database if it does not exist
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SchoolDB')
BEGIN
    CREATE DATABASE SchoolDB;
END;
GO


-- Switch to SchoolDB
USE SchoolDB;
GO


-- Create the Students table
CREATE TABLE Students
(
    StudentId INT NOT NULL,
    Name NVARCHAR(100) NOT NULL,
    Age TINYINT NOT NULL,
    BirthDate DATE NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    IsActive BIT NOT NULL,
    CreatedAt DATETIME2(0) NOT NULL,
    ProfilePicture VARBINARY(MAX) NULL,

    PRIMARY KEY (StudentId)
);


-- Create the Teachers table
CREATE TABLE Teachers
(
    TeacherId INT NOT NULL,
    FullName NVARCHAR(100) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    HireDate DATE NOT NULL,
    Email VARCHAR(100) NULL,
    IsActive BIT NOT NULL,

    PRIMARY KEY (TeacherId)
);
GO


-- Add Gender and Email columns to the Students table
ALTER TABLE Students
ADD Gender CHAR(1) NOT NULL,
    Email VARCHAR(100) NOT NULL;


-- Rename the Name column to FullName
EXEC sp_rename 'dbo.Students.Name', 'FullName', 'COLUMN';
GO


-- Rename the Teachers table to Instructors
EXEC sp_rename 'dbo.Teachers', 'Instructors';
GO


-- Modify the FullName column in the Students table
ALTER TABLE Students
ALTER COLUMN FullName NVARCHAR(150) NOT NULL;


-- Modify the FullName column in the Instructors table
ALTER TABLE Instructors
ALTER COLUMN FullName NVARCHAR(150) NOT NULL;


-- Make the Phone column optional
ALTER TABLE Students
ALTER COLUMN Phone VARCHAR(20) NULL;


-- Remove the Age column from the Students table
ALTER TABLE Students
DROP COLUMN Age;


-- Delete the Instructors table
DROP TABLE Instructors;
GO


-- Switch to the master database
USE master;
GO


-- Create a temporary practice database
CREATE DATABASE TemporaryDB;
GO


-- Delete the TemporaryDB database
DROP DATABASE TemporaryDB;
GO


-- Delete TemporaryDB only if it exists
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'TemporaryDB')
BEGIN
    DROP DATABASE TemporaryDB;
END;