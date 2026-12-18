USE HR_Database;
GO

SELECT * FROM Employees;

SELECT TOP 5 * FROM Employees;

SELECT TOP 10 PERCENT * FROM Employees;

SELECT TOP 5 * FROM Employees
ORDER BY Employees.MonthlySalary DESC;

SELECT TOP 5 Employees.MonthlySalary FROM Employees
ORDER BY Employees.MonthlySalary DESC;

SELECT DISTINCT TOP 5 Employees.MonthlySalary FROM Employees
ORDER BY Employees.MonthlySalary DESC;

SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.MonthlySalary IN
(
	SELECT DISTINCT TOP 3 Employees.MonthlySalary FROM Employees
	ORDER BY Employees.MonthlySalary DESC
)
ORDER BY Employees.MonthlySalary DESC;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.MonthlySalary IN
(
	SELECT DISTINCT TOP 3 Employees.MonthlySalary FROM Employees
	ORDER BY Employees.MonthlySalary ASC
)
ORDER BY Employees.MonthlySalary ASC;
