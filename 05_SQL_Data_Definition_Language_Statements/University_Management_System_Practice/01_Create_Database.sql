IF NOT EXISTS ( SELECT * FROM sys.databases WHERE Name = 'UniversityDB')
BEGIN
	CREATE DATABASE UniversityDB;
END

CREATE DATABASE TemporaryDB;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE Name = 'TemporaryDB')
BEGIN
	DROP DATABASE TemporaryDB;
END