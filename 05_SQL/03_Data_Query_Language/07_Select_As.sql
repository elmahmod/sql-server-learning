USE HR_Database;
GO

SELECT A = 1, B = 2;


SELECT A = 5 * 2, B = 10 / 2 FROM Employees;


SELECT Employees.ID, Employees.FirstName, A = Employees.MonthlySalary / 2 FROM Employees;


SELECT Employees.ID, FullName = Employees.FirstName + ' ' + Employees.LastName FROM Employees;


SELECT Employees.ID, Employees.FirstName + ' ' + Employees.LastName AS FullName FROM Employees;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary, Employees.MonthlySalary * 12 AS YearlySalary FROM Employees;

SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary,
		Employees.MonthlySalary * 12 AS YearlySalary,
			Employees.MonthlySalary * Employees.BonusPerc AS BonusAmount FROM Employees;


select * FROM Employees;


SELECT ID, FullName = Employees.FirstName + ' ' + Employees.LastName, Age = DATEDIFF(YEAR, Employees.DateOfBirth, GETDATE()) FROM Employees;


SELECT GETDATE() AS TODAY;