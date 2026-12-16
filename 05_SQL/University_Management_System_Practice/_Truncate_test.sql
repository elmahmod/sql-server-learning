USE UniversityDB;
GO


-- Create a test table with an identity column
CREATE TABLE IdentityTest
(
    Id INT IDENTITY(1, 1) NOT NULL,
    Name NVARCHAR(50) NOT NULL,

    CONSTRAINT PK_IdentityTest
        PRIMARY KEY (Id)
);
GO


-- Insert initial records
INSERT INTO IdentityTest (Name)
VALUES
    (N'Ahmed'),
    (N'Omar'),
    (N'Ali');

SELECT * FROM IdentityTest;


-- Delete all records using DELETE
DELETE FROM IdentityTest;


-- Insert a new record after DELETE
INSERT INTO IdentityTest (Name)
VALUES (N'Khalid');

SELECT * FROM IdentityTest;


-- Delete all records using TRUNCATE
TRUNCATE TABLE IdentityTest;


-- Insert a new record after TRUNCATE
INSERT INTO IdentityTest (Name)
VALUES (N'Mohammed');

SELECT * FROM IdentityTest;


-- Remove the test table
DROP TABLE IdentityTest;
GO