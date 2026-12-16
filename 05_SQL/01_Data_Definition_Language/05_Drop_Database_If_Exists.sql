USE master;
GO

--DROP DATABASE DB; does not exists

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'DB')
	BEGIN
		DROP DATABASE DB;
	END