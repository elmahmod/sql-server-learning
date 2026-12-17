USE HR_Database;
GO

SELECT * FROM Employees
WHERE MonthlySalary <= 500;

SELECT * FROM Employees
WHERE MonthlySalary >= 500 and Gendor = 'F';

SELECT * FROM Employees
WHERE NOT MonthlySalary = 500;

SELECT * FROM Employees
WHERE CountryID = 1;

SELECT * FROM Employees
WHERE CountryID <> 1;

SELECT * FROM Employees
WHERE NOT DepartmentID = 1;

SELECT * FROM Employees
WHERE DepartmentID = 1 OR DepartmentID = 2;

SELECT * FROM Employees
WHERE DepartmentID = 1 AND ExitDate IS NOT NULL;

SELECT * FROM Employees
WHERE ExitDate IS NULL;