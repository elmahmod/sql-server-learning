USE UniversityDB;
GO


-- Add a new column
ALTER TABLE Students
ADD Address VARCHAR(50) NOT NULL;
GO


-- Change the column data type and size
ALTER TABLE Students
ALTER COLUMN Address NVARCHAR(100) NOT NULL;


-- Rename the column
EXEC sp_rename 'dbo.Students.Address', 'HomeAddress', 'COLUMN';
GO


-- Change the column nullability
ALTER TABLE Students
ALTER COLUMN HomeAddress NVARCHAR(100) NULL;


-- Drop the column
ALTER TABLE Students
DROP COLUMN HomeAddress;
GO


-- Rename the table
EXEC sp_rename 'dbo.Students', 'StudentsTemp';
GO


-- Restore the original table name
EXEC sp_rename 'dbo.StudentsTemp', 'Students';
GO


-- Display all students
SELECT * FROM Students;


-- Create a temporary practice table
CREATE TABLE TempTable
(
    Id INT IDENTITY(1, 1) NOT NULL,

    CONSTRAINT PK_TempTable
        PRIMARY KEY (Id)
);
GO


-- Drop the practice table
DROP TABLE TempTable;
GO