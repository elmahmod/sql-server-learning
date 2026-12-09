USE DB;
GO

--ALTER TABLE Employees
--RENAME TO employees;

exec sp_rename 'Employees', 'employees';