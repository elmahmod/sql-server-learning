USE HR_Database;
GO

SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.DepartmentID;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.FirstName ASC;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.FirstName DESC;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.MonthlySalary DESC;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.MonthlySalary ASC;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.MonthlySalary, Employees.FirstName;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.FirstName, Employees.MonthlySalary;


SELECT Employees.ID, Employees.FirstName, Employees.MonthlySalary FROM Employees
WHERE Employees.DepartmentID = 1
ORDER BY Employees.FirstName ASC, Employees.MonthlySalary DESC;