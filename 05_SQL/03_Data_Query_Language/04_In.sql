USE HR_Database;
GO


SELECT * FROM Employees
WHERE DepartmentID IN (1,2,3);

SELECT * FROM Employees
WHERE FirstName IN ('Jacob', 'Brooks');


SELECT Departments.Name FROM Departments
WHERE ID IN ( SELECT DepartmentID FROM Employees WHERE MonthlySalary <= 210 );

SELECT Departments.Name FROM Departments
WHERE ID NOT IN ( SELECT DepartmentID FROM Employees WHERE MonthlySalary <= 210 );